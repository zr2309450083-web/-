"""Pure in-memory tests for :mod:`tools.compare_values`."""
from __future__ import annotations

from pathlib import Path
import struct
import sys
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tools"))
sys.path.insert(0, str(ROOT / "tests"))
import verify_resources as vr
from compare_values import compare_values
from test_verify_resources import complex_value_entry, simple_value_entry, value_resource_table


class CompareValuesTests(unittest.TestCase):
    @staticmethod
    def parse(groups, strings=()):
        return vr.parse_resource_table(value_resource_table(groups, strings=strings))

    @staticmethod
    def run_compare(table, xml, **kwargs):
        files = {"res/values/strings.xml": xml}
        return compare_values(table, files, vr, **kwargs)

    def test_simple_values_and_empty_id_pass(self):
        table = self.parse([
            ("string", [("hello", simple_value_entry(3, 0))]),
            ("integer", [("count", simple_value_entry(0x10, 7))]),
            ("id", [("flag", simple_value_entry(0x12, 0))]),
        ], strings=["hello"])
        result = self.run_compare(table, b"""<resources>
          <string name='hello'>\"hello\"</string>
          <integer name='count'>7</integer>
          <id name='flag'/>
        </resources>""")
        self.assertEqual(result["status"], "passed")
        self.assertEqual(result["summary"]["equal"], 3)
        self.assertEqual(result["summary"]["unresolved"], 0)
        self.assertEqual(result["source_files"]["res/values/strings.xml"]["status"], "parsed")

    def test_string_whitespace_and_escape_are_compared_once(self):
        table = self.parse([("string", [("quoted", simple_value_entry(3, 0))])], strings=['a"b\n'])
        result = self.run_compare(table, b'<resources><string name="quoted">"a\\\"b\\n"</string></resources>')
        self.assertEqual(result["status"], "passed")

    def test_known_typed_mismatch_is_failed(self):
        table = self.parse([("integer", [("count", simple_value_entry(0x10, 7))])])
        result = self.run_compare(table, b'<resources><integer name="count">8</integer></resources>')
        self.assertEqual(result["status"], "failed")
        self.assertEqual(result["summary"]["different"], 1)

    def test_public_xml_declaration_is_skipped(self):
        table = self.parse([("string", [("hello", simple_value_entry(3, 0))])], strings=["hello"])
        result = compare_values(table, {
            "res/values/strings.xml": b'<resources><string name="hello">hello</string></resources>',
            "res/values/public.xml": b'<resources><public id="0x7f010000" type="string" name="hello"/></resources>',
        }, vr)
        self.assertEqual(result["status"], "passed")
        self.assertEqual(result["source_files"]["res/values/public.xml"]["status"], "public_skipped")

    def test_unknown_config_is_incomplete_and_variant_is_retained(self):
        table = self.parse([("string", [("hello", simple_value_entry(3, 0))])], strings=["hello"])
        bad = bytearray.fromhex(table["resource_values"][0]["config_hex"])
        bad[16] = 1  # unsupported input configuration field
        table["resource_values"][0]["config_hex"] = bytes(bad).hex()
        result = self.run_compare(table, b'<resources><string name="hello">hello</string></resources>')
        self.assertEqual(result["status"], "incomplete")
        self.assertGreaterEqual(len(result["variant_checks"]), 1)
        self.assertTrue(any(row.get("config_hex") == bytes(bad).hex() and row["status"] == "unresolved"
                            for row in result["variant_checks"]))

    def test_unknown_directory_qualifier_is_incomplete(self):
        table = self.parse([("string", [("hello", simple_value_entry(3, 0))])], strings=["hello"])
        result = compare_values(table, {"res/values-land/strings.xml": b'<resources/>',
                                        "res/values/strings.xml": b'<resources><string name="hello">hello</string></resources>'}, vr)
        self.assertEqual(result["status"], "incomplete")
        self.assertTrue(any(issue.get("reason") == "unsupported_values_profile" for issue in result["issues"]))

    def test_duplicate_declarations_are_incomplete(self):
        table = self.parse([("string", [("hello", simple_value_entry(3, 0))])], strings=["hello"])
        result = self.run_compare(table, b'<resources><string name="hello">hello</string><string name="hello">hello</string></resources>')
        self.assertEqual(result["status"], "incomplete")
        self.assertEqual(result["summary"]["unresolved"], 1)

    def test_unknown_tag_is_incomplete_not_ignored(self):
        table = self.parse([("string", [("hello", simple_value_entry(3, 0))])], strings=["hello"])
        result = self.run_compare(table, b'<resources><plurals name="hello"><item quantity="one">hello</item></plurals></resources>')
        self.assertEqual(result["status"], "incomplete")
        self.assertTrue(result["issues"])

    def test_style_and_attr_bags_match_parent_order_and_values(self):
        table = self.parse([
            ("style", [
                ("derived", complex_value_entry(0x7f010001, [(0x7f020000, 3, 0)])),
                ("base", complex_value_entry(0, [])),
            ]),
            ("attr", [("label", complex_value_entry(0, [(0x01000000, 0x10, 0)]))]),
        ], strings=["hello"])
        result = compare_values(table, {"res/values/styles.xml": b"""<resources>
          <style name='derived' parent='@style/base'><item name='attr/label'>hello</item></style>
          <style name='base'/>
          <attr name='label'/>
        </resources>"""}, vr)
        self.assertEqual(result["status"], "passed")
        self.assertEqual(result["summary"]["bag_variants"], 3)

    def test_file_backed_variants_are_excluded_before_config_parsing(self):
        table = self.parse([
            ("drawable", [("icon", simple_value_entry(3, 0))]),
            ("integer", [("count", simple_value_entry(0x10, 7))]),
        ], strings=["res/drawable/icon.png"])
        config = bytearray.fromhex(table["resource_values"][0]["config_hex"])
        config[12] = 1  # A file-only orientation is outside values profiles.
        table["resource_values"][0]["config_hex"] = bytes(config).hex()
        table["file_records"][0]["config_hex"] = bytes(config).hex()
        result = self.run_compare(table, b"<resources><integer name='count'>7</integer></resources>")
        check = result["variant_checks"][0]
        self.assertEqual(result["status"], "passed")
        self.assertEqual(check["status"], "excluded_file")
        self.assertEqual(check["reason"], "covered_by_file_resource_checks")
        self.assertEqual(result["summary"]["unresolved"], 0)
        self.assertEqual(result["summary"]["file_variants_excluded"], 1)
        self.assertEqual(result["summary"]["non_file_variants"], 1)

    def test_known_mismatch_wins_over_unresolved_profile_evidence(self):
        table = self.parse([("integer", [
            ("count", simple_value_entry(0x10, 7)),
            ("missing", simple_value_entry(0x10, 4)),
        ])])
        result = self.run_compare(table, b"""<resources>
          <integer name='count'>8</integer>
          <plurals name='unsupported'><item quantity='one'>x</item></plurals>
        </resources>""")
        self.assertEqual(result["status"], "failed")
        self.assertEqual(result["summary"]["different"], 1)
        self.assertEqual(result["summary"]["unresolved"], 1)

    def test_float32_and_dimension_typed_values_match(self):
        float_bits = struct.unpack("<I", struct.pack("<f", 1.25))[0]
        dimen_raw = (49152 << 8) | (2 << 4) | 1  # 1.5 dp, radix 2.
        table = self.parse([
            ("integer", [("float_value", simple_value_entry(4, float_bits))]),
            ("dimen", [("size", simple_value_entry(5, dimen_raw))]),
        ])
        result = self.run_compare(table, b"""<resources>
          <integer name='float_value'>1.25</integer>
          <dimen name='size'>1.5dp</dimen>
        </resources>""")
        self.assertEqual(result["status"], "passed")
        self.assertEqual(result["summary"]["equal"], 2)

    def test_unknown_framework_reference_is_unresolved(self):
        table = self.parse([("color", [("accent", simple_value_entry(1, 0x0106ffff))])])
        result = self.run_compare(table, b'<resources><color name="accent">@android:color/unknown</color></resources>')
        self.assertEqual(result["status"], "incomplete")
        self.assertEqual(result["summary"]["unresolved"], 1)
        self.assertEqual(result["summary"]["different"], 0)

    def test_unknown_style_map_name_on_both_sides_is_unresolved(self):
        table = self.parse([("style", [("sample", complex_value_entry(0, [(0x7f0ffffe, 0x10, 1)]))])])
        table["resource_values"][0]["maps"][0]["name_id"] = None
        result = self.run_compare(table, b"""<resources><style name='sample'>
          <item name='0x7f0ffffe'>1</item>
        </style></resources>""")
        self.assertEqual(result["status"], "incomplete")
        check = next(row for row in result["variant_checks"] if row.get("name") == "sample")
        self.assertEqual(check["status"], "unresolved")

    def test_known_bag_value_mismatch_wins_over_unknown_map_name(self):
        table = self.parse([("style", [("sample", complex_value_entry(0, [
            (0x7f0ffffe, 0x10, 1), (0x01010435, 0x10, 1),
        ]))])])
        result = self.run_compare(table, b"""<resources><style name='sample'>
          <item name='0x7f0ffffe'>1</item>
          <item name='android:attr/colorAccent'>2</item>
        </style></resources>""")
        self.assertEqual(result["status"], "failed")
        check = next(row for row in result["variant_checks"] if row.get("name") == "sample")
        self.assertEqual(check["status"], "different")

    def test_attr_enum_map_and_flags_format(self):
        table = self.parse([
            ("id", [("one", simple_value_entry(0x12, 0))]),
            ("attr", [("choice", complex_value_entry(0, [
                (0x01000000, 0x10, 0x10000), (0x7f010000, 0x10, 5),
            ]))]),
        ])
        result = self.run_compare(table, b"""<resources>
          <id name='one'/><attr name='choice' format='enum'><enum name='one' value='5'/></attr>
        </resources>""")
        self.assertEqual(result["status"], "passed")
        flags_table = self.parse([("attr", [("switch", complex_value_entry(0, [(0x01000000, 0x10, 0x20000)]))])])
        flags_result = self.run_compare(flags_table, b"<resources><attr name='switch' format='flags'/></resources>")
        self.assertEqual(flags_result["status"], "passed")
        singular_result = self.run_compare(flags_table, b"<resources><attr name='switch' format='flag'/></resources>")
        self.assertEqual(singular_result["status"], "incomplete")

    def test_style_numeric_parent_must_be_known_and_implicit_parent_resolves(self):
        table = self.parse([("style", [
            ("Theme.App", complex_value_entry(0, [])),
            ("Theme.App.Child", complex_value_entry(0x7f010000, [])),
        ])])
        implicit = self.run_compare(table, b"""<resources>
          <style name='Theme.App' parent=''/><style name='Theme.App.Child'/>
        </resources>""")
        self.assertEqual(implicit["status"], "passed")
        unknown = self.run_compare(table, b"""<resources>
          <style name='Theme.App' parent=''/><style name='Theme.App.Child' parent='@0x7f0ffffe'/>
        </resources>""")
        self.assertEqual(unknown["status"], "incomplete")
        child = next(row for row in unknown["variant_checks"] if row.get("name") == "Theme.App.Child")
        self.assertEqual(child["status"], "unresolved")

    def test_duplicate_table_variant_is_incomplete(self):
        table = self.parse([("string", [("hello", simple_value_entry(3, 0))])], strings=["hello"])
        table["resource_values"].append(dict(table["resource_values"][0]))
        result = self.run_compare(table, b'<resources><string name="hello">hello</string></resources>')
        self.assertEqual(result["status"], "incomplete")
        self.assertTrue(any(row.get("reason") == "duplicate_table_variant" for row in result["variant_checks"]))

    def test_file_exclusion_requires_matching_record_and_typed_path(self):
        for mode in ("no_record", "wrong_path", "wrong_identity"):
            with self.subTest(mode=mode):
                table = self.parse([("drawable", [("icon", simple_value_entry(3, 0))])],
                                   strings=["res/drawable/icon.png"])
                if mode == "no_record":
                    table["file_records"] = []
                elif mode == "wrong_path":
                    table["file_records"][0]["apk_member"] = "res/drawable/other.png"
                else:
                    table["file_records"][0]["name"] = "other"
                result = self.run_compare(table, b"<resources/>")
                self.assertEqual(result["status"], "incomplete")
                self.assertEqual(result["summary"]["file_variants_excluded"], 0)
                self.assertEqual(result["summary"]["unresolved"], 1)

    def test_file_records_cannot_exclude_an_integer_value(self):
        table = self.parse([("integer", [("count", simple_value_entry(0x10, 7))])])
        row = table["resource_values"][0]
        table["file_records"] = [{**row, "apk_member": "res/raw/pretend"}]
        result = self.run_compare(table, b"<resources><integer name='count'>7</integer></resources>")
        self.assertEqual(result["status"], "incomplete")
        self.assertEqual(result["summary"]["file_variants_excluded"], 0)

    def test_literal_string_starting_with_res_is_not_a_file_variant(self):
        table = self.parse([("string", [("path", simple_value_entry(3, 0))])], strings=["res/raw/literal"])
        self.assertEqual(table["file_records"], [])
        result = self.run_compare(table, b"<resources><string name='path'>res/raw/literal</string></resources>")
        self.assertEqual(result["status"], "passed")
        self.assertEqual(result["summary"]["equal"], 1)
        self.assertEqual(result["summary"]["file_variants_excluded"], 0)

    def test_duplicate_file_variant_is_unresolved(self):
        table = self.parse([("drawable", [("icon", simple_value_entry(3, 0))])],
                           strings=["res/drawable/icon.png"])
        table["resource_values"].append(dict(table["resource_values"][0]))
        result = self.run_compare(table, b"<resources/>")
        self.assertEqual(result["status"], "incomplete")
        self.assertEqual(result["summary"]["file_variants_excluded"], 1)
        self.assertTrue(any(row.get("reason") == "duplicate_table_variant" for row in result["variant_checks"]))

    def test_attr_float_dimension_bits_are_distinct_and_not_reversed(self):
        table = self.parse([("attr", [
            ("opacity", complex_value_entry(0, [(0x01000000, 0x10, 0x20)])),
            ("size", complex_value_entry(0, [(0x01000000, 0x10, 0x40)])),
        ])])
        xml = b"<resources><attr name='opacity' format='float'/><attr name='size' format='dimension'/></resources>"
        self.assertEqual(self.run_compare(table, xml)["status"], "passed")
        self.assertEqual(self.run_compare(table, xml.replace(b"format='float'", b"format='dimension'"))["status"], "failed")

    def test_flag_child_maps_to_flags_bit_and_local_id_identity(self):
        table = self.parse([
            ("id", [("enabled", simple_value_entry(0x12, 0))]),
            ("attr", [("options", complex_value_entry(0, [
                (0x01000000, 0x10, 0x20000), (0x7f010000, 0x11, 1),
            ]))]),
        ])
        xml = b"<resources><id name='enabled'/><attr name='options'><flag name='enabled' value='0x1'/></attr></resources>"
        self.assertEqual(self.run_compare(table, xml)["status"], "passed")
        self.assertEqual(self.run_compare(table, xml.replace(b"value='0x1'", b"value='0x2'"))["status"], "failed")

    def test_unknown_numeric_framework_ids_cannot_compare_equal(self):
        table = self.parse([("color", [("accent", simple_value_entry(1, 0x0106fffe))])])
        xml = b"<resources><color name='accent'>@0x0106fffe</color></resources>"
        self.assertEqual(self.run_compare(table, xml)["status"], "incomplete")
        self.assertEqual(self.run_compare(table, xml.replace(b"@0x0106fffe", b"@0x0106ffff"))["status"], "failed")

    def test_conflicting_or_ambiguous_framework_symbols_fail_closed(self):
        table = self.parse([("color", [("accent", simple_value_entry(1, 0x0106000d))])])
        xml = b"<resources><color name='accent'>@0x0106000d</color></resources>"
        for supplied in ({"0x0106000d": ("color", "wrong")},
                         {"0x0106fffe": ("color", "transparent")}):
            with self.subTest(supplied=supplied):
                result = self.run_compare(table, xml, framework_symbols=supplied)
                self.assertEqual(result["status"], "incomplete")
                self.assertGreater(result["summary"]["unresolved"], 0)

    def test_all_color_spellings_store_expanded_argb32(self):
        for kind, raw, spelling in ((0x1c, 0x11223344, "#11223344"),
                                    (0x1d, 0xff112233, "#112233"),
                                    (0x1e, 0x11223344, "#1234"),
                                    (0x1f, 0xff112233, "#123")):
            with self.subTest(kind=kind):
                table = self.parse([("color", [("sample", simple_value_entry(kind, raw))])])
                xml = ("<resources><color name='sample'>" + spelling + "</color></resources>").encode()
                self.assertEqual(self.run_compare(table, xml)["status"], "passed")

    def test_supported_locale_script_night_sdk_and_density_profiles(self):
        cases = [("values-fr", {8: b"fr"}),
                 ("values-en-rUS", {8: b"en", 10: b"US"}),
                 ("values-b+sr+Latn", {8: b"sr", 36: b"Latn"}),
                 ("values-night-v29", {29: b"\x20", 24: struct.pack("<H", 29)}),
                 ("values-notnight", {29: b"\x10"}),
                 ("values-hdpi-v21", {14: struct.pack("<H", 240), 24: struct.pack("<H", 21)})]
        for folder, fields in cases:
            with self.subTest(folder=folder):
                table = self.parse([("string", [("hello", simple_value_entry(3, 0))])], strings=["hello"])
                config = bytearray.fromhex(table["resource_values"][0]["config_hex"])
                for offset, data in fields.items():
                    config[offset:offset + len(data)] = data
                table["resource_values"][0]["config_hex"] = bytes(config).hex()
                result = compare_values(table, {"res/" + folder + "/strings.xml": b"<resources><string name='hello'>hello</string></resources>"}, vr)
                self.assertEqual(result["status"], "passed")

    def test_unsupported_profile_does_not_turn_hidden_declaration_into_known_difference(self):
        table = self.parse([("string", [("hello", simple_value_entry(3, 0))])], strings=["hello"])
        result = compare_values(table, {"res/values-land/strings.xml": b"<resources><string name='hello'>hello</string></resources>"}, vr)
        self.assertEqual(result["status"], "incomplete")
        self.assertEqual(result["summary"]["different"], 0)

    def test_styled_strings_are_incomplete_without_decoded_spans(self):
        table = self.parse([("string", [("hello", simple_value_entry(3, 0))])], strings=["hello"])
        table["global_string_pool"]["style_count"] = 1
        result = self.run_compare(table, b"<resources><string name='hello'>hello</string></resources>")
        self.assertEqual(result["status"], "incomplete")
        self.assertTrue(any(row["reason"] == "styled_string_spans_not_decoded" for row in result["issues"]))

    def test_style_map_order_and_map_resource_type_are_checked(self):
        table = self.parse([("style", [("sample", complex_value_entry(0, [
            (0x010100d4, 0x10, 1), (0x01010435, 0x10, 1),
        ]))])])
        xml = b"<resources><style name='sample'><item name='android:colorAccent'>1</item><item name='android:background'>1</item></style></resources>"
        self.assertEqual(self.run_compare(table, xml)["status"], "failed")
        wrong_type = self.parse([
            ("integer", [("num", simple_value_entry(0x10, 7))]),
            ("style", [("sample", complex_value_entry(0, [(0x7f010000, 0x10, 7)]))]),
        ])
        wrong_xml = b"<resources><integer name='num'>7</integer><style name='sample'><item name='integer/num'>7</item></style></resources>"
        self.assertEqual(self.run_compare(wrong_type, wrong_xml)["status"], "failed")

    def test_unknown_style_enum_literal_is_unresolved(self):
        table = self.parse([("style", [("sample", complex_value_entry(0, [(0x01010586, 0x10, 1)]))])])
        xml = b"<resources><style name='sample'><item name='android:windowLayoutInDisplayCutoutMode'>shortEdges</item></style></resources>"
        self.assertEqual(self.run_compare(table, xml)["status"], "incomplete")

    def test_public_xml_only_skips_public_declarations_not_other_values(self):
        table = self.parse([("string", [("hello", simple_value_entry(3, 0))])], strings=["hello"])
        xml = b"<resources><public id='0x7f010000' type='string' name='hello'/><string name='hello'>hello</string></resources>"
        result = compare_values(table, {"res/values/public.xml": xml}, vr)
        self.assertEqual(result["status"], "passed")
        self.assertEqual(result["variant_checks"][0]["source_file"], "res/values/public.xml")
        self.assertEqual(result["source_files"]["res/values/public.xml"]["status"], "parsed")



if __name__ == "__main__":
    unittest.main()
