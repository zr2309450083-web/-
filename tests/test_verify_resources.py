"""In-memory regression fixtures for resource-table and NinePatch verification.

No APK/member/temp file is created; Python -B also prevents bytecode writes.
"""
from pathlib import Path
import base64
import hashlib
import io
import struct
import sys
import unittest
from unittest.mock import patch
from xml.sax.saxutils import quoteattr
import zlib

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tools'))
import verify_resources as vr
from PIL import Image


def android_pool(strings, utf8=True):
    offsets = []
    payload = bytearray()

    def length(value, width):
        high = 0x80 if width == 1 else 0x8000
        fmt = '<B' if width == 1 else '<H'
        if value >= high:
            return struct.pack(fmt, (value >> (width * 8)) | high) + struct.pack(fmt, value & ((1 << (width * 8)) - 1))
        return struct.pack(fmt, value)

    for text in strings:
        offsets.append(len(payload))
        units = len(text.encode('utf-16le')) // 2
        if utf8:
            encoded = text.encode('utf-8')
            payload.extend(length(units, 1) + length(len(encoded), 1) + encoded + b'\0')
        else:
            payload.extend(length(units, 2) + text.encode('utf-16le') + b'\0\0')
    payload.extend(b'\0' * (-len(payload) % 4))
    start = 28 + 4 * len(strings)
    return (struct.pack('<HHIIIIII', 1, 28, start + len(payload), len(strings), 0, 0x100 if utf8 else 0, start, 0)
            + b''.join(struct.pack('<I', offset) for offset in offsets) + payload)


def resource_table(flags=0):
    strings = android_pool(['res/ab.9.png'])
    types = android_pool(['drawable'])
    keys = android_pool(['sample'])
    config = bytearray(64)
    struct.pack_into('<I', config, 0, 64)
    struct.pack_into('<H', config, 14, 160)
    entry = struct.pack('<HHI', 8, 0, 0) + struct.pack('<HBBI', 8, 0, 3, 0)
    if flags == 1:
        offsets = struct.pack('<HH', 5, 0)
    elif flags == 2:
        offsets = struct.pack('<HH', 0, 0)
    else:
        offsets = struct.pack('<I', 0)
    header_size = 20 + len(config)
    type_chunk = (struct.pack('<HHIBBHII', 0x201, header_size, header_size + len(offsets) + len(entry), 1, flags, 0, 1,
                              header_size + len(offsets)) + bytes(config) + offsets + entry)
    package_header = bytearray(288)
    struct.pack_into('<HHII', package_header, 0, 0x200, 288, 288 + len(types) + len(keys) + len(type_chunk), 127)
    encoded_name = 'fixture.resources'.encode('utf-16le')
    package_header[12:12 + len(encoded_name)] = encoded_name
    struct.pack_into('<IIIII', package_header, 268, 288, 0, 288 + len(types), 0, 0)
    package = bytes(package_header) + types + keys + type_chunk
    return struct.pack('<HHII', 2, 12, 12 + len(strings) + len(package), 1) + strings + package


def simple_value_entry(value_type, data):
    """Encode a ResTable_entry followed by its eight-byte Res_value."""
    return struct.pack('<HHIHBBI', 8, 0, 0, 8, 0, value_type, data)


def complex_value_entry(parent, maps, declared_count=None):
    """Encode a ResTable_map_entry and ordered (name, type, data) maps."""
    count = len(maps) if declared_count is None else declared_count
    return (struct.pack('<HHIII', 16, 1, 0, parent, count)
            + b''.join(struct.pack('<IHBBI', name, 8, 0, kind, data)
                       for name, kind, data in maps))


def value_resource_table(type_entries, strings=()):
    """Build a real little-endian resources.arsc entirely in memory.

    Each group is (type_name, [(entry_name, encoded_entry), ...]). Type specs,
    dense offsets, package/key/type pools and 64-byte configs are native Android
    chunks. Enclosing sizes are derived from the supplied bytes, so a deliberately
    shortened map still has valid table/package/type bounds.
    """
    global_pool = android_pool(strings)
    type_pool = android_pool([name for name, _ in type_entries])
    key_pool = android_pool([name for _, entries in type_entries for name, _ in entries])
    config = struct.pack('<I', 64) + b'\0' * 60
    chunks = []
    key_index = 0
    for type_id, (_, entries) in enumerate(type_entries, 1):
        spec_size = 16 + 4 * len(entries)
        chunks.append(struct.pack('<HHIBBHI', 0x202, 16, spec_size, type_id, 0, 0, len(entries))
                      + b'\0' * (4 * len(entries)))
        offsets = []
        payload = bytearray()
        for _, entry in entries:
            offsets.append(len(payload))
            encoded = bytearray(entry)
            struct.pack_into('<I', encoded, 4, key_index)
            payload.extend(encoded)
            key_index += 1
        header_size = 20 + len(config)
        entries_start = header_size + 4 * len(offsets)
        chunks.append(struct.pack('<HHIBBHII', 0x201, header_size, entries_start + len(payload),
                                  type_id, 0, 0, len(entries), entries_start)
                      + config + b''.join(struct.pack('<I', offset) for offset in offsets) + bytes(payload))
    package_header = bytearray(288)
    contents = type_pool + key_pool + b''.join(chunks)
    struct.pack_into('<HHII', package_header, 0, 0x200, 288, 288 + len(contents), 0x7f)
    package_name = 'fixture.values'.encode('utf-16le')
    package_header[12:12 + len(package_name)] = package_name
    struct.pack_into('<IIIII', package_header, 268, 288, len(type_entries),
                     288 + len(type_pool), key_index, 0)
    package = bytes(package_header) + contents
    return struct.pack('<HHII', 2, 12, 12 + len(global_pool) + len(package), 1) + global_pool + package


ANDROID_XML_NS = 'http://schemas.android.com/apk/res/android'


def binary_xml_node(kind, payload):
    """ResXMLTree_node: chunk header, source line, comment index, extension."""
    return struct.pack('<HHIII', kind, 16, 16 + len(payload), 1, 0xffffffff) + payload


class BinaryXmlFixture:
    """Format-correct Android binary XML with editable native node chunks."""
    def __init__(self, resource_names=None):
        self.strings = []
        self.nodes = []
        self.resource_map = []
        self.resource_names = resource_names or {}

    def index(self, text):
        if text is None:
            return 0xffffffff
        if text not in self.strings:
            self.strings.append(text)
        return self.strings.index(text)

    def namespace(self, prefix='android', uri=ANDROID_XML_NS, start=True):
        self.nodes.append(binary_xml_node(0x100 if start else 0x101,
                                         struct.pack('<II', self.index(prefix), self.index(uri))))
        return self

    def start(self, name='view', attrs=(), namespace=None):
        name_index, namespace_index = self.index(name), self.index(namespace)
        encoded_attrs = []
        for attribute in attrs:
            attr_ns, attr_name, kind, raw = attribute[:4]
            raw_text = attribute[4] if len(attribute) > 4 else None
            attr_name_index = self.index(attr_name)
            resource_id = self.resource_names.get((attr_ns, attr_name))
            if resource_id is not None:
                self.resource_map.extend([0] * max(0, attr_name_index + 1 - len(self.resource_map)))
                self.resource_map[attr_name_index] = resource_id
            if kind == 3 and isinstance(raw, str):
                raw = self.index(raw)
            encoded_attrs.append(struct.pack('<IIIHBBI', self.index(attr_ns), attr_name_index,
                                             self.index(raw_text), 8, 0, kind, raw))
        extension = struct.pack('<IIHHHHHH', namespace_index, name_index, 20, 20, len(encoded_attrs), 0, 0, 0)
        self.nodes.append(binary_xml_node(0x102, extension + b''.join(encoded_attrs)))
        return self

    def end(self, name='view', namespace=None):
        self.nodes.append(binary_xml_node(0x103, struct.pack('<II', self.index(namespace), self.index(name))))
        return self

    def cdata(self, text):
        index = self.index(text)
        self.nodes.append(binary_xml_node(0x104, struct.pack('<IHBBI', index, 8, 0, 3, index)))
        return self

    def render(self):
        resource_map = (struct.pack('<HHI', 0x180, 8, 8 + 4 * len(self.resource_map))
                        + b''.join(struct.pack('<I', item) for item in self.resource_map))
        body = android_pool(self.strings) + resource_map + b''.join(self.nodes)
        return struct.pack('<HHI', 3, 8, 8 + len(body)) + body


