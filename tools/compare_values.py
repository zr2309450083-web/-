"""Conservative static comparison of decoded ``res/values*`` XML.

The resource table is the authority for resource identity and typed values.  This
module intentionally compares only the small, well-defined values vocabulary and
returns ``incomplete`` rather than guessing when a qualifier or XML construct is
not understood.  It never opens an APK or a decoded file tree; callers provide
all bytes in ``files``.
SPDX-License-Identifier: GPL-3.0-only
"""
from __future__ import annotations

from collections import Counter, defaultdict
import re
import struct
from typing import Any
import xml.etree.ElementTree as ET


_TOP_LEVEL = {"string", "id", "dimen", "color", "drawable", "integer", "attr", "style", "public"}
_BAG_TYPES = {"attr", "style"}
_SIMPLE_TYPES = _TOP_LEVEL - _BAG_TYPES - {"public"}
# Only these resource types may store a ZIP-member path as their scalar value.
FILE_RESOURCE_TYPES = frozenset({"anim", "animator", "color", "drawable", "font", "interpolator",
                                 "layout", "menu", "mipmap", "navigation", "raw", "transition", "xml"})

# The bits used by android.util.TypedValue/ResTable_map ATTR_TYPE.  The low
# values deliberately include only names accepted by aapt values XML.
_ATTR_FORMATS = {
    "reference": 0x00000001,
    "string": 0x00000002,
    "integer": 0x00000004,
    "boolean": 0x00000008,
    "color": 0x00000010,
    "dimension": 0x00000040,
    "float": 0x00000020,
    "fraction": 0x00000080,
    "enum": 0x00010000,
    "flags": 0x00020000,
}

# Android's values directory density spellings.  The verifier exports the
# authoritative numeric table; this fallback keeps the parser useful with a
# small verifier test double.
_FALLBACK_DENSITIES = {
    "ldpi": 120, "mdpi": 160, "tvdpi": 213, "hdpi": 240,
    "xhdpi": 320, "xxhdpi": 480, "xxxhdpi": 640,
    "anydpi": 65534, "nodpi": 65535,
}


class _Unsupported(Exception):
    """An input construct that must make the overall result incomplete."""


def _rid(value: Any) -> str | None:
    """Normalize a uint32 resource id to verifier spelling."""
    if isinstance(value, int):
        if value < 0 or value > 0xFFFFFFFF:
            return None
        return f"0x{value:08x}"
    if isinstance(value, str):
        text = value.strip()
        try:
            number = int(text, 16 if text.lower().startswith("0x") else 10)
        except ValueError:
            return None
        if 0 <= number <= 0xFFFFFFFF:
            return f"0x{number:08x}"
    return None


def _local_name(tag: str) -> tuple[str | None, str]:
    if tag.startswith("{") and "}" in tag:
        namespace, name = tag[1:].split("}", 1)
        return namespace, name
    return None, tag


def _text(element: ET.Element) -> str:
    if element.text is None:
        return ""
    return element.text


def _has_non_ws(text: str | None) -> bool:
    return bool(text and text.strip())


def _safe_hash(verifier: Any, data: bytes) -> str:
    function = getattr(verifier, "sha256", None)
    if function is not None:
        return function(data)
    import hashlib
    return hashlib.sha256(data).hexdigest()


def _framework_symbols(verifier: Any, supplied: dict | None) -> tuple[dict[str, tuple[str, str] | None], dict[tuple[str, str], str]]:
    candidates: dict[str, set[tuple[str, str]]] = defaultdict(set)
    for source in (getattr(verifier, "FRAMEWORK_RESOURCES", {}) or {}, supplied or {}):
        for raw_id, raw_identity in source.items():
            rid = _rid(raw_id)
            if rid is None:
                continue
            if isinstance(raw_identity, dict):
                kind, name = raw_identity.get("type"), raw_identity.get("name")
            else:
                try:
                    kind, name = raw_identity
                except (TypeError, ValueError):
                    continue
            if isinstance(kind, str) and kind and isinstance(name, str) and name:
                candidates[rid].add((kind, name))

    # A caller-supplied symbol may extend the finite table, but must never
    # silently replace a built-in identity for the same numeric resource ID.
    by_id: dict[str, tuple[str, str] | None] = {
        rid: next(iter(identities)) if len(identities) == 1 else None
        for rid, identities in candidates.items()
    }
    by_symbol: dict[tuple[str, str], str] = {}
    ambiguous: set[tuple[str, str]] = set()
    for rid, identity in by_id.items():
        if identity is None:
            continue
        if identity in by_symbol and by_symbol[identity] != rid:
            ambiguous.add(identity)
        else:
            by_symbol[identity] = rid
    for identity in ambiguous:
        by_symbol[identity] = ""
        for rid, known in list(by_id.items()):
            if known == identity:
                by_id[rid] = None
    return by_id, by_symbol


def _identities(table: dict) -> tuple[dict[str, dict], dict[tuple[str, str], str], list[dict]]:
    identities_by_id: dict[str, dict] = {}
    identities_by_symbol: dict[tuple[str, str], str] = {}
    issues: list[dict] = []
    rows = table.get("resource_identities")
    if not isinstance(rows, list):
        raise _Unsupported("table.resource_identities must be a list")
    for row in rows:
        if not isinstance(row, dict):
            issues.append({"reason": "invalid_resource_identity", "sample": repr(row)[:200]})
            continue
        rid = _rid(row.get("id"))
        kind, name = row.get("type"), row.get("name")
        if rid is None or not isinstance(kind, str) or not isinstance(name, str) or not name:
            issues.append({"reason": "invalid_resource_identity", "sample": dict(row)})
            continue
        identity = {"id": rid, "type": kind, "name": name}
        old = identities_by_id.get(rid)
        if old is not None and old != identity:
            issues.append({"reason": "duplicate_resource_id", "id": rid, "samples": [old, identity]})
            continue
        identities_by_id[rid] = identity
        symbol = (kind, name)
        old_id = identities_by_symbol.get(symbol)
        if old_id is not None and old_id != rid:
            issues.append({"reason": "duplicate_resource_symbol", "type": kind, "name": name,
                           "ids": [old_id, rid]})
        else:
            identities_by_symbol[symbol] = rid
    return identities_by_id, identities_by_symbol, issues


