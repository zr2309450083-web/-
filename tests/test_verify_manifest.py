"""In-memory regression tests for the observed apktool Manifest sidecar profile.

No APK, member, source fixture or temporary file is opened or written.
SPDX-License-Identifier: GPL-3.0-only
"""
from pathlib import Path
import hashlib
import json
import sys
import unittest
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tools'))
import verify_manifest as vm
import verify_resources as vr
from test_verify_resources import BinaryXmlFixture, binary_xml_node


NS = 'http://schemas.android.com/apk/res/android'
# Public Android constants in these native fixtures are independent of the
# verifier's finite table. Patching supplies only this small fixture vocabulary.
ATTRIBUTE_IDS = {
    'versionCode': '0x0101021b', 'versionName': '0x0101021c',
    'minSdkVersion': '0x0101020c', 'targetSdkVersion': '0x01010270',
    'name': '0x01010003', 'enabled': '0x0101000e', 'configChanges': '0x0101001f',
}
METADATA = (b'version: 3.0.3\nusesFramework:\n  ids:\n  - 1\n'
            b'sdkInfo:\n  minSdkVersion: 29\n  targetSdkVersion: 35\n'
            b'versionInfo:\n  versionCode: 79\n  versionName: 0.9.8\n'
            b'resourcesInfo:\n  packageId: 127\ndoNotCompress:\n- arsc\n- dex\n')
DECODED = (f'<manifest xmlns:a="{NS}" package="fixture.app">'
           '<application a:name="fixture.Application" a:enabled="true"/>'
           '</manifest>').encode()
FULL_DECODED = (f'<manifest xmlns:a="{NS}" package="fixture.app" '
                'a:versionCode="79" a:versionName="0.9.8">'
                '<uses-sdk a:minSdkVersion="29" a:targetSdkVersion="35"/>'
                '<application a:name="fixture.Application" a:enabled="true"/>'
                '</manifest>').encode()


def manifest_fixture(*, version_name='0.9.8', version_type=3, sdk=True,
                     version=True, root='manifest', resource_names=None,
                     sdk_first=True, config_changes=False):
    names = {(NS, name): int(resource_id, 16) for name, resource_id in ATTRIBUTE_IDS.items()}
    if resource_names is not None:
        names = resource_names
    fixture = BinaryXmlFixture(names).namespace()
    attrs = [(None, 'package', 3, 'fixture.app')]
    if version:
        attrs.extend([(NS, 'versionCode', 0x10, 79),
                      (NS, 'versionName', version_type, version_name)])
    fixture.start(root, attrs)

    def append_sdk():
        fixture.start('uses-sdk', [(NS, 'minSdkVersion', 0x10, 29),
                                  (NS, 'targetSdkVersion', 0x10, 35)]).end('uses-sdk')

    if sdk and sdk_first:
        append_sdk()
    app_attrs = [(NS, 'name', 3, 'fixture.Application'), (NS, 'enabled', 0x12, 0xffffffff)]
    if config_changes:
        app_attrs.append((NS, 'configChanges', 0x11, 0x200))
    fixture.start('application', app_attrs).end('application')
    if sdk and not sdk_first:
        append_sdk()
    return fixture.end(root).namespace(start=False)