def binary_attribute_fixture(kind, raw, name='value', namespace=ANDROID_XML_NS, raw_text=None):
    fixture = BinaryXmlFixture()
    if namespace is not None:
        fixture.namespace(uri=namespace)
    fixture.start(attrs=[(namespace, name, kind, raw, raw_text)]).end()
    if namespace is not None:
        fixture.namespace(uri=namespace, start=False)
    return fixture


def text_attribute_fixture(value, name='value', namespace=ANDROID_XML_NS):
    if namespace is None:
        return f'<view {name}={quoteattr(value)}/>'.encode('utf-8')
    return f'<view xmlns:a={quoteattr(namespace)} a:{name}={quoteattr(value)}/>'.encode('utf-8')


# Exact read-only APK members. Tests never open an APK or a decoded filesystem tree.
ORIGINAL_NOTIFICATION_BITMAP_XML = base64.b64decode(
    'AwAIADABAAABABwAhAAAAAUAAAAAAAAAAAEAADAAAAAAAAAAAAAAAAYAAAARAAAAGwAAACQAAAADA3NyYwAICHRpbGVNb2RlAAcH'
    'YW5kcm9pZAAGBmJpdG1hcAAqKmh0dHA6Ly9zY2hlbWFzLmFuZHJvaWQuY29tL2Fway9yZXMvYW5kcm9pZAAAAACAAQgAEAAAABkB'
    'AQEBAgEBAAEQABgAAAAWAAAA/////wIAAAAEAAAAAgEQAEwAAAAWAAAA//////////8DAAAAFAAUAAIAAAAAAAAABAAAAAAAAAD/'
    '////CAAAARcABH8EAAAAAQAAAP////8IAAAQAQAAAAMBEAAYAAAAFgAAAP//////////AwAAAAEBEAAYAAAAFgAAAP////8CAAAA'
    'BAAAAA=='
)
ORIGINAL_TINT_COLOR_XML = base64.b64decode(
    'AwAIAFQBAAABABwAhAAAAAUAAAAAAAAAAAEAADAAAAAAAAAAAAAAAAgAAAASAAAAPwAAAEYAAAAFBWNvbG9yAAcHYW5kcm9pZAAq'
    'Kmh0dHA6Ly9zY2hlbWFzLmFuZHJvaWQuY29tL2Fway9yZXMvYW5kcm9pZAAEBGl0ZW0ACAhzZWxlY3RvcgAAAACAAQgADAAAAKUB'
    'AQEAARAAGAAAABEAAAD/////AQAAAAIAAAACARAAJAAAABEAAAD//////////wQAAAAUABQAAAAAAAAAAAACARAAOAAAABMAAAD/'
    '/////////wMAAAAUABQAAQAAAAAAAAACAAAAAAAAAP////8IAAACNQQBAQMBEAAYAAAAEwAAAP//////////AwAAAAMBEAAYAAAA'
    'EQAAAP//////////BAAAAAEBEAAYAAAAEQAAAP////8BAAAAAgAAAA=='
)


def png_chunk(name, data):
    return struct.pack('>I', len(data)) + name + data + struct.pack('>I', zlib.crc32(name + data) & 0xffffffff)


def png_bytes(image):
    stream = io.BytesIO()
    image.save(stream, format='PNG')
    return stream.getvalue()


def ninepatch_fixture(padding=(0, 0, 0, 0), alter_pixel=False, alter_marker=False):
    source = Image.new('RGBA', (4, 4), (12, 34, 56, 255))
    header = bytearray(32)
    header[1:4] = bytes((2, 2, 9))
    struct.pack_into('>4I', header, 12, *padding)
    nptc = bytes(header) + struct.pack('>4I', 1, 3, 1, 3) + struct.pack('>9I', *([1] * 9))
    encoded = png_bytes(source)
    encoded = encoded[:33] + png_chunk(b'npTc', nptc) + encoded[33:]
    target = Image.new('RGBA', (6, 6), (0, 0, 0, 0))
    target.paste(source, (1, 1))
    for index in (1, 2):
        target.putpixel((index + 1, 0), (0, 0, 0, 255))
        target.putpixel((0, index + 1), (0, 0, 0, 255))
    for index in range(4):
        target.putpixel((index + 1, 5), (0, 0, 0, 255))
        target.putpixel((5, index + 1), (0, 0, 0, 255))
    if alter_pixel:
        target.putpixel((2, 2), (13, 34, 56, 255))
    if alter_marker:
        target.putpixel((2, 0), (0, 0, 0, 0))
    return encoded, png_bytes(target)


class ResourceTableTests(unittest.TestCase):
    def test_utf8_and_utf16_string_pools(self):
        values = ['drawable', '名称😀', 'x' * 150]
        for utf8 in (False, True):
            with self.subTest(utf8=utf8):
                self.assertEqual(vr.string_pool(android_pool(values, utf8), 0), values)

    def test_reject_string_offset_outside_pool(self):
        data = bytearray(android_pool(['name']))
        struct.pack_into('<I', data, 28, 999999)
        with self.assertRaisesRegex(ValueError, 'offset'):
            vr.string_pool(bytes(data), 0)

    def test_reject_string_length_truncation(self):
        data = bytearray(android_pool(['name']))
        data[32] = 127
        with self.assertRaises(ValueError):
            vr.string_pool(bytes(data), 0)

    def test_dense_sparse_and_offset16_resource_ids(self):
        for flags, expected_id in ((0, '0x7f010000'), (1, '0x7f010005'), (2, '0x7f010000')):
            with self.subTest(flags=flags):
                result = vr.parse_resource_table(resource_table(flags))
                self.assertEqual(result['resource_identities'], [{'id': expected_id, 'type': 'drawable', 'name': 'sample'}])
                self.assertEqual(result['file_records'][0]['apk_member'], 'res/ab.9.png')
                self.assertEqual(result['file_records'][0]['density'], 160)
                self.assertEqual(result['type_chunk_flags'], {str(flags): 1})

    def test_reject_table_truncation_and_declared_size(self):
        data = resource_table()
        for damaged in (data[:-1], data[:8], b'not a table'):
            with self.subTest(length=len(damaged)), self.assertRaises(ValueError):
                vr.parse_resource_table(damaged)

        extra = bytearray(resource_table() + struct.pack('<HHI', 0x7777, 8, 8))
        struct.pack_into('<I', extra, 4, len(extra))
        with self.assertRaisesRegex(ValueError, 'top-level chunk'):
            vr.parse_resource_table(bytes(extra))

    def test_reject_invalid_global_string_index(self):
        data = bytearray(resource_table())
        struct.pack_into('<I', data, len(data) - 4, 999)
        with self.assertRaisesRegex(ValueError, 'Global string'):
            vr.parse_resource_table(bytes(data))

    def test_reject_unsupported_type_flags(self):
        with self.assertRaisesRegex(ValueError, 'flags'):
            vr.parse_resource_table(resource_table(4))

    def test_decoded_path_uses_resource_name_density_and_version(self):
        record = vr.parse_resource_table(resource_table())['file_records'][0]
        self.assertEqual(str(vr.decoded_relative_path(record)), 'res/drawable-mdpi/sample.9.png')
        record['density'] = 65534
        record['sdk'] = 33
        config = bytearray.fromhex(record['config_hex'])
        struct.pack_into('<HH', config, 12, 0, 65534)
        struct.pack_into('<H', config, 24, 33)
        record['config_hex'] = config.hex()
        record['type'] = 'mipmap'
        record['name'] = 'ic_launcher'
        record['apk_member'] = 'res/obfuscated.xml'
        self.assertEqual(str(vr.decoded_relative_path(record)), 'res/mipmap-anydpi-v33/ic_launcher.xml')

    def test_unknown_qualifier_fails_instead_of_guessing(self):
        record = vr.parse_resource_table(resource_table())['file_records'][0]
        config = bytearray.fromhex(record['config_hex'])
        config[8] = ord('e')
        record['config_hex'] = config.hex()
        with self.assertRaisesRegex(ValueError, 'qualifier'):
            vr.decoded_relative_path(record)

    def test_public_identity_type_name_mismatch_is_reported(self):
        identities = [{'id': '0x7f010000', 'type': 'drawable', 'name': 'sample'}]
        good = b'<resources><public id="0x7f010000" type="drawable" name="sample"/></resources>'
        self.assertTrue(vr.check_public_identities(identities, good)[0]['matches'])
        self.assertFalse(vr.check_public_identities(identities, good.replace(b'sample', b'different'))[0]['matches'])

    def test_public_missing_and_duplicate_ids_are_rejected(self):
        identities = [{'id': '0x7f010000', 'type': 'drawable', 'name': 'sample'}]
        for data in (b'<resources/>', b'<resources><public id="0x7f010000" type="drawable" name="sample"/><public id="0x7f010000" type="drawable" name="sample"/></resources>'):
            with self.subTest(data=data), self.assertRaises(ValueError):
                vr.check_public_identities(identities, data)


