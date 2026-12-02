#!/usr/bin/env python3
"""Read-only ELF metadata analyzer for native libraries inside an APK.

This module only parses archive/ELF bytes using the Python standard library; it
never extracts files to disk or loads/executes native code.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import struct
import sys
import zipfile
from pathlib import Path
from typing import Any, BinaryIO

EXPECTED_FOCUS_LIBRARIES = (
    "libmajsoulai.so",
    "libmajsoulmodder.so",
    "libmajsoulprobe.so",
    "libmajsoulai_jni.so",
)
DEFAULT_OUTPUT = "build/native-report.json"

ELFMAG = b"\x7fELF"
ELFCLASS32 = 1
ELFCLASS64 = 2
ELFDATA2LSB = 1
ELFDATA2MSB = 2
ET_NAMES = {0: "NONE", 1: "REL", 2: "EXEC", 3: "DYN", 4: "CORE"}
MACHINE_NAMES = {
    3: "Intel 80386",
    8: "MIPS",
    20: "PowerPC",
    21: "PowerPC64",
    40: "ARM",
    62: "x86-64",
    183: "AArch64",
    243: "RISC-V",
}
SHT_NAMES = {
    0: "NULL",
    1: "PROGBITS",
    2: "SYMTAB",
    3: "STRTAB",
    4: "RELA",
    5: "HASH",
    6: "DYNAMIC",
    7: "NOTE",
    8: "NOBITS",
    9: "REL",
    11: "DYNSYM",
    14: "INIT_ARRAY",
    15: "FINI_ARRAY",
    16: "PREINIT_ARRAY",
    17: "GROUP",
    18: "SYMTAB_SHNDX",
    0x6FFFFFF6: "GNU_HASH",
    0x6FFFFFFD: "GNU_VERDEF",
    0x6FFFFFFE: "GNU_VERNEED",
    0x6FFFFFFF: "GNU_VERSYM",
}
SHT_NULL = 0
SHT_STRTAB = 3
SHT_DYNAMIC = 6
SHT_NOTE = 7
SHT_NOBITS = 8
SHT_DYNSYM = 11
SHN_UNDEF = 0
SHN_XINDEX = 0xFFFF
PN_XNUM = 0xFFFF
DT_NULL = 0
DT_NEEDED = 1
NT_GNU_BUILD_ID = 3

# Exact DWARF section names only: a name merely containing ".debug" is not
# evidence. .eh_frame is intentionally excluded (runtime unwind data, not by
# itself proof of retained DWARF compilation units).
DWARF_SECTION_NAMES = frozenset(
    {
        ".debug_abbrev",
        ".debug_addr",
        ".debug_aranges",
        ".debug_cu_index",
        ".debug_frame",
        ".debug_info",
        ".debug_info.dwo",
        ".debug_line",
        ".debug_line.dwo",
        ".debug_line_str",
        ".debug_loc",
        ".debug_loclists",
        ".debug_macro",
        ".debug_macinfo",
        ".debug_names",
        ".debug_pubnames",
        ".debug_pubtypes",
        ".debug_ranges",
        ".debug_rnglists",
        ".debug_str",
        ".debug_str_offsets",
        ".debug_tu_index",
        ".debug_types",
        ".debug_types.dwo",
        ".zdebug_abbrev",
        ".zdebug_aranges",
        ".zdebug_frame",
        ".zdebug_info",
        ".zdebug_line",
        ".zdebug_loc",
        ".zdebug_ranges",
        ".zdebug_str",
        ".zdebug_types",
    }
)
DWARF_INFO_NAMES = frozenset(
    {".debug_info", ".debug_info.dwo", ".zdebug_info", ".debug_types", ".debug_types.dwo", ".zdebug_types"}
)


class ELFError(ValueError):
    """A malformed or unsupported ELF record with an explicit boundary error."""


def _checked_range(data: bytes, offset: int, size: int, what: str) -> bytes:
    if offset < 0 or size < 0 or offset > len(data) or size > len(data) - offset:
        raise ELFError(f"{what} is outside the ELF file bounds")
    return data[offset : offset + size]


def _unpack(fmt: str, data: bytes, offset: int, what: str) -> tuple[Any, ...]:
    size = struct.calcsize(fmt)
    if offset < 0 or offset > len(data) or size > len(data) - offset:
        raise ELFError(f"truncated {what}")
    return struct.unpack_from(fmt, data, offset)


def _cstring(table: bytes, offset: int, what: str) -> str:
    if offset < 0 or offset >= len(table):
        raise ELFError(f"{what} string offset is outside its table")
    end = table.find(b"\0", offset)
    if end < 0:
        raise ELFError(f"{what} string is not NUL-terminated")
    return table[offset:end].decode("utf-8", errors="replace")


def _align4(value: int) -> int:
    return (value + 3) & ~3


def _binding_name(value: int) -> str:
    return {0: "LOCAL", 1: "GLOBAL", 2: "WEAK", 10: "GNU_UNIQUE"}.get(value, f"BIND_{value}")


def _symbol_type_name(value: int) -> str:
    return {
        0: "NOTYPE",
        1: "OBJECT",
        2: "FUNC",
        3: "SECTION",
        4: "FILE",
        5: "COMMON",
        6: "TLS",
        10: "IFUNC",
    }.get(value, f"TYPE_{value}")


def _visibility_name(value: int) -> str:
    return {0: "DEFAULT", 1: "INTERNAL", 2: "HIDDEN", 3: "PROTECTED"}.get(value, f"VIS_{value}")


def _is_jni_export(name: str) -> bool:
    return name.startswith("Java_") or name in {"JNI_OnLoad", "JNI_OnUnload"}


def _abi_hint(name: str) -> str:
    if _is_jni_export(name):
        return "JNI/C-ABI name"
    if name.startswith(("_Z", "_R", "?")):
        return "mangled/other (not classified as a C ABI name)"
    return "unmangled C-ABI-name candidate (name alone is not proof)"


def _section_data(data: bytes, section: dict[str, Any]) -> bytes:
    if section["type"] == SHT_NOBITS:
        return b""
    return _checked_range(data, section["offset"], section["size"], f"section {section['index']}")


def _parse_note_build_ids(data: bytes, sections: list[dict[str, Any]], endian: str) -> list[str]:
    build_ids: list[str] = []
    for sec in sections:
        if sec["type"] != SHT_NOTE:
            continue
        note_bytes = _section_data(data, sec)
        cursor = 0
        while cursor < len(note_bytes):
            remaining = len(note_bytes) - cursor
            if remaining < 12:
                if any(note_bytes[cursor:]):
                    raise ELFError(f"truncated note header in section {sec['index']}")
                break
            namesz, descsz, note_type = _unpack(endian + "III", note_bytes, cursor, "ELF note header")
            name_start = cursor + 12
            name_end = name_start + namesz
            desc_start = _align4(name_end)
            desc_end = desc_start + descsz
            next_note = _align4(desc_end)
            if name_end > len(note_bytes) or desc_end > len(note_bytes) or next_note > len(note_bytes):
                raise ELFError(f"note payload is outside section {sec['index']} bounds")
            note_name = note_bytes[name_start:name_end].rstrip(b"\0")
            note_desc = note_bytes[desc_start:desc_end]
            if note_name == b"GNU" and note_type == NT_GNU_BUILD_ID:
                build_ids.append(note_desc.hex())
            cursor = next_note
    return build_ids


def analyze_elf(data: bytes, package_path: str) -> dict[str, Any]:
    """Analyze one ELF byte sequence without executing or extracting it."""
    if len(data) < 16 or data[:4] != ELFMAG:
        raise ELFError("not an ELF file")
    ident = data[:16]
    elf_class = ident[4]
    elf_data = ident[5]
    if elf_class not in (ELFCLASS32, ELFCLASS64):
        raise ELFError(f"unsupported ELF class {elf_class}")
    if elf_data not in (ELFDATA2LSB, ELFDATA2MSB):
        raise ELFError(f"unsupported ELF byte order {elf_data}")
    if ident[6] != 1:
        raise ELFError(f"unsupported ELF identification version {ident[6]}")
    endian = "<" if elf_data == ELFDATA2LSB else ">"
    is_64 = elf_class == ELFCLASS64
    ehdr_fmt = endian + ("HHIQQQIHHHHHH" if is_64 else "HHIIIIIHHHHHH")
    ehdr_size = 16 + struct.calcsize(ehdr_fmt)
    if len(data) < ehdr_size:
        raise ELFError("truncated ELF header")
    (
        e_type,
        e_machine,
        e_version,
        _entry,
        _phoff,
        shoff,
        _flags,
        ehsize,
        phentsize,
        phnum,
        shentsize,
        shnum_field,
        shstrndx_field,
    ) = _unpack(ehdr_fmt, data, 16, "ELF header")
    if e_version != 1:
        raise ELFError(f"unsupported ELF version {e_version}")
    if ehsize < ehdr_size or ehsize > len(data):
        raise ELFError("ELF header size is outside valid file bounds")
    sh_fmt = endian + ("IIQQQQIIQQ" if is_64 else "IIIIIIIIII")
    sh_min_size = struct.calcsize(sh_fmt)
    sections: list[dict[str, Any]] = []
    shnum = shnum_field
    shstrndx = shstrndx_field
    section_zero: tuple[Any, ...] | None = None
    if shoff == 0:
        if shnum_field != 0 or shstrndx_field not in (0,):
            raise ELFError("section table is missing but ELF header references sections")
        if shentsize not in (0, sh_min_size):
            raise ELFError("unexpected section-entry size without a section table")
    else:
        if shentsize < sh_min_size:
            raise ELFError("section-entry size is smaller than the ELF section header")
        section_zero = _unpack(sh_fmt, data, shoff, "section header 0")
        if shnum_field == 0:
            shnum = int(section_zero[5])
        if shstrndx_field == SHN_XINDEX:
            shstrndx = int(section_zero[6])
        if shnum <= 0:
            raise ELFError("section table has no valid section count")
        table_size = shnum * shentsize
        _checked_range(data, shoff, table_size, "section-header table")
        for index in range(shnum):
            values = _unpack(sh_fmt, data, shoff + index * shentsize, f"section header {index}")
            name_off, sec_type, flags, addr, offset, size, link, info, align, entsize = values
            sec = {
                "index": index,
                "name_offset": int(name_off),
                "name": "",
                "type": int(sec_type),
                "type_name": SHT_NAMES.get(int(sec_type), f"TYPE_{int(sec_type):#x}"),
                "flags": int(flags),
                "address": int(addr),
                "offset": int(offset),
                "size": int(size),
                "link": int(link),
                "info": int(info),
                "alignment": int(align),
                "entry_size": int(entsize),
            }
            if sec_type not in (SHT_NULL, SHT_NOBITS):
                _checked_range(data, int(offset), int(size), f"section {index}")
            sections.append(sec)
        if shstrndx != 0:
            if shstrndx >= len(sections):
                raise ELFError("section-name string-table index is out of range")
            strtab_section = sections[shstrndx]
            if strtab_section["type"] != SHT_STRTAB:
                raise ELFError("section-name table is not a string table")
            strtab = _section_data(data, strtab_section)
            for sec in sections:
                sec["name"] = _cstring(strtab, sec["name_offset"], f"section {sec['index']} name")

    # Program-header metadata is not needed for this report, but reject clearly
    # impossible advertised table extents instead of silently trusting them.
    if phnum not in (0, PN_XNUM):
        ph_min_size = 56 if is_64 else 32
        if phentsize < ph_min_size:
            raise ELFError("program-entry size is smaller than the ELF program header")
        _checked_range(data, _phoff, phnum * phentsize, "program-header table")

    dynsym_fmt = endian + ("IBBHQQ" if is_64 else "IIIBBH")
    dynsym_min_size = struct.calcsize(dynsym_fmt)
    exported: list[dict[str, Any]] = []
    needed_libraries: list[str] = []
    for sec in sections:
        if sec["type"] == SHT_DYNSYM:
            if sec["link"] >= len(sections):
                raise ELFError(f"dynamic symbol string-table link is out of range in section {sec['index']}")
            string_section = sections[sec["link"]]
            if string_section["type"] != SHT_STRTAB:
                raise ELFError(f"dynamic symbol section {sec['index']} does not link to a string table")
            strings = _section_data(data, string_section)
            entsize = sec["entry_size"] or dynsym_min_size
            if entsize < dynsym_min_size or sec["size"] % entsize:
                raise ELFError(f"invalid dynamic symbol entry size in section {sec['index']}")
            symbols = _section_data(data, sec)
            for sym_index in range(sec["size"] // entsize):
                values = _unpack(dynsym_fmt, symbols, sym_index * entsize, "dynamic symbol")
                if is_64:
                    name_offset, st_info, st_other, shndx, value, size = values
                else:
                    name_offset, value, size, st_info, st_other, shndx = values
                name = _cstring(strings, int(name_offset), "dynamic symbol")
                binding = int(st_info) >> 4
                symbol_type = int(st_info) & 0xF
                visibility = int(st_other) & 0x3
                if (
                    name
                    and binding in (1, 2, 10)
                    and int(shndx) != SHN_UNDEF
                    and visibility not in (1, 2)
                ):
                    exported.append(
                        {
                            "symbol_index": sym_index,
                            "name": name,
                            "binding": _binding_name(binding),
                            "type": _symbol_type_name(symbol_type),
                            "visibility": _visibility_name(visibility),
                            "value": int(value),
                            "size": int(size),
                            "abi_hint": _abi_hint(name),
                        }
                    )
        elif sec["type"] == SHT_DYNAMIC:
            if sec["link"] >= len(sections):
                raise ELFError(f"dynamic string-table link is out of range in section {sec['index']}")
            string_section = sections[sec["link"]]
            if string_section["type"] != SHT_STRTAB:
                raise ELFError(f"dynamic section {sec['index']} does not link to a string table")
            strings = _section_data(data, string_section)
            dyn_fmt = endian + ("qQ" if is_64 else "iI")
            dyn_min_size = struct.calcsize(dyn_fmt)
            entsize = sec["entry_size"] or dyn_min_size
            if entsize < dyn_min_size or sec["size"] % entsize:
                raise ELFError(f"invalid dynamic entry size in section {sec['index']}")
            dynamic_data = _section_data(data, sec)
            for entry_index in range(sec["size"] // entsize):
                tag, val = _unpack(dyn_fmt, dynamic_data, entry_index * entsize, "dynamic table entry")
                if tag == DT_NULL:
                    break
                if tag == DT_NEEDED:
                    needed_libraries.append(_cstring(strings, int(val), "DT_NEEDED"))

    dwarf_sections = [sec["name"] for sec in sections if sec["size"] > 0 and sec["name"] in DWARF_SECTION_NAMES]
    dwarf_info_sections = [name for name in dwarf_sections if name in DWARF_INFO_NAMES]
    build_ids = _parse_note_build_ids(data, sections, endian)
    arch = MACHINE_NAMES.get(int(e_machine), f"Unknown machine ({int(e_machine)})")
    jni_exports = [sym["name"] for sym in exported if _is_jni_export(sym["name"])]
    c_abi_candidates = [
        sym["name"]
        for sym in exported
        if sym["abi_hint"] == "unmangled C-ABI-name candidate (name alone is not proof)"
    ]

    return {
        "path": package_path,
        "status": "analyzed",
        "elf_class": "ELF64" if is_64 else "ELF32",
        "architecture": arch,
        "machine_id": int(e_machine),
        "endianness": "little" if elf_data == ELFDATA2LSB else "big",
        "file_type": ET_NAMES.get(int(e_type), f"TYPE_{int(e_type)}"),
        "elf_type_id": int(e_type),
        "file_size": len(data),
        "section_count": len(sections),
        "sections": [
            {
                "index": sec["index"],
                "name": sec["name"],
                "type": sec["type_name"],
                "type_id": sec["type"],
                "flags": f"0x{sec['flags']:x}",
                "address": sec["address"],
                "offset": sec["offset"],
                "size": sec["size"],
                "link": sec["link"],
                "alignment": sec["alignment"],
                "entry_size": sec["entry_size"],
            }
            for sec in sections
        ],
        "exported_dynamic_symbols": exported,
        "exported_dynamic_symbol_count": len(exported),
        "abi_exports": {
            "jni_exports": jni_exports,
            "unmangled_c_abi_name_candidates": c_abi_candidates,
            "classification_note": "Symbol spelling is a heuristic; exported status comes from defined global/weak/GNU-unique .dynsym entries with externally visible visibility.",
        },
        "needed_libraries": needed_libraries,
        "debug_info": {
            "dwarf_sections_present": bool(dwarf_sections),
            "dwarf_sections": dwarf_sections,
            "debug_info_or_types_present": bool(dwarf_info_sections),
            "debug_info_or_types_sections": dwarf_info_sections,
            "detection_note": "Only non-empty exact, recognized DWARF section names count; names merely containing '.debug' do not count.",
        },
        "build_ids": build_ids,
        "build_id": build_ids[0] if build_ids else None,
    }


def _sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def _safe_parse_elf(data: bytes, package_path: str) -> dict[str, Any]:
    try:
        return analyze_elf(data, package_path)
    except ELFError as exc:
        ident_class = data[4] if len(data) > 4 and data[:4] == ELFMAG else None
        return {
            "path": package_path,
            "status": "parse_error",
            "elf_class": {ELFCLASS32: "ELF32", ELFCLASS64: "ELF64"}.get(ident_class, None),
            "architecture": None,
            "file_size": len(data),
            "error": str(exc),
        }


def analyze_apk(apk_path: str | os.PathLike[str], expected_sha256: str | None = None) -> dict[str, Any]:
    """Analyze ELF files under lib/ in an APK; archive members are never extracted."""
    path = Path(apk_path)
    actual_sha256 = _sha256(path)
    expected = expected_sha256.lower() if expected_sha256 else None
    if expected is not None and not re.fullmatch(r"[0-9a-f]{64}", expected):
        raise ValueError("expected SHA-256 must be exactly 64 hexadecimal characters")
    libraries: list[dict[str, Any]] = []
    native_file_count = 0
    non_elf_lib_count = 0
    with zipfile.ZipFile(path, "r") as archive:
        for info in archive.infolist():
            if info.is_dir() or not info.filename.startswith("lib/"):
                continue
            with archive.open(info, "r") as member:
                prefix = member.read(4)
                if prefix != ELFMAG:
                    non_elf_lib_count += 1
                    continue
                native_file_count += 1
                data = prefix + member.read()
            libraries.append(_safe_parse_elf(data, info.filename))

    focused = [
        lib
        for lib in libraries
        if Path(lib["path"]).name.lower() in EXPECTED_FOCUS_LIBRARIES
    ]
    third_party = [lib for lib in libraries if lib not in focused]
    third_party_summary = [
        {
            "path": lib["path"],
            "status": lib["status"],
            "elf_class": lib.get("elf_class"),
            "architecture": lib.get("architecture"),
            "section_count": lib.get("section_count"),
            "exported_dynamic_symbol_count": lib.get("exported_dynamic_symbol_count"),
            "needed_libraries": lib.get("needed_libraries", []),
            "debug_info_or_types_present": lib.get("debug_info", {}).get("debug_info_or_types_present"),
            "build_id": lib.get("build_id"),
        }
        for lib in third_party
    ]
    return {
        "schema_version": 1,
        "input": {
            "apk_name": path.name,
            "sha256": actual_sha256,
            "expected_sha256": expected,
            "sha256_matches_expected": actual_sha256 == expected if expected else None,
            "reporting_path_policy": "APK filename and package-internal paths only; no host absolute paths are stored.",
        },
        "analysis_policy": {
            "method": "Python standard-library ZIP/ELF parsing",
            "native_code_extracted": False,
            "native_code_loaded_or_executed": False,
            "scope": "all ELF32/ELF64 members below lib/",
            "focus_libraries": list(EXPECTED_FOCUS_LIBRARIES),
        },
        "summary": {
            "elf_files_seen": native_file_count,
            "elf_files_analyzed": sum(lib["status"] == "analyzed" for lib in libraries),
            "elf_parse_errors": sum(lib["status"] == "parse_error" for lib in libraries),
            "non_elf_files_below_lib": non_elf_lib_count,
            "focused_library_matches": len(focused),
            "third_party_elf_count": len(third_party),
        },
        "focused_libraries": focused,
        "third_party_summary": third_party_summary,
        "libraries": libraries,
    }


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("apk", help="APK path to inspect (read-only)")
    parser.add_argument("--expected-sha256", help="optional expected APK SHA-256")
    parser.add_argument("--output", default=DEFAULT_OUTPUT, help=f"JSON report path (default: {DEFAULT_OUTPUT})")
    args = parser.parse_args(argv)
    try:
        report = analyze_apk(args.apk, args.expected_sha256)
    except (OSError, zipfile.BadZipFile, ValueError) as exc:
        print(f"analysis failed: {exc}", file=sys.stderr)
        return 1
    output = Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    summary = report["summary"]
    print(
        json.dumps(
            {
                "report": output.as_posix(),
                "sha256": report["input"]["sha256"],
                "sha256_matches_expected": report["input"]["sha256_matches_expected"],
                **summary,
            },
            ensure_ascii=False,
        )
    )
    return 0 if report["input"]["sha256_matches_expected"] is not False else 2


if __name__ == "__main__":
    raise SystemExit(main())
