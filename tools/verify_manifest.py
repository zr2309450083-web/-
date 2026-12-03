"""Compare the original Manifest with decoded XML and observed apktool scalars.

No file, subprocess, APK extraction or framework-value lookup is performed here.
The caller supplies its verifier module to share the independently checked XML
attribute IDs and finite enum/flag tables without a circular module import.
SPDX-License-Identifier: GPL-3.0-only
"""
from __future__ import annotations

import hashlib
import re
import xml.etree.ElementTree as ET


ANDROID_NS = 'http://schemas.android.com/apk/res/android'
_METADATA_FIELDS = {
    'sdkInfo': {'minSdkVersion': 'integer', 'targetSdkVersion': 'integer'},
    'versionInfo': {'versionCode': 'integer', 'versionName': 'string'},
}
_PROFILE = 'apktool_observed_scalar_sdk_version_v1'


def _require(condition: bool, message: str) -> None:
    if not condition:
        raise ValueError(message)


def _sha256(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def _metadata_scalar(raw: str, kind: str, field: str) -> int | str:
    """Read one restricted scalar, not YAML expressions or escaped scalars."""
    _require(bool(raw), f'Missing scalar for apktool {field}')
    if raw.startswith("'"):
        _require(re.fullmatch(r"'[^'\\]*'", raw) is not None,
                 f'Unsupported quoted apktool scalar: {field}')
        value = raw[1:-1]
    elif raw.startswith('"'):
        _require(re.fullmatch(r'"[^"\\]*"', raw) is not None,
                 f'Unsupported quoted apktool scalar: {field}')
        value = raw[1:-1]
    else:
        _require(re.fullmatch(r'[\w.+-]+', raw) is not None,
                 f'Unsupported complex apktool scalar: {field}')
        _require(raw.lower() not in ('true', 'false', 'null', 'yes', 'no', 'on', 'off'),
                 f'Ambiguous YAML scalar is unsupported: {field}')
        value = raw
    _require(bool(value) and not any(ord(char) < 32 for char in value),
             f'Empty/control-character apktool scalar: {field}')
    if kind == 'integer':
        _require(re.fullmatch(r'[0-9]+', value) is not None,
                 f'Expected decimal integer apktool scalar: {field}')
        number = int(value, 10)
        _require(number <= 0x7fffffff, f'Apktool integer scalar exceeds int32: {field}')
        return number
    return value


def parse_apktool_manifest_metadata(metadata: bytes) -> dict:
    """Extract only the four observed sdkInfo/versionInfo scalar fields.

    Other top-level sections are opaque and cannot supply these fields. The
    selected sections require exactly two-space-indented scalar members; duplicate
    sections/keys, unknown selected members, aliases, tags, inline collections,
    nested values and escaped/multiline scalars are rejected. This is deliberately
    not a YAML parser. Each field includes its exact scalar text and source line.
    """
    text = metadata.decode('utf-8-sig')
    sections: dict[str, dict] = {}
    fields = []
    root_keys = set()
    section = None
    for line_number, line in enumerate(text.splitlines(), 1):
        if not line.strip() or line.lstrip().startswith('#'):
            continue
        _require('\t' not in line, 'Tabs are unsupported in apktool metadata')
        if line[0] != ' ':
            # Apktool emits doNotCompress as an unindented YAML sequence. It is
            # unrelated to the four selected fields and is deliberately opaque.
            if line.startswith('- ') and section not in _METADATA_FIELDS:
                _require(section is not None, 'Sequence without an apktool section')
                continue
            match = re.fullmatch(r'([A-Za-z][A-Za-z0-9_]*):(?: +(.*))? *', line)
            _require(match is not None, f'Unsupported apktool root syntax at line {line_number}')
            section, suffix = match.groups()
            _require(section not in root_keys, f'Duplicate apktool section: {section}')
            root_keys.add(section)
            if section in _METADATA_FIELDS:
                _require(not suffix, f'Complex apktool section is unsupported: {section}')
                sections[section] = {}
            continue
        if section not in _METADATA_FIELDS:
            continue
        match = re.fullmatch(r'  ([A-Za-z][A-Za-z0-9_]*): *(.*?) *', line)
        _require(match is not None, f'Complex/nested apktool field at line {line_number}')
        key, raw = match.groups()
        _require(key in _METADATA_FIELDS[section], f'Unsupported apktool field: {section}.{key}')
        _require(key not in sections[section], f'Duplicate apktool field: {section}.{key}')
        kind = _METADATA_FIELDS[section][key]
        value = _metadata_scalar(raw, kind, section + '.' + key)
        sections[section][key] = value
        fields.append({'section': section, 'key': key, 'line': line_number,
                       'raw_scalar': raw, 'kind': kind, 'value': value})
    for name, expected in _METADATA_FIELDS.items():
        _require(name in sections, f'Missing apktool section: {name}')
        missing = set(expected) - sections[name].keys()
        _require(not missing, f'Missing apktool fields: {name}: {sorted(missing)}')
    return {**sections, 'fields': fields, 'profile': _PROFILE}


def _attribute(node: dict | None, name: str) -> dict | None:
    if node is None:
        return None
    return next((value for namespace, local, value in node['attrs']
                 if namespace == ANDROID_NS and local == name), None)


def _literal_xml_string(value: str) -> str:
    """Use the verifier's apktool attribute escaping for an injected string."""
    result = value.replace('\\', '\\\\').replace('"', '\\"').replace("'", "\\'")
    stripped = result.lstrip()
    if stripped.startswith(('@', '?')):
        offset = len(result) - len(stripped)
        result = result[:offset] + '\\' + result[offset:]
    return result


def compare_manifest_xml(original: bytes, decoded: bytes, metadata: bytes,
                         resource_ids: dict, verifier) -> dict:
    """Strictly compare the original against decoded XML plus four sidecar scalars.

    Missing versions are restored as root attributes. A missing uses-sdk is
    inserted as the first child, the observed apktool profile; its location is
    never copied from the original to conceal an order difference. Existing XML
    fields remain untouched and must agree with the sidecar and original typed
    values. Malformed/ambiguous inputs raise ValueError; known differences and
    unresolved symbols use the shared comparator's different/unresolved statuses.
    """
    parsed = parse_apktool_manifest_metadata(metadata)
    binary = verifier.parse_binary_xml(original, resource_ids)
    _require(binary['root']['tag'] == (None, 'manifest'),
             'Original binary XML root must be manifest')
    element = ET.fromstring(decoded)
    _require(element.tag == 'manifest', 'Decoded XML root must be manifest')
    original_decoded_node_count = sum(1 for _ in element.iter())
    original_decoded_attribute_count = sum(len(node.attrib) for node in element.iter())
    sdk_nodes = [child for child in element if child.tag == 'uses-sdk']
    _require(len(sdk_nodes) <= 1, 'Duplicate decoded uses-sdk nodes')
    binary_sdk_nodes = [child for child in binary['root']['children']
                        if isinstance(child, dict) and child['tag'] == (None, 'uses-sdk')]
    _require(len(binary_sdk_nodes) <= 1, 'Duplicate original uses-sdk nodes')
    injected_sdk_node = not sdk_nodes
    if injected_sdk_node:
        sdk = ET.Element('uses-sdk')
        element.insert(0, sdk)
    else:
        sdk = sdk_nodes[0]
    binary_sdk = binary_sdk_nodes[0] if binary_sdk_nodes else None
    field_sources = []
    for source in parsed['fields']:
        key, kind, value = source['key'], source['kind'], source['value']
        is_version = source['section'] == 'versionInfo'
        target = element if is_version else sdk
        binary_target = binary['root'] if is_version else binary_sdk
        name = '{' + ANDROID_NS + '}' + key
        existing = target.attrib.get(name)
        canonical = {'kind': kind, 'value': value}
        existing_normalized = (verifier.text_xml_value(existing, resource_ids, key, ANDROID_NS,
                                                       'string' if kind == 'string' else None)
                               if existing is not None else None)
        existing_equal = (existing is None or verifier.xml_values_equal(existing_normalized, canonical))
        compiled = _attribute(binary_target, key)
        compiled_equal = compiled is not None and verifier.xml_values_equal(compiled, canonical)
        if existing is None:
            target.set(name, _literal_xml_string(value) if kind == 'string' else str(value))
        field_sources.append({
            **source, 'namespace': ANDROID_NS, 'name': key,
            'xml_location': ('manifest' if is_version else 'manifest/uses-sdk') + '/@android:' + key,
            'decoded_present': existing is not None, 'injected': existing is None,
            'source': 'decoded_xml_and_apktool_metadata' if existing is not None else 'apktool_metadata',
            'decoded_text': existing, 'decoded_normalized': existing_normalized,
            'metadata_normalized': canonical, 'original_normalized': compiled,
            'decoded_metadata_equal': existing_equal, 'original_metadata_equal': compiled_equal,
            'status': 'equal' if existing_equal and compiled_equal else 'different',
        })
    reconstructed = ET.tostring(element, encoding='utf-8', xml_declaration=True)
    comparison = verifier.compare_binary_xml(original, reconstructed, resource_ids, strict_resource_map=True)
    metadata_equal = all(row['status'] == 'equal' for row in field_sources)
    status = comparison['status'] if metadata_equal else 'different'
    return {
        **comparison, 'status': status,
        'semantic_equal': comparison['semantic_equal'] and metadata_equal,
        'metadata_consistent': metadata_equal,
        'comparison': ('Original binary Manifest versus decoded XML plus the observed four apktool '
                       'sdkInfo/versionInfo scalars; ordered tree, namespace URIs, typed values and '
                       'independently known compiled attribute IDs are checked strictly.'),
        'input': {'original_manifest_sha256': _sha256(original),
                  'decoded_manifest_sha256': _sha256(decoded),
                  'apktool_metadata_sha256': _sha256(metadata)},
        'normalization': {'profile': _PROFILE, 'metadata': parsed,
                          'field_sources': field_sources, 'injected_uses_sdk_node': injected_sdk_node,
                          'injected_field_count': sum(row['injected'] for row in field_sources),
                          'decoded_original_node_count': original_decoded_node_count,
                          'decoded_original_attribute_count': original_decoded_attribute_count,
                          'reconstructed_xml_sha256': _sha256(reconstructed),
                          'reconstruction_in_memory_only': True},
        'boundary': ('Checks the decoded Manifest and apktool metadata as a combined representation, '
                     'not the XML alone. Only the observed scalar sidecar profile is supported. '
                     'No node, existing attribute, unknown flag, unresolved symbol or resource-map '
                     'difference is removed. Framework values, Android install/runtime behavior '
                     'and binary serialization/roundtrip equality are not verified.'),
    }