class ApktoolManifestMetadataTests(unittest.TestCase):
    def test_observed_sections_and_source_lines(self):
        result = vm.parse_apktool_manifest_metadata(METADATA)
        self.assertEqual(result['sdkInfo'], {'minSdkVersion': 29, 'targetSdkVersion': 35})
        self.assertEqual(result['versionInfo'], {'versionCode': 79, 'versionName': '0.9.8'})
        self.assertEqual(len(result['fields']), 4)
        first = result['fields'][0]
        self.assertEqual((first['section'], first['key'], first['line'], first['raw_scalar']),
                         ('sdkInfo', 'minSdkVersion', 6, '29'))
        self.assertEqual(vm.parse_apktool_manifest_metadata(METADATA.replace(b'\n', b'\r\n'))['sdkInfo'],
                         result['sdkInfo'])

    def test_version_name_keeps_string_lexical_form(self):
        for scalar in (b'001', b'"001"', b"'001'", b'15', b'"true"'):
            with self.subTest(scalar=scalar):
                parsed = vm.parse_apktool_manifest_metadata(METADATA.replace(b'0.9.8', scalar))
                expected = scalar.decode().strip('\'"')
                self.assertIsInstance(parsed['versionInfo']['versionName'], str)
                self.assertEqual(parsed['versionInfo']['versionName'], expected)

    def test_duplicate_sections_and_fields_are_rejected(self):
        cases = [METADATA + b'sdkInfo:\n  minSdkVersion: 29\n  targetSdkVersion: 35\n',
                 METADATA.replace(b'  versionCode: 79\n', b'  versionCode: 79\n  versionCode: 79\n'),
                 METADATA + b'resourcesInfo:\n  packageId: 127\n']
        for data in cases:
            with self.subTest(data=data), self.assertRaisesRegex(ValueError, 'Duplicate'):
                vm.parse_apktool_manifest_metadata(data)

    def test_complex_and_unknown_selected_fields_are_rejected(self):
        cases = [METADATA.replace(b'sdkInfo:\n', b'sdkInfo: {minSdkVersion: 29}\n'),
                 METADATA.replace(b'  minSdkVersion: 29', b'  minSdkVersion: [29]'),
                 METADATA.replace(b'  minSdkVersion: 29', b'  minSdkVersion: &value 29'),
                 METADATA.replace(b'  minSdkVersion: 29', b'  minSdkVersion: *value'),
                 METADATA.replace(b'  minSdkVersion: 29', b'  minSdkVersion:\n    number: 29'),
                 METADATA.replace(b'  minSdkVersion: 29', b'  minSdkVersion: !!int 29'),
                 METADATA.replace(b'  versionName: 0.9.8', b'  versionName: |\n    0.9.8'),
                 METADATA.replace(b'  versionName: 0.9.8', b'  versionName: "a\\nb"'),
                 METADATA.replace(b'  targetSdkVersion: 35', b'  targetSdkVersion: 35\n  maxSdkVersion: 35'),
                 METADATA.replace(b'  versionCode: 79', b'  <<: *defaults\n  versionCode: 79'),
                 METADATA.replace(b'  versionCode: 79', b'\tversionCode: 79')]
        for data in cases:
            with self.subTest(data=data), self.assertRaises(ValueError):
                vm.parse_apktool_manifest_metadata(data)

    def test_missing_sdk_version_or_sections_are_rejected(self):
        for line in (b'  minSdkVersion: 29\n', b'  targetSdkVersion: 35\n',
                     b'  versionCode: 79\n', b'  versionName: 0.9.8\n'):
            with self.subTest(line=line), self.assertRaisesRegex(ValueError, 'Missing'):
                vm.parse_apktool_manifest_metadata(METADATA.replace(line, b''))
        with self.assertRaisesRegex(ValueError, 'Missing'):
            vm.parse_apktool_manifest_metadata(b'versionInfo:\n  versionCode: 79\n  versionName: 0.9.8\n')

    def test_numeric_scalars_are_decimal_nonnegative_int32(self):
        for scalar in (b'-1', b'0x1d', b'29.0', b'true', b'2147483648', b'""'):
            with self.subTest(scalar=scalar), self.assertRaises(ValueError):
                vm.parse_apktool_manifest_metadata(METADATA.replace(b'minSdkVersion: 29',
                                                                    b'minSdkVersion: ' + scalar))