class ResourceValueTableTests(unittest.TestCase):
    @staticmethod
    def simple_fixture():
        return value_resource_table([
            ('integer', [('negative_one', simple_value_entry(0x10, 0xffffffff)),
                         ('minimum', simple_value_entry(0x10, 0x80000000)),
                         ('maximum', simple_value_entry(0x10, 0x7fffffff))]),
            ('dimen', [('spacing', simple_value_entry(5, 0x00064011)),
                       ('scale', simple_value_entry(4, 0xbfc00000))]),
            ('fraction', [('ratio', simple_value_entry(6, 0x00004011))]),
            ('string', [('label', simple_value_entry(3, 0))]),
            ('id', [('target', simple_value_entry(0, 0)),
                    ('empty', simple_value_entry(0, 1)),
                    ('alias', simple_value_entry(1, 0x7f050000)),
                    ('framework_attribute', simple_value_entry(2, 0x0101fffe))]),
            ('bool', [('enabled', simple_value_entry(0x12, 1))]),
        ], strings=['名称😀'])

    @staticmethod
    def style_fixture():
        # The parent is a forward reference, and map names are deliberately not sorted.
        maps = [(0x010100d4, 0x10, 0xffffffff),
                (0x7f020000, 3, 0),
                (0x01010000, 1, 0x7f010001)]
        return value_resource_table([
            ('style', [('derived', complex_value_entry(0x7f010001, maps)),
                       ('base', complex_value_entry(0, []))]),
        ], strings=['a style item'])

    def test_simple_resource_values_keep_raw_bits_and_decoded_semantics(self):
        result = vr.parse_resource_table(self.simple_fixture())
        values = {entry['name']: entry for entry in result['resource_values']}
        cases = [('negative_one', 0x10, 0xffffffff, -1),
                 ('minimum', 0x10, 0x80000000, -2147483648),
                 ('maximum', 0x10, 0x7fffffff, 2147483647),
                 ('scale', 4, 0xbfc00000, -1.5),
                 ('spacing', 5, 0x00064011, 12.5),
                 ('ratio', 6, 0x00004011, 0.5),
                 ('label', 3, 0, '名称😀'),
                 ('enabled', 0x12, 1, True)]
        for name, kind, raw, expected in cases:
            with self.subTest(name=name):
                entry = values[name]
                self.assertEqual(entry['kind'], 'simple')
                self.assertEqual(entry['entry_flags'], 0)
                self.assertEqual(entry['value']['type'], kind)
                self.assertEqual(entry['value']['data'], raw)
                self.assertEqual(entry['value']['value'], expected)
        self.assertEqual(values['spacing']['value']['unit'], 'dp')
        self.assertEqual(values['ratio']['value']['unit'], '%p')
        self.assertEqual(values['alias']['value']['resource_id'], '0x7f050000')
        self.assertEqual(values['framework_attribute']['value']['resource_id'], '0x0101fffe')
        self.assertTrue(values['framework_attribute']['value']['unresolved_framework'])
        self.assertEqual(values['target']['value']['data'], 0)
        self.assertEqual(values['empty']['value']['data'], 1)
        self.assertEqual(values['target']['value']['type_name'], 'null')
        self.assertEqual(values['empty']['value']['type_name'], 'null')

    def test_value_type_counts_include_every_simple_value_once(self):
        result = vr.parse_resource_table(self.simple_fixture())
        self.assertEqual(result['value_type_counts'], {
            'attribute': 1, 'boolean': 1, 'dimension': 1, 'float': 1,
            'fraction': 1, 'int_dec': 3, 'null': 2, 'reference': 1, 'string': 1,
        })
        self.assertEqual(result['entry_variants'], 12)
        self.assertEqual(len(result['resource_values']), 12)
        self.assertEqual(len(result['resource_identities']), 12)
        self.assertEqual(result['unique_configuration_count'], 1)
        self.assertEqual(result['type_chunk_flags'], {'0': 6})
        self.assertEqual(result['file_records'], [])
        self.assertEqual([value['id'] for value in result['resource_values']],
                         sorted(value['id'] for value in result['resource_values']))

    def test_complex_style_preserves_parent_order_and_map_semantics(self):
        result = vr.parse_resource_table(self.style_fixture())
        derived, base = result['resource_values']
        self.assertEqual((derived['id'], derived['type'], derived['name']),
                         ('0x7f010000', 'style', 'derived'))
        self.assertEqual(derived['kind'], 'complex')
        self.assertEqual(derived['entry_flags'], 1)
        self.assertEqual(derived['parent_id'], base['id'])
        self.assertEqual(derived['parent_id'], '0x7f010001')
        self.assertEqual([item['name_id'] for item in derived['maps']],
                         ['0x010100d4', '0x7f020000', '0x01010000'])
        self.assertEqual(derived['maps'][0]['value']['data'], 0xffffffff)
        self.assertEqual(derived['maps'][0]['value']['value'], -1)
        self.assertEqual(derived['maps'][1]['value']['value'], 'a style item')
        self.assertEqual(derived['maps'][2]['value']['resource_id'], base['id'])

    def test_empty_bag_keeps_zero_parent_and_no_maps(self):
        result = vr.parse_resource_table(value_resource_table([
            ('style', [('empty_style', complex_value_entry(0, []))]),
        ]))
        bag = result['resource_values'][0]
        self.assertEqual(bag['kind'], 'complex')
        self.assertEqual(bag['parent_id'], '0x00000000')
        self.assertEqual(bag['maps'], [])
        self.assertEqual(result['value_type_counts'], {})
        self.assertEqual(result['entry_variants'], 1)

    def test_complex_value_type_counts_count_maps_instead_of_bags(self):
        result = vr.parse_resource_table(self.style_fixture())
        self.assertEqual(result['value_type_counts'], {'int_dec': 1, 'reference': 1, 'string': 1})
        self.assertEqual(result['entry_variants'], 2)
        self.assertEqual(len(result['resource_values']), 2)
        self.assertEqual(result['file_records'], [])

    def test_complex_map_count_and_truncated_value_cannot_read_next_chunk(self):
        maps = [(0x010100d4, 0x10, 7)]
        cases = [('count_overflow', complex_value_entry(0, maps, declared_count=2)),
                 ('truncated_map', complex_value_entry(0, maps)[:-4]),
                 ('huge_count', complex_value_entry(0, [], declared_count=0xffffffff))]
        for name, entry in cases:
            with self.subTest(case=name):
                data = value_resource_table([
                    ('style', [('broken', entry)]),
                    ('integer', [('next_chunk_guard', simple_value_entry(0x10, 9))]),
                ])
                # Outer sizes are correct and later bytes exist, but cannot complete this map.
                with self.assertRaisesRegex(ValueError, '(?i)(complex|map)'):
                    vr.parse_resource_table(data)

    def test_simple_unknown_typed_value_fails_closed(self):
        for kind in (0x09, 0x7f, 0xff):
            with self.subTest(kind=kind), self.assertRaises(ValueError):
                vr.parse_resource_table(value_resource_table([
                    ('integer', [('unknown', simple_value_entry(kind, 123))]),
                ]))

    def test_complex_unknown_typed_value_fails_closed(self):
        for kind in (0x09, 0x7f, 0xff):
            with self.subTest(kind=kind), self.assertRaises(ValueError):
                vr.parse_resource_table(value_resource_table([
                    ('style', [('unknown', complex_value_entry(0, [(0x010100d4, kind, 123)]))]),
                ]))

    def test_framework_reference_attribution_survives_table_parsing(self):
        result = vr.parse_resource_table(value_resource_table([
            ('id', [('framework', simple_value_entry(1, 0x0101fffe)),
                    ('application', simple_value_entry(1, 0x7f010000)),
                    ('zero', simple_value_entry(1, 0))]),
        ]))
        values = {entry['name']: entry['value'] for entry in result['resource_values']}
        self.assertTrue(values['framework']['unresolved_framework'])
        self.assertFalse(values['application'].get('unresolved_framework', False))
        self.assertFalse(values['zero'].get('unresolved_framework', False))
        self.assertEqual(values['zero']['resource_id'], '0x00000000')
        self.assertEqual(result['value_type_counts'], {'reference': 3})


