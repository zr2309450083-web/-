"""Independently pinned AOSP public-symbol and format ABI regressions.

The expected ID rows are an offline projection of android-15.0.0_r1
public-final.xml, not generated from the verifier at test time.
SPDX-License-Identifier: GPL-3.0-only
"""
from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tools'))
import verify_resources as vr
from test_verify_resources import BinaryXmlFixture


# Each row independently matched public-final.xml (SHA-256 recorded in provenance).
ADDED_SYMBOLS = {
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


class FrameworkSymbolTests(unittest.TestCase):
    def test_added_public_symbols_have_exact_independently_sourced_ids(self):
        self.assertEqual(len(ADDED_SYMBOLS), 57)
        for resource_id, identity in ADDED_SYMBOLS.items():
            with self.subTest(resource_id=resource_id):
                self.assertEqual(vr.FRAMEWORK_RESOURCES.get(resource_id), identity)
                self.assertEqual(vr.FRAMEWORK_RESOURCE_IDS.get(identity), resource_id)

    def test_finite_symbols_and_attribute_ids_are_unambiguous(self):
        self.assertEqual(len(set(vr.FRAMEWORK_RESOURCES.values())), len(vr.FRAMEWORK_RESOURCES))
        self.assertEqual(len(set(vr.FRAMEWORK_XML_ATTRIBUTE_IDS.values())), len(vr.FRAMEWORK_XML_ATTRIBUTE_IDS))
        for rid, (kind, name) in vr.FRAMEWORK_RESOURCES.items():
            if kind == 'attr':
                self.assertEqual(vr.FRAMEWORK_XML_ATTRIBUTE_IDS[name], rid)
        self.assertNotIn('0x0101fffe', vr.FRAMEWORK_RESOURCES)

    def test_manifest_attributes_require_their_independent_name_and_id(self):
        for rid, (kind, name) in ADDED_SYMBOLS.items():
            if kind != 'attr':
                continue
            row = {'namespace': vr.ANDROID_NS, 'name': name, 'name_resource_id': rid}
            self.assertEqual(vr.xml_attribute_name_identity(row, {})['status'], 'equal')
            row['name_resource_id'] = '0x0101fffe'
            self.assertEqual(vr.xml_attribute_name_identity(row, {})['status'], 'different')

    def test_screen_orientation_uses_manifest_enums_not_runtime_constants(self):
        expected = {'unspecified': -1, 'landscape': 0, 'portrait': 1, 'user': 2,
                    'behind': 3, 'sensor': 4, 'nosensor': 5, 'sensorLandscape': 6,
                    'sensorPortrait': 7, 'reverseLandscape': 8, 'reversePortrait': 9,
                    'fullSensor': 10, 'userLandscape': 11, 'userPortrait': 12,
                    'fullUser': 13, 'locked': 14}
        self.assertEqual(vr.ENUM_ATTRIBUTES['screenOrientation'], expected)
        for name, value in expected.items():
            self.assertEqual(vr.text_xml_value(name, {}, 'screenOrientation'), {'kind': 'integer', 'value': value})
        self.assertEqual(vr.text_xml_value('unknown', {}, 'screenOrientation')['kind'], 'unresolved')

    def test_finite_manifest_flags_match_pinned_source_and_fail_closed(self):
        for attr, name, word in (('protectionLevel', 'signature', 2),
                                 ('configChanges', 'uiMode', 0x200),
                                 ('foregroundServiceType', 'specialUse', 0x40000000)):
            with self.subTest(attr=attr):
                self.assertEqual(vr.FLAG_ATTRIBUTES[attr][name], word)
                self.assertEqual(vr.text_xml_value(name, {}, attr), {'kind': 'integer', 'value': word})
                self.assertEqual(vr.text_xml_value(name + '|unknown', {}, attr)['kind'], 'unresolved')
                self.assertEqual(vr.text_xml_value(name, {}, attr, 'urn:other')['kind'], 'string')

    def test_manifest_attribute_ids_and_flags_pass_strict_binary_comparison(self):
        expected = {'protectionLevel': (0x01010009, 0x11, 2, 'signature'),
                    'screenOrientation': (0x0101001e, 0x10, 0xffffffff, 'unspecified'),
                    'configChanges': (0x0101001f, 0x11, 0x200, 'uiMode'),
                    'foregroundServiceType': (0x01010599, 0x11, 0x40000000, 'specialUse')}
        fixture = BinaryXmlFixture({(vr.ANDROID_NS, name): values[0] for name, values in expected.items()}).namespace()
        fixture.start('manifest', [(vr.ANDROID_NS, name, values[1], values[2]) for name, values in expected.items()])
        fixture.end('manifest').namespace(start=False)
        attrs = ' '.join('a:' + name + '="' + values[3] + '"' for name, values in expected.items())
        decoded = ('<manifest xmlns:a="' + vr.ANDROID_NS + '" ' + attrs + '/>').encode()
        result = vr.compare_binary_xml(fixture.render(), decoded, {}, strict_resource_map=True)
        self.assertEqual(result['status'], 'equal')
        self.assertTrue(result['resource_map_identity_verified'])
        self.assertEqual(result['resource_map_attributes_checked'], 4)

    def test_attribute_format_bits_follow_resource_types_abi(self):
        from compare_values import _ATTR_FORMATS
        self.assertEqual(_ATTR_FORMATS['float'], 0x20)
        self.assertEqual(_ATTR_FORMATS['dimension'], 0x40)
        self.assertEqual(_ATTR_FORMATS['fraction'], 0x80)
        source = vr.FRAMEWORK_SYMBOL_SOURCE['attribute_format_source']
        self.assertEqual(source['revision'], 'android-15.0.0_r1')
        self.assertEqual(source['sha256_of_raw_bytes'], '56b88bc4a34a9cf41323736a7a3ae935e46002515dc6a3f9109b2e408957c56f')
        self.assertEqual(int(source['mask_bits']['float'], 16), _ATTR_FORMATS['float'])
        self.assertEqual(int(source['mask_bits']['dimension'], 16), _ATTR_FORMATS['dimension'])
        self.assertEqual(_ATTR_FORMATS['flags'], 0x20000)
        self.assertNotIn('flag', _ATTR_FORMATS)
        parser_source = vr.FRAMEWORK_SYMBOL_SOURCE['attribute_format_names_source']
        self.assertEqual(parser_source['sha256_of_raw_bytes'], '578dee0a33c07ae058a42c5dced2e585ba730dae6c34319644220017621ac961')

    def test_symbol_provenance_is_pinned_and_does_not_claim_framework_values(self):
        provenance = vr.FRAMEWORK_SYMBOL_SOURCE
        source = provenance['public_symbols_source']
        self.assertEqual(source['revision'], 'android-15.0.0_r1')
        self.assertEqual(source['sha256_of_raw_xml_bytes'], 'c6e22e4bb074bede920e53a5032ada7f8e6d0ad02e8a6c767c796f565e0364a1')
        self.assertEqual(provenance['independently_checked_resource_count'], len(vr.FRAMEWORK_RESOURCES))
        self.assertEqual(provenance['independently_checked_attribute_count'], len(vr.FRAMEWORK_XML_ATTRIBUTE_IDS))
        self.assertFalse(provenance['hidden_symbols_added'])
        self.assertFalse(provenance['framework_values_loaded'])
        manifest_source = next(row for row in provenance['attribute_definitions_sources'] if row['path'].endswith('attrs_manifest.xml'))
        self.assertEqual(manifest_source['sha256_of_raw_bytes'], '3c01d7fe10effde394ab3e8ebae25f66813fc9f0b86f552e8bf3f39caa90c163')


if __name__ == '__main__':
    unittest.main()
