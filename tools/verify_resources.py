"""Verify original APK resource mapping and decoded NinePatch evidence, read-only.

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
import os
from pathlib import Path, PurePosixPath
import platform
import struct
import sys
import xml.etree.ElementTree as ET
import zipfile
import zlib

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
        elif kind == 0x200:
            packages_raw.append((offset, child_header, child_size))
        offset += child_size
    require(offset == size and strings is not None and len(packages_raw) == expected_packages,
            'Resource table package/string-pool count mismatch')
    resources = {}
    files = []
    packages = []
    configs = set()
    type_flags = Counter()
    entry_variants = 0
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
            for index, relative in pairs:
                require(index <= 65535, 'Resource entry ID exceeds 16 bits')
                at = offset + entries_start + relative
                require(offset + entries_start <= at <= offset + type_size - 8, 'Resource entry outside type')
                entry_size, entry_flags, key_index = struct.unpack_from('<HHI', data, at)
                require(entry_size >= 8 and at + entry_size <= offset + type_size and key_index < len(keys),
                        'Invalid resource entry header/key')
                require(not entry_flags & 8, 'Compact resource entries are not supported')
                resource_id = f'0x{((package_id << 24) | ((type_id + type_id_offset) << 16) | index):08x}'
                identity = {'id': resource_id, 'type': types[type_id - 1], 'name': keys[key_index]}
                require(resource_id not in resources or resources[resource_id] == identity,
                        'Conflicting resource identity across configurations')
                resources[resource_id] = identity
                entry_variants += 1
                if entry_flags & 1:
                    require(entry_size >= 16, 'Invalid complex entry header')
                    map_count = struct.unpack_from('<I', data, at + 12)[0]
                    require(map_count <= (offset + type_size - at - entry_size) // 12, 'Complex value outside type')
                    continue
                value_at = at + entry_size
                require(value_at + 8 <= offset + type_size, 'Resource value outside type')
                value_size, reserved, value_type, value = struct.unpack_from('<HBBI', data, value_at)
                require(value_size == 8 and reserved == 0, 'Invalid resource value header')
                if value_type == 3:
                    require(value < len(strings), 'Global string value index outside pool')
                    if strings[value].startswith('res/'):
                        safe_member(strings[value])
                        files.append({**identity, 'apk_member': strings[value], 'density': density,
                                      'sdk': sdk, 'config_hex': config.hex()})
            offset += type_size
        require(offset == end, 'Package chunks do not end at package boundary')
    return {'packages': packages, 'resource_identities': sorted(resources.values(), key=lambda r: r['id']),
            'file_records': sorted(files, key=lambda r: (r['apk_member'], r['id'], r['config_hex'])),
            'entry_variants': entry_variants, 'unique_configuration_count': len(configs),
            'type_chunk_flags': {str(k): v for k, v in sorted(type_flags.items())}}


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


def verify_resources(apk: Path, decoded_root: Path, inventory_path: Path,
                     expected_sha256: str = EXPECTED_APK_SHA256) -> dict:
    require(expected_sha256.lower() == EXPECTED_APK_SHA256, 'This verifier is pinned to the designated original APK')
    before = file_sha256(apk)
    require(before == expected_sha256.lower(), 'APK SHA-256 does not match designated original; no parsing performed')
    inventory = json.loads(extended(inventory_path).read_text(encoding='utf-8'))
    require(inventory['artifact_sha256'] == before and inventory['artifact_size'] == extended(apk).stat().st_size,
            'Binary inventory describes another input')
    inventory_entries = {r['path']: r for r in inventory['entries']}
    require(len(inventory_entries) == len(inventory['entries']), 'Duplicate paths in binary inventory')
    public_path = decoded_root / 'res/values/public.xml'
    public_before = file_sha256(public_path)
    members = []
    mappings = []
    with zipfile.ZipFile(extended(apk)) as archive:
        infos = archive.infolist()
        require(len({i.filename for i in infos}) == len(infos), 'Duplicate APK ZIP member names')
        for info in infos:
            safe_member(info.filename)
        names = {i.filename for i in infos if not i.is_dir() and i.filename.startswith('res/')}
        selected = names | {'resources.arsc'}
        expected_names = {n for n in inventory_entries if n.startswith('res/') or n == 'resources.arsc'}
        require(selected == expected_names, 'Resource ZIP members differ from binary inventory')
        contents = {}
        for name in sorted(selected):
            info = archive.getinfo(name)
            require(info.file_size <= MAX_MEMBER_BYTES, 'Resource member exceeds memory bound')
            data = archive.read(info)
            contents[name] = data
            baseline = inventory_entries[name]
            matches = len(data) == baseline['size'] and sha256(data) == baseline['sha256']
            require(matches, f'Resource member differs from binary inventory: {name}')
            members.append({'apk_member': name, 'size': len(data), 'sha256': sha256(data),
                            'inventory_size': baseline['size'], 'inventory_sha256': baseline['sha256'],
                            'matches_inventory': matches})
        table = parse_resource_table(contents['resources.arsc'])
        public_checks = check_public_identities(table['resource_identities'], extended(public_path).read_bytes())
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
            mappings.append(item)
    require(len({r['decoded_path'] for r in mappings}) == len(mappings), 'File mappings are not one-to-one')
    ninepatches = [{**{key: row[key] for key in ('apk_member', 'id', 'type', 'name', 'density', 'sdk', 'decoded_path',
                                                   'original_member_sha256', 'decoded_file_sha256')}, **row['image']}
                   for row in mappings if row['apk_member'].endswith('.9.png')]
    after = file_sha256(apk)
    require(before == after and public_before == file_sha256(public_path), 'Source APK/public.xml changed during verification')
    image_rows = [row for row in mappings if 'image' in row]
    public_matches = sum(r['matches'] for r in public_checks)
    nine_keys = ('rgba_pixels_equal', 'stretch_x_equal', 'stretch_y_equal', 'padding_equal',
                 'border_only_opaque_black_or_transparent', 'corners_transparent', 'png_crc_verified_both_files')
    checks_passed = public_matches == len(public_checks) and all(r['image']['rgba_pixels_equal'] for r in image_rows)
    checks_passed = checks_passed and all(all(row[key] for key in nine_keys) for row in ninepatches)
    import PIL
    return {
        'schema_version': 1, 'result': 'passed' if checks_passed else 'failed',
        'scope': 'Static member/identity mapping, image pixels and NinePatch markers; no extraction/build/runtime execution.',
        'input': {'apk_name': apk.name, 'apk_size': extended(apk).stat().st_size, 'apk_sha256_before': before,
                  'apk_sha256_after': after, 'expected_apk_sha256': expected_sha256, 'source_unchanged': before == after,
                  'inventory': 'evidence/apk-inventory.json', 'decoded_root': 'rebuild/apktool',
                  'decoded_public_xml_sha256': public_before},
        'dependencies': {'python': platform.python_version(), 'pillow': PIL.__version__},
        'reproduce': {'command': 'python -B tools/verify_resources.py <original.apk> --expected-sha256 ' + EXPECTED_APK_SHA256,
                      'optional_report_argument': '--output <report.json>', 'dependency': 'Python 3.11+ and Pillow',
                      'writes_without_output_argument': False, 'apk_members_extracted': False},
        'summary': {'resource_members_checked': len(members), 'resource_members_inventory_hash_matches': len(members),
                    'apk_res_members': len(names), 'resource_table_file_records': len(mappings),
                    'unique_decoded_files_mapped': len({r['decoded_path'] for r in mappings}),
                    'public_ids': len(public_checks), 'public_id_type_name_matches': public_matches,
                    'typed_entry_variants': table['entry_variants'], 'unique_configurations': table['unique_configuration_count'],
                    'ordinary_images_member_sha_equal': sum(r['bytes_equal'] for r in image_rows if not r['apk_member'].endswith('.9.png')),
                    'binary_xml_files_mapped': sum(r['apk_member'].endswith('.xml') for r in mappings),
                    'ninepatch_count': len(ninepatches),
                    **{'ninepatch_' + key: sum(r[key] for r in ninepatches) for key in nine_keys},
                    'ninepatch_png_files_crc_verified': len(ninepatches) * 2},
        'resource_table': {'packages': table['packages'], 'type_chunk_flags': table['type_chunk_flags'],
                           'resources_arsc_sha256': sha256(contents['resources.arsc'])},
        'member_inventory_checks': members, 'public_id_checks': public_checks,
        'resource_mappings': mappings, 'ninepatch_checks': ninepatches,
        'remaining_uncertainties': {
            'binary_xml_content_normalization_verified': False,
            'all_resource_table_values_and_bags_verified_against_decoded_values': False,
            'ninepatch_compiled_chunk_roundtrip_verified': False,
            'android_runtime_rendering_verified': False,
            'cross_density_resampling_verified': False,
            'note': 'Matching RGBA interiors/stretch/padding does not prove compiled npTc color tables/npOl bytes, full resource semantics, or runtime equivalence.'}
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
            extended(args.output).write_text(text, encoding='utf-8')
            print(json.dumps({'result': report['result'], 'output': args.output.name, 'summary': report['summary']}, ensure_ascii=False))
        else:
            print(text)
        return 0 if report['result'] == 'passed' else 1
    except (OSError, ValueError, KeyError, struct.error, ET.ParseError, zipfile.BadZipFile, ImportError) as error:
        print(f'ERROR: {error}', file=sys.stderr)
        return 1


if __name__ == '__main__':
    raise SystemExit(main())
