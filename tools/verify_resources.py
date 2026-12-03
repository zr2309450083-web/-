"""Verify original APK resource mappings, explicit values and Manifest, read-only.

Python 3.11+ and Pillow are required. No APK member is extracted, executed, or
modified. The default CLI prints JSON; only an explicit --output writes a report.
SPDX-License-Identifier: GPL-3.0-only
"""
from __future__ import annotations

import argparse
from collections import Counter
import hashlib
import io
import json
import math
import os
from pathlib import Path, PurePosixPath
import platform
import re
import struct
import sys
import xml.etree.ElementTree as ET
import zipfile
import zlib

from compare_values import FILE_RESOURCE_TYPES, compare_values
from verify_manifest import compare_manifest_xml

EXPECTED_APK_SHA256 = '749d9ee404629bc2556ab7ab932a23b57dbf9a9970226e5304a2e60d8e48a34f'
ROOT = Path(__file__).resolve().parents[1]
DENSITIES = {0: '', 120: 'ldpi', 160: 'mdpi', 213: 'tvdpi', 240: 'hdpi',
             320: 'xhdpi', 480: 'xxhdpi', 640: 'xxxhdpi', 65534: 'anydpi', 65535: 'nodpi'}
PNG_SIGNATURE = b'\x89PNG\r\n\x1a\n'
MAX_MEMBER_BYTES = 256 * 1024 * 1024


def extended(path: Path) -> Path:
    value = str(path.resolve())
    if os.name == 'nt' and not value.startswith('\\\\?\\'):
        value = '\\\\?\\' + value
    return Path(value)