class TypedValueSemanticsTests(unittest.TestCase):
    @staticmethod
    def semantics(kind, raw, **kwargs):
        value = {'type': kind, 'type_name': vr.VALUE_TYPES.get(kind, f'0x{kind:02x}'), 'data': raw}
        return vr.typed_value_semantics(value, **kwargs)

    def test_decimal_integer_decodes_signed_int32(self):
        for raw, expected in ((0xffffffff, -1), (0x80000000, -2147483648),
                              (0x7fffffff, 2147483647), (0, 0)):
            with self.subTest(raw=raw):
                result = self.semantics(0x10, raw)
                self.assertEqual(result['value'], expected)
                self.assertEqual(result['data'], raw)

    def test_hex_integer_preserves_all_unsigned_bits(self):
        for raw, expected in ((0xffffffff, '0xffffffff'), (0x80000000, '0x80000000'),
                              (0, '0x00000000')):
            with self.subTest(raw=raw):
                self.assertEqual(self.semantics(0x11, raw)['value'], expected)

    def test_float_uses_ieee754_including_negative_zero(self):
        for raw, expected in ((0xbfc00000, -1.5), (0x3f800000, 1.0),
                              (0x80000000, -0.0), (0, 0.0)):
            with self.subTest(raw=raw):
                result = self.semantics(4, raw)
                self.assertEqual(result['value'], expected)
                self.assertEqual(struct.pack('<f', result['value']), struct.pack('<I', raw))
                self.assertEqual(result['data'], raw)

    def test_dimension_decodes_all_radices_and_units(self):
        # Fixed binary words avoid testing an encoder against a matching decoder bug.
        cases = [(0x00000c00, 12.0, 'px'), (0x00064011, 12.5, 'dp'),
                 (0x00c00022, 1.5, 'sp'), (0x40000033, 0.5, 'pt'),
                 (0xfffffd04, -3.0, 'in'), (0x00000205, 2.0, 'mm')]
        for raw, expected, unit in cases:
            with self.subTest(raw=raw):
                result = self.semantics(5, raw)
                self.assertAlmostEqual(result['value'], expected)
                self.assertEqual(result['unit'], unit)
                self.assertEqual(result['data'], raw)

    def test_fraction_keeps_ratio_and_percent_or_parent_unit(self):
        cases = [(0x00004010, 0.5, '%'), (0x00200021, 0.25, '%p'),
                 (0xffffc010, -0.5, '%'), (0x40000031, 0.5, '%p')]
        for raw, expected, unit in cases:
            with self.subTest(raw=raw):
                result = self.semantics(6, raw)
                self.assertAlmostEqual(result['value'], expected)
                self.assertEqual(result['unit'], unit)

    def test_reference_and_attribute_resolve_exact_known_identity(self):
        identities = {
            '0x7f010000': {'id': '0x7f010000', 'type': 'integer', 'name': 'target'},
            '0x010100d4': {'id': '0x010100d4', 'type': 'attr', 'name': 'background'},
        }
        for kind in (1, 2):
            for resource_id, identity in identities.items():
                with self.subTest(kind=kind, resource_id=resource_id):
                    result = self.semantics(kind, int(resource_id, 16), resource_ids=identities)
                    self.assertEqual(result['resource_id'], resource_id)
                    self.assertEqual(result['resource'], identity)
                    self.assertFalse(result.get('unresolved_framework', False))

    def test_only_package_one_is_marked_unresolved_framework(self):
        cases = [(0, False), (0x00ffffff, False), (0x01000000, True),
                 (0x01ffffff, True), (0x02000000, False),
                 (0x7f010000, False), (0xffffffff, False)]
        for kind in (1, 2):
            for raw, expected in cases:
                with self.subTest(kind=kind, raw=raw):
                    result = self.semantics(kind, raw, resource_ids={})
                    self.assertEqual(result['resource_id'], f'0x{raw:08x}')
                    self.assertEqual(result.get('unresolved_framework', False), expected)
                    self.assertNotIn('resource', result)

    def test_null_keeps_undefined_and_empty_markers_distinct(self):
        for raw in (0, 1):
            with self.subTest(raw=raw):
                result = self.semantics(0, raw)
                self.assertEqual(result['type'], 0)
                self.assertEqual(result['type_name'], 'null')
                self.assertEqual(result['data'], raw)
                self.assertNotIn('resource_id', result)

    def test_string_semantics_use_validated_global_pool_index(self):
        self.assertEqual(self.semantics(3, 1, strings=['unused', '名称😀'])['value'], '名称😀')
        for strings, index in ((None, 0), ([], 0), (['one'], 1)):
            with self.subTest(strings=strings, index=index), self.assertRaises(ValueError):
                self.semantics(3, index, strings=strings)

    def test_unknown_type_semantics_fail_closed(self):
        for kind in (0x09, 0x7f, 0xff):
            with self.subTest(kind=kind), self.assertRaises(ValueError):
                self.semantics(kind, 123)