def _parse_profile(path: str, verifier: Any) -> dict:
    """Decode a values directory into the subset represented in ResTable_config."""
    try:
        safe = getattr(verifier, "safe_member", None)
        if safe:
            safe(path)
    except Exception as exc:
        raise _Unsupported(f"unsafe path: {exc}") from exc
    parts = path.split("/")
    if len(parts) != 3 or parts[0] != "res" or not parts[1].startswith("values"):
        raise _Unsupported("not a res/values XML path")
    if not parts[2].lower().endswith(".xml"):
        raise _Unsupported("values member is not XML")
    folder = parts[1]
    if folder == "values":
        qualifiers: list[str] = []
    elif not folder.startswith("values-"):
        raise _Unsupported("not a values directory")
    else:
        qualifiers = folder[7:].split("-")
    densities = dict(_FALLBACK_DENSITIES)
    for value, name in (getattr(verifier, "DENSITIES", {}) or {}).items():
        if isinstance(value, int) and isinstance(name, str) and name:
            densities[name] = value
    profile = {"path": path, "file": parts[2], "lang": "", "country": "", "script": "",
               "night": "", "sdk": 0, "density": 0, "unsupported": [], "qualifiers": qualifiers}
    seen: set[str] = set()
    for token in qualifiers:
        if not token or token in seen:
            raise _Unsupported("duplicate/empty values qualifier")
        seen.add(token)
        if token.startswith("v") and token[1:].isdigit():
            if profile["sdk"]:
                raise _Unsupported("duplicate sdk qualifier")
            profile["sdk"] = int(token[1:])
            if profile["sdk"] <= 0 or profile["sdk"] > 0xFFFF:
                raise _Unsupported("invalid sdk qualifier")
        elif token in densities:
            if profile["density"]:
                raise _Unsupported("duplicate density qualifier")
            profile["density"] = densities[token]
        elif token in ("night", "notnight"):
            if profile["night"]:
                raise _Unsupported("duplicate night qualifier")
            profile["night"] = "night" if token == "night" else "day"
        elif token.startswith("b+"):
            pieces = token.split("+")[1:]
            if not pieces or not re.fullmatch(r"[A-Za-z]{2,3}", pieces[0]):
                raise _Unsupported("invalid BCP47 language qualifier")
            if profile["lang"]:
                raise _Unsupported("duplicate locale qualifier")
            profile["lang"] = pieces[0].lower()
            for piece in pieces[1:]:
                if re.fullmatch(r"[A-Za-z]{4}", piece):
                    if profile["script"]:
                        raise _Unsupported("duplicate locale script qualifier")
                    profile["script"] = piece.title()
                elif re.fullmatch(r"[A-Za-z]{2}|[0-9]{3}", piece):
                    if profile["country"]:
                        raise _Unsupported("duplicate locale country qualifier")
                    profile["country"] = piece.upper()
                else:
                    raise _Unsupported("unsupported BCP47 subtag")
        elif re.fullmatch(r"[a-zA-Z]{2,3}", token) and not profile["lang"]:
            profile["lang"] = token.lower()
        elif token.startswith("r") and re.fullmatch(r"r[A-Za-z]{2}|r[0-9]{3}", token):
            if profile["country"]:
                raise _Unsupported("duplicate locale country qualifier")
            profile["country"] = token[1:].upper()
        else:
            raise _Unsupported(f"unknown values qualifier: {token}")
    return profile


def _profile_key(profile: dict) -> tuple:
    return (profile.get("lang", ""), profile.get("country", ""), profile.get("script", ""),
            profile.get("night", ""), int(profile.get("sdk", 0)), int(profile.get("density", 0)))


def _config_profile(config_hex: str, verifier: Any = None) -> tuple[tuple, dict]:
    try:
        data = bytes.fromhex(config_hex)
    except (TypeError, ValueError) as exc:
        raise _Unsupported("invalid config_hex") from exc
    if len(data) != 64:
        raise _Unsupported("resource configuration must be 64 bytes")
    if struct.unpack_from("<I", data, 0)[0] != 64:
        raise _Unsupported("resource configuration size is not 64")
    # Every field not listed below is deliberately unsupported.  This catches
    # orientation, MCC/MNC, layout direction, keyboard, and locale variants.
    supported = set(range(0, 4)) | set(range(8, 12)) | set(range(14, 16)) | set(range(24, 26)) | {29} | set(range(36, 40))
    if any(data[index] for index in range(64) if index not in supported):
        raise _Unsupported("unrecognized non-zero resource configuration qualifier")
    lang_raw, country_raw = data[8:10], data[10:12]
    script_raw = data[36:40]
    try:
        lang = lang_raw.rstrip(b"\0").decode("ascii").lower()
        country = country_raw.rstrip(b"\0").decode("ascii").upper()
        script = script_raw.rstrip(b"\0").decode("ascii").title()
    except UnicodeDecodeError as exc:
        raise _Unsupported("non-ASCII locale qualifier") from exc
    if lang and not re.fullmatch(r"[a-z]{2,3}", lang):
        raise _Unsupported("invalid locale language")
    if country and not re.fullmatch(r"[A-Z]{2}|[0-9]{3}", country):
        raise _Unsupported("invalid locale country")
    if script and not re.fullmatch(r"[A-Z][a-z]{3}", script):
        raise _Unsupported("invalid locale script")
    density = struct.unpack_from("<H", data, 14)[0]
    density_values = set(_FALLBACK_DENSITIES.values())
    configured_densities = getattr(verifier, "DENSITIES", {}) or {}
    if isinstance(configured_densities, dict):
        density_values.update(value for value in configured_densities.keys() if isinstance(value, int))
    if density and density not in density_values:
        raise _Unsupported("unknown density qualifier")
    sdk = struct.unpack_from("<H", data, 24)[0]
    ui_mode = data[29]
    if ui_mode & 0x0F or ui_mode & ~0x30:
        raise _Unsupported("unrecognized uiMode qualifier")
    if ui_mode & 0x30 == 0x30:
        raise _Unsupported("conflicting night/uiMode qualifier")
    night = "night" if ui_mode == 0x20 else ("day" if ui_mode == 0x10 else "")
    profile = {"lang": lang, "country": country, "script": script, "night": night,
               "sdk": sdk, "density": density}
    return _profile_key(profile), profile


