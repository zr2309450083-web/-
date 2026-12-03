"""Resource report contract tests: all source/archive objects stay in memory."""
from pathlib import Path
import json
import struct
import sys
from types import SimpleNamespace
import unittest
from unittest.mock import patch
import zipfile

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tools'))
import verify_resources as vr
from test_verify_resources import android_pool, complex_value_entry, simple_value_entry, value_resource_table
from test_verify_manifest import DECODED, METADATA, manifest_fixture


def report_xml(value_type=None, value=0):
    pool = android_pool(['item', 'color'])
    count = int(value_type is not None)
    start = (struct.pack('<HHIII', 0x102, 16, 36 + count * 20, 1, 0xffffffff)
             + struct.pack('<IIHHHHHH', 0xffffffff, 0, 20, 20, count, 0, 0, 0))
    if count:
        start += struct.pack('<IIIHBBI', 0xffffffff, 1, 0xffffffff, 8, 0, value_type, value)
    end = struct.pack('<HHIIIII', 0x103, 16, 24, 1, 0xffffffff, 0xffffffff, 0)
    body = pool + start + end
    return struct.pack('<HHI', 3, 8, 8 + len(body)) + body


VALUES = (b'<resources><style name="sample_style" parent="">'
          b'<item name="android:background">7</item></style></resources>')


