"""Maintenance-command regression tests; no network or Java installation required."""
from pathlib import Path
import hashlib
import json
import sys
import tempfile
import unittest
from unittest.mock import patch
import zipfile

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tools'))
import maintain


class MaintenanceTests(unittest.TestCase):
    def test_external_path_strips_only_extended_prefix(self):
        self.assertEqual(maintain.external_path(Path('ordinary/path')), str(Path('ordinary/path')))
        self.assertEqual(maintain.external_path(Path('\\\\?\\C:\\folder\\file')), 'C:\\folder\\file')

    def test_wrong_cached_tool_is_never_executed_or_downloaded(self):
        with tempfile.TemporaryDirectory() as directory:
            target = Path(directory) / 'tool.jar'
            target.write_bytes(b'wrong executable')
            with patch.object(maintain.urllib.request, 'urlopen') as network:
                with self.assertRaisesRegex(ValueError, 'checksum mismatch'):
                    maintain.download('https://invalid.example/tool.jar', target, '0' * 64)
                network.assert_not_called()

    def test_cached_tool_with_expected_hash_needs_no_network(self):
        with tempfile.TemporaryDirectory() as directory:
            target = Path(directory) / 'tool.jar'
            data = b'known test tool bytes'
            target.write_bytes(data)
            with patch.object(maintain.urllib.request, 'urlopen') as network:
                self.assertEqual(maintain.download('https://invalid.example/tool.jar', target, hashlib.sha256(data).hexdigest()), target)
                network.assert_not_called()

    def test_comparison_detects_changed_asset(self):
        with tempfile.TemporaryDirectory() as directory:
            target = Path(directory) / 'rebuilt.apk'
            with zipfile.ZipFile(target, 'w') as archive:
                archive.writestr('assets/config.json', b'{"changed":true}')
            baseline = {'entries': [{'path': 'assets/config.json', 'sha256': hashlib.sha256(b'original').hexdigest()}], 'dex': []}
            with patch.object(maintain, 'baseline', return_value=baseline):
                report = maintain.compare_apk(target)
            self.assertEqual(report['result'], 'failed')
            self.assertEqual(report['mismatches'], [{'path': 'assets/config.json', 'reason': 'sha256 differs'}])

    def test_comparison_detects_missing_native_library(self):
        with tempfile.TemporaryDirectory() as directory:
            target = Path(directory) / 'rebuilt.apk'
            with zipfile.ZipFile(target, 'w'):
                pass
            baseline = {'entries': [{'path': 'lib/arm64-v8a/libmissing.so', 'sha256': '0' * 64}], 'dex': []}
            with patch.object(maintain, 'baseline', return_value=baseline):
                report = maintain.compare_apk(target)
            self.assertEqual(report['result'], 'failed')
            self.assertEqual(report['mismatches'][0]['reason'], 'missing')

    def test_recovered_corpus_preserves_binary_dependencies_and_class_inventory(self):
        report = maintain.verify(strict_baseline=False)
        self.assertEqual(report['result'], 'passed')
        self.assertEqual(report['application_smali_classes'], 977)
        self.assertEqual(report['java_reference_files'], 205)

if __name__ == '__main__':
    unittest.main()