class ManifestComparisonTests(unittest.TestCase):
    def setUp(self):
        self.ids_patch = patch.dict(vr.FRAMEWORK_XML_ATTRIBUTE_IDS, ATTRIBUTE_IDS, clear=True)
        self.ids_patch.start()
        self.addCleanup(self.ids_patch.stop)

    def compare(self, decoded=DECODED, metadata=METADATA, original=None):
        return vm.compare_manifest_xml(manifest_fixture().render() if original is None else original,
                                       decoded, metadata, {}, vr)

    def test_reconstructs_four_fields_only_in_memory_and_records_input_hashes(self):
        original = manifest_fixture().render()
        report = self.compare(original=original)
        self.assertEqual(report['status'], 'equal')
        self.assertTrue(report['semantic_equal'])
        self.assertTrue(report['metadata_consistent'])
        self.assertTrue(report['strict_resource_map'])
        self.assertTrue(report['resource_map_identity_verified'])
        self.assertTrue(report['special_attribute_indices_verified'])
        self.assertEqual(report['binary_node_count'], 3)
        self.assertEqual(report['decoded_node_count'], 3)
        norm = report['normalization']
        self.assertEqual(norm['decoded_original_node_count'], 2)
        self.assertEqual(norm['decoded_original_attribute_count'], 3)
        self.assertEqual(norm['injected_field_count'], 4)
        self.assertTrue(norm['injected_uses_sdk_node'])
        self.assertTrue(norm['reconstruction_in_memory_only'])
        self.assertTrue(all(row['source'] == 'apktool_metadata' for row in norm['field_sources']))
        self.assertTrue(all(row['original_metadata_equal'] for row in norm['field_sources']))
        for key, data in [('original_manifest_sha256', original), ('decoded_manifest_sha256', DECODED),
                          ('apktool_metadata_sha256', METADATA)]:
            self.assertEqual(report['input'][key], hashlib.sha256(data).hexdigest())
        json.dumps(report, allow_nan=False)

    def test_existing_fields_remain_and_must_agree_with_sidecar(self):
        report = self.compare(FULL_DECODED)
        self.assertEqual(report['status'], 'equal')
        self.assertEqual(report['normalization']['injected_field_count'], 0)
        self.assertFalse(report['normalization']['injected_uses_sdk_node'])
        self.assertTrue(all(row['source'] == 'decoded_xml_and_apktool_metadata'
                            for row in report['normalization']['field_sources']))

    def test_partial_existing_sdk_only_restores_missing_field(self):
        decoded = FULL_DECODED.replace(b' a:targetSdkVersion="35"', b'')
        report = self.compare(decoded)
        self.assertTrue(report['semantic_equal'])
        self.assertEqual(report['normalization']['injected_field_count'], 1)
        self.assertFalse(report['normalization']['injected_uses_sdk_node'])

    def test_sidecar_tampering_is_different_even_when_xml_matches_original(self):
        for old, new in ((b'versionCode: 79', b'versionCode: 80'),
                         (b'versionName: 0.9.8', b'versionName: 0.9.9'),
                         (b'minSdkVersion: 29', b'minSdkVersion: 30'),
                         (b'targetSdkVersion: 35', b'targetSdkVersion: 34')):
            for decoded in (DECODED, FULL_DECODED):
                with self.subTest(new=new, existing=decoded == FULL_DECODED):
                    report = self.compare(decoded, METADATA.replace(old, new))
                    self.assertEqual(report['status'], 'different')
                    self.assertFalse(report['semantic_equal'])
                    self.assertFalse(report['metadata_consistent'])
                    self.assertTrue(any(not row['original_metadata_equal']
                                        for row in report['normalization']['field_sources']))

    def test_existing_xml_conflicts_are_not_overwritten(self):
        for old, new, name, expected in ((b'versionCode="79"', b'versionCode="80"', 'versionCode', '80'),
                                         (b'versionName="0.9.8"', b'versionName="0.9.9"', 'versionName', '0.9.9'),
                                         (b'minSdkVersion="29"', b'minSdkVersion="28"', 'minSdkVersion', '28'),
                                         (b'targetSdkVersion="35"', b'targetSdkVersion="34"', 'targetSdkVersion', '34')):
            with self.subTest(name=name):
                report = self.compare(FULL_DECODED.replace(old, new))
                self.assertEqual(report['status'], 'different')
                source = next(row for row in report['normalization']['field_sources'] if row['key'] == name)
                self.assertFalse(source['injected'])
                self.assertFalse(source['decoded_metadata_equal'])
                check = next(row for row in report['attribute_checks'] if row['name'] == name)
                self.assertEqual(check['decoded_text'], expected)
                self.assertEqual(check['status'], 'different')

    def test_missing_original_sdk_or_versions_cannot_be_hidden_by_reconstruction(self):
        for options in ({'sdk': False}, {'version': False}):
            with self.subTest(options=options):
                report = self.compare(original=manifest_fixture(**options).render())
                self.assertEqual(report['status'], 'different')
                self.assertFalse(report['semantic_equal'])
                self.assertFalse(report['metadata_consistent'])

    def test_version_name_numeric_text_is_a_string_and_wrong_compiled_type_fails(self):
        for scalar in (b'001', b'"001"', b"'001'"):
            metadata = METADATA.replace(b'0.9.8', scalar)
            original = manifest_fixture(version_name='001').render()
            with self.subTest(scalar=scalar):
                report = self.compare(metadata=metadata, original=original)
                self.assertTrue(report['semantic_equal'])
                check = next(row for row in report['attribute_checks'] if row['name'] == 'versionName')
                self.assertEqual(check['decoded_normalized'], {'kind': 'string', 'value': '001'})
        report = self.compare(metadata=METADATA.replace(b'0.9.8', b'1'),
                              original=manifest_fixture(version_name=1, version_type=0x10).render())
        self.assertEqual(report['status'], 'different')
        self.assertFalse(report['metadata_consistent'])

    def test_injected_version_string_metacharacters_are_literal(self):
        for value, scalar in (('@literal', b"'@literal'"), ('?literal', b"'?literal'"),
                              ('a"b', b"'a\"b'"), ("a'b", b'"a\'b"')):
            with self.subTest(value=value):
                report = self.compare(metadata=METADATA.replace(b'0.9.8', scalar),
                                      original=manifest_fixture(version_name=value).render())
                self.assertTrue(report['semantic_equal'])

    def test_wrong_roots_are_rejected(self):
        with self.assertRaisesRegex(ValueError, 'root must be manifest'):
            self.compare(DECODED.replace(b'manifest', b'other'))
        with self.assertRaisesRegex(ValueError, 'root must be manifest'):
            self.compare(original=manifest_fixture(root='other').render())
        with self.assertRaisesRegex(ValueError, 'root must be manifest'):
            self.compare(DECODED.replace(b'<manifest ', b'<a:manifest ').replace(b'</manifest>', b'</a:manifest>'))

    def test_unknown_or_changed_decoded_nodes_and_attributes_are_not_ignored(self):
        for decoded in (DECODED.replace(b'</manifest>', b'<unknown/></manifest>'),
                        DECODED.replace(b'application', b'unknown'),
                        DECODED.replace(b'package="fixture.app"', b'package="other.app"'),
                        DECODED.replace(b'a:enabled="true"', b'a:enabled="false"'),
                        DECODED.replace(b'<application ', b'<application extra="value" ')):
            with self.subTest(decoded=decoded):
                report = self.compare(decoded)
                self.assertEqual(report['status'], 'different')
                self.assertFalse(report['semantic_equal'])

    def test_existing_child_order_and_observed_sdk_insertion_position_are_strict(self):
        sdk = b'<uses-sdk a:minSdkVersion="29" a:targetSdkVersion="35"/>'
        reordered = FULL_DECODED.replace(sdk, b'').replace(b'</manifest>', sdk + b'</manifest>')
        self.assertEqual(self.compare(reordered)['status'], 'different')
        report = self.compare(original=manifest_fixture(sdk_first=False).render())
        self.assertEqual(report['status'], 'different')
        self.assertFalse(report['tree_structure_equal'])

    def test_duplicate_sdk_nodes_and_invalid_metadata_are_rejected(self):
        for data in (FULL_DECODED.replace(b'<uses-sdk ', b'<uses-sdk/><uses-sdk '),):
            with self.assertRaisesRegex(ValueError, 'Duplicate decoded uses-sdk'):
                self.compare(data)
        for metadata in (METADATA.replace(b'  minSdkVersion: 29\n', b''),
                         METADATA.replace(b'  versionCode: 79', b'  versionCode: [79]'),
                         METADATA + b'versionInfo:\n'):
            with self.subTest(metadata=metadata), self.assertRaises(ValueError):
                self.compare(metadata=metadata)

    def test_independent_resource_map_name_ids_are_required(self):
        names = {(NS, name): int(resource_id, 16) for name, resource_id in ATTRIBUTE_IDS.items()}
        names[(NS, 'versionCode')] = int(ATTRIBUTE_IDS['versionName'], 16)
        report = self.compare(original=manifest_fixture(resource_names=names).render())
        self.assertTrue(report['normalized_tree_equal'])
        self.assertEqual(report['status'], 'different')
        self.assertFalse(report['resource_map_identity_verified'])
        check = next(row for row in report['attribute_checks'] if row['name'] == 'versionCode')
        self.assertEqual(check['name_identity']['status'], 'different')

    def test_missing_independent_attribute_identity_is_unresolved(self):
        with patch.dict(vr.FRAMEWORK_XML_ATTRIBUTE_IDS, {}, clear=True):
            report = self.compare()
        self.assertEqual(report['status'], 'unresolved')
        self.assertFalse(report['semantic_equal'])
        self.assertTrue(report['metadata_consistent'])

    def test_finite_manifest_flags_are_checked_unknown_flags_remain_unresolved(self):
        original = manifest_fixture(config_changes=True).render()
        with patch.dict(vr.FLAG_ATTRIBUTES, {'configChanges': {'uiMode': 0x200}}):
            for text, expected in (('uiMode', 'equal'), ('uiMode|unknown', 'unresolved'),
                                   ('0', 'different')):
                decoded = DECODED.replace(b'a:enabled="true"',
                                          ('a:enabled="true" a:configChanges="' + text + '"').encode())
                with self.subTest(text=text):
                    report = self.compare(decoded, original=original)
                    self.assertEqual(report['status'], expected)
                    self.assertEqual(report['semantic_equal'], expected == 'equal')

    def test_unknown_binary_nodes_are_not_skipped(self):
        fixture = manifest_fixture()
        fixture.nodes.insert(2, binary_xml_node(0x7777, b''))
        with self.assertRaisesRegex(ValueError, 'Unsupported binary XML chunk'):
            self.compare(original=fixture.render())


if __name__ == '__main__':
    unittest.main()