class ReportContractTests(unittest.TestCase):
    def run_report(self, decoded=b'<item/>', original=None, change_decoded_hash=False,
                   values=VALUES, manifest=DECODED, metadata=METADATA,
                   changed_input=None, changed_values_set=False, unknown_bag_name=False):
        apk, root, inventory_path = Path('original.apk'), Path('decoded'), Path('inventory.json')
        original = report_xml() if original is None else original
        table = value_resource_table([
            ('drawable', [('sample', simple_value_entry(3, 0))]),
            ('style', [('sample_style', complex_value_entry(0, [(0x0101fffe if unknown_bag_name else 0x010100d4, 0x10, 7)]))]),
        ], strings=['res/sample.xml'])
        members = {'resources.arsc': table, 'res/sample.xml': original,
                   'AndroidManifest.xml': manifest_fixture().render()}
        inventory = {'artifact_sha256': vr.EXPECTED_APK_SHA256, 'artifact_size': 102878403,
                     'entries': [{'path': name, 'size': len(data), 'sha256': vr.sha256(data)}
                                 for name, data in members.items()]}
        public = (b'<resources><public id="0x7f010000" type="drawable" name="sample"/>'
                  b'<public id="0x7f020000" type="style" name="sample_style"/></resources>')
        files = {inventory_path: json.dumps(inventory).encode(), root / 'res/values/public.xml': public,
                 root / 'res/drawable/sample.xml': decoded, root / 'res/values/styles.xml': values,
                 root / 'AndroidManifest.xml': manifest, root / 'apktool.yml': metadata}
        paths = {path: SimpleNamespace(read_bytes=lambda data=data: data) for path, data in files.items()}
        paths[apk] = SimpleNamespace(stat=lambda: SimpleNamespace(st_size=102878403))
        value_paths = {name: root / name for name in ('res/values/public.xml', 'res/values/styles.xml')}
        infos = []
        for name, data in members.items():
            info = zipfile.ZipInfo(name)
            info.file_size = len(data)
            infos.append(info)
        archive = SimpleNamespace(infolist=lambda: infos, getinfo=lambda name: next(i for i in infos if i.filename == name),
                                  read=lambda info: members[info.filename])

        def digest(path):
            if path == apk:
                return vr.EXPECTED_APK_SHA256
            if change_decoded_hash and path == root / 'res/drawable/sample.xml':
                return '0' * 64
            if changed_input is not None and path == root / changed_input:
                return '0' * 64
            return vr.sha256(files[path])

        final_paths = {**value_paths, 'res/values/added.xml': root / 'res/values/added.xml'} if changed_values_set else value_paths
        with patch.object(vr, 'extended', side_effect=lambda path: paths[path]), \
                patch.object(vr, 'file_sha256', side_effect=digest), \
                patch.object(vr, 'decoded_values_paths', side_effect=[value_paths, final_paths]), \
                patch.object(vr.zipfile, 'ZipFile') as zip_class:
            zip_class.return_value.__enter__.return_value = archive
            result = vr.verify_resources(apk, root, inventory_path)
            zip_class.assert_called_once_with(paths[apk], 'r')
            return result

    def test_schema_preserves_old_checks_and_accounts_for_values_and_manifest(self):
        report = self.run_report()
        self.assertEqual(report['schema_version'], 3)
        self.assertEqual(report['result'], 'passed')
        self.assertTrue(all(status == 'passed' for status in report['check_results'].values()))
        self.assertEqual(report['summary']['resource_members_checked'], 2)
        self.assertEqual(report['summary']['public_id_type_name_matches'], 2)
        self.assertEqual(report['summary']['typed_entry_variants'], 2)
        self.assertEqual(report['summary']['complex_entry_variants_parsed'], 1)
        self.assertEqual(report['summary']['binary_xml_semantic_equal'], 1)
        self.assertEqual(report['summary']['values_equal'], 1)
        self.assertEqual(report['summary']['values_file_variants_excluded'], 1)
        self.assertEqual(report['summary']['values_unresolved'], 0)
        evidence = report['resource_table']['value_evidence']
        self.assertEqual(evidence['status'], 'statically_compared')
        for key in ('all_variants_parsed', 'all_values_compared_to_decoded_values',
                    'all_non_file_values_compared_to_decoded_values', 'file_backed_variants_verified_by_member_checks'):
            self.assertTrue(evidence[key], key)
        self.assertEqual(len(evidence['variants']), 2)
        self.assertEqual(evidence['variants'][1]['maps'][0]['name_id'], '0x010100d4')
        self.assertEqual(evidence['typed_value_count'], 2)
        self.assertEqual(evidence['variants'][0]['configuration_index'], 0)
        self.assertEqual(len(evidence['configurations']), 1)
        checks = report['values_comparison']['variant_checks']
        self.assertEqual({row['configuration_index'] for row in checks}, {0})
        self.assertFalse(any('config_hex' in row for row in checks))
        value_check = next(row for row in checks if row['status'] == 'equal')
        self.assertEqual(value_check['source_file'], 'res/values/styles.xml')
        self.assertEqual(len(report['values_comparison']['configuration_profiles']), 1)
        self.assertEqual(report['values_comparison']['configuration_profiles'][0]['configuration_index'], 0)
        self.assertFalse(any('profile' in row for row in checks))
        self.assertEqual(report['manifest_comparison']['status'], 'equal')
        self.assertTrue(report['manifest_comparison']['original_member_inventory_check']['matches_inventory'])
        self.assertEqual(report['summary']['manifest_metadata_fields_injected'], 4)
        uncertainties = report['remaining_uncertainties']
        for key in ('binary_xml_content_normalization_verified',
                    'all_resource_table_values_and_bags_verified_against_decoded_values',
                    'all_non_file_table_variants_verified_against_values_xml',
                    'manifest_binary_xml_normalization_verified'):
            self.assertTrue(uncertainties[key], key)
        for key in ('framework_resource_values_dereferenced', 'style_inheritance_evaluated',
                    'ninepatch_compiled_chunk_roundtrip_verified', 'android_runtime_rendering_verified'):
            self.assertFalse(uncertainties[key], key)
        self.assertTrue(report['input']['source_unchanged'])
        self.assertTrue(report['input']['decoded_mapped_resources_unchanged'])
        self.assertTrue(report['input']['decoded_values_manifest_metadata_unchanged'])
        self.assertEqual(report['input']['decoded_input_sha256_before'], report['input']['decoded_input_sha256_after'])
        self.assertFalse(report['reproduce']['writes_without_output_argument'])
        json.dumps(report, allow_nan=False)

    def test_changed_xml_fails_without_changing_legacy_result(self):
        for decoded, original in ((b'<changed/>', None),
                                  (b'<changed color="?android:unknown_attribute"/>', report_xml(2, 0x0101fffe)),
                                  (b'<item color="7"/>', report_xml(2, 0x0101fffe))):
            with self.subTest(decoded=decoded):
                report = self.run_report(decoded=decoded, original=original)
                self.assertEqual(report['result'], 'failed')
                self.assertEqual(report['check_results']['legacy_mapping_images_ninepatch'], 'passed')
                self.assertEqual(report['summary']['binary_xml_different'], 1)
                self.assertFalse(report['remaining_uncertainties']['binary_xml_content_normalization_verified'])

    def test_unresolved_framework_xml_is_incomplete_not_passed(self):
        report = self.run_report(decoded=b'<item color="?android:unknown_attribute"/>',
                                 original=report_xml(2, 0x0101fffe))
        self.assertEqual(report['result'], 'incomplete')
        self.assertEqual(report['summary']['binary_xml_unresolved'], 1)
        self.assertEqual(report['summary']['binary_xml_semantic_equal'], 0)
        check = report['xml_normalization']['checks'][0]['attribute_checks'][0]
        self.assertEqual(check['typed_value']['data'], 0x0101fffe)
        self.assertEqual(check['normalized']['resource_id'], '0x0101fffe')
        self.assertEqual(check['status'], 'unresolved')
        self.assertFalse(report['remaining_uncertainties']['binary_xml_content_normalization_verified'])

    def test_values_failure_propagates_and_does_not_hide_behind_unresolved_xml(self):
        for options in ({}, {'decoded': b'<item color="?android:unknown_attribute"/>',
                             'original': report_xml(2, 0x0101fffe)}):
            with self.subTest(options=options):
                report = self.run_report(values=VALUES.replace(b'>7<', b'>8<'), **options)
                self.assertEqual(report['result'], 'failed')
                self.assertEqual(report['check_results']['resource_values_against_decoded_values'], 'failed')
                self.assertEqual(report['check_results']['legacy_mapping_images_ninepatch'], 'passed')
                self.assertFalse(report['remaining_uncertainties']['all_non_file_table_variants_verified_against_values_xml'])

    def test_unknown_values_map_is_incomplete(self):
        report = self.run_report(unknown_bag_name=True,
                                 values=VALUES.replace(b'android:background', b'android:unknown_attribute'))
        self.assertEqual(report['result'], 'incomplete')
        self.assertEqual(report['check_results']['resource_values_against_decoded_values'], 'incomplete')
        self.assertFalse(report['resource_table']['value_evidence']['all_values_compared_to_decoded_values'])

    def test_manifest_or_metadata_failure_propagates(self):
        for options in ({'manifest': DECODED.replace(b'fixture.app', b'other.app')},
                        {'metadata': METADATA.replace(b'versionCode: 79', b'versionCode: 80')}):
            with self.subTest(options=options):
                report = self.run_report(**options)
                self.assertEqual(report['result'], 'failed')
                self.assertEqual(report['check_results']['manifest_combined_representation'], 'failed')
                self.assertFalse(report['remaining_uncertainties']['manifest_binary_xml_normalization_verified'])
                self.assertEqual(report['check_results']['resource_values_against_decoded_values'], 'passed')

    def test_decoded_input_hash_change_is_detected(self):
        with self.assertRaisesRegex(ValueError, 'Decoded resource changed'):
            self.run_report(change_decoded_hash=True)
        for name in ('res/values/styles.xml', 'AndroidManifest.xml', 'apktool.yml'):
            with self.subTest(name=name), self.assertRaisesRegex(ValueError, 'values/Manifest/metadata changed'):
                self.run_report(changed_input=name)

    def test_values_file_set_addition_is_detected(self):
        with self.assertRaisesRegex(ValueError, 'values file set changed'):
            self.run_report(changed_values_set=True)

    def test_value_evidence_rejects_missing_variant_and_count_drift(self):
        table = vr.parse_resource_table(value_resource_table([
            ('integer', [('one', simple_value_entry(0x10, 1))]),
        ]))
        table['entry_variants'] = 2
        with self.assertRaisesRegex(ValueError, 'variant coverage'):
            vr.resource_table_value_evidence(table)
        table['entry_variants'] = 1
        table['value_type_counts']['int_dec'] = 2
        with self.assertRaisesRegex(ValueError, 'typed value coverage'):
            vr.resource_table_value_evidence(table)


if __name__ == '__main__':
    unittest.main()
