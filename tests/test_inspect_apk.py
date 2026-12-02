"""Regression tests for static parser and archive boundary checks."""
from pathlib import Path
import hashlib
import importlib.util
import struct
import sys
import tempfile
import unittest
from unittest.mock import patch
import warnings
import zipfile

TOOLS = Path(__file__).resolve().parents[1] / 'tools'
sys.path.insert(0, str(TOOLS))
import inspect_apk


def fixture_dex():
    descriptor = b'Lexample/Foo;'
    data = bytearray(152 + len(descriptor) + 2)
    data[:8] = b'dex\n039\0'
    struct.pack_into('<III', data, 32, len(data), 112, 0x12345678)
    struct.pack_into('<IIII', data, 56, 1, 112, 1, 116)
    struct.pack_into('<II', data, 96, 1, 120)
    struct.pack_into('<I', data, 112, 152)
    struct.pack_into('<I', data, 116, 0)
    struct.pack_into('<I', data, 120, 0)
    struct.pack_into('<I', data, 136, 0xffffffff)
    data[152:] = bytes([len(descriptor)]) + descriptor + b'\0'
    return data


class DexParserTests(unittest.TestCase):
    def test_descriptor_and_no_source_file(self):
        self.assertEqual(inspect_apk.dex_classes(fixture_dex()), [{'descriptor': 'Lexample/Foo;', 'source_file': None}])

    def test_reject_non_dex(self):
        with self.assertRaises(ValueError):
            inspect_apk.dex_classes(b'not executable')

    def test_reject_truncated_header_file_size(self):
        with self.assertRaises(ValueError):
            inspect_apk.dex_classes(fixture_dex()[:-1])

    def test_reject_table_size_overflow(self):
        data = fixture_dex()
        struct.pack_into('<I', data, 56, 0xffffffff)
        with self.assertRaises(ValueError):
            inspect_apk.dex_classes(data)

    def test_reject_invalid_type_index(self):
        data = fixture_dex()
        struct.pack_into('<I', data, 120, 99)
        with self.assertRaises(ValueError):
            inspect_apk.dex_classes(data)

    def test_reject_unterminated_string(self):
        data = fixture_dex()
        data[-1] = ord('x')
        with self.assertRaises(ValueError):
            inspect_apk.dex_classes(data)

    def test_uleb_boundaries(self):
        self.assertEqual(inspect_apk.read_uleb128(b'\xe5\x8e\x26', 0), (624485, 3))
        self.assertEqual(inspect_apk.read_uleb128(b'\xff\xff\xff\xff\x0f', 0), (0xffffffff, 5))
        for value in [b'', b'\x80', b'\xff\xff\xff\xff\x1f', b'\x80' * 6]:
            with self.subTest(value=value), self.assertRaises(ValueError):
                inspect_apk.read_uleb128(value, 0)


class ArchiveTests(unittest.TestCase):
    def test_safe_names_and_traversal(self):
        self.assertEqual(str(inspect_apk.safe_archive_path('assets/a.json')), 'assets/a.json')
        for name in ['', '../escape', '/etc/passwd', 'C:/temp/a', 'assets/../../x', 'assets\\x', 'assets/a:stream']:
            with self.subTest(name=name), self.assertRaises(ValueError):
                inspect_apk.safe_archive_path(name)

    def test_inventory_hashes_actual_bytes(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / 'fixture.apk'
            with zipfile.ZipFile(path, 'w') as archive:
                archive.writestr('assets/data.txt', b'example')
                archive.writestr('classes.dex', fixture_dex())
            result = inspect_apk.inspect(path)
            self.assertEqual(result['entry_count'], 2)
            self.assertEqual(result['artifact_sha256'], hashlib.sha256(path.read_bytes()).hexdigest())
            self.assertEqual(result['dex'][0]['class_count'], 1)
            self.assertEqual(result['dex'][0]['application_class_count'], 0)

    def test_reject_duplicate_entries(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / 'duplicate.apk'
            with warnings.catch_warnings():
                warnings.simplefilter('ignore', UserWarning)
                with zipfile.ZipFile(path, 'w') as archive:
                    archive.writestr('a', b'first')
                    archive.writestr('a', b'second')
            with self.assertRaises(ValueError):
                inspect_apk.inspect(path)

    def test_reject_unsafe_archive_without_extracting(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / 'traversal.apk'
            with zipfile.ZipFile(path, 'w') as archive:
                archive.writestr('../outside', b'x')
            with self.assertRaises(ValueError):
                inspect_apk.inspect(path)
            self.assertFalse((Path(directory).parent / 'outside').exists())

    def test_entry_size_limit(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / 'large.apk'
            with zipfile.ZipFile(path, 'w') as archive:
                archive.writestr('assets/data', b'123')
            with patch.object(inspect_apk, 'MAX_ENTRY_BYTES', 2), self.assertRaises(ValueError):
                inspect_apk.inspect(path)

if __name__ == '__main__':
    unittest.main()