def _variant_profile(config_hex: str, verifier: Any) -> tuple[tuple, dict]:
    key, profile = _config_profile(config_hex, verifier)
    densities = set(_FALLBACK_DENSITIES.values()) | set((getattr(verifier, "DENSITIES", {}) or {}).keys())
    if profile["density"] and profile["density"] not in densities:
        raise _Unsupported("unknown density qualifier")
    return key, profile


def _resolve_symbol(text: str, default_type: str, ids_by_symbol: dict[tuple[str, str], str],
                   framework_by_symbol: dict[tuple[str, str], str]) -> tuple[str | None, bool, str | None]:
    """Return (resource id, resolved, reason) for a reference/name token."""
    value = text.strip()
    # Resource references are accepted in the forms used by values XML.  A
    # bare name is also valid for style item/parent and attr enum names.
    marker = ""
    body = value
    if value[:1] in ("@", "?"):
        marker, body = value[0], value[1:]
        if body.startswith("+"):
            return None, False, "resource creation references are unsupported"
    framework = False
    if body.startswith("android:"):
        framework = True
        body = body[8:]
    if body.startswith("0x") or body.isdigit():
        try:
            number = int(body, 16 if body.lower().startswith("0x") else 10)
            if 0 <= number <= 0xFFFFFFFF:
                rid = f"0x{number:08x}"
                return rid, True, None
        except ValueError:
            pass
    if "/" in body:
        kind, name = body.split("/", 1)
    else:
        kind, name = default_type, body
    if not name or not re.fullmatch(r"[A-Za-z0-9_.]+", name):
        return None, False, "unsupported resource symbol syntax"
    if not kind:
        kind = default_type
    lookup = framework_by_symbol if framework else ids_by_symbol
    rid = lookup.get((kind, name))
    if rid == "":
        return None, False, "ambiguous resource symbol"
    if rid is None:
        return None, False, "unknown resource symbol"
    return rid, True, None


def _resource_identity(rid: str, ids_by_id: dict[str, dict],
                       framework_by_id: dict[str, tuple[str, str] | None]) -> dict | None:
    identity = ids_by_id.get(rid)
    if identity is not None:
        return identity
    framework = framework_by_id.get(rid)
    if framework is not None:
        return {"id": rid, "type": framework[0], "name": framework[1]}
    return None


def _parse_reference(value: str, default_type: str, ids_by_id: dict[str, dict], ids_by_symbol: dict[tuple[str, str], str],
                     framework_by_id: dict[str, tuple[str, str] | None], framework_by_symbol: dict[tuple[str, str], str]) -> dict:
    text = value.strip()
    if text in ("@null", "@empty"):
        return {"kind": "null", "value": "null" if text == "@null" else "empty"}
    if text.startswith(("@", "?")):
        marker = text[0]
        rid, resolved, reason = _resolve_symbol(text, default_type, ids_by_symbol, framework_by_symbol)
        if rid is not None and int(rid, 16) == 0 and marker == "@":
            return {"kind": "null", "value": "null"}
        if not resolved or rid is None:
            return {"kind": "unresolved", "text": text, "reason": reason or "unknown reference"}
        identity = ids_by_id.get(rid)
        fw_identity = framework_by_id.get(rid)
        if identity is None and fw_identity is None:
            return {"kind": "unresolved", "text": text, "reason": "unknown numeric resource id",
                    "resource_id": rid}
        kind = "attribute" if marker == "?" else "reference"
        return {"kind": kind, "resource_id": rid, "resolved": True,
                "resource_type": (identity or {}).get("type") if identity else (fw_identity[0] if fw_identity else None),
                "resource_name": (identity or {}).get("name") if identity else (fw_identity[1] if fw_identity else None)}
    return {"kind": "string", "value": text}


def _target_value(value: dict, ids_by_id: dict[str, dict], framework_by_id: dict[str, tuple[str, str] | None]) -> dict:
    if not isinstance(value, dict) or not isinstance(value.get("type"), int):
        return {"kind": "unresolved", "reason": "invalid table typed value"}
    kind = value["type"]
    raw = int(value.get("data", 0))
    if kind == 3:
        return {"kind": "string", "value": value.get("value", value.get("text"))}
    if kind in (1, 2):
        rid = _rid(value.get("resource_id", raw))
        if rid == "0x00000000" and kind == 1:
            return {"kind": "null", "value": "null"}
        identity = ids_by_id.get(rid or "")
        fw_identity = framework_by_id.get(rid or "")
        if not rid or (identity is None and fw_identity is None):
            return {"kind": "unresolved", "reason": "unknown reference", "resource_id": rid}
        return {"kind": "attribute" if kind == 2 else "reference", "resource_id": rid,
                "resolved": True,
                "resource_type": identity["type"] if identity else fw_identity[0],
                "resource_name": identity["name"] if identity else fw_identity[1]}
    type_name = value.get("type_name")
    if kind == 0x12:
        return {"kind": "boolean", "value": bool(raw)}
    if kind == 4:
        return {"kind": "float", "value": value.get("value")}
    if kind == 5:
        return {"kind": "dimension", "value": value.get("value"), "unit": value.get("unit")}
    if kind == 6:
        return {"kind": "fraction", "value": value.get("value"), "unit": value.get("unit")}
    if kind in (0x1C, 0x1D, 0x1E, 0x1F):
        # Res_value stores expanded ARGB32 for every color spelling, including
        # #RGB/#ARGB. The type records the source spelling, not packed nibbles.
        return {"kind": "color", "value": f"0x{raw:08x}"}
    if kind in (0x10, 0x11):
        return {"kind": "integer", "value": raw if raw < 0x80000000 else raw - 0x100000000}
    if kind == 0:
        return {"kind": "null", "value": "empty" if raw else "undefined"}
    return {"kind": "unresolved", "reason": f"unsupported table typed value {type_name!r}"}