class BinaryXmlSemanticsTests(unittest.TestCase):
    @staticmethod
    def compare_attribute(kind, raw, decoded, name='value', namespace=ANDROID_XML_NS, resource_ids=None):
        original = binary_attribute_fixture(kind, raw, name, namespace).render()
        text = text_attribute_fixture(decoded, name, namespace)
        return vr.compare_binary_xml(original, text, resource_ids)

    def test_native_nodes_resource_map_and_raw_attribute_evidence(self):
        fixture = BinaryXmlFixture({(ANDROID_XML_NS, 'gravity'): 0x010100af})
        fixture.namespace().start(attrs=[(ANDROID_XML_NS, 'gravity', 0x10, 0x00800013, 'start|center')])
        fixture.start('child').cdata(' exact text ').end('child').end().namespace(start=False)
        result = vr.parse_binary_xml(fixture.render())
        self.assertEqual(result['node_count'], 2)
        self.assertEqual(result['root']['tag'], (None, 'view'))
        self.assertEqual(result['root']['children'][0]['children'], [' exact text '])
        evidence = result['attributes'][0]
        self.assertEqual(evidence['name_resource_id'], '0x010100af')
        self.assertEqual(evidence['raw_text'], 'start|center')
        self.assertEqual(evidence['typed_value']['data'], 0x00800013)

    def test_android_enum_and_flag_symbols_match_actual_binary_values(self):
        cases = [('gravity', 0x00800013, 'start|center'),
                 ('gravity', 0x00800035, 'end|top'),
                 ('tileMode', 1, 'repeat'), ('visibility', 2, 'gone'),
                 ('layout_width', 0xffffffff, 'match_parent')]
        for name, raw, text in cases:
            with self.subTest(name=name, text=text):
                result = self.compare_attribute(0x10, raw, text, name)
                self.assertTrue(result['semantic_equal'])
                self.assertEqual(result['attribute_checks'][0]['status'], 'equal')

    def test_android_enum_old_or_different_numeric_values_do_not_match(self):
        for name, raw, text in (('gravity', 0x11, 'start|center'),
                                ('tileMode', 2, 'repeat'), ('visibility', 8, 'gone')):
            with self.subTest(name=name):
                self.assertFalse(self.compare_attribute(0x10, raw, text, name)['semantic_equal'])

    def test_android_enum_mapping_is_not_applied_to_other_namespaces(self):
        for namespace in (None, 'urn:custom:attributes'):
            with self.subTest(namespace=namespace):
                result = self.compare_attribute(0x10, 0x00800013, 'start|center', 'gravity', namespace)
                self.assertFalse(result['semantic_equal'])
        original = binary_attribute_fixture(0x10, 1, 'tileMode').render()
        decoded = text_attribute_fixture('repeat', 'tileMode', 'urn:custom:attributes')
        self.assertFalse(vr.compare_binary_xml(original, decoded)['semantic_equal'])

    def test_application_references_and_attributes_resolve_exact_ids(self):
        resources = {
            '0x7f040017': {'id': '0x7f040017', 'type': 'drawable', 'name': 'icon'},
            '0x7f020001': {'id': '0x7f020001', 'type': 'attr', 'name': 'accent'},
        }
        for kind, raw, decoded in ((1, 0x7f040017, '@drawable/icon'),
                                   (1, 0x7f040017, '@0x7f040017'),
                                   (2, 0x7f020001, '?attr/accent'),
                                   (2, 0x7f020001, '?0x7f020001')):
            with self.subTest(kind=kind, decoded=decoded):
                result = self.compare_attribute(kind, raw, decoded, resource_ids=resources)
                self.assertTrue(result['semantic_equal'])
                self.assertEqual(result['unresolved_references'], 0)

    def test_different_resolved_ids_and_reference_kinds_do_not_match(self):
        resources = {
            '0x7f020001': {'type': 'attr', 'name': 'first'},
            '0x7f020002': {'type': 'attr', 'name': 'second'},
        }
        for kind, decoded in ((2, '?attr/second'), (2, '@attr/first'), (1, '?attr/first')):
            with self.subTest(kind=kind, decoded=decoded):
                result = self.compare_attribute(kind, 0x7f020001, decoded, resource_ids=resources)
                self.assertFalse(result['semantic_equal'])
                self.assertEqual(result['attribute_checks'][0]['status'], 'different')

        for decoded in ('7', '@null'):
            with self.subTest(unknown_reference_vs=decoded):
                result = self.compare_attribute(2, 0x0101fffe, decoded)
                self.assertFalse(result['semantic_equal'])
                self.assertEqual(result['status'], 'different')

    def test_known_framework_color_accent_attribute_matches_symbol(self):
        for decoded in ('?android:colorAccent', '?android:attr/colorAccent'):
            with self.subTest(decoded=decoded):
                result = self.compare_attribute(2, 0x01010435, decoded)
                self.assertTrue(result['semantic_equal'])
                self.assertEqual(result['unresolved_framework_references'], 0)

    def test_unknown_framework_and_application_ids_cannot_compare_equal(self):
        cases = [(2, 0x0101fffe, '?0x0101fffe'),
                 (2, 0x0101fffe, '?android:attr/notInFiniteSymbolSet'),
                 (1, 0x7f04fffe, '@0x7f04fffe')]
        for kind, raw, decoded in cases:
            with self.subTest(decoded=decoded):
                result = self.compare_attribute(kind, raw, decoded)
                self.assertFalse(result['semantic_equal'])
                self.assertEqual(result['attribute_checks'][0]['status'], 'unresolved')
                self.assertEqual(result['unresolved_references'], 2)
                if raw >> 24 == 1:
                    self.assertEqual(result['unresolved_framework_references'], 2)

    def test_null_reference_and_empty_marker_remain_distinct(self):
        for kind, raw, decoded, expected in ((1, 0, '@null', True), (0, 0, '@null', False),
                                             (0, 1, '@empty', True), (1, 0, '@empty', False),
                                             (0, 1, '@null', False)):
            with self.subTest(kind=kind, raw=raw, decoded=decoded):
                result = self.compare_attribute(kind, raw, decoded)
                self.assertEqual(result['semantic_equal'], expected)

    def test_fraction_percent_scaling_and_dimension_dip_alias(self):
        for kind, raw, decoded in ((6, 0x00004010, '50%'), (6, 0x00004011, '50%p'),
                                   (5, 0x00064011, '12.5dip')):
            with self.subTest(decoded=decoded):
                self.assertTrue(self.compare_attribute(kind, raw, decoded)['semantic_equal'])
        self.assertFalse(self.compare_attribute(6, 0x00004010, '0.5%')['semantic_equal'])
        self.assertFalse(self.compare_attribute(6, 0x00004010, '50%p')['semantic_equal'])

    def test_typed_strings_preserve_whitespace_and_numeric_looking_content(self):
        for text in ('  padded  ', 'a  b', '001', 'true', '50%', '', 'line\nnext\tend', '名称😀'):
            with self.subTest(text=text):
                result = self.compare_attribute(3, text, text)
                self.assertTrue(result['semantic_equal'])
                self.assertEqual(result['attribute_checks'][0]['decoded_normalized'],
                                 {'kind': 'string', 'value': text})
        self.assertTrue(self.compare_attribute(3, 'start|center', 'start|center', 'gravity')['semantic_equal'])

    def test_apktool_escaped_string_metacharacters_are_decoded_once(self):
        cases = [('@literal', r'\@literal'), ('?literal', r'\?literal'),
                 ('line\nnext\tend', r'line\nnext\tend'),
                 ('a"b\\c', r'a\"b\\c')]
        for original, decoded in cases:
            with self.subTest(decoded=decoded):
                self.assertTrue(self.compare_attribute(3, original, decoded)['semantic_equal'])

        for text in ('@drawable/icon', '?android:colorAccent', '@null', '@{binding}', '?+android:colorAccent'):
            with self.subTest(unescaped_marker=text):
                self.assertFalse(self.compare_attribute(3, text, text)['semantic_equal'])

    def test_string_whitespace_changes_are_not_normalized_away(self):
        for original, decoded in (('  padded  ', 'padded'), ('a  b', 'a b'), ('001', '1')):
            with self.subTest(original=original, decoded=decoded):
                self.assertFalse(self.compare_attribute(3, original, decoded)['semantic_equal'])

    def test_cdata_mixed_content_preserves_strings_and_child_order(self):
        fixture = BinaryXmlFixture().start('root').cdata(' leading ')
        fixture.start('one').end('one').cdata(' between ').start('two').end('two').cdata(' trailing ').end('root')
        decoded = b'<root> leading <one/> between <two/> trailing </root>'
        self.assertTrue(vr.compare_binary_xml(fixture.render(), decoded)['semantic_equal'])
        swapped = b'<root> leading <two/> between <one/> trailing </root>'
        self.assertFalse(vr.compare_binary_xml(fixture.render(), swapped)['semantic_equal'])

    def test_whitespace_only_cdata_is_preserved_when_present_in_binary_tree(self):
        original = BinaryXmlFixture().start('root').cdata('   ').end('root').render()
        self.assertTrue(vr.compare_binary_xml(original, b'<root>   </root>')['semantic_equal'])
        self.assertFalse(vr.compare_binary_xml(original, b'<root/>')['semantic_equal'])

    def test_namespace_prefix_and_attribute_order_do_not_change_identity(self):
        fixture = BinaryXmlFixture().namespace('old')
        fixture.start(attrs=[(ANDROID_XML_NS, 'first', 0x10, 1), (ANDROID_XML_NS, 'second', 0x10, 2)])
        fixture.end().namespace('old', start=False)
        decoded = (f'<view xmlns:new="{ANDROID_XML_NS}" new:second="2" new:first="1"/>').encode()
        self.assertTrue(vr.compare_binary_xml(fixture.render(), decoded)['semantic_equal'])
        changed = decoded.replace(ANDROID_XML_NS.encode(), b'urn:different')
        self.assertFalse(vr.compare_binary_xml(fixture.render(), changed)['semantic_equal'])

    def test_typed_value_takes_precedence_over_raw_attribute_text(self):
        original = binary_attribute_fixture(0x10, 7, raw_text='999').render()
        result = vr.compare_binary_xml(original, text_attribute_fixture('7'))
        self.assertTrue(result['semantic_equal'])
        self.assertEqual(result['attribute_checks'][0]['raw_text'], '999')
        self.assertEqual(result['attribute_checks'][0]['normalized'], {'kind': 'integer', 'value': 7})

    def test_strict_resource_map_validates_android_name_and_id_independently(self):
        for resource_id, status in ((0x010100af, 'equal'), (0x010100b3, 'different')):
            with self.subTest(resource_id=resource_id):
                fixture = BinaryXmlFixture({(ANDROID_XML_NS, 'gravity'): resource_id}).namespace()
                fixture.start(attrs=[(ANDROID_XML_NS, 'gravity', 0x10, 0x11)]).end().namespace(start=False)
                with patch.object(vr, 'FRAMEWORK_XML_ATTRIBUTE_IDS', {'gravity': '0x010100af'}):
                    result = vr.compare_binary_xml(fixture.render(), text_attribute_fixture('center', 'gravity'),
                                                   strict_resource_map=True)
                self.assertTrue(result['normalized_tree_equal'])
                self.assertEqual(result['attribute_checks'][0]['name_identity']['status'], status)
                self.assertEqual(result['semantic_equal'], status == 'equal')
        for slot, equal in ((1, True), (0, False)):
            with self.subTest(id_slot=slot):
                fixture = BinaryXmlFixture({(ANDROID_XML_NS, 'id'): 0x010100d0}).namespace()
                fixture.start(attrs=[(ANDROID_XML_NS, 'id', 1, 0)]).end().namespace(start=False)
                start = bytearray(fixture.nodes[1])
                struct.pack_into('<H', start, 30, slot)
                fixture.nodes[1] = bytes(start)
                with patch.object(vr, 'FRAMEWORK_XML_ATTRIBUTE_IDS', {'id': '0x010100d0'}):
                    result = vr.compare_binary_xml(fixture.render(), text_attribute_fixture('@null', 'id'),
                                                   strict_resource_map=True)
                self.assertEqual(result['special_attribute_indices_verified'], equal)
                self.assertEqual(result['semantic_equal'], equal)

        fixture = BinaryXmlFixture({(ANDROID_XML_NS, 'color'): 0x010100af}).namespace()
        fixture.start(attrs=[(ANDROID_XML_NS, 'color', 2, 0x0101fffe)]).end().namespace(start=False)
        result = vr.compare_binary_xml(fixture.render(), text_attribute_fixture('?0x0101fffe', 'color'),
                                       strict_resource_map=True)
        self.assertEqual(result['attribute_checks'][0]['name_identity']['status'], 'different')
        self.assertEqual(result['status'], 'different')

    def test_strict_resource_map_does_not_accept_missing_or_unknown_android_identity(self):
        for name in ('gravity', 'notInFiniteSymbolSet'):
            with self.subTest(name=name):
                original = binary_attribute_fixture(0x10, 1, name).render()
                result = vr.compare_binary_xml(original, text_attribute_fixture('1', name), strict_resource_map=True)
                self.assertTrue(result['normalized_tree_equal'])
                self.assertFalse(result['semantic_equal'])
                self.assertEqual(result['status'], 'unresolved')

    def test_strict_application_attribute_name_must_match_resource_identity(self):
        namespace = 'urn:application'
        resources = {'0x7f020001': {'id': '0x7f020001', 'type': 'attr', 'name': 'expected'}}
        for name, equal in (('expected', True), ('different', False)):
            with self.subTest(name=name):
                fixture = BinaryXmlFixture({(namespace, name): 0x7f020001}).namespace('a', namespace)
                fixture.start(attrs=[(namespace, name, 0x10, 7)]).end().namespace('a', namespace, False)
                result = vr.compare_binary_xml(fixture.render(), text_attribute_fixture('7', name, namespace),
                                               resources, strict_resource_map=True)
                self.assertEqual(result['semantic_equal'], equal)

    def test_close_but_different_float_values_are_not_hidden_by_tolerance(self):
        self.assertTrue(self.compare_attribute(4, 0x3f800000, '1.0')['semantic_equal'])
        self.assertFalse(self.compare_attribute(4, 0x3f800000, '1.0005')['semantic_equal'])
        self.assertTrue(self.compare_attribute(0x11, 1, '0x1')['semantic_equal'])

    def test_unknown_android_flag_names_remain_unresolved(self):
        result = self.compare_attribute(0x10, 0x00800013, 'start|unknown_flag', 'gravity')
        self.assertFalse(result['semantic_equal'])
        self.assertEqual(result['status'], 'unresolved')

    def test_original_notification_bitmap_fixture_hash_and_semantics(self):
        self.assertEqual(len(ORIGINAL_NOTIFICATION_BITMAP_XML), 304)
        self.assertEqual(hashlib.sha256(ORIGINAL_NOTIFICATION_BITMAP_XML).hexdigest(),
                         '9dc0d38aa343416ef44b16a2626b84ff89809f05bf1366fd0c25739b4b89d9bd')
        resources = {'0x7f040017': {'id': '0x7f040017', 'type': 'drawable',
                                    'name': 'notify_panel_notification_icon_bg'}}
        decoded = (f'<bitmap xmlns:android="{ANDROID_XML_NS}" '
                   'android:src="@drawable/notify_panel_notification_icon_bg" android:tileMode="repeat"/>').encode()
        result = vr.compare_binary_xml(ORIGINAL_NOTIFICATION_BITMAP_XML, decoded, resources)
        self.assertTrue(result['semantic_equal'])
        self.assertEqual(result['binary_node_count'], 1)
        self.assertEqual(result['attribute_count'], 2)
        self.assertTrue(all(row['status'] == 'equal' for row in result['attribute_checks']))

    def test_original_framework_tint_fixture_hash_and_semantics(self):
        self.assertEqual(len(ORIGINAL_TINT_COLOR_XML), 340)
        self.assertEqual(hashlib.sha256(ORIGINAL_TINT_COLOR_XML).hexdigest(),
                         'cf34dc5bdb4a6d1568143e115ac4e34448383ac772862ef0fdbb7fe8936c6dd3')
        decoded = (f'<selector xmlns:android="{ANDROID_XML_NS}">'
                   '<item android:color="?android:colorAccent"/></selector>').encode()
        result = vr.compare_binary_xml(ORIGINAL_TINT_COLOR_XML, decoded)
        self.assertTrue(result['semantic_equal'])
        self.assertEqual(result['binary_node_count'], 2)
        self.assertEqual(result['attribute_count'], 1)
        self.assertEqual(result['unresolved_framework_references'], 0)
        self.assertEqual(result['attribute_checks'][0]['typed_value']['data'], 0x01010435)


