"""Boundary and metadata tests for the standard-library ELF analyzer."""
from __future__ import annotations

import hashlib
import json
import struct
import sys
import tempfile
import unittest
import zipfile
from pathlib import Path

PROJECT_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PROJECT_ROOT))

from tools.analyze_native import ELFError, analyze_apk, analyze_elf  # noqa: E402


def _elf64_fixture() -> bytes:
    """Build a small ELF64 with exports, DT_NEEDED, GNU build-id and debug bait."""
    endian = "<"
    shnames = [
        "",
        ".shstrtab",
        ".dynstr",
        ".dynsym",
        ".dynamic",
        ".note.gnu.build-id",
        ".debug_info",
        ".metadata.debugish",
    ]
    shstr = b"\0"
    shname_offsets: dict[str, int] = {"": 0}
    for name in shnames[1:]:
        shname_offsets[name] = len(shstr)
        shstr += name.encode("ascii") + b"\0"

    dyn_names = ["", "libfoo.so", "Java_com_example_Native_run", "JNI_OnLoad", "plain_c_api", "_Z3foov", "hidden_api"]
    dynstr = b"\0"
    dyn_offsets: dict[str, int] = {"": 0}
    for name in dyn_names[1:]:
        dyn_offsets[name] = len(dynstr)
        dynstr += name.encode("ascii") + b"\0"

    sections_data = [
        (1, shstr, 0, 0, 1, 0),
        (2, dynstr, 0, 0, 1, 0),
    ]
    # Dynamic symbol names, all defined in section 6 except the deliberately hidden one.
    symbol_records = [(0, 0, 0, 0, 0, 0)]
    for name, info, other in (
        ("Java_com_example_Native_run", 0x12, 0),
        ("JNI_OnLoad", 0x12, 0),
        ("plain_c_api", 0x12, 0),
        ("_Z3foov", 0x12, 0),
        ("hidden_api", 0x12, 2),
    ):
        symbol_records.append((dyn_offsets[name], info, other, 6, 0x1000 + len(symbol_records), 8))
    dynsym = b"".join(struct.pack(endian + "IBBHQQ", *record) for record in symbol_records)
    sections_data.append((3, dynsym, 2, 0, 8, 24))
    dynamic = struct.pack(endian + "qQqQ", 1, dyn_offsets["libfoo.so"], 0, 0)
    sections_data.append((4, dynamic, 2, 0, 8, 16))
    build_id = bytes.fromhex("0123456789abcdef")
    note = struct.pack(endian + "III", 4, len(build_id), 3) + b"GNU\0" + build_id
    sections_data.append((5, note, 0, 0, 4, 0))
    sections_data.append((6, b"\x01\x02\x03", 0, 0, 1, 0))
    sections_data.append((7, b"arbitrary bytes containing .debug_info text", 0, 0, 1, 0))

    elf_header_size = 64
    file_data = bytearray(b"\0" * elf_header_size)
    section_specs = [
        (0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
    ]
    offsets: dict[int, int] = {}
    for section_index, (name_index, body, link, info, alignment, entsize) in enumerate(sections_data, start=1):
        if alignment > 1:
            pad = (-len(file_data)) % alignment
            file_data.extend(b"\0" * pad)
        offsets[section_index] = len(file_data)
        file_data.extend(body)
        section_type = {1: 3, 2: 3, 3: 11, 4: 6, 5: 7, 6: 1, 7: 1}[section_index]
        section_specs.append(
            (
                shname_offsets[shnames[section_index]],
                section_type,
                0,
                0,
                offsets[section_index],
                len(body),
                link,
                info,
                alignment,
                entsize,
            )
        )
    # pad for section headers and record their actual offset in the ELF header.
    shoff = (len(file_data) + 7) & ~7
    file_data.extend(b"\0" * (shoff - len(file_data)))
    for spec in section_specs:
        file_data.extend(struct.pack(endian + "IIQQQQIIQQ", *spec))

    ident = b"\x7fELF" + bytes((2, 1, 1, 0, 0)) + b"\0" * 7
    header = struct.pack(
        endian + "16sHHIQQQIHHHHHH",
        ident,
        3,
        183,
        1,
        0,
        0,
        shoff,
        0,
        elf_header_size,
        0,
        0,
        64,
        len(section_specs),
        1,
    )
    file_data[:elf_header_size] = header
    return bytes(file_data)


def _elf32_fixture() -> bytes:
    """Build a small ELF32 ARM shared-object-shaped file with a section table."""
    shstr = b"\0.shstrtab\0.text\0"
    names = {"": 0, ".shstrtab": 1, ".text": 11}
    header_size = 52
    body_start = header_size
    shstr_offset = body_start
    text_offset = shstr_offset + len(shstr)
    text = b"\x00\xbf\x00\xbf"
    shoff = (text_offset + len(text) + 3) & ~3
    sections = [
        (0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
        (names[".shstrtab"], 3, 0, 0, shstr_offset, len(shstr), 0, 0, 1, 0),
        (names[".text"], 1, 6, 0, text_offset, len(text), 0, 0, 4, 0),
    ]
    ident = b"\x7fELF" + bytes((1, 1, 1, 0, 0)) + b"\0" * 7
    header = struct.pack(
        "<16sHHIIIIIHHHHHH",
        ident,
        3,
        40,
        1,
        0,
        0,
        shoff,
        0,
        header_size,
        0,
        0,
        40,
        len(sections),
        1,
    )
    file_data = bytearray(header + shstr + text)
    file_data.extend(b"\0" * (shoff - len(file_data)))
    for spec in sections:
        file_data.extend(struct.pack("<IIIIIIIIII", *spec))
    return bytes(file_data)


class AnalyzeNativeTests(unittest.TestCase):
    def test_elf64_exports_dependencies_build_id_and_real_dwarf_detection(self) -> None:
        report = analyze_elf(_elf64_fixture(), "lib/arm64-v8a/libmajsoulai_jni.so")
        self.assertEqual(report["elf_class"], "ELF64")
        self.assertEqual(report["architecture"], "AArch64")
        self.assertEqual(report["needed_libraries"], ["libfoo.so"])
        self.assertEqual(report["build_id"], "0123456789abcdef")
        self.assertIn("Java_com_example_Native_run", report["abi_exports"]["jni_exports"])
        self.assertIn("JNI_OnLoad", report["abi_exports"]["jni_exports"])
        self.assertIn("plain_c_api", report["abi_exports"]["unmangled_c_abi_name_candidates"])
        self.assertNotIn("_Z3foov", report["abi_exports"]["unmangled_c_abi_name_candidates"])
        self.assertNotIn("hidden_api", [symbol["name"] for symbol in report["exported_dynamic_symbols"]])
        self.assertTrue(report["debug_info"]["debug_info_or_types_present"])
        self.assertEqual(report["debug_info"]["dwarf_sections"], [".debug_info"])
        self.assertNotIn(".metadata.debugish", report["debug_info"]["dwarf_sections"])

    def test_elf32_architecture(self) -> None:
        report = analyze_elf(_elf32_fixture(), "lib/armeabi-v7a/libother.so")
        self.assertEqual(report["elf_class"], "ELF32")
        self.assertEqual(report["architecture"], "ARM")
        self.assertEqual(report["section_count"], 3)
        self.assertFalse(report["debug_info"]["dwarf_sections_present"])

    def test_rejects_truncated_section_table(self) -> None:
        with self.assertRaises(ELFError):
            analyze_elf(_elf64_fixture()[:96], "lib/x.so")

    def test_apk_walk_is_read_only_and_report_uses_package_paths(self) -> None:
        with tempfile.TemporaryDirectory() as temp_dir:
            apk = Path(temp_dir) / "sample.apk"
            with zipfile.ZipFile(apk, "w", compression=zipfile.ZIP_STORED) as archive:
                archive.writestr("lib/arm64-v8a/libmajsoulai_jni.so", _elf64_fixture())
                archive.writestr("lib/arm64-v8a/libthirdparty.so", _elf32_fixture())
                archive.writestr("lib/arm64-v8a/not-an-elf.dat", b"not ELF")
                archive.writestr("assets/ignored.bin", _elf64_fixture())
            digest = hashlib.sha256(apk.read_bytes()).hexdigest()
            report = analyze_apk(apk, digest)
            self.assertTrue(report["input"]["sha256_matches_expected"])
            self.assertEqual(report["input"]["apk_name"], "sample.apk")
            self.assertEqual(report["summary"]["elf_files_analyzed"], 2)
            self.assertEqual(report["summary"]["non_elf_files_below_lib"], 1)
            self.assertEqual(len(report["focused_libraries"]), 1)
            self.assertEqual(report["summary"]["third_party_elf_count"], 1)
            serialized = json.dumps(report)
            self.assertNotIn(temp_dir, serialized)
            self.assertIn("lib/arm64-v8a/libmajsoulai_jni.so", serialized)
            self.assertFalse(report["analysis_policy"]["native_code_loaded_or_executed"])


if __name__ == "__main__":
    unittest.main()