def _parse_scalar(text: str, expected_kind: str | None, verifier: Any, ids_by_id: dict[str, dict],
                  ids_by_symbol: dict[tuple[str, str], str], framework_by_id: dict[str, tuple[str, str] | None],
                  framework_by_symbol: dict[tuple[str, str], str], *, string_outer_quotes: bool = False) -> dict:
    stripped = text.strip()
    if stripped.startswith(("@", "?")):
        return _parse_reference(stripped, "attr", ids_by_id, ids_by_symbol, framework_by_id, framework_by_symbol)
    if expected_kind == "string":
        value = text
        if string_outer_quotes and len(value) >= 2 and value[0] == value[-1] == '"':
            value = value[1:-1]
        decoder = getattr(verifier, "decoded_xml_string", None)
        if decoder is not None:
            value = decoder(value)
        else:
            value = re.sub(r"\\([\\@?'\"ntr])", lambda m: {"n": "\n", "t": "\t", "r": "\r"}.get(m.group(1), m.group(1)), value)
        return {"kind": "string", "value": value}
    parser = getattr(verifier, "text_xml_value", None)
    if parser is not None:
        try:
            value = parser(text, ids_by_id, expected_kind=expected_kind)
            if value.get("kind") in ("reference", "attribute"):
                rid = _rid(value.get("resource_id"))
                identity = _resource_identity(rid, ids_by_id, framework_by_id) if rid else None
                if rid is None or identity is None:
                    return {"kind": "unresolved", "text": text,
                            "reason": "unknown or unresolved resource reference"}
                return {"kind": value["kind"], "resource_id": rid, "resolved": True,
                        "resource_type": identity["type"], "resource_name": identity["name"]}
            if value.get("kind") == "unresolved":
                return value
            return value
        except Exception:
            # Let our conservative fallback below classify unknown syntax.
            pass
    return _parse_reference(stripped, "attr", ids_by_id, ids_by_symbol, framework_by_id, framework_by_symbol)


def _values_equal(left: dict, right: dict) -> tuple[bool, bool]:
    """Return (equal, unresolved)."""
    if left.get("kind") == "unresolved" or right.get("kind") == "unresolved":
        # Different numeric IDs prove a difference even if their names are
        # unavailable. Equal unknown IDs still cannot establish identity.
        if left.get("resource_id") and right.get("resource_id") and left["resource_id"] != right["resource_id"]:
            return False, False
        return False, True
    if left.get("kind") != right.get("kind"):
        return False, False
    if left.get("kind") in ("reference", "attribute"):
        return bool(left.get("resolved") and right.get("resolved") and
                    left.get("resource_id") == right.get("resource_id")), False
    fields = ("kind", "value", "unit")
    return all(left.get(field) == right.get(field) for field in fields if field in left or field in right), False


def _attrs(element: ET.Element) -> dict[str, str]:
    result: dict[str, str] = {}
    for raw_name, value in element.attrib.items():
        namespace, name = _local_name(raw_name)
        if namespace is not None:
            raise _Unsupported(f"namespaced XML attribute {raw_name!r}")
        if name in result:
            raise _Unsupported(f"duplicate XML attribute {name!r}")
        result[name] = value
    return result


def _entry_identity(tag: str, name: str, ids_by_symbol: dict[tuple[str, str], str]) -> tuple[str | None, str | None]:
    rid = ids_by_symbol.get((tag, name))
    if rid:
        return rid, None
    alternatives = sorted(r for (kind, key), r in ids_by_symbol.items() if key == name)
    if alternatives:
        return None, "resource type/name mismatch"
    return None, "unknown resource identity"


def _parse_simple(element: ET.Element, tag: str, attrs: dict[str, str], verifier: Any, ids_by_id: dict[str, dict],
                  ids_by_symbol: dict[tuple[str, str], str], framework_by_id: dict[str, tuple[str, str] | None],
                  framework_by_symbol: dict[tuple[str, str], str]) -> dict:
    allowed = {"name"}
    if tag == "string":
        # formatted/product alter aapt's processing and cannot be compared
        # safely against a typed table value; reject rather than guess.
        allowed = {"name"}
    if set(attrs) != allowed or not attrs.get("name"):
        raise _Unsupported(f"unsupported {tag} attributes")
    if list(element):
        raise _Unsupported(f"nested element in simple {tag}")
    if _has_non_ws(element.tail):
        # Tail is handled by the parent; this branch is defensive only.
        raise _Unsupported("mixed XML text")
    name = attrs["name"]
    rid, identity_issue = _entry_identity(tag, name, ids_by_symbol)
    raw_text = _text(element)
    entry = {"type": tag, "name": name, "id": rid, "raw": raw_text, "kind": "simple",
             "identity_issue": identity_issue}
    if tag == "id" and not raw_text.strip():
        entry["value"] = {"kind": "boolean", "value": False}
    else:
        expected_kind = None
        if rid and rid in ids_by_id:
            # Actual expected kind is supplied by the table comparison; this
            # hint only preserves strings exactly and avoids decoding quotes.
            expected_kind = "string" if tag == "string" else None
        entry["value"] = _parse_scalar(raw_text, expected_kind, verifier, ids_by_id, ids_by_symbol,
                                        framework_by_id, framework_by_symbol,
                                        string_outer_quotes=(tag == "string"))
    return entry


def _attr_format_mask(format_text: str, children: list[dict]) -> tuple[int, str | None]:
    mask = 0
    if format_text:
        for word in format_text.split("|"):
            word = word.strip()
            if not word or word not in _ATTR_FORMATS:
                return 0, f"unknown attr format {word!r}"
            mask |= _ATTR_FORMATS[word]
    for child in children:
        mask |= _ATTR_FORMATS["enum" if child["type"] == "enum" else "flags"]
    return mask, None


def _parse_attr(element: ET.Element, attrs: dict[str, str], ids_by_id: dict[str, dict], ids_by_symbol: dict[tuple[str, str], str],
                framework_by_id: dict[str, tuple[str, str] | None], framework_by_symbol: dict[tuple[str, str], str],
                verifier: Any) -> dict:
    if set(attrs) - {"name", "format"} or not attrs.get("name"):
        raise _Unsupported("unsupported attr attributes")
    if _has_non_ws(element.text):
        raise _Unsupported("mixed attr text")
    children: list[dict] = []
    for child in list(element):
        namespace, tag = _local_name(child.tag)
        if namespace is not None or tag not in ("enum", "flag"):
            raise _Unsupported("unknown attr child")
        child_attrs = _attrs(child)
        if set(child_attrs) != {"name", "value"} or not child_attrs.get("name"):
            raise _Unsupported("invalid attr enum/flag attributes")
        if list(child) or _has_non_ws(child.text) or _has_non_ws(child.tail):
            raise _Unsupported("nested/mixed attr enum text")
        rid, resolved, reason = _resolve_symbol(child_attrs["name"], "id", ids_by_symbol, framework_by_symbol)
        identity = _resource_identity(rid, ids_by_id, framework_by_id) if resolved and rid else None
        if identity is None:
            children.append({"type": tag, "name": child_attrs["name"], "name_id": None,
                             "value": {"kind": "unresolved", "text": child_attrs["value"],
                                       "reason": reason or "unknown map-name resource identity"}})
        else:
            value = _parse_scalar(child_attrs["value"], None, verifier, ids_by_id, ids_by_symbol,
                                  framework_by_id, framework_by_symbol)
            children.append({"type": tag, "name": child_attrs["name"], "name_id": rid,
                             "name_type": identity["type"], "value": value})
    mask, issue = _attr_format_mask(attrs.get("format", ""), children)
    if issue:
        raise _Unsupported(issue)
    rid, identity_issue = _entry_identity("attr", attrs["name"], ids_by_symbol)
    maps = [{"name_id": "0x01000000", "value": {"kind": "integer", "value": mask}}]
    maps.extend({"name_id": child["name_id"], "value": child["value"], "type": child["type"],
                 "name_type": child.get("name_type")} for child in children)
    return {"type": "attr", "name": attrs["name"], "id": rid, "kind": "complex", "parent_id": "0x00000000",
            "parent_resolved": True, "maps": maps, "identity_issue": identity_issue}