class BinaryXmlBoundaryTests(unittest.TestCase):
    @staticmethod
    def truncate_node(node, amount=4):
        shortened = bytearray(node[:-amount])
        struct.pack_into('<I', shortened, 4, len(shortened))
        return bytes(shortened)

    def test_binary_xml_document_bounds_are_exact(self):
        valid = BinaryXmlFixture().start().end().render()
        wrong_size = bytearray(valid)
        struct.pack_into('<I', wrong_size, 4, len(valid) + 4)
        for damaged in (valid[:-1], valid + b'extra', valid[:7], bytes(wrong_size)):
            with self.subTest(length=len(damaged)), self.assertRaises(ValueError):
                vr.parse_binary_xml(damaged)

    def test_unknown_xml_typed_values_and_chunks_fail_closed(self):
        for kind in (0x09, 0x7f, 0xff):
            with self.subTest(kind=kind), self.assertRaises(ValueError):
                vr.parse_binary_xml(binary_attribute_fixture(kind, 123).render())
        fixture = BinaryXmlFixture().start().end()
        fixture.nodes.insert(1, binary_xml_node(0x7777, b''))
        with self.assertRaisesRegex(ValueError, '(?i)(unsupported|unknown)'):
            vr.parse_binary_xml(fixture.render())

    def test_all_element_attribute_and_typed_string_indices_are_checked(self):
        # Element ns/name, attribute ns/name/raw text and TYPE_STRING data.
        for field_offset in (16, 20, 36, 40, 44, 52):
            with self.subTest(field_offset=field_offset):
                fixture = binary_attribute_fixture(3, 'text', namespace=None)
                start = bytearray(fixture.nodes[0])
                struct.pack_into('<I', start, field_offset, 0xfffffffe)
                fixture.nodes[0] = bytes(start)
                with self.assertRaisesRegex(ValueError, '(?i)(string|pool|index)'):
                    vr.parse_binary_xml(fixture.render())

    def test_attribute_truncation_count_and_layout_cannot_read_end_node(self):
        for case in ('truncated', 'count', 'start', 'size', 'special_index'):
            with self.subTest(case=case):
                fixture = binary_attribute_fixture(0x10, 7, namespace=None)
                start = bytearray(fixture.nodes[0])
                if case == 'truncated':
                    start = bytearray(self.truncate_node(start))
                else:
                    offset, value = {'count': (28, 2), 'start': (24, 24),
                                     'size': (26, 16), 'special_index': (30, 2)}[case]
                    struct.pack_into('<H', start, offset, value)
                fixture.nodes[0] = bytes(start)
                with self.assertRaisesRegex(ValueError, '(?i)(attribute|element)'):
                    vr.parse_binary_xml(fixture.render())

    def test_attribute_typed_value_header_size_and_reserved_byte_are_checked(self):
        for field_offset, format_code, value in ((48, '<H', 4), (48, '<H', 12), (50, '<B', 1)):
            with self.subTest(field_offset=field_offset, value=value):
                fixture = binary_attribute_fixture(0x10, 7, namespace=None)
                start = bytearray(fixture.nodes[0])
                struct.pack_into(format_code, start, field_offset, value)
                fixture.nodes[0] = bytes(start)
                with self.assertRaisesRegex(ValueError, '(?i)(value|header)'):
                    vr.parse_binary_xml(fixture.render())

    def test_end_node_truncation_and_nesting_mismatch_are_rejected(self):
        truncated = BinaryXmlFixture().start().end()
        truncated.nodes[-1] = self.truncate_node(truncated.nodes[-1])
        mismatch = BinaryXmlFixture().start('root').end('different')
        for fixture in (truncated, mismatch):
            with self.subTest(nodes=fixture.nodes), self.assertRaisesRegex(ValueError, '(?i)(end|nesting)'):
                vr.parse_binary_xml(fixture.render())

    def test_duplicate_binary_attributes_are_rejected(self):
        for namespace in (None, ANDROID_XML_NS):
            with self.subTest(namespace=namespace):
                fixture = BinaryXmlFixture()
                if namespace:
                    fixture.namespace()
                fixture.start(attrs=[(namespace, 'same', 0x10, 1), (namespace, 'same', 0x10, 2)]).end()
                if namespace:
                    fixture.namespace(start=False)
                with self.assertRaisesRegex(ValueError, '(?i)duplicate'):
                    vr.parse_binary_xml(fixture.render())

    def test_same_attribute_local_name_in_distinct_namespaces_is_allowed(self):
        fixture = BinaryXmlFixture().namespace('one', 'urn:one').namespace('two', 'urn:two')
        fixture.start(attrs=[('urn:one', 'same', 0x10, 1), ('urn:two', 'same', 0x10, 2)]).end()
        fixture.namespace('two', 'urn:two', False).namespace('one', 'urn:one', False)
        decoded = b'<view xmlns:a="urn:one" xmlns:b="urn:two" a:same="1" b:same="2"/>'
        self.assertTrue(vr.compare_binary_xml(fixture.render(), decoded)['semantic_equal'])

    def test_unclosed_mismatched_and_wrong_depth_namespaces_are_rejected(self):
        unclosed = BinaryXmlFixture().namespace().start().end()
        mismatch = BinaryXmlFixture().namespace().start().end().namespace('other', start=False)
        depth = BinaryXmlFixture().namespace().start().namespace(start=False).end()
        for fixture in (unclosed, mismatch, depth):
            with self.subTest(nodes=fixture.nodes), self.assertRaisesRegex(ValueError, '(?i)(namespace|incomplete)'):
                vr.parse_binary_xml(fixture.render())

    def test_cdata_string_mismatch_unknown_type_and_truncation_are_rejected(self):
        for case in ('string_mismatch', 'typed_integer', 'null_undefined', 'null_unknown', 'unknown_type', 'truncated'):
            with self.subTest(case=case):
                fixture = BinaryXmlFixture().start().cdata('text').end()
                cdata = bytearray(fixture.nodes[1])
                if case == 'string_mismatch':
                    struct.pack_into('<I', cdata, 24, fixture.index('different'))
                elif case in ('typed_integer', 'unknown_type', 'null_undefined', 'null_unknown'):
                    cdata[23] = {'typed_integer': 0x10, 'unknown_type': 0xff, 'null_undefined': 0, 'null_unknown': 0}[case]
                    if case.startswith('null_'):
                        struct.pack_into('<I', cdata, 24, 0 if case == 'null_undefined' else 0xffffffff)
                else:
                    cdata = bytearray(self.truncate_node(cdata))
                fixture.nodes[1] = bytes(cdata)
                with self.assertRaisesRegex(ValueError, '(?i)(cdata|type|value)'):
                    vr.parse_binary_xml(fixture.render())

    def test_resource_map_cannot_exceed_string_pool(self):
        fixture = BinaryXmlFixture().start().end()
        fixture.resource_map = [0] * (len(fixture.strings) + 1)
        with self.assertRaisesRegex(ValueError, '(?i)resource map'):
            vr.parse_binary_xml(fixture.render())

    def test_duplicate_string_pool_or_resource_map_is_rejected(self):
        for extra in (android_pool(['duplicate']), struct.pack('<HHI', 0x180, 8, 8)):
            with self.subTest(chunk=extra[:2]):
                fixture = BinaryXmlFixture().start().end()
                fixture.nodes.insert(0, extra)
                with self.assertRaisesRegex(ValueError, '(?i)(duplicate|resource map|pool)'):
                    vr.parse_binary_xml(fixture.render())

    def test_missing_end_missing_root_and_multiple_roots_are_rejected(self):
        fixtures = [BinaryXmlFixture().start(), BinaryXmlFixture(),
                    BinaryXmlFixture().start('one').end('one').start('two').end('two')]
        for fixture in fixtures:
            with self.subTest(nodes=fixture.nodes), self.assertRaisesRegex(ValueError, '(?i)(incomplete|roots)'):
                vr.parse_binary_xml(fixture.render())

    def test_adjacent_cdata_and_formatting_only_interelement_whitespace(self):
        fixture = BinaryXmlFixture().start('root').cdata('part ').cdata('two').end('root')
        self.assertTrue(vr.compare_binary_xml(fixture.render(), b'<root>part two</root>')['semantic_equal'])
        no_text = BinaryXmlFixture().start('root').start('child').end('child').end('root')
        decoded = b'<root>\n  <child/>\n</root>'
        self.assertTrue(vr.compare_binary_xml(no_text.render(), decoded)['semantic_equal'])