def file_sha256(path: Path) -> str:
    with extended(path).open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def sha256(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def safe_member(name: str) -> PurePosixPath:
    path = PurePosixPath(name)
    if (not name or '\\' in name or path.is_absolute() or '..' in path.parts
            or any(':' in part for part in path.parts)):
        raise ValueError(f'Unsafe resource path: {name!r}')
    return path


def require(condition: bool, message: str) -> None:
    if not condition:
        raise ValueError(message)


VALUE_TYPES = {
    0: 'null', 1: 'reference', 2: 'attribute', 3: 'string', 4: 'float',
    5: 'dimension', 6: 'fraction', 0x10: 'int_dec', 0x11: 'int_hex',
    0x12: 'boolean', 0x1c: 'color_argb8', 0x1d: 'color_rgb8',
    0x1e: 'color_argb4', 0x1f: 'color_rgb4',
}
DIMENSION_UNITS = ('px', 'dp', 'sp', 'pt', 'in', 'mm')
FRACTION_UNITS = ('%', '%p')


def typed_value(data: bytes, offset: int, strings: list[str] | None = None) -> dict:
    require(offset >= 0 and offset + 8 <= len(data), 'Truncated typed resource value')
    value_size, reserved, value_type, value = struct.unpack_from('<HBBI', data, offset)
    require(value_size == 8 and reserved == 0, 'Invalid resource value header')
    result = {'type': value_type, 'type_name': VALUE_TYPES.get(value_type, f'0x{value_type:02x}'),
              'data': value}
    if value_type == 3:
        require(strings is not None and value < len(strings), 'Global string value index outside pool')
        result['text'] = strings[value]
    return result


def complex_float(value: int) -> float:
    mantissa = (value >> 8) & 0x00ffffff
    if mantissa & 0x00800000:
        mantissa -= 0x01000000
    radix = (value >> 4) & 0x3
    return mantissa * (1.0, 1.0 / (1 << 7), 1.0 / (1 << 15), 1.0 / (1 << 23))[radix]


def typed_value_semantics(value: dict, strings: list[str] | None = None,
                          resource_ids: dict[str, dict] | None = None) -> dict:
    result = dict(value)
    kind = value['type']
    raw = value['data']
    require(kind in VALUE_TYPES, f'Unsupported typed value type: 0x{kind:02x}')
    if kind == 0:
        require(raw in (0, 1), 'Unsupported null resource value')
        result['value'] = 'empty' if raw else 'undefined'
    elif kind == 3:
        require(strings is not None and raw < len(strings), 'String value index outside pool')
        result['value'] = strings[raw]
    elif kind in (1, 2):
        rid = f'0x{raw:08x}'
        result['resource_id'] = rid
        identity = (resource_ids or {}).get(rid)
        framework_identity = FRAMEWORK_RESOURCES.get(rid)
        if identity:
            result['resource'] = identity
        elif framework_identity:
            result['resource'] = {'id': rid, 'type': framework_identity[0], 'name': framework_identity[1],
                                  'package': 'android'}
        elif not (kind == 1 and raw == 0):
            result['unresolved_framework'] = (raw >> 24) == 1
            result['unresolved_reference'] = True
    elif kind == 4:
        result['value'] = struct.unpack('<f', struct.pack('<I', raw))[0]
        require(math.isfinite(result['value']), 'Non-finite resource float')
    elif kind in (5, 6):
        unit = raw & 0xf
        units = DIMENSION_UNITS if kind == 5 else FRACTION_UNITS
        require(unit < len(units), 'Unsupported complex resource unit')
        result['value'] = complex_float(raw)
        result['unit'] = units[unit]
    elif kind == 0x12:
        result['value'] = bool(raw)
    elif kind in (0x1c, 0x1d, 0x1e, 0x1f):
        result['value'] = f'0x{raw:08x}'
    elif kind in (0x10, 0x11):
        result['value'] = (raw if raw < 0x80000000 else raw - 0x100000000) if kind == 0x10 else f'0x{raw:08x}'
    return result


def chunk_header(data: bytes, offset: int, limit: int | None = None) -> tuple[int, int, int]:
    limit = len(data) if limit is None else limit
    require(0 <= offset <= limit - 8 and limit <= len(data), 'Truncated chunk header')
    kind, header_size, size = struct.unpack_from('<HHI', data, offset)
    require(header_size >= 8 and size >= header_size and size <= limit - offset,
            f'Invalid chunk bounds at {offset}')
    return kind, header_size, size


def string_pool(data: bytes, offset: int, limit: int | None = None) -> list[str]:
    kind, header_size, size = chunk_header(data, offset, limit)
    require(kind == 1 and header_size >= 28, 'Expected Android string pool')
    count, styles, flags, strings_start, styles_start = struct.unpack_from('<IIIII', data, offset + 8)
    end = offset + size
    require(header_size + 4 * (count + styles) <= strings_start <= size,
            'String pool offsets outside chunk')
    string_end = offset + styles_start if styles_start else end
    require(offset + strings_start <= string_end <= end, 'Invalid string pool data bounds')

    def length(at: int, width: int) -> tuple[int, int]:
        require(at + width <= string_end, 'Truncated string length')
        value = data[at] if width == 1 else struct.unpack_from('<H', data, at)[0]
        high = 0x80 if width == 1 else 0x8000
        if value & high:
            require(at + width * 2 <= string_end, 'Truncated extended string length')
            second = data[at + width] if width == 1 else struct.unpack_from('<H', data, at + width)[0]
            return ((value & (high - 1)) << (8 * width)) | second, at + width * 2
        return value, at + width

    result = []
    for index in range(count):
        relative = struct.unpack_from('<I', data, offset + header_size + index * 4)[0]
        at = offset + strings_start + relative
        require(offset + strings_start <= at < string_end, 'Invalid string pool member offset')
        if flags & 0x100:
            utf16_length, at = length(at, 1)
            byte_length, at = length(at, 1)
            require(at + byte_length < string_end and data[at + byte_length] == 0,
                    'Unterminated UTF-8 resource string')
            text = data[at:at + byte_length].decode('utf-8')
            require(len(text.encode('utf-16le')) // 2 == utf16_length, 'UTF-8 resource length mismatch')
        else:
            units, at = length(at, 2)
            require(at + units * 2 + 2 <= string_end and data[at + units * 2:at + units * 2 + 2] == b'\0\0',
                    'Unterminated UTF-16 resource string')
            text = data[at:at + units * 2].decode('utf-16le')
        result.append(text)
    return result


def parse_resource_table(data: bytes) -> dict:
    kind, header_size, size = chunk_header(data, 0)
    require(kind == 2 and header_size >= 12 and size == len(data), 'Invalid resource table header')
    expected_packages = struct.unpack_from('<I', data, 8)[0]
    strings = None
    packages_raw = []
    offset = header_size
    while offset < size:
        kind, child_header, child_size = chunk_header(data, offset, size)
        if kind == 1:
            require(strings is None, 'Duplicate global string pool')
            strings = string_pool(data, offset, size)
            global_pool_offset = offset
        elif kind == 0x200:
            packages_raw.append((offset, child_header, child_size))
        else:
            raise ValueError(f'Unsupported resource table top-level chunk: 0x{kind:04x}')
        offset += child_size
    require(offset == size and strings is not None and len(packages_raw) == expected_packages,
            'Resource table package/string-pool count mismatch')
    resources = {}
    files = []
    packages = []
    configs = set()
    type_flags = Counter()
    entry_variants = 0
    entry_values = []
    value_type_counts = Counter()
    seen_variants = set()
    unhandled_chunks = []
    for base, package_header, package_size in packages_raw:
        end = base + package_size
        require(package_header >= 284, 'Unsupported package header')
        package_id = struct.unpack_from('<I', data, base + 8)[0]
        package_name = data[base + 12:base + 268].decode('utf-16le').rstrip('\0')
        require(0 < package_id <= 255 and all(p['id'] != package_id for p in packages), 'Invalid/duplicate package ID')
        type_offset, _, key_offset = struct.unpack_from('<III', data, base + 268)
        require(package_header <= type_offset < package_size and package_header <= key_offset < package_size,
                'Package string pool offset outside package')
        types = string_pool(data, base + type_offset, end)
        keys = string_pool(data, base + key_offset, end)
        type_id_offset = struct.unpack_from('<I', data, base + 284)[0] if package_header >= 288 else 0
        packages.append({'id': package_id, 'name': package_name, 'type_id_offset': type_id_offset})
        offset = base + package_header
        while offset < end:
            kind, type_header, type_size = chunk_header(data, offset, end)
            if kind != 0x201:
                if kind not in (1, 0x202):
                    unhandled_chunks.append({'type': f'0x{kind:04x}', 'offset': offset, 'size': type_size})
                offset += type_size
                continue
            require(type_header >= 48, 'Truncated type configuration')
            type_id, flags, _reserved, count, entries_start = struct.unpack_from('<BBHII', data, offset + 8)
            require(type_id and type_id <= len(types) and type_id + type_id_offset <= 255,
                    'Invalid resource type index')
            require(flags in (0, 1, 2), 'Unsupported resource type flags')
            require(type_header <= entries_start <= type_size, 'Invalid resource entries offset')
            config_size = struct.unpack_from('<I', data, offset + 20)[0]
            require(28 <= config_size <= type_header - 20, 'Invalid resource configuration size')
            config = data[offset + 20:offset + 20 + config_size]
            configs.add(config.hex())
            density = struct.unpack_from('<H', config, 14)[0]
            sdk = struct.unpack_from('<H', config, 24)[0]
            type_flags[flags] += 1
            offset_bytes = entries_start - type_header
            if flags == 1:
                require(offset_bytes == count * 4, 'Invalid sparse entry offset table')
                pairs = [(struct.unpack_from('<H', data, offset + type_header + i * 4)[0],
                          struct.unpack_from('<H', data, offset + type_header + i * 4 + 2)[0] * 4)
                         for i in range(count)]
                require(len({i for i, _ in pairs}) == len(pairs), 'Duplicate sparse entry index')
            else:
                width = 2 if flags == 2 else 4
                require(count * width <= offset_bytes, 'Entry offset table outside type header')
                format_code = '<H' if width == 2 else '<I'
                absent = 0xffff if width == 2 else 0xffffffff
                pairs = []
                for index in range(count):
                    value = struct.unpack_from(format_code, data, offset + type_header + index * width)[0]
                    if value != absent:
                        pairs.append((index, value * 4 if width == 2 else value))
            require(len({relative for _, relative in pairs}) == len(pairs), 'Aliased resource entry offsets')
            ordered_offsets = sorted(relative for _, relative in pairs)
            entry_limits = {relative: offset + entries_start + ordered_offsets[i + 1]
                            if i + 1 < len(ordered_offsets) else offset + type_size
                            for i, relative in enumerate(ordered_offsets)}
            for index, relative in pairs:
                require(index <= 65535, 'Resource entry ID exceeds 16 bits')
                at = offset + entries_start + relative
                require(offset + entries_start <= at <= offset + type_size - 8, 'Resource entry outside type')
                entry_size, entry_flags, key_index = struct.unpack_from('<HHI', data, at)
                require(entry_size >= 8 and at + entry_size <= offset + type_size and key_index < len(keys),
                        'Invalid resource entry header/key')
                require(not entry_flags & ~7, 'Compact/unknown resource entry flags are not supported')
                entry_limit = entry_limits[relative]
                require(at + entry_size <= entry_limit, 'Resource entry header overlaps next entry')
                resource_id = f'0x{((package_id << 24) | ((type_id + type_id_offset) << 16) | index):08x}'
                identity = {'id': resource_id, 'type': types[type_id - 1], 'name': keys[key_index]}
                require(resource_id not in resources or resources[resource_id] == identity,
                        'Conflicting resource identity across configurations')
                resources[resource_id] = identity
                variant_key = (resource_id, config.hex())
                require(variant_key not in seen_variants, 'Duplicate resource configuration variant')
                seen_variants.add(variant_key)
                entry_variants += 1
                base_value = {**identity, 'density': density, 'sdk': sdk,
                              'config_hex': config.hex(), 'entry_flags': entry_flags, 'entry_offset': at}
                if entry_flags & 1:
                    require(entry_size >= 16, 'Invalid complex entry header')
                    parent = struct.unpack_from('<I', data, at + 8)[0]
                    map_count = struct.unpack_from('<I', data, at + 12)[0]
                    require(map_count <= (entry_limit - at - entry_size) // 12, 'Complex value outside type/next entry')
                    maps = []
                    for map_index in range(map_count):
                        map_at = at + entry_size + map_index * 12
                        map_name = struct.unpack_from('<I', data, map_at)[0]
                        require(map_at + 12 <= offset + type_size, 'Complex map outside type')
                        value = typed_value(data, map_at + 4, strings)
                        value_type_counts[value['type_name']] += 1
                        maps.append({'name_id': f'0x{map_name:08x}',
                                     'value': typed_value_semantics(value, strings)})
                    require(len({m['name_id'] for m in maps}) == len(maps), 'Duplicate complex map name')
                    entry_values.append({**base_value, 'kind': 'complex',
                                         'entry_bytes_sha256': sha256(data[at:at + entry_size + map_count * 12]),
                                         'parent_id': f'0x{parent:08x}', 'maps': maps})
                    continue
                value_at = at + entry_size
                require(value_at + 8 <= entry_limit, 'Resource value outside type/next entry')
                value = typed_value(data, value_at, strings)
                value_type_counts[value['type_name']] += 1
                entry_values.append({**base_value, 'kind': 'simple', 'entry_bytes_sha256': sha256(data[at:value_at + 8]),
                                     'value': typed_value_semantics(value, strings)})
                if value['type'] == 3:
                    if identity['type'] in FILE_RESOURCE_TYPES and strings[value['data']].startswith('res/'):
                        safe_member(strings[value['data']])
                        files.append({**identity, 'apk_member': strings[value['data']], 'density': density,
                                      'sdk': sdk, 'config_hex': config.hex()})
            offset += type_size
        require(offset == end, 'Package chunks do not end at package boundary')
    for entry in entry_values:
        values = [entry['value']] if entry['kind'] == 'simple' else [m['value'] for m in entry['maps']]
        for i, value in enumerate(values):
            resolved = typed_value_semantics({k: v for k, v in value.items() if k in ('type', 'type_name', 'data', 'text')}, strings, resources)
            if entry['kind'] == 'simple':
                entry['value'] = resolved
            else:
                entry['maps'][i]['value'] = resolved
    return {'packages': packages, 'resource_identities': sorted(resources.values(), key=lambda r: r['id']),
            'file_records': sorted(files, key=lambda r: (r['apk_member'], r['id'], r['config_hex'])),
            'entry_variants': entry_variants, 'unique_configuration_count': len(configs),
            'type_chunk_flags': {str(k): v for k, v in sorted(type_flags.items())},
            'resource_values': sorted(entry_values, key=lambda r: (r['id'], r['config_hex'])),
            'value_type_counts': dict(sorted(value_type_counts.items())),
            'unhandled_package_chunks': unhandled_chunks,
            'global_string_pool': {'string_count': len(strings),
                                   'style_count': struct.unpack_from('<I', data, global_pool_offset + 12)[0],
                                   'style_spans_decoded': False}}


ANDROID_NS = 'http://schemas.android.com/apk/res/android'
# Finite symbol set; independent source references are recorded below.
# Unknown IDs and symbols remain unresolved and cannot compare equal.
FRAMEWORK_RESOURCES = {
    '0x01010435': ('attr', 'colorAccent'),
    '0x01010429': ('attr', 'colorControlNormal'),
    '0x0102002e': ('id', 'mask'),
    '0x0106000b': ('color', 'white'),
    '0x010e0001': ('integer', 'config_mediumAnimTime'),
    '0x01030010': ('style', 'Theme.Translucent.NoTitleBar'),
    '0x0103012e': ('style', 'Theme.DeviceDefault.Dialog'),
    '0x010301fe': ('style', 'TextAppearance.Material.Notification'),
    '0x01030200': ('style', 'TextAppearance.Material.Notification.Info'),
    '0x01030202': ('style', 'TextAppearance.Material.Notification.Time'),
    '0x01030203': ('style', 'TextAppearance.Material.Notification.Title'),
    '0x0103022e': ('style', 'Theme.Material.NoActionBar'),
    '0x01030241': ('style', 'Theme.Material.Light.NoActionBar'),
    '0x0106000d': ('color', 'transparent'),
    '0x01010207': ('attr', 'textAppearanceButton'),
    '0x01010451': ('attr', 'statusBarColor'),
    '0x01010452': ('attr', 'navigationBarColor'),
    '0x010104ab': ('attr', 'windowClipToOutline'),
    '0x01010586': ('attr', 'windowLayoutInDisplayCutoutMode'),
    '0x0101058c': ('attr', 'forceDarkAllowed'),
    '0x010103ac': ('attr', 'fontFamily'),
    '0x01010009': ('attr', 'protectionLevel'),
    '0x0101001e': ('attr', 'screenOrientation'),
    '0x0101001f': ('attr', 'configChanges'),
    '0x01010000': ('attr', 'theme'),
    '0x01010001': ('attr', 'label'),
    '0x01010002': ('attr', 'icon'),
    '0x01010003': ('attr', 'name'),
    '0x01010006': ('attr', 'permission'),
    '0x01010010': ('attr', 'exported'),
    '0x01010017': ('attr', 'excludeFromRecents'),
    '0x01010018': ('attr', 'authorities'),
    '0x0101001a': ('attr', 'initOrder'),
    '0x0101001b': ('attr', 'grantUriPermissions'),
    '0x01010020': ('attr', 'description'),
    '0x01010024': ('attr', 'value'),
    '0x01010025': ('attr', 'resource'),
    '0x01010026': ('attr', 'mimeType'),
    '0x01010054': ('attr', 'windowBackground'),
    '0x01010056': ('attr', 'windowNoTitle'),
    '0x01010057': ('attr', 'windowIsFloating'),
    '0x01010095': ('attr', 'textSize'),
    '0x01010098': ('attr', 'textColor'),
    '0x0101020c': ('attr', 'minSdkVersion'),
    '0x0101021b': ('attr', 'versionCode'),
    '0x0101021c': ('attr', 'versionName'),
    '0x0101022d': ('attr', 'noHistory'),
    '0x01010270': ('attr', 'targetSdkVersion'),
    '0x01010280': ('attr', 'allowBackup'),
    '0x01010308': ('attr', 'dialogTheme'),
    '0x01010572': ('attr', 'compileSdkVersion'),
    '0x01010573': ('attr', 'compileSdkVersionCodename'),
    '0x0101057a': ('attr', 'appComponentFactory'),
    '0x01010599': ('attr', 'foregroundServiceType'),
    '0x01010608': ('attr', 'forceQueryable'),
    '0x01010505': ('attr', 'directBootAware'),
    '0x010104ea': ('attr', 'extractNativeLibs'),
    '0x0101052c': ('attr', 'roundIcon'),
    '0x010103af': ('attr', 'supportsRtl'),
    '0x01010490': ('attr', 'windowElevation'),
    '0x0101062c': ('attr', 'windowSplashScreenBackground'),
    '0x0101062d': ('attr', 'windowSplashScreenAnimatedIcon'),
}
FRAMEWORK_XML_ATTRIBUTE_IDS = {
    'alpha': '0x0101031f',
    'autoMirrored': '0x010103ea',
    'background': '0x010100d4',
    'bottom': '0x010101b0',
    'clickable': '0x010100e5',
    'color': '0x010101a5',
    'drawable': '0x01010199',
    'ellipsize': '0x010100ab',
    'enabled': '0x0101000e',
    'exitFadeDuration': '0x0101030d',
    'fillColor': '0x01010404',
    'gravity': '0x010100af',
    'height': '0x01010155',
    'id': '0x010100d0',
    'inputType': '0x01010220',
    'insetBottom': '0x010101ba',
    'insetLeft': '0x010101b7',
    'insetRight': '0x010101b8',
    'insetTop': '0x010101b9',
    'layout': '0x010100f2',
    'layout_gravity': '0x010100b3',
    'layout_height': '0x010100f5',
    'layout_marginBottom': '0x010100fa',
    'layout_marginEnd': '0x010103b6',
    'layout_marginRight': '0x010100f9',
    'layout_marginStart': '0x010103b5',
    'layout_marginTop': '0x010100f8',
    'layout_weight': '0x01010181',
    'layout_width': '0x010100f4',
    'left': '0x010101ad',
    'minHeight': '0x01010140',
    'orientation': '0x010100c4',
    'paddingStart': '0x010103b3',
    'paddingTop': '0x010100d7',
    'pathData': '0x01010405',
    'radius': '0x010101a8',
    'right': '0x010101af',
    'scaleType': '0x0101011d',
    'shape': '0x0101019a',
    'singleLine': '0x0101015d',
    'src': '0x01010119',
    'state_pressed': '0x010100a7',
    'text': '0x0101014f',
    'textAllCaps': '0x0101038c',
    'textAppearance': '0x01010034',
    'tileMode': '0x01010201',
    'tint': '0x01010121',
    'top': '0x010101ae',
    'viewportHeight': '0x01010403',
    'viewportWidth': '0x01010402',
    'visibility': '0x010100dc',
    'width': '0x01010159',
}
# All finite attribute identities were independently checked against the pinned
# public symbol source, including the Manifest and values/style vocabulary.
for _resource_id, (_resource_type, _resource_name) in FRAMEWORK_RESOURCES.items():
    if _resource_type == 'attr':
        require(FRAMEWORK_XML_ATTRIBUTE_IDS.get(_resource_name, _resource_id) == _resource_id,
                'Conflicting finite framework attribute identity')
        FRAMEWORK_XML_ATTRIBUTE_IDS[_resource_name] = _resource_id
FRAMEWORK_RESOURCES.update({resource_id: ('attr', name)
                            for name, resource_id in FRAMEWORK_XML_ATTRIBUTE_IDS.items()})
require(len(set(FRAMEWORK_RESOURCES.values())) == len(FRAMEWORK_RESOURCES),
        'Conflicting finite framework resource symbols')
FRAMEWORK_RESOURCE_IDS = {value: key for key, value in FRAMEWORK_RESOURCES.items()}
FRAMEWORK_SYMBOL_SOURCE = {
    'status': 'finite_symbols_independently_checked',
    'kind': 'Android public API constants and AOSP attribute definitions',
    'references': [
        'https://developer.android.com/reference/android/R.attr#colorAccent',
        'https://developer.android.com/reference/android/R.attr#colorControlNormal',
        'https://developer.android.com/reference/android/R.id#mask',
        'https://developer.android.com/reference/android/R.color#white',
        'https://developer.android.com/reference/android/R.integer#config_mediumAnimTime',
        'https://developer.android.com/guide/topics/resources/string-resource#escaping_quotes',
        'https://android.googlesource.com/platform/frameworks/base/+/f8b88cd8b842ebea15f4053b6800f3e6b010a6da/core/res/res/values/attrs.xml',
    ],
    'public_symbols_source': {
        'project': 'AOSP platform/frameworks/base',
        'revision': 'android-15.0.0_r1',
        'path': 'core/res/res/values/public-final.xml',
        'url': 'https://raw.githubusercontent.com/aosp-mirror/platform_frameworks_base/android-15.0.0_r1/core/res/res/values/public-final.xml',
        'alternate_url': 'https://android.googlesource.com/platform/frameworks/base/+/android-15.0.0_r1/core/res/res/values/public-final.xml?format=TEXT',
        'retrieved_bytes': 253180,
        'sha256_of_raw_xml_bytes': 'c6e22e4bb074bede920e53a5032ada7f8e6d0ad02e8a6c767c796f565e0364a1',
        'verification': 'Fetched pinned raw GitHub mirror via HTTP in memory; SHA-256 computed over exact response bytes; parsed XML public elements. Google source endpoint for same pinned revision also returned HTTP 200 (base64 representation).',
    },
    'attribute_selection': 'Finite attributes used by compiled res XML, Manifest and values/style bags. Every selected ID/type/name was independently matched against pinned AOSP public-final.xml; compiled XML and Manifest then check those identities against original resource-map words.',
    'independently_checked_resource_count': len(FRAMEWORK_RESOURCES),
    'independently_checked_attribute_count': len(FRAMEWORK_XML_ATTRIBUTE_IDS),
    'hidden_symbols_added': False,
    'attribute_definitions_sources': [
        {'revision': 'android-15.0.0_r1', 'path': 'core/res/res/values/attrs.xml',
         'url': 'https://raw.githubusercontent.com/aosp-mirror/platform_frameworks_base/android-15.0.0_r1/core/res/res/values/attrs.xml',
         'retrieved_bytes': 592975, 'sha256_of_raw_bytes': 'b65fdd09f96bbadcd391509d380677036f8272d35c85f1921bf6a1cc758ffe35'},
        {'revision': 'android-15.0.0_r1', 'path': 'core/res/res/values/attrs_manifest.xml',
         'url': 'https://raw.githubusercontent.com/aosp-mirror/platform_frameworks_base/android-15.0.0_r1/core/res/res/values/attrs_manifest.xml',
         'retrieved_bytes': 233314, 'sha256_of_raw_bytes': '3c01d7fe10effde394ab3e8ebae25f66813fc9f0b86f552e8bf3f39caa90c163',
         'checked': ['screenOrientation enums (-1 through 14)', 'protectionLevel.signature=2',
                     'configChanges.uiMode=0x200', 'foregroundServiceType.specialUse=0x40000000']}],
    'attribute_format_source': {'revision': 'android-15.0.0_r1',
     'path': 'libs/androidfw/include/androidfw/ResourceTypes.h',
     'url': 'https://raw.githubusercontent.com/aosp-mirror/platform_frameworks_base/android-15.0.0_r1/libs/androidfw/include/androidfw/ResourceTypes.h',
     'retrieved_bytes': 86255,
     'sha256_of_raw_bytes': '56b88bc4a34a9cf41323736a7a3ae935e46002515dc6a3f9109b2e408957c56f',
     'mask_bits': {'reference': '0x00000001',
                   'string': '0x00000002',
                   'integer': '0x00000004',
                   'boolean': '0x00000008',
                   'color': '0x00000010',
                   'float': '0x00000020',
                   'dimension': '0x00000040',
                   'fraction': '0x00000080',
                   'enum': '0x00010000',
                   'flags': '0x00020000'},
     'checked_definition': 'ResTable_map TYPE_* constants and ATTR_TYPE pseudo-key',
     'verification': 'Pinned source fetched in memory and independently checked; float=1<<5, '
                     'dimension=1<<6. No decoded product XML used as authority.'},
    'attribute_format_names_source': {
        'revision': 'android-15.0.0_r1', 'path': 'tools/aapt2/ResourceParser.cpp',
        'url': 'https://raw.githubusercontent.com/aosp-mirror/platform_frameworks_base/android-15.0.0_r1/tools/aapt2/ResourceParser.cpp',
        'retrieved_bytes': 70915,
        'sha256_of_raw_bytes': '578dee0a33c07ae058a42c5dced2e585ba730dae6c34319644220017621ac961',
        'checked': 'ParseFormatType/ParseFormatTypeNoEnumsOrFlags: float, dimension and flags (plural); XML child is flag (singular).'},
    'framework_values_loaded': False,
}

ENUM_ATTRIBUTES = {
    'orientation': {'horizontal': 0, 'vertical': 1},
    'layout_width': {'match_parent': -1, 'fill_parent': -1, 'wrap_content': -2},
    'layout_height': {'match_parent': -1, 'fill_parent': -1, 'wrap_content': -2},
    'tileMode': {'disabled': -1, 'clamp': 0, 'repeat': 1, 'mirror': 2},
    'inputType': {'none': 0, 'text': 1},
    'shape': {'rectangle': 0, 'oval': 1, 'line': 2, 'ring': 3},
    'visibility': {'visible': 0, 'invisible': 1, 'gone': 2},
    'scaleType': {'matrix': 0, 'fitXY': 1, 'fitStart': 2, 'fitCenter': 3, 'fitEnd': 4,
                  'center': 5, 'centerCrop': 6, 'centerInside': 7},
    'ellipsize': {'none': 0, 'start': 1, 'middle': 2, 'end': 3, 'marquee': 4},
    'screenOrientation': {'unspecified': -1, 'landscape': 0, 'portrait': 1, 'user': 2,
                          'behind': 3, 'sensor': 4, 'nosensor': 5, 'sensorLandscape': 6,
                          'sensorPortrait': 7, 'reverseLandscape': 8, 'reversePortrait': 9,
                          'fullSensor': 10, 'userLandscape': 11, 'userPortrait': 12,
                          'fullUser': 13, 'locked': 14},
}
GRAVITY_FLAGS = {'top': 0x30, 'bottom': 0x50, 'left': 3, 'right': 5,
                 'center_vertical': 0x10, 'fill_vertical': 0x70,
                 'center_horizontal': 1, 'fill_horizontal': 7, 'center': 0x11,
                 'fill': 0x77, 'clip_vertical': 0x80, 'clip_horizontal': 8,
                 'start': 0x00800003, 'end': 0x00800005}
# Only the observed Manifest flag names are supported; unknown names remain
# unresolved. Values come from pinned attrs_manifest.xml, never target text.
FLAG_ATTRIBUTES = {'gravity': GRAVITY_FLAGS, 'layout_gravity': GRAVITY_FLAGS,
                   'protectionLevel': {'signature': 0x2},
                   'configChanges': {'uiMode': 0x200},
                   'foregroundServiceType': {'specialUse': 0x40000000}}


def _enum_value(attr_name: str, value: str, attr_namespace: str | None = ANDROID_NS) -> dict | None:
    if attr_namespace != ANDROID_NS:
        return None
    if attr_name in ENUM_ATTRIBUTES and value in ENUM_ATTRIBUTES[attr_name]:
        return {'kind': 'integer', 'value': ENUM_ATTRIBUTES[attr_name][value]}
    table = FLAG_ATTRIBUTES.get(attr_name)
    if table:
        names = [part.strip() for part in value.split('|')]
        if names and all(name in table for name in names):
            result = 0
            for name in names:
                result |= table[name]
            return {'kind': 'integer', 'value': result}
    return None


def resource_id_lookup(resource_ids: dict[str, dict] | None) -> dict[tuple[str, str], str]:
    result = {}
    for resource_id, identity in (resource_ids or {}).items():
        key = (identity['type'], identity['name'])
        require(key not in result or result[key] == resource_id, 'Ambiguous resource symbol')
        result[key] = resource_id
    return result


def reference_value(kind: str, resource_id: str | None,
                    resource_ids: dict[str, dict] | None = None,
                    symbol: tuple[str, str] | None = None, framework: bool = False) -> dict:
    identity = (resource_ids or {}).get(resource_id)
    framework_identity = FRAMEWORK_RESOURCES.get(resource_id)
    if identity:
        symbol = (identity['type'], identity['name'])
    elif framework_identity:
        symbol = framework_identity
    resolved = identity is not None or framework_identity is not None
    if resource_id:
        framework = int(resource_id, 16) >> 24 == 1
    return {'kind': kind, 'resource_id': resource_id,
            'resource_type': symbol[0] if symbol else None,
            'resource_name': symbol[1] if symbol else None,
            'resolved': resolved, 'unresolved_reference': not resolved,
            'unresolved_framework': framework and not resolved}


def float32(value: float) -> float:
    require(math.isfinite(value), 'Non-finite XML numeric value')
    result = struct.unpack('<f', struct.pack('<f', value))[0]
    require(math.isfinite(result), 'XML numeric value overflows float32')
    return result


def decoded_xml_string(text: str) -> str:
    # Apktool escapes resource string metacharacters. Do not collapse whitespace.
    def unescape(match: re.Match) -> str:
        char = match.group(1)
        return {'n': '\n', 't': '\t', 'r': '\r'}.get(char, char)
    return re.sub(r'\\([\\@?\'"ntr])', unescape, text)


def text_xml_value(value: str, resource_ids: dict[str, dict] | None = None,
                   attr_name: str | None = None, attr_namespace: str | None = ANDROID_NS,
                   expected_kind: str | None = None) -> dict:
    if expected_kind == 'string' and not value.lstrip().startswith(('@', '?')):
        return {'kind': 'string', 'value': decoded_xml_string(value)}
    text = value.strip()
    if attr_name:
        enum = _enum_value(attr_name, text, attr_namespace)
        if enum:
            return enum
    if text in ('@null', '@empty'):
        return {'kind': 'null', 'value': 'empty' if text == '@empty' else 'null'}
    numeric_reference = re.fullmatch(r'([@?])(?:0[xX]([0-9a-fA-F]{1,8})|([0-9]+))', text)
    if numeric_reference:
        marker, hex_value, decimal = numeric_reference.groups()
        raw = int(hex_value, 16) if hex_value else int(decimal)
        require(raw <= 0xffffffff, 'XML resource ID exceeds uint32')
        if marker == '@' and raw == 0:
            return {'kind': 'null', 'value': 'null'}
        return reference_value('attribute' if marker == '?' else 'reference', f'0x{raw:08x}', resource_ids)
    match = re.fullmatch(r'([@?])(\+)?(?:(android):)?(?:(\w+)/)?([A-Za-z0-9_.]+)', text)
    if match:
        marker, creating, framework, value_type, name = match.groups()
        if creating and marker != '@':
            return {'kind': 'unresolved', 'text': text, 'reason': 'Invalid attribute reference creation syntax'}
        if value_type is None and marker == '@':
            return {'kind': 'unresolved', 'text': text, 'reason': 'reference without resource type'}
        value_type = value_type or 'attr'
        symbol = (value_type, name)
        lookup = FRAMEWORK_RESOURCE_IDS if framework else resource_id_lookup(resource_ids)
        return reference_value('attribute' if marker == '?' else 'reference', lookup.get(symbol),
                               resource_ids, symbol, bool(framework))
    if text.startswith(('@', '?')):
        return {'kind': 'unresolved', 'text': text, 'reason': 'Unsupported unescaped resource reference syntax'}
    if re.fullmatch(r'#[0-9a-fA-F]+', text) and len(text) in (4, 5, 7, 9):
        digits = text[1:]
        if len(digits) in (3, 4):
            digits = ''.join(ch * 2 for ch in digits)
        if len(digits) == 6:
            digits = 'ff' + digits
        return {'kind': 'color', 'value': '0x' + digits.lower()}
    match = re.fullmatch(r'(-?(?:\d+(?:\.\d*)?|\.\d+))(dip|dp|sp|px|pt|in|mm)', text)
    if match:
        return {'kind': 'dimension', 'value': float32(float(match.group(1))),
                'unit': 'dp' if match.group(2) == 'dip' else match.group(2)}
    match = re.fullmatch(r'(-?(?:\d+(?:\.\d*)?|\.\d+))(%p?)', text)
    if match:
        return {'kind': 'fraction', 'value': float32(float(match.group(1)) / 100), 'unit': match.group(2)}
    if text in ('true', 'false'):
        return {'kind': 'boolean', 'value': text == 'true'}
    if re.fullmatch(r'-?0[xX][0-9a-fA-F]+|-?\d+', text):
        raw = int(text, 16 if 'x' in text.lower() else 10)
        if 0x80000000 <= raw <= 0xffffffff:
            raw -= 0x100000000
        return {'kind': 'integer', 'value': raw}
    if re.fullmatch(r'-?(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][+-]?\d+)?', text):
        return {'kind': 'float', 'value': float32(float(text))}
    if attr_namespace == ANDROID_NS and attr_name in (ENUM_ATTRIBUTES.keys() | FLAG_ATTRIBUTES.keys()):
        return {'kind': 'unresolved', 'text': text, 'reason': 'unsupported Android enum/flag symbol'}
    return {'kind': 'string', 'value': decoded_xml_string(value)}


def binary_xml_value(value: dict, strings: list[str], resource_ids: dict[str, dict] | None = None,
                     attr_name: str | None = None, attr_namespace: str | None = ANDROID_NS) -> dict:
    kind, raw = value['type'], value['data']
    require(kind in VALUE_TYPES, f'Unsupported binary XML value type: 0x{kind:02x}')
    if kind == 0:
        require(raw in (0, 1), 'Unsupported binary XML null value')
        return {'kind': 'null', 'value': 'empty' if raw else 'undefined'}
    if kind == 3:
        require(raw < len(strings), 'Binary XML string value index outside pool')
        return {'kind': 'string', 'value': strings[raw]}
    if kind in (1, 2):
        if kind == 1 and raw == 0:
            return {'kind': 'null', 'value': 'null'}
        return reference_value('attribute' if kind == 2 else 'reference', f'0x{raw:08x}', resource_ids)
    if kind == 4:
        return {'kind': 'float', 'value': float32(struct.unpack('<f', struct.pack('<I', raw))[0])}
    if kind in (5, 6):
        units = DIMENSION_UNITS if kind == 5 else FRACTION_UNITS
        unit = raw & 0xf
        require(unit < len(units), 'Unsupported binary XML complex unit')
        return {'kind': 'dimension' if kind == 5 else 'fraction', 'value': complex_float(raw), 'unit': units[unit]}
    if kind == 0x12:
        return {'kind': 'boolean', 'value': bool(raw)}
    if kind in (0x1c, 0x1d, 0x1e, 0x1f):
        return {'kind': 'color', 'value': f'0x{raw:08x}'}
    return {'kind': 'integer', 'value': raw if raw < 0x80000000 else raw - 0x100000000}


def xml_values_equal(left: dict, right: dict) -> bool:
    if left['kind'] != right['kind'] or left['kind'] == 'unresolved':
        return False
    if left['kind'] in ('reference', 'attribute'):
        return bool(left.get('resolved') and right.get('resolved') and left['resource_id'] == right['resource_id'])
    return left == right


def xml_nodes_equal(left: dict, right: dict) -> bool:
    if left.get('tag') != right.get('tag') or len(left.get('attrs', [])) != len(right.get('attrs', [])):
        return False
    right_attrs = {(ns, name): value for ns, name, value in right.get('attrs', [])}
    for ns, name, value in left.get('attrs', []):
        other = right_attrs.get((ns, name))
        if other is None or not xml_values_equal(value, other):
            return False
    left_children, right_children = left.get('children', []), right.get('children', [])
    if len(left_children) != len(right_children):
        return False
    for child, other in zip(left_children, right_children):
        if isinstance(child, dict) != isinstance(other, dict):
            return False
        if isinstance(child, dict):
            if not xml_nodes_equal(child, other):
                return False
        elif child != other:
            return False
    return True


def xml_tree_shape(node: dict) -> tuple:
    return (node['tag'], tuple((ns, name) for ns, name, _ in node['attrs']),
            tuple(xml_tree_shape(child) if isinstance(child, dict) else child for child in node['children']))


def _xml_name(strings: list[str], index: int, optional: bool = True) -> str | None:
    if optional and index == 0xffffffff:
        return None
    require(0 <= index < len(strings), 'Binary XML string index outside pool')
    return strings[index]


def parse_binary_xml(data: bytes, resource_ids: dict[str, dict] | None = None) -> dict:
    kind, header_size, size = chunk_header(data, 0)
    require(kind == 3 and header_size == 8 and size == len(data), 'Invalid binary XML header')
    strings, resource_map = None, None
    offset, node_count = header_size, 0
    root, stack, namespaces, attributes = None, [], [], []
    special_attributes = []
    while offset < size:
        chunk_kind, child_header, child_size = chunk_header(data, offset, size)
        end = offset + child_size
        if chunk_kind == 1:
            require(strings is None and root is None, 'Duplicate/misplaced binary XML string pool')
            strings = string_pool(data, offset, size)
        elif chunk_kind == 0x180:
            require(strings is not None and resource_map is None and root is None and child_header == 8,
                    'Invalid binary XML resource map')
            require((child_size - 8) % 4 == 0 and (child_size - 8) // 4 <= len(strings),
                    'Invalid binary XML resource map size')
            resource_map = list(struct.unpack_from(f'<{(child_size - 8) // 4}I', data, offset + 8))
        else:
            require(strings is not None and child_header == 16 and child_size >= 16,
                    'Invalid binary XML node header')
            if chunk_kind in (0x100, 0x101):
                require(child_size == 24, 'Invalid binary XML namespace chunk')
                prefix, uri = struct.unpack_from('<II', data, offset + 16)
                _xml_name(strings, prefix)
                _xml_name(strings, uri, False)
                if chunk_kind == 0x100:
                    namespaces.append((prefix, uri, len(stack)))
                else:
                    require(namespaces and namespaces[-1] == (prefix, uri, len(stack)),
                            'Unmatched binary XML namespace end')
                    namespaces.pop()
            elif chunk_kind == 0x102:
                require(child_size >= 36, 'Truncated binary XML element')
                namespace, name, attr_start, attr_size, attr_count, id_index, class_index, style_index = struct.unpack_from(
                    '<IIHHHHHH', data, offset + 16)
                require(attr_size == 20 and attr_start == 20 and max(id_index, class_index, style_index) <= attr_count,
                        'Invalid binary XML attribute layout')
                attributes_start = offset + 16 + attr_start
                require(attributes_start + attr_count * attr_size == end, 'Binary XML attributes outside element chunk')
                tag = (_xml_name(strings, namespace), _xml_name(strings, name, False))
                attrs, evidence, seen_attrs = [], [], set()
                for index in range(attr_count):
                    at = attributes_start + index * attr_size
                    attr_ns_index, attr_name_index, raw_index = struct.unpack_from('<III', data, at)
                    attr_ns = _xml_name(strings, attr_ns_index)
                    attr_name = _xml_name(strings, attr_name_index, False)
                    require((attr_ns, attr_name) not in seen_attrs, 'Duplicate binary XML attribute')
                    seen_attrs.add((attr_ns, attr_name))
                    typed = typed_value(data, at + 12, strings)
                    canonical = binary_xml_value(typed, strings, resource_ids, attr_name, attr_ns)
                    attrs.append((attr_ns, attr_name, canonical))
                    evidence.append({'namespace': attr_ns, 'name': attr_name,
                                     'name_resource_id': f'0x{resource_map[attr_name_index]:08x}'
                                         if resource_map is not None and attr_name_index < len(resource_map) else None,
                                     'typed_value': typed, 'raw_text': _xml_name(strings, raw_index),
                                     'normalized': canonical})
                element = {'tag': tag, 'attrs': sorted(attrs, key=lambda item: (item[0] or '', item[1])), 'children': []}
                if stack:
                    parent, parent_path = stack[-1]
                    path = parent_path + '/' + str(len(parent['children']))
                    parent['children'].append(element)
                else:
                    require(root is None, 'Multiple binary XML roots')
                    root, path = element, 'root'
                attributes.extend({'node_path': path, **row} for row in evidence)
                for role, namespace, slot in (('id', ANDROID_NS, id_index), ('class', None, class_index),
                                              ('style', None, style_index)):
                    expected_slot = next((i + 1 for i, (ns, name, _) in enumerate(attrs)
                                          if (ns, name) == (namespace, role)), 0)
                    special_attributes.append({'node_path': path, 'role': role, 'index': slot,
                                               'expected_index': expected_slot, 'matches': slot == expected_slot})
                stack.append((element, path))
                node_count += 1
            elif chunk_kind == 0x103:
                require(stack and child_size == 24, 'Unmatched/truncated binary XML end element')
                namespace, name = struct.unpack_from('<II', data, offset + 16)
                current, _ = stack.pop()
                require(current['tag'] == (_xml_name(strings, namespace), _xml_name(strings, name, False)),
                        'Binary XML element nesting mismatch')
            elif chunk_kind == 0x104:
                require(stack and child_size == 28, 'Invalid binary XML cdata')
                text_index = struct.unpack_from('<I', data, offset + 16)[0]
                text = _xml_name(strings, text_index, False)
                typed = typed_value(data, offset + 20, strings)
                require(typed['type'] == 3, 'Unsupported binary XML cdata typed value')
                require(strings[typed['data']] == text, 'Binary XML cdata string differs from typed value')
                children = stack[-1][0]['children']
                if children and isinstance(children[-1], str):
                    children[-1] += text
                else:
                    children.append(text)
            else:
                raise ValueError(f'Unsupported binary XML chunk: 0x{chunk_kind:04x}')
        offset = end
    require(strings is not None and root is not None and not stack and not namespaces, 'Incomplete binary XML tree')
    return {'root': root, 'string_count': len(strings), 'node_count': node_count, 'attributes': attributes,
            'special_attribute_checks': special_attributes,
            'unresolved_framework_references': sum(row['normalized'].get('unresolved_framework', False) for row in attributes),
            'unresolved_references': sum(row['normalized'].get('unresolved_reference', False) for row in attributes)}


def parse_text_xml(data: bytes, resource_ids: dict[str, dict] | None = None,
                   expected_root: dict | None = None) -> dict:
    root_element = ET.fromstring(data)
    attributes = []

    def split_name(name: str) -> tuple[str | None, str]:
        return tuple(name[1:].split('}', 1)) if name.startswith('{') else (None, name)

    def convert(element: ET.Element, path: str, expected: dict | None) -> dict:
        attrs = []
        expected_attrs = {(ns, name): value for ns, name, value in expected['attrs']} if expected else {}
        for key, value in element.attrib.items():
            attr_ns, attr_name = split_name(key)
            expected_kind = expected_attrs.get((attr_ns, attr_name), {}).get('kind')
            canonical = text_xml_value(value, resource_ids, attr_name, attr_ns, expected_kind)
            attrs.append((attr_ns, attr_name, canonical))
            attributes.append({'node_path': path, 'namespace': attr_ns, 'name': attr_name,
                               'text': value, 'normalized': canonical})
        children = []
        expected_children = expected['children'] if expected else []

        def append_text(text: str | None) -> None:
            index = len(children)
            expected_text = index < len(expected_children) and isinstance(expected_children[index], str)
            if text and (text.strip() or expected_text):
                children.append(decoded_xml_string(text))

        append_text(element.text)
        for child in list(element):
            index = len(children)
            child_expected = expected_children[index] if index < len(expected_children) else None
            children.append(convert(child, path + '/' + str(index), child_expected if isinstance(child_expected, dict) else None))
            append_text(child.tail)
        return {'tag': split_name(element.tag), 'attrs': sorted(attrs, key=lambda item: (item[0] or '', item[1])), 'children': children}

    root = convert(root_element, 'root', expected_root)
    return {'root': root, 'node_count': sum(1 for _ in root_element.iter()), 'attributes': attributes,
            'unresolved_framework_references': sum(row['normalized'].get('unresolved_framework', False) for row in attributes),
            'unresolved_references': sum(row['normalized'].get('unresolved_reference', False) for row in attributes)}


def xml_attribute_name_identity(row: dict, resource_ids: dict[str, dict] | None) -> dict:
    resource_id, name, namespace = row['name_resource_id'], row['name'], row['namespace']
    if namespace == ANDROID_NS:
        expected = FRAMEWORK_XML_ATTRIBUTE_IDS.get(name)
        if expected is None or resource_id in (None, '0x00000000'):
            return {'status': 'unresolved', 'expected_id': expected, 'actual_id': resource_id,
                    'reason': 'Android attribute requires an independently known name/ID and resource map'}
        return {'status': 'equal' if expected == resource_id else 'different',
                'expected_id': expected, 'actual_id': resource_id}
    if resource_id in (None, '0x00000000'):
        return {'status': 'not_compiled_resource_attribute', 'actual_id': resource_id}
    identity = (resource_ids or {}).get(resource_id)
    if identity is None:
        return {'status': 'unresolved', 'actual_id': resource_id, 'reason': 'Unresolved attribute resource map ID'}
    return {'status': 'equal' if identity['type'] == 'attr' and identity['name'] == name else 'different',
            'actual_id': resource_id, 'resource': identity}


def compare_binary_xml(original: bytes, decoded: bytes,
                       resource_ids: dict[str, dict] | None = None, *, strict_resource_map: bool = False) -> dict:
    binary = parse_binary_xml(original, resource_ids)
    text = parse_text_xml(decoded, resource_ids, binary['root'])
    text_attrs = {(r['node_path'], r['namespace'], r['name']): r for r in text['attributes']}
    checks = []
    for row in binary['attributes']:
        other = text_attrs.pop((row['node_path'], row['namespace'], row['name']), None)
        equal = other is not None and xml_values_equal(row['normalized'], other['normalized'])
        unresolved = (row['normalized'].get('unresolved_reference') or row['normalized']['kind'] == 'unresolved'
                      or (other and (other['normalized'].get('unresolved_reference') or other['normalized']['kind'] == 'unresolved')))
        name_identity = xml_attribute_name_identity(row, resource_ids)
        known_different = other is None
        if other:
            left, right = row['normalized'], other['normalized']
            if left['kind'] != right['kind']:
                known_different = 'unresolved' not in (left['kind'], right['kind'])
            elif left['kind'] in ('reference', 'attribute'):
                known_different = bool(left.get('resource_id') and right.get('resource_id')
                                       and left['resource_id'] != right['resource_id'])
            elif left['kind'] != 'unresolved':
                known_different = not equal
        if strict_resource_map and name_identity['status'] not in ('equal', 'not_compiled_resource_attribute'):
            equal = False
            unresolved = unresolved or name_identity['status'] == 'unresolved'
            known_different = known_different or name_identity['status'] == 'different'
        checks.append({**row, 'decoded_text': other['text'] if other else None,
                       'decoded_normalized': other['normalized'] if other else None, 'name_identity': name_identity,
                       'status': 'equal' if equal else ('different' if known_different or not unresolved else 'unresolved')})
    for row in text_attrs.values():
        checks.append({'node_path': row['node_path'], 'namespace': row['namespace'], 'name': row['name'],
                       'decoded_text': row['text'], 'decoded_normalized': row['normalized'], 'status': 'extra_decoded_attribute'})
    tree_equal = xml_nodes_equal(binary['root'], text['root'])
    identity_verified = all(row.get('name_identity', {}).get('status') in ('equal', 'not_compiled_resource_attribute') for row in checks)
    special_verified = all(row['matches'] for row in binary['special_attribute_checks'])
    equal = tree_equal and ((identity_verified and special_verified) if strict_resource_map else True)
    shape_equal = xml_tree_shape(binary['root']) == xml_tree_shape(text['root'])
    different = (not shape_equal or (strict_resource_map and not special_verified)
                 or any(row['status'] not in ('equal', 'unresolved') for row in checks))
    status = 'equal' if equal else ('different' if different else 'unresolved')
    return {'semantic_equal': equal, 'normalized_tree_equal': tree_equal, 'tree_structure_equal': shape_equal,
            'strict_resource_map': strict_resource_map, 'resource_map_identity_verified': identity_verified,
            'special_attribute_indices_verified': special_verified, 'special_attribute_checks': binary['special_attribute_checks'],
            'binary_normalized_tree_sha256': sha256(json.dumps(binary['root'], ensure_ascii=False, sort_keys=True).encode('utf-8')),
            'decoded_normalized_tree_sha256': sha256(json.dumps(text['root'], ensure_ascii=False, sort_keys=True).encode('utf-8')),
            'resource_map_attributes_checked': sum(row.get('name_identity', {}).get('status') != 'not_compiled_resource_attribute' for row in checks),
            'non_resource_attributes': sum(row.get('name_identity', {}).get('status') == 'not_compiled_resource_attribute' for row in checks),
            'status': status,
            'binary_node_count': binary['node_count'], 'decoded_node_count': text['node_count'],
            'binary_string_count': binary['string_count'], 'attribute_count': len(binary['attributes']),
            'attribute_checks': checks,
            'unresolved_framework_references': binary['unresolved_framework_references'] + text['unresolved_framework_references'],
            'unresolved_references': binary['unresolved_references'] + text['unresolved_references'],
            'comparison': 'XML tree/order, namespace URI and typed attribute identities/values; exact strings and float32 numeric values; formatting-only inter-element whitespace ignored'}


def decoded_relative_path(record: dict) -> PurePosixPath:
    config = bytearray.fromhex(record['config_hex'])
    require(len(config) >= 28, 'Truncated mapping configuration')
    config[:4] = b'\0' * 4
    config[14:16] = b'\0' * 2
    config[24:26] = b'\0' * 2
    require(not any(config), 'Unimplemented qualifier: refusing to guess resource path')
    require(record['density'] in DENSITIES, 'Unimplemented density qualifier')
    require('/' not in record['name'] and '\\' not in record['name'] and record['name'] not in ('', '.', '..'),
            'Unsafe resource key')
    require(record['type'] and record['type'].isalnum(), 'Unsafe resource type')
    folder = record['type']
    if DENSITIES[record['density']]:
        folder += '-' + DENSITIES[record['density']]
    if record['sdk']:
        folder += '-v' + str(record['sdk'])
    member = record['apk_member']
    suffix = '.9.png' if member.endswith('.9.png') else PurePosixPath(member).suffix
    return PurePosixPath('res', folder, record['name'] + suffix)


def png_chunks(data: bytes) -> list[tuple[str, bytes]]:
    require(data.startswith(PNG_SIGNATURE), 'Invalid PNG signature')
    offset = 8
    result = []
    while offset < len(data):
        require(offset + 12 <= len(data), 'Truncated PNG chunk')
        size = struct.unpack_from('>I', data, offset)[0]
        require(size <= len(data) - offset - 12, 'PNG chunk outside file')
        kind = data[offset + 4:offset + 8]
        payload = data[offset + 8:offset + 8 + size]
        crc = struct.unpack_from('>I', data, offset + 8 + size)[0]
        require(zlib.crc32(kind + payload) & 0xffffffff == crc, f'PNG CRC mismatch: {kind!r}')
        result.append((kind.decode('ascii'), payload))
        offset += size + 12
        if kind == b'IEND':
            require(size == 0 and offset == len(data), 'Invalid PNG end/trailing data')
            break
    require(result and result[0][0] == 'IHDR' and len(result[0][1]) == 13
            and result[-1][0] == 'IEND', 'Missing PNG header/end')
    names = [name for name, _ in result]
    require(names.count('IHDR') == names.count('IEND') == 1 and 'IDAT' in names,
            'Invalid PNG critical chunk counts')
    for name in ('npTc', 'npOl'):
        require(names.count(name) <= 1, f'Duplicate PNG {name} chunk')
    return result


def parse_nptc(data: bytes, width: int, height: int) -> dict:
    require(len(data) >= 32, 'Truncated npTc')
    serialized, nx, ny, colors_count = struct.unpack_from('4B', data)
    require(nx > 0 and ny > 0 and nx % 2 == ny % 2 == 0, 'Invalid npTc stretch counts')
    require(len(data) == 32 + 4 * (nx + ny + colors_count), 'npTc arrays outside chunk')
    x = list(struct.unpack_from(f'>{nx}I', data, 32))
    y = list(struct.unpack_from(f'>{ny}I', data, 32 + nx * 4))
    for axis, bound in ((x, width), (y, height)):
        require(axis == sorted(set(axis)) and axis[-1] <= bound, 'Invalid npTc stretch divisions')
    padding = list(struct.unpack_from('>4I', data, 12))
    require(padding[0] + padding[1] <= width and padding[2] + padding[3] <= height,
            'npTc padding exceeds image')
    colors = struct.unpack_from(f'>{colors_count}I', data, 32 + (nx + ny) * 4)
    return {'serialized_flag': serialized, 'x_divs': x, 'y_divs': y,
            'padding_left_right_top_bottom': padding, 'color_count': colors_count,
            'colors_hex': [f'0x{x:08x}' for x in colors]}


def marker_bounds(pixels: list[tuple[int, int, int, int]]) -> list[int]:
    result = []
    inside = False
    for index, pixel in enumerate(pixels):
        on = pixel == (0, 0, 0, 255)
        if inside != on:
            result.append(index)
            inside = on
    if inside:
        result.append(len(pixels))
    return result


def compare_image(original: bytes, decoded: bytes, is_ninepatch: bool) -> dict:
    from PIL import Image
    original_chunks = png_chunks(original) if original.startswith(PNG_SIGNATURE) else []
    decoded_chunks = png_chunks(decoded) if decoded.startswith(PNG_SIGNATURE) else []
    with Image.open(io.BytesIO(original)) as image:
        source = image.convert('RGBA')
    with Image.open(io.BytesIO(decoded)) as image:
        target = image.convert('RGBA')
    width, height = source.size
    inner = target.crop((1, 1, target.width - 1, target.height - 1)) if is_ninepatch else target
    equal = source.size == inner.size and source.tobytes() == inner.tobytes()
    result = {'original_dimensions': list(source.size), 'decoded_dimensions': list(target.size),
              'rgba_dimensions_equal': source.size == inner.size, 'rgba_pixels_equal': equal,
              'original_rgba_sha256': sha256(source.tobytes()),
              'decoded_content_rgba_sha256': sha256(inner.tobytes()),
              'resampling_performed': False}
    if not is_ninepatch:
        return result
    require(original_chunks and decoded_chunks, 'NinePatch is not PNG')
    require(target.size == (width + 2, height + 2), 'NinePatch decoded image lacks one-pixel border')
    source_map = dict(original_chunks)
    require('npTc' in source_map, 'Original NinePatch lacks npTc')
    nptc = parse_nptc(source_map['npTc'], width, height)
    top = [target.getpixel((x + 1, 0)) for x in range(width)]
    bottom = [target.getpixel((x + 1, height + 1)) for x in range(width)]
    left = [target.getpixel((0, y + 1)) for y in range(height)]
    right = [target.getpixel((width + 1, y + 1)) for y in range(height)]
    corners = [target.getpixel(p) for p in ((0, 0), (0, height + 1), (width + 1, 0), (width + 1, height + 1))]
    xb, yb, pbx, pby = map(marker_bounds, (top, left, bottom, right))
    padding = [pbx[0], width - pbx[-1], pby[0], height - pby[-1]] if len(pbx) == len(pby) == 2 else None
    all_border = top + bottom + left + right + corners
    border_valid = all(pixel in ((0, 0, 0, 255), (0, 0, 0, 0)) for pixel in all_border)
    result.update({'crop_border_pixels_per_side': 1, 'npTc': nptc,
                   'top_border_x_divs': xb, 'left_border_y_divs': yb,
                   'bottom_border_content_intervals': pbx, 'right_border_content_intervals': pby,
                   'border_padding_left_right_top_bottom': padding,
                   'stretch_x_equal': nptc['x_divs'] == xb, 'stretch_y_equal': nptc['y_divs'] == yb,
                   'padding_equal': nptc['padding_left_right_top_bottom'] == padding,
                   'border_only_opaque_black_or_transparent': border_valid,
                   'corners_transparent': all(p == (0, 0, 0, 0) for p in corners),
                   'border_rgba_colors': [list(p) for p in sorted(set(all_border))],
                   'original_png_chunks': [{'type': n, 'size': len(d)} for n, d in original_chunks],
                   'decoded_png_chunks': [{'type': n, 'size': len(d)} for n, d in decoded_chunks],
                   'png_crc_verified_both_files': True,
                   'npOl_hex': source_map['npOl'].hex() if 'npOl' in source_map else None,
                   'compiled_chunk_roundtrip_verified': False})
    return result


def check_public_identities(identities: list[dict], public_data: bytes) -> list[dict]:
    root = ET.fromstring(public_data)
    public = {}
    for element in root.findall('public'):
        rid = f"0x{int(element.attrib['id'], 16):08x}"
        require(rid not in public, f'Duplicate public resource ID: {rid}')
        public[rid] = {'type': element.attrib['type'], 'name': element.attrib['name']}
    expected_ids = {r['id'] for r in identities}
    require(set(public) == expected_ids, 'public.xml resource ID set differs from table')
    return [{**r, 'decoded_public_type': public[r['id']]['type'], 'decoded_public_name': public[r['id']]['name'],
             'matches': (r['type'], r['name']) == (public[r['id']]['type'], public[r['id']]['name'])}
            for r in identities]


def resource_table_value_evidence(table: dict) -> dict:
    """Keep every parsed variant while sharing repeated identities/config bytes."""
    configurations = sorted({row['config_hex'] for row in table['resource_values']})
    config_ids = {value: index for index, value in enumerate(configurations)}
    variants = []
    reference_checks = []
    bag_parent_checks, bag_map_name_checks = [], []
    resource_ids = {row['id']: row for row in table['resource_identities']}
    for row in table['resource_values']:
        config_id = config_ids[row['config_hex']]
        if row['kind'] == 'complex':
            parent = row['parent_id']
            bag_parent_checks.append({'id': row['id'], 'configuration_index': config_id, 'parent_id': parent,
                                      'identity': reference_value('reference', parent, resource_ids)
                                                  if parent != '0x00000000' else None})
            for index, item in enumerate(row['maps']):
                bag_map_name_checks.append({'id': row['id'], 'configuration_index': config_id, 'map_index': index,
                                            'name_id': item['name_id'],
                                            'identity': ({'kind': 'attribute_metadata', 'name': 'ATTR_TYPE', 'resolved': True}
                                                         if row['type'] == 'attr' and item['name_id'] == '0x01000000'
                                                         else reference_value('reference', item['name_id'], resource_ids))})
        variant = {key: value for key, value in row.items()
                   if key not in ('type', 'name', 'density', 'sdk', 'config_hex')}
        variant['configuration_index'] = config_id
        variants.append(variant)
        values = [row['value']] if row['kind'] == 'simple' else [item['value'] for item in row['maps']]
        for index, value in enumerate(values):
            if value['type'] in (1, 2):
                reference_checks.append({'id': row['id'], 'configuration_index': config_id,
                                         'map_index': index if row['kind'] == 'complex' else None,
                                         'value': value})
    simple = sum(row['kind'] == 'simple' for row in variants)
    maps = sum(len(row.get('maps', [])) for row in variants)
    require(len(variants) == table['entry_variants'], 'Parsed variant coverage mismatch')
    require(simple + maps == sum(table['value_type_counts'].values()), 'Parsed typed value coverage mismatch')
    return {
        'status': 'parsed_not_compared_to_decoded_values',
        'simple_entry_variants': simple, 'complex_entry_variants': len(variants) - simple,
        'complex_map_values': maps, 'typed_value_count': simple + maps,
        'value_type_counts': table['value_type_counts'],
        'all_variants_parsed': True, 'all_values_compared_to_decoded_values': False,
        'unresolved_framework_value_references': sum(row['value'].get('unresolved_framework', False) for row in reference_checks),
        'unresolved_value_references': sum(row['value'].get('unresolved_reference', False) for row in reference_checks),
        'reference_checks': reference_checks,
        'bag_parent_checks': bag_parent_checks, 'bag_map_name_checks': bag_map_name_checks,
        'unresolved_framework_bag_parents': sum(row['identity'].get('unresolved_framework', False)
                                               for row in bag_parent_checks if row['identity']),
        'unresolved_framework_map_names': sum(row['identity'].get('unresolved_framework', False)
                                             for row in bag_map_name_checks),
        'complex_entries_by_type': dict(sorted(Counter(row['type'] for row in table['resource_values']
                                                       if row['kind'] == 'complex').items())),
        'identities': table['resource_identities'],
        'configurations': [{'index': index, 'config_hex': value} for index, value in enumerate(configurations)],
        'variants': variants,
        'global_string_pool': table['global_string_pool'],
        'unhandled_package_chunks': table['unhandled_package_chunks'],
        'boundary': 'Raw typed words, exact string text, signed/complex numbers, bag parents and ordered maps are parsed. No comparison with decoded values*/XML, style inheritance evaluation, Android framework value dereference, compiled chunk roundtrip or runtime rendering is claimed.'}


def decoded_values_paths(decoded_root: Path) -> dict[str, Path]:
    """Inventory all actual values XML, independently of table resource names."""
    root = extended(decoded_root)
    return {path.relative_to(root).as_posix(): path
            for path in sorted((root / 'res').glob('values*/*.xml')) if path.is_file()}


def verify_resources(apk: Path, decoded_root: Path, inventory_path: Path,
                     expected_sha256: str = EXPECTED_APK_SHA256) -> dict:
    require(expected_sha256.lower() == EXPECTED_APK_SHA256, 'This verifier is pinned to the designated original APK')
    before = file_sha256(apk)
    require(before == expected_sha256.lower(), 'APK SHA-256 does not match designated original; no parsing performed')
    inventory_data = extended(inventory_path).read_bytes()
    inventory = json.loads(inventory_data)
    require(inventory['artifact_sha256'] == before and inventory['artifact_size'] == extended(apk).stat().st_size,
            'Binary inventory describes another input')
    inventory_entries = {r['path']: r for r in inventory['entries']}
    require(len(inventory_entries) == len(inventory['entries']), 'Duplicate paths in binary inventory')
    public_path = decoded_root / 'res/values/public.xml'
    public_before = file_sha256(public_path)
    values_paths = decoded_values_paths(decoded_root)
    require('res/values/public.xml' in values_paths, 'Missing values/public.xml in decoded inputs')
    decoded_paths = {**values_paths, 'AndroidManifest.xml': decoded_root / 'AndroidManifest.xml',
                     'apktool.yml': decoded_root / 'apktool.yml'}
    decoded_inputs = {name: extended(path).read_bytes() for name, path in sorted(decoded_paths.items())}
    input_hashes = {name: sha256(data) for name, data in decoded_inputs.items()}
    require(input_hashes['res/values/public.xml'] == public_before, 'public.xml changed while reading')
    members, mappings, xml_checks = [], [], []
    with zipfile.ZipFile(extended(apk), 'r') as archive:
        infos = archive.infolist()
        require(len({i.filename for i in infos}) == len(infos), 'Duplicate APK ZIP member names')
        for info in infos:
            safe_member(info.filename)
        names = {i.filename for i in infos if not i.is_dir() and i.filename.startswith('res/')}
        selected = names | {'resources.arsc'}
        expected_names = {n for n in inventory_entries if n.startswith('res/') or n == 'resources.arsc'}
        require(selected == expected_names, 'Resource ZIP members differ from binary inventory')
        contents = {}
        for name in sorted(selected | {'AndroidManifest.xml'}):
            info = archive.getinfo(name)
            require(info.file_size <= MAX_MEMBER_BYTES, 'Resource member exceeds memory bound')
            data = archive.read(info)
            contents[name] = data
            baseline = inventory_entries[name]
            matches = len(data) == baseline['size'] and sha256(data) == baseline['sha256']
            require(matches, f'Resource member differs from binary inventory: {name}')
            member_check = {'apk_member': name, 'size': len(data), 'sha256': sha256(data),
                            'inventory_size': baseline['size'], 'inventory_sha256': baseline['sha256'],
                            'matches_inventory': matches}
            if name == 'AndroidManifest.xml':
                manifest_member_check = member_check
            else:
                members.append(member_check)
        table = parse_resource_table(contents['resources.arsc'])
        resource_ids = {r['id']: r for r in table['resource_identities']}
        public_checks = check_public_identities(table['resource_identities'], decoded_inputs['res/values/public.xml'])
        verifier = sys.modules[__name__]
        values_comparison = compare_values(table, {name: decoded_inputs[name] for name in values_paths}, verifier)
        manifest_comparison = compare_manifest_xml(contents['AndroidManifest.xml'],
                                                   decoded_inputs['AndroidManifest.xml'], decoded_inputs['apktool.yml'],
                                                   resource_ids, verifier)
        manifest_comparison['original_member_inventory_check'] = manifest_member_check
        require({r['apk_member'] for r in table['file_records']} == names, 'Resource table file paths differ from res ZIP members')
        for record in table['file_records']:
            relative = decoded_relative_path(record)
            target = decoded_root.joinpath(*relative.parts)
            data = extended(target).read_bytes()
            raw = contents[record['apk_member']]
            item = {**record, 'decoded_path': str(relative), 'original_size': len(raw), 'decoded_size': len(data),
                    'original_member_sha256': sha256(raw), 'decoded_file_sha256': sha256(data), 'bytes_equal': raw == data}
            if record['apk_member'].endswith(('.png', '.webp')):
                item['image'] = compare_image(raw, data, record['apk_member'].endswith('.9.png'))
            elif record['apk_member'].endswith('.xml'):
                check = compare_binary_xml(raw, data, resource_ids, strict_resource_map=True)
                xml_checks.append({**{key: item[key] for key in ('apk_member', 'id', 'decoded_path',
                                                                 'original_member_sha256', 'decoded_file_sha256')}, **check})
                item['xml_status'] = check['status']
            mappings.append(item)
    require(len({r['decoded_path'] for r in mappings}) == len(mappings), 'File mappings are not one-to-one')
    ninepatches = [{**{key: row[key] for key in ('apk_member', 'id', 'type', 'name', 'density', 'sdk', 'decoded_path',
                                                   'original_member_sha256', 'decoded_file_sha256')}, **row['image']}
                   for row in mappings if row['apk_member'].endswith('.9.png')]
    after = file_sha256(apk)
    require(before == after and public_before == file_sha256(public_path), 'Source APK/public.xml changed during verification')
    require(sha256(inventory_data) == file_sha256(inventory_path), 'Binary inventory changed during verification')
    require(set(values_paths) == set(decoded_values_paths(decoded_root)), 'Decoded values file set changed during verification')
    input_hashes_after = {name: file_sha256(decoded_paths[name]) for name in input_hashes}
    require(input_hashes_after == input_hashes, 'Decoded values/Manifest/metadata changed during verification')
    require(all(file_sha256(decoded_root.joinpath(*PurePosixPath(row['decoded_path']).parts)) == row['decoded_file_sha256']
                for row in mappings), 'Decoded resource changed during verification')
    image_rows = [row for row in mappings if 'image' in row]
    public_matches = sum(r['matches'] for r in public_checks)
    nine_keys = ('rgba_pixels_equal', 'stretch_x_equal', 'stretch_y_equal', 'padding_equal',
                 'border_only_opaque_black_or_transparent', 'corners_transparent', 'png_crc_verified_both_files')
    legacy_passed = public_matches == len(public_checks) and all(r['image']['rgba_pixels_equal'] for r in image_rows)
    legacy_passed = legacy_passed and all(all(row[key] for key in nine_keys) for row in ninepatches)
    xml_equal = sum(row['semantic_equal'] for row in xml_checks)
    xml_total = sum(row['apk_member'].endswith('.xml') for row in mappings)
    all_xml_equal = bool(xml_total) and len(xml_checks) == xml_total and xml_equal == xml_total
    unresolved_xml = sum(row['status'] == 'unresolved' for row in xml_checks)
    value_evidence = resource_table_value_evidence(table)
    xml_different = sum(row['status'] == 'different' for row in xml_checks)
    values_summary = values_comparison['summary']
    non_file_values_equal = (values_comparison['status'] == 'passed'
                            and values_summary['equal'] == values_summary['non_file_variants'])
    excluded_files = {(row['id'], row['config_hex']) for row in values_comparison['variant_checks']
                      if row['status'] == 'excluded_file'}
    mapped_files = {(row['id'], row['config_hex']) for row in mappings}
    require(excluded_files == mapped_files, 'Values/file-resource variant partition mismatch')
    files_accounted_for = (values_summary['file_variants_excluded'] == len(mappings)
                           and legacy_passed and all_xml_equal)
    all_values_accounted_for = non_file_values_equal and files_accounted_for
    value_evidence.update({
        'status': 'statically_compared' if all_values_accounted_for else values_comparison['status'],
        'all_values_compared_to_decoded_values': all_values_accounted_for,
        'all_non_file_values_compared_to_decoded_values': non_file_values_equal,
        'file_backed_variants_verified_by_member_checks': files_accounted_for,
        'non_file_entry_variants': values_summary['non_file_variants'],
        'file_backed_entry_variants': values_summary['file_variants_excluded'],
        'comparison_scope': 'Non-file variants compare directly to values XML; file-path strings are separately accounted for by the existing resource member mapping/image/compiled XML checks, not treated as values declarations.',
        'boundary': 'All raw variants and payloads are preserved. Equality is limited to explicit typed values, exact strings, supported configuration profiles, independently known reference identities, bag parents and ordered maps. Style inheritance, framework value dereference, compiled serialization and runtime rendering are not evaluated.'})
    manifest_equal = manifest_comparison['status'] == 'equal' and manifest_comparison['semantic_equal']
    check_results = {
        'legacy_mapping_images_ninepatch': 'passed' if legacy_passed else 'failed',
        'binary_xml_normalization': 'passed' if all_xml_equal else ('failed' if xml_different else 'incomplete'),
        'resource_values_against_decoded_values': values_comparison['status'],
        'manifest_combined_representation': 'passed' if manifest_equal else ('failed' if manifest_comparison['status'] == 'different' else 'incomplete')}
    result = ('failed' if 'failed' in check_results.values() else
              ('passed' if all(status == 'passed' for status in check_results.values()) else 'incomplete'))
    # Share table configuration indices rather than repeating raw bytes per check.
    config_indices = {row['config_hex']: row['index'] for row in value_evidence['configurations']}
    comparison_profiles = {}
    for row in values_comparison['variant_checks']:
        config_hex = row.pop('config_hex', None)
        if config_hex is not None:
            index = config_indices[config_hex]
            row['configuration_index'] = index
            if 'profile' in row:
                profile = {'configuration_index': index, 'profile': row.pop('profile'),
                           'files': row.pop('files', [])}
                require(index not in comparison_profiles or comparison_profiles[index] == profile,
                        'Conflicting decoded values configuration profiles')
                comparison_profiles[index] = profile
    values_comparison['configuration_profiles'] = [comparison_profiles[index] for index in sorted(comparison_profiles)]
    values_comparison['configuration_source'] = 'resource_table.value_evidence.configurations'
    values_comparison['boundary'] = ('All non-file table variants and every decoded values declaration are accounted for. Public declarations are independently checked. File-backed variants are explicitly excluded and checked by resource_mappings, not missing values. Unknown configurations, syntax or identities cannot pass. No inherited style/framework value evaluation or runtime claim.')
    import PIL
    return {
        'schema_version': 3, 'result': result,
        'scope': 'Static member/identity mapping, image pixels/NinePatch markers, compiled res XML, all non-file values XML and Manifest+apktool scalar comparison; no extraction/build/runtime execution, style inheritance or framework value evaluation.',
        'check_results': check_results,
        'input': {'apk_name': apk.name, 'apk_size': extended(apk).stat().st_size, 'apk_sha256_before': before,
                  'apk_sha256_after': after, 'expected_apk_sha256': expected_sha256, 'source_unchanged': before == after,
                  'inventory': 'evidence/apk-inventory.json', 'inventory_sha256': sha256(inventory_data),
                  'decoded_root': 'rebuild/apktool', 'decoded_public_xml_sha256': public_before,
                  'decoded_mapped_resources_unchanged': True,
                  'decoded_values_manifest_metadata_unchanged': True, 'decoded_values_file_set_unchanged': True,
                  'decoded_input_sha256_before': input_hashes, 'decoded_input_sha256_after': input_hashes_after},
        'dependencies': {'python': platform.python_version(), 'pillow': PIL.__version__},
        'reproduce': {'command': 'python -B tools/verify_resources.py <original.apk> --expected-sha256 ' + EXPECTED_APK_SHA256,
                      'optional_report_argument': '--output <report.json>', 'dependency': 'Python 3.11+ and Pillow',
                      'writes_without_output_argument': False, 'apk_members_extracted': False},
        'summary': {'resource_members_checked': len(members), 'resource_members_inventory_hash_matches': len(members),
                    'apk_res_members': len(names), 'resource_table_file_records': len(mappings),
                    'unique_decoded_files_mapped': len({r['decoded_path'] for r in mappings}),
                    'public_ids': len(public_checks), 'public_id_type_name_matches': public_matches,
                    'typed_entry_variants': table['entry_variants'], 'unique_configurations': table['unique_configuration_count'],
                    'simple_entry_variants_parsed': value_evidence['simple_entry_variants'],
                    'complex_entry_variants_parsed': value_evidence['complex_entry_variants'],
                    'complex_map_values_parsed': value_evidence['complex_map_values'],
                    'typed_values_parsed': value_evidence['typed_value_count'],
                    'values_xml_files_read': len(values_paths),
                    'values_non_file_variants': values_summary['non_file_variants'],
                    'values_equal': values_summary['equal'], 'values_different': values_summary['different'],
                    'values_unresolved': values_summary['unresolved'],
                    'values_file_variants_excluded': values_summary['file_variants_excluded'],
                    'values_decoded_declarations': values_summary['decoded_entries'],
                    'values_source_issues': values_summary['source_issues'],
                    'manifest_nodes_compared': manifest_comparison['binary_node_count'],
                    'manifest_attributes_compared': manifest_comparison['attribute_count'],
                    'manifest_compiled_attribute_identities_checked': manifest_comparison['resource_map_attributes_checked'],
                    'manifest_non_resource_attributes': manifest_comparison['non_resource_attributes'],
                    'manifest_metadata_fields_checked': len(manifest_comparison['normalization']['field_sources']),
                    'manifest_metadata_fields_injected': manifest_comparison['normalization']['injected_field_count'],
                    'ordinary_images_member_sha_equal': sum(r['bytes_equal'] for r in image_rows if not r['apk_member'].endswith('.9.png')),
                    'binary_xml_files_mapped': xml_total, 'binary_xml_files_compared': len(xml_checks),
                    'binary_xml_semantic_equal': xml_equal, 'binary_xml_unresolved': unresolved_xml,
                    'binary_xml_different': sum(row['status'] == 'different' for row in xml_checks),
                    'binary_xml_attributes_checked': sum(row['attribute_count'] for row in xml_checks),
                    'binary_xml_resource_map_identities_verified': sum(row['resource_map_identity_verified'] for row in xml_checks),
                    'binary_xml_compiled_attribute_identities_checked': sum(row['resource_map_attributes_checked'] for row in xml_checks),
                    'binary_xml_non_resource_attributes': sum(row['non_resource_attributes'] for row in xml_checks),
                    'binary_xml_special_attribute_checks': sum(len(row['special_attribute_checks']) for row in xml_checks),
                    'binary_xml_special_attribute_indices_verified': sum(row['special_attribute_indices_verified'] for row in xml_checks),
                    'binary_xml_unresolved_framework_references': sum(row['unresolved_framework_references'] for row in xml_checks),
                    'ninepatch_count': len(ninepatches),
                    **{'ninepatch_' + key: sum(r[key] for r in ninepatches) for key in nine_keys},
                    'ninepatch_png_files_crc_verified': len(ninepatches) * 2},
        'resource_table': {'packages': table['packages'], 'type_chunk_flags': table['type_chunk_flags'],
                          'resources_arsc_sha256': sha256(contents['resources.arsc']), 'value_evidence': value_evidence},
        'xml_normalization': {'framework_symbol_source': FRAMEWORK_SYMBOL_SOURCE,
                              'framework_symbols': [{'id': key, 'type': value[0], 'name': value[1]}
                                                    for key, value in sorted(FRAMEWORK_RESOURCES.items())],
                              'framework_attribute_ids': FRAMEWORK_XML_ATTRIBUTE_IDS,
                              'enum_attributes': ENUM_ATTRIBUTES, 'flag_attributes': FLAG_ATTRIBUTES,
                              'checks': xml_checks,
                              'boundary': 'Compiled attribute IDs are independently checked; attributes without a compiled ID outside the Android namespace are compared by literal namespace/local name and counted separately. Only string-typed CDATA is supported. Finite framework symbol identities only; no framework value dereference. Unknown symbols/IDs and unsupported enum/flag names cannot compare equal. Resource-table values*/XML and AndroidManifest.xml are outside these compiled res/*.xml checks.'},
        'values_comparison': values_comparison, 'manifest_comparison': manifest_comparison,
        'member_inventory_checks': members, 'public_id_checks': public_checks,
        'resource_mappings': mappings, 'ninepatch_checks': ninepatches,
        'remaining_uncertainties': {
            'binary_xml_content_normalization_verified': all_xml_equal,
            'all_resource_table_values_and_bags_verified_against_decoded_values': all_values_accounted_for,
            'all_non_file_table_variants_verified_against_values_xml': non_file_values_equal,
            'file_backed_variants_accounted_for_separately': files_accounted_for,
            'framework_resource_values_dereferenced': False,
            'manifest_binary_xml_normalization_verified': manifest_equal,
            'manifest_verification_representation': 'decoded AndroidManifest.xml plus four observed apktool.yml SDK/version scalars',
            'style_inheritance_evaluated': False,
            'ninepatch_compiled_chunk_roundtrip_verified': False,
            'android_runtime_rendering_verified': False,
            'cross_density_resampling_verified': False,
            'note': 'Static coverage compares explicit non-file values/bags and Manifest+sidecar scalars; file-path variants use separate member checks. These results do not evaluate inherited styles, framework values, compiled npTc/npOl bytes or Android runtime equivalence.'}
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('apk', type=Path)
    parser.add_argument('--expected-sha256', default=EXPECTED_APK_SHA256)
    parser.add_argument('--decoded-root', type=Path, default=ROOT / 'rebuild/apktool')
    parser.add_argument('--inventory', type=Path, default=ROOT / 'evidence/apk-inventory.json')
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    try:
        if args.output:
            target = args.output.resolve()
            require(target not in (args.apk.resolve(), args.inventory.resolve())
                    and not target.is_relative_to(args.decoded_root.resolve()), 'Report must not overwrite input evidence or decoded resources')
        report = verify_resources(args.apk, args.decoded_root, args.inventory, args.expected_sha256)
        text = json.dumps(report, ensure_ascii=False, indent=2) + '\n'
        if args.output:
            extended(args.output).write_text(text, encoding='utf-8', newline='\n')
            print(json.dumps({'result': report['result'], 'output': args.output.name, 'summary': report['summary']}, ensure_ascii=False))
        else:
            print(text)
        return 0 if report['result'] == 'passed' else 1
    except (OSError, ValueError, KeyError, OverflowError, struct.error, ET.ParseError, zipfile.BadZipFile, ImportError) as error:
        print(f'ERROR: {error}', file=sys.stderr)
        return 1


if __name__ == '__main__':
    raise SystemExit(main())