def _parse_style(element: ET.Element, attrs: dict[str, str], ids_by_id: dict[str, dict], ids_by_symbol: dict[tuple[str, str], str],
                 framework_by_id: dict[str, tuple[str, str] | None], framework_by_symbol: dict[tuple[str, str], str], verifier: Any) -> dict:
    if set(attrs) - {"name", "parent"} or not attrs.get("name"):
        raise _Unsupported("unsupported style attributes")
    if _has_non_ws(element.text):
        raise _Unsupported("mixed style text")
    style_name = attrs["name"]
    parent_type_mismatch = False
    if "parent" in attrs:
        parent_text = attrs["parent"].strip()
    elif "." in style_name:
        # Android derives the implicit parent by dropping the last dotted name
        # segment. Resolve it only when the finite resource map proves identity.
        parent_text = style_name.rsplit(".", 1)[0]
    else:
        parent_text = ""
    if not parent_text:
        parent_id, parent_resolved = "0x00000000", True
    else:
        parent_id, parent_resolved, _ = _resolve_symbol(parent_text, "style", ids_by_symbol, framework_by_symbol)
        parent_identity = _resource_identity(parent_id, ids_by_id, framework_by_id) if parent_resolved and parent_id else None
        if parent_id == "0x00000000":
            parent_resolved = True
        elif parent_identity is None:
            parent_id, parent_resolved = None, False
        elif parent_identity["type"] != "style":
            parent_type_mismatch = True

    maps: list[dict] = []
    for child in list(element):
        namespace, tag = _local_name(child.tag)
        if namespace is not None or tag != "item":
            raise _Unsupported("unknown style child")
        child_attrs = _attrs(child)
        if set(child_attrs) != {"name"} or not child_attrs.get("name"):
            raise _Unsupported("invalid style item attributes")
        if list(child):
            raise _Unsupported("nested style item")
        item_id, resolved, reason = _resolve_symbol(child_attrs["name"], "attr", ids_by_symbol, framework_by_symbol)
        identity = _resource_identity(item_id, ids_by_id, framework_by_id) if resolved and item_id else None
        value = _text(child)
        if identity is None:
            maps.append({"name_id": None, "value": {"kind": "unresolved", "text": value,
                                                        "reason": reason or "unknown style item identity"}})
        else:
            maps.append({"name_id": item_id, "name_type": identity["type"],
                         "value": {"kind": "raw_text", "text": value}})
        if _has_non_ws(child.tail):
            raise _Unsupported("mixed style child text")
    rid, identity_issue = _entry_identity("style", style_name, ids_by_symbol)
    return {"type": "style", "name": style_name, "id": rid, "kind": "complex", "parent_id": parent_id,
            "parent_resolved": parent_resolved, "parent_type_mismatch": parent_type_mismatch,
            "maps": maps, "identity_issue": identity_issue}


def _parse_xml_file(data: bytes, path: str, verifier: Any, ids_by_id: dict[str, dict], ids_by_symbol: dict[tuple[str, str], str],
                    framework_by_id: dict[str, tuple[str, str] | None], framework_by_symbol: dict[tuple[str, str], str]) -> tuple[list[dict], list[dict]]:
    try:
        root = ET.fromstring(data)
    except (ET.ParseError, ValueError) as exc:
        return [], [{"file": path, "reason": "invalid_xml", "sample": str(exc)[:240]}]
    namespace, root_name = _local_name(root.tag)
    issues: list[dict] = []
    if namespace is not None or root_name != "resources":
        return [], [{"file": path, "reason": "unexpected_values_root", "sample": root_name}]
    try:
        root_attrs = _attrs(root)
    except _Unsupported as exc:
        issues.append({"file": path, "reason": "unknown_root_attribute", "sample": str(exc)})
        root_attrs = {}
    if root_attrs:
        issues.append({"file": path, "reason": "unknown_root_attribute", "sample": root_attrs})
    entries: list[dict] = []
    if _has_non_ws(root.text):
        issues.append({"file": path, "reason": "mixed_root_text", "sample": root.text[:200]})
    for child in list(root):
        child_ns, tag = _local_name(child.tag)
        if child_ns is None and tag == "public":
            # public.xml and declarations are verified independently by the
            # existing verifier; never count them as values declarations.
            continue
        if child_ns is not None or tag not in _TOP_LEVEL - {"public"}:
            issues.append({"file": path, "reason": "unknown_values_tag", "sample": str(child.tag)[:200]})
            continue
        try:
            attrs = _attrs(child)
            if tag in _SIMPLE_TYPES:
                entry = _parse_simple(child, tag, attrs, verifier, ids_by_id, ids_by_symbol,
                                      framework_by_id, framework_by_symbol)
            elif tag == "attr":
                entry = _parse_attr(child, attrs, ids_by_id, ids_by_symbol, framework_by_id, framework_by_symbol, verifier)
            else:
                entry = _parse_style(child, attrs, ids_by_id, ids_by_symbol, framework_by_id, framework_by_symbol, verifier)
            entry.update({"file": path, "tag": tag})
            entries.append(entry)
        except _Unsupported as exc:
            issues.append({"file": path, "reason": "unsupported_values_construct", "sample": str(exc)[:240],
                           "tag": tag, "name": child.attrib.get("name")})
        if _has_non_ws(child.tail):
            issues.append({"file": path, "reason": "mixed_root_text", "sample": child.tail[:200]})
    return entries, issues