class NinePatchTests(unittest.TestCase):
    def test_pixel_and_stretch_and_padding_match(self):
        result = vr.compare_image(*ninepatch_fixture(), is_ninepatch=True)
        for key in ('rgba_pixels_equal', 'stretch_x_equal', 'stretch_y_equal', 'padding_equal',
                    'corners_transparent', 'border_only_opaque_black_or_transparent', 'png_crc_verified_both_files'):
            self.assertTrue(result[key], key)
        self.assertEqual(result['npTc']['x_divs'], [1, 3])
        self.assertEqual(result['original_rgba_sha256'], result['decoded_content_rgba_sha256'])
        self.assertFalse(result['resampling_performed'])
        self.assertFalse(result['compiled_chunk_roundtrip_verified'])

    def test_detect_changed_interior_pixel(self):
        result = vr.compare_image(*ninepatch_fixture(alter_pixel=True), is_ninepatch=True)
        self.assertFalse(result['rgba_pixels_equal'])
        self.assertTrue(result['stretch_x_equal'])

    def test_detect_changed_stretch_marker(self):
        result = vr.compare_image(*ninepatch_fixture(alter_marker=True), is_ninepatch=True)
        self.assertTrue(result['rgba_pixels_equal'])
        self.assertFalse(result['stretch_x_equal'])

    def test_detect_padding_mismatch(self):
        result = vr.compare_image(*ninepatch_fixture(padding=(1, 0, 0, 0)), is_ninepatch=True)
        self.assertFalse(result['padding_equal'])

    def test_reject_corrupt_png_crc(self):
        original, decoded = ninepatch_fixture()
        damaged = bytearray(original)
        damaged[29] ^= 1
        with self.assertRaisesRegex(ValueError, 'CRC'):
            vr.compare_image(bytes(damaged), decoded, is_ninepatch=True)

    def test_reject_png_trailing_data_and_chunk_overflow(self):
        original, _ = ninepatch_fixture()
        bad = bytearray(original)
        struct.pack_into('>I', bad, 8, 0x7fffffff)
        for data in (original + b'trailing', bytes(bad), original[:-1]):
            with self.subTest(length=len(data)), self.assertRaises(ValueError):
                vr.png_chunks(data)

    def test_reject_nptc_truncation_and_nonmonotonic_divisions(self):
        original, _ = ninepatch_fixture()
        nptc = dict(vr.png_chunks(original))['npTc']
        damaged = bytearray(nptc)
        struct.pack_into('>II', damaged, 32, 3, 1)
        for data in (nptc[:-1], bytes(damaged)):
            with self.subTest(data=data), self.assertRaises(ValueError):
                vr.parse_nptc(data, 4, 4)

    def test_reject_padding_outside_image(self):
        original, _ = ninepatch_fixture()
        nptc = bytearray(dict(vr.png_chunks(original))['npTc'])
        struct.pack_into('>I', nptc, 12, 9)
        with self.assertRaisesRegex(ValueError, 'padding'):
            vr.parse_nptc(bytes(nptc), 4, 4)

    def test_plain_image_does_not_crop(self):
        image = png_bytes(Image.new('RGBA', (3, 5), (1, 2, 3, 255)))
        result = vr.compare_image(image, image, is_ninepatch=False)
        self.assertTrue(result['rgba_pixels_equal'])
        self.assertEqual(result['decoded_dimensions'], [3, 5])
        self.assertNotIn('npTc', result)


