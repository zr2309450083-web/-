"""In-memory regression fixtures for resource-table and NinePatch verification.

No APK/member/temp file is created; Python -B also prevents bytecode writes.
"""
from pathlib import Path
import io
import struct
import sys
import unittest
from unittest.mock import patch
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