def _target_variant_value(target: dict, ids_by_id: dict[str, dict], framework_by_id: dict[str, tuple[str, str] | None]) -> dict:
    if target.get("kind") == "simple":
        return _target_value(target.get("value", {}), ids_by_id, framework_by_id)
    return {"kind": "bag", "parent_id": _rid(target.get("parent_id", 0)) or "0x00000000",
            "maps": [{"name_id": _rid(row.get("name_id")),
                      "value": _target_value(row.get("value", {}), ids_by_id, framework_by_id)}
                     for row in target.get("maps", [])]}


def _compare_simple(entry: dict, target: dict, expected: dict, ids_by_id: dict[str, dict],
                    framework_by_id: dict[str, tuple[str, str] | None], verifier: Any,
                    ids_by_symbol: dict[tuple[str, str], str], framework_by_symbol: dict[tuple[str, str], str]) -> tuple[str, dict]:
    actual = entry.get("value", {"kind": "unresolved", "reason": "missing value"})
    target_value = _target_variant_value(target, ids_by_id, framework_by_id)
    if entry.get("identity_issue"):
        return "unresolved", {"reason": entry["identity_issue"], "actual": actual}
    if entry.get("type") != target.get("type") or entry.get("name") != target.get("name"):
        return "different", {"reason": "resource type/name mismatch", "actual": actual}
    if target.get("type") == "string":
        # _parse_simple knows this is a string and preserves exact text.
        pass
    elif target.get("type") == "id" and not entry.get("raw", "").strip():
        actual = {"kind": "boolean", "value": False}
    equal, unresolved = _values_equal(actual, target_value)
    if equal:
        return "equal", {"expected": target_value, "actual": actual}
    return ("unresolved" if unresolved else "different"), {"expected": target_value, "actual": actual,
                                                               "reason": "unresolved value" if unresolved else "typed value mismatch"}


def _compare_bag(entry: dict, target: dict, ids_by_id: dict[str, dict], framework_by_id: dict[str, tuple[str, str] | None],
                 verifier: Any, ids_by_symbol: dict[tuple[str, str], str], framework_by_symbol: dict[tuple[str, str], str]) -> tuple[str, dict]:
    if entry.get("identity_issue"):
        return "unresolved", {"reason": entry["identity_issue"]}

    unresolved = False
    known_mismatch: str | None = None
    expected_parent = _rid(target.get("parent_id")) or "0x00000000"
    actual_parent = entry.get("parent_id")
    if not entry.get("parent_resolved", actual_parent is not None) or actual_parent is None:
        unresolved = True
    if entry.get("parent_type_mismatch"):
        known_mismatch = "bag parent has non-style resource type"
    expected_parent_identity = (_resource_identity(expected_parent, ids_by_id, framework_by_id)
                                if expected_parent != "0x00000000" else None)
    actual_parent_identity = (_resource_identity(actual_parent, ids_by_id, framework_by_id)
                              if actual_parent not in (None, "0x00000000") else None)
    if expected_parent != "0x00000000":
        if expected_parent_identity is None:
            unresolved = True
        elif expected_parent_identity["type"] != "style":
            known_mismatch = known_mismatch or "table bag parent has non-style resource type"
    if actual_parent not in (None, "0x00000000"):
        if actual_parent_identity is None:
            unresolved = True
        elif actual_parent_identity["type"] != "style":
            known_mismatch = known_mismatch or "XML bag parent has non-style resource type"
    parents_known = ((expected_parent == "0x00000000" or
                      (expected_parent_identity is not None and expected_parent_identity["type"] == "style")) and
                     (actual_parent == "0x00000000" or
                      (actual_parent_identity is not None and actual_parent_identity["type"] == "style")))
    if actual_parent is not None and parents_known and actual_parent != expected_parent:
        known_mismatch = known_mismatch or "bag parent mismatch"

    expected_maps = target.get("maps", [])
    actual_maps = entry.get("maps", [])
    if len(actual_maps) != len(expected_maps):
        return "different", {"reason": "bag map count mismatch", "expected_count": len(expected_maps),
                              "actual_count": len(actual_maps)}
    details = []
    bag_type = entry.get("type", target.get("type"))
    for index, (actual, expected) in enumerate(zip(actual_maps, expected_maps)):
        actual_name, expected_name = actual.get("name_id"), _rid(expected.get("name_id"))
        name_unresolved = actual_name is None or expected_name is None
        if name_unresolved:
            unresolved = True
        elif actual_name != expected_name:
            known_mismatch = known_mismatch or "bag map order/name mismatch"

        # ATTR_TYPE is the one intentional non-resource map-name value. All
        # other keys must resolve to the right resource type before equality.
        allowed_metadata = bag_type == "attr" and expected_name == "0x01000000"
        expected_name_identity = (_resource_identity(expected_name, ids_by_id, framework_by_id)
                                  if expected_name and not allowed_metadata else None)
        actual_name_identity = (_resource_identity(actual_name, ids_by_id, framework_by_id)
                                if actual_name and not (bag_type == "attr" and actual_name == "0x01000000") else None)
        if not allowed_metadata and expected_name is not None:
            if expected_name_identity is None:
                unresolved = True
            elif bag_type == "style" and expected_name_identity["type"] != "attr":
                known_mismatch = known_mismatch or "table style map name is not an attr"
            elif bag_type == "attr" and expected_name_identity["type"] != "id":
                known_mismatch = known_mismatch or "table attr map name is not an id"
        if actual_name is not None and not (bag_type == "attr" and actual_name == "0x01000000"):
            if actual_name_identity is None:
                unresolved = True
            elif bag_type == "style" and actual_name_identity["type"] != "attr":
                known_mismatch = known_mismatch or "XML style map name is not an attr"
            elif bag_type == "attr" and actual_name_identity["type"] != "id":
                known_mismatch = known_mismatch or "XML attr map name is not an id"

        actual_value = actual.get("value", {"kind": "unresolved"})
        expected_value = _target_value(expected.get("value", {}), ids_by_id, framework_by_id)
        if actual_value.get("kind") == "raw_text":
            actual_value = _parse_scalar(actual_value.get("text", ""), expected_value.get("kind"), verifier,
                                         ids_by_id, ids_by_symbol, framework_by_id, framework_by_symbol,
                                         string_outer_quotes=(expected_value.get("kind") == "string"))
            if expected_value.get("kind") in ("integer", "float") and actual_value.get("kind") == "string":
                actual_value = {"kind": "unresolved", "text": actual_value.get("value"),
                                "reason": "unsupported attr enum/flag or numeric literal"}
        equal, row_unresolved = _values_equal(actual_value, expected_value)
        details.append({"index": index, "name_id": expected_name, "expected": expected_value, "actual": actual_value,
                        "equal": equal, "name_unresolved": name_unresolved})
        unresolved = unresolved or row_unresolved
        if not equal and not row_unresolved:
            known_mismatch = known_mismatch or "bag map value mismatch"

    if known_mismatch:
        return "different", {"reason": known_mismatch, "maps": details,
                              "expected_parent": expected_parent, "actual_parent": actual_parent}
    return ("unresolved" if unresolved else "equal"), {"maps": details,
                                                       "expected_parent": expected_parent,
                                                       "actual_parent": actual_parent}