class InputBoundaryTests(unittest.TestCase):
    def test_wrong_apk_hash_fails_before_opening_inventory_or_zip(self):
        with patch.object(vr, 'file_sha256', return_value='0' * 64), patch.object(vr.zipfile, 'ZipFile') as archive:
            with self.assertRaisesRegex(ValueError, 'no parsing'):
                vr.verify_resources(Path('input.apk'), Path('decoded'), Path('inventory.json'))
            archive.assert_not_called()

    def test_cannot_repin_verifier_to_testing_apk(self):
        with patch.object(vr, 'file_sha256') as digest:
            with self.assertRaisesRegex(ValueError, 'pinned'):
                vr.verify_resources(Path('test.apk'), Path('decoded'), Path('inventory.json'), '0' * 64)
            digest.assert_not_called()

    def test_unsafe_archive_paths_are_rejected(self):
        for name in ('../res/a.png', '/res/a.png', 'res\\a.png', 'C:/a.png', 'res/a:stream'):
            with self.subTest(name=name), self.assertRaises(ValueError):
                vr.safe_member(name)

    def test_output_cannot_overwrite_source_apk(self):
        with patch.object(sys, 'argv', ['verify_resources.py', 'input.apk', '--output', 'input.apk']), \
                patch.object(vr, 'verify_resources') as verify, patch.object(sys, 'stderr', io.StringIO()):
            self.assertEqual(vr.main(), 1)
            verify.assert_not_called()


if __name__ == '__main__':
    unittest.main()