def _is_file_value(target: dict) -> bool:
    if target.get("kind") != "simple" or target.get("type") not in FILE_RESOURCE_TYPES:
        return False
    value = target.get("value")
    if not isinstance(value, dict):
        return False
    if value.get("type") != 3:
        return False
    path = value.get("value", value.get("text"))
    return isinstance(path, str) and path.startswith("res/")


def compare_values(table: dict, files: dict[str, bytes], verifier: Any, framework_symbols: dict | None = None) -> dict:
    """Compare decoded values XML against parsed resource-table variants.

    ``files`` is an in-memory mapping of POSIX paths to bytes.  Every table
    variant is represented in ``variant_checks``. File variants require a
    matching table file record and typed path; they are explicitly excluded for
    separate member checks. Unknown non-file constructs cannot pass.
    """
    report: dict = {
        "status": "incomplete",
        "summary": {},
        "variant_checks": [],
        "source_files": {},
        "issues": [],
    }
    if not isinstance(table, dict) or not isinstance(files, dict):
        report["issues"].append({"reason": "invalid_input", "sample": "table and files must be mappings"})
        report["summary"] = {"unresolved": 1, "checked": 0}
        return report
    try:
        ids_by_id, ids_by_symbol, identity_issues = _identities(table)
        report["issues"].extend(identity_issues)
    except Exception as exc:
        report["issues"].append({"reason": "invalid_table", "sample": str(exc)[:240]})
        report["summary"] = {"unresolved": 1, "checked": 0}
        return report
    framework_by_id, framework_by_symbol = _framework_symbols(verifier, framework_symbols)
    values_by_profile: dict[tuple, list[dict]] = defaultdict(list)
    profile_files: dict[tuple, list[str]] = defaultdict(list)
    profile_issues: dict[tuple, list[dict]] = defaultdict(list)
    source_unresolved = 0
    if any(identity is None for identity in framework_by_id.values()):
        report["issues"].append({"reason": "ambiguous_framework_symbols"})
        source_unresolved += 1
    pool = table.get("global_string_pool", {})
    if pool.get("style_count", 0) and not pool.get("style_spans_decoded", False):
        report["issues"].append({"reason": "styled_string_spans_not_decoded"})
        source_unresolved += 1
    # Parse only values XML; source hashes cover every supplied member so the
    # caller can pair them with an APK/decode before/after hash externally.
    for raw_path, raw_data in sorted(files.items(), key=lambda item: str(item[0])):
        path = str(raw_path)
        if not isinstance(raw_data, (bytes, bytearray, memoryview)):
            report["source_files"][path] = {"sha256": None, "bytes": None, "status": "unresolved"}
            report["issues"].append({"file": path, "reason": "file_bytes_not_binary"})
            source_unresolved += 1
            continue
        data = bytes(raw_data)
        source = {"sha256": _safe_hash(verifier, data), "bytes": len(data), "status": "skipped"}
        report["source_files"][path] = source
        if not (path.startswith("res/") and "/" in path and path.split("/")[1].startswith("values")):
            source["status"] = "ignored_non_values"
            continue
        try:
            profile = _parse_profile(path, verifier)
            key = _profile_key(profile)
            profile_files[key].append(path)
            entries, issues = _parse_xml_file(data, path, verifier, ids_by_id, ids_by_symbol, framework_by_id, framework_by_symbol)
            values_by_profile[key].extend(entries)
            profile_issues[key].extend(issues)
            source["status"] = ("public_skipped" if not entries and not issues and path.rsplit("/", 1)[-1] == "public.xml"
                                else "parsed" if not issues else "parsed_with_issues")
            if issues:
                report["issues"].extend(issues)
                source_unresolved += len(issues)
        except _Unsupported as exc:
            source["status"] = "unresolved"
            report["issues"].append({"file": path, "reason": "unsupported_values_profile", "sample": str(exc)[:240]})
            source_unresolved += 1
    # Merge all XML declarations in one profile, detecting duplicates without
    # throwing away either occurrence.
    entry_by_key: dict[tuple, list[dict]] = defaultdict(list)
    for profile_key, entries in values_by_profile.items():
        for entry in entries:
            entry_by_key[(profile_key, entry.get("id"), entry.get("type"), entry.get("name"))].append(entry)
    table_rows = table.get("resource_values")
    if not isinstance(table_rows, list):
        table_rows = []
        report["issues"].append({"reason": "invalid_table_resource_values"})
        source_unresolved += 1
    file_records: dict[tuple, list[dict]] = defaultdict(list)
    for row in table.get("file_records", []):
        if isinstance(row, dict):
            rid = _rid(row.get("id"))
            if rid and isinstance(row.get("config_hex"), str):
                file_records[(rid, row["config_hex"])].append(row)
    seen_variants: set[tuple] = set()
    counts = Counter()
    expected_keys: set[tuple] = set()
    unresolved_identities: set[tuple[str, str, str]] = set()
    for target in table_rows:
        if not isinstance(target, dict):
            check = {"status": "unresolved", "reason": "invalid_table_variant", "sample": repr(target)[:240]}
            report["variant_checks"].append(check)
            counts["unresolved"] += 1
            continue
        rid = _rid(target.get("id"))
        config_hex = target.get("config_hex")
        variant_key_raw = (rid, config_hex)
        duplicate = variant_key_raw in seen_variants
        seen_variants.add(variant_key_raw)
        if rid is None or not isinstance(config_hex, str):
            check = {"id": rid, "type": target.get("type"), "name": target.get("name"), "config_hex": config_hex,
                     "status": "unresolved", "reason": "invalid_table_variant_identity/config"}
            report["variant_checks"].append(check)
            counts["unresolved"] += 1
            continue
        if duplicate:
            report["variant_checks"].append({"id": rid, "type": target.get("type"), "name": target.get("name"),
                "config_hex": config_hex, "status": "unresolved", "reason": "duplicate_table_variant"})
            counts["unresolved"] += 1
            continue
        records = file_records.get((rid, config_hex), [])
        path = target.get("value", {}).get("value", target.get("value", {}).get("text"))
        matches_file = (_is_file_value(target) and len(records) == 1
                        and records[0].get("apk_member") == path
                        and records[0].get("type") == target.get("type")
                        and records[0].get("name") == target.get("name"))
        if matches_file:
            report["variant_checks"].append({"id": rid, "type": target.get("type"), "name": target.get("name"),
                "config_hex": config_hex, "status": "excluded_file", "apk_member": path,
                "reason": "covered_by_file_resource_checks"})
            counts["excluded_file"] += 1
            continue
        if records or _is_file_value(target):
            unresolved_identities.add((rid, target.get("type"), target.get("name")))
            report["variant_checks"].append({"id": rid, "type": target.get("type"), "name": target.get("name"),
                "config_hex": config_hex, "status": "unresolved", "reason": "file_record_and_typed_path_not_consistent"})
            counts["unresolved"] += 1
            continue
        try:
            profile_key, profile = _variant_profile(config_hex, verifier)
        except _Unsupported as exc:
            unresolved_identities.add((rid, target.get("type"), target.get("name")))
            check = {"id": rid, "type": target.get("type"), "name": target.get("name"), "config_hex": config_hex,
                     "status": "unresolved", "reason": str(exc)}
            report["variant_checks"].append(check)
            counts["unresolved"] += 1
            continue
        expected_key = (profile_key, rid, target.get("type"), target.get("name"))
        expected_keys.add(expected_key)
        base = {"id": rid, "type": target.get("type"), "name": target.get("name"), "config_hex": config_hex,
                "profile": profile, "files": sorted(profile_files.get(profile_key, []))}
        if profile_key not in profile_files:
            status = "unresolved" if source_unresolved else "different"
            check = {**base, "status": status, "reason": "missing_values_declaration"}
            report["variant_checks"].append(check)
            counts[status] += 1
            continue
        matches = entry_by_key.get((profile_key, rid, target.get("type"), target.get("name")), [])
        if len(matches) > 1:
            check = {**base, "status": "unresolved", "reason": "duplicate_values_declaration",
                     "samples": [{"file": row.get("file"), "raw": row.get("raw")} for row in matches]}
            report["variant_checks"].append(check)
            counts["unresolved"] += 1
            continue
        if not matches:
            # A malformed identity or unsupported construct in this profile may
            # hide the declaration; do not turn that lack of evidence into a
            # known mismatch.
            malformed = [row for row in values_by_profile.get(profile_key, [])
                         if row.get("name") == target.get("name") and row.get("type") == target.get("type")]
            profile_incomplete = bool(profile_issues.get(profile_key))
            unresolved_missing = bool(malformed or profile_incomplete)
            reason = ("unresolved_values_identity" if malformed else
                      "values_profile_has_unsupported_construct" if profile_incomplete else
                      "missing_values_declaration")
            check = {**base, "status": "unresolved" if unresolved_missing else "different", "reason": reason}
            report["variant_checks"].append(check)
            counts[check["status"]] += 1
            continue
        entry = matches[0]
        if entry.get("kind") == "simple":
            status, detail = _compare_simple(entry, target, base, ids_by_id, framework_by_id, verifier,
                                             ids_by_symbol, framework_by_symbol)
        else:
            status, detail = _compare_bag(entry, target, ids_by_id, framework_by_id, verifier,
                                          ids_by_symbol, framework_by_symbol)
        check = {**base, **detail, "status": status, "source_file": entry.get("file")}
        report["variant_checks"].append(check)
        counts[status] += 1
    # Every identity-bearing XML declaration must correspond to exactly one
    # table id/type/name/config variant.  Unknown declarations remain
    # unresolved and are not silently treated as a different resource.
    for profile_key, entries in values_by_profile.items():
        for entry in entries:
            key = (profile_key, entry.get("id"), entry.get("type"), entry.get("name"))
            identity_key = (entry.get("id"), entry.get("type"), entry.get("name"))
            if key in expected_keys or identity_key in unresolved_identities:
                continue
            if entry.get("id") is None or entry.get("identity_issue"):
                status, reason = "unresolved", entry.get("identity_issue") or "unknown resource identity"
            else:
                status, reason = "different", "extra_values_declaration"
            report["variant_checks"].append({"id": entry.get("id"), "type": entry.get("type"),
                                              "name": entry.get("name"), "profile": profile_key,
                                              "file": entry.get("file"), "status": status, "reason": reason})
            counts[status] += 1
    counts["checked"] = counts["equal"] + counts["different"] + counts["unresolved"]
    for status_name in ("equal", "different", "unresolved", "excluded_file"):
        counts.setdefault(status_name, 0)
    counts["table_variants"] = len(table_rows)
    counts["non_file_variants"] = max(0, counts["table_variants"] - counts["excluded_file"])
    counts["file_variants_excluded"] = counts["excluded_file"]
    counts["simple_variants"] = sum(isinstance(row, dict) and row.get("kind") == "simple" for row in table_rows)
    counts["bag_variants"] = sum(isinstance(row, dict) and row.get("kind") == "complex" for row in table_rows)
    counts["decoded_entries"] = sum(len(rows) for rows in values_by_profile.values())
    counts["source_issues"] = source_unresolved
    report["summary"] = dict(counts)
    if counts["different"]:
        report["status"] = "failed"
    elif counts["unresolved"] or source_unresolved or identity_issues:
        report["status"] = "incomplete"
    elif counts["non_file_variants"] and counts["equal"] == counts["non_file_variants"]:
        report["status"] = "passed"
    else:
        report["status"] = "incomplete"
    return report


__all__ = ["compare_values"]
