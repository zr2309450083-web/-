"""Static, dependency-free APK inventory. Does not install or run APK code."""
from __future__ import annotations
import argparse
from collections import Counter
import hashlib
import json
from pathlib import Path, PurePosixPath
import struct
import zipfile

APP_PREFIX = 'Lcom/yefeng/majmax/hookprobe/'
MAX_ENTRY_BYTES = 256 * 1024 * 1024


def sha256(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def safe_archive_path(name: str) -> PurePosixPath:
    path = PurePosixPath(name)
    if not name or '\\' in name or path.is_absolute() or '..' in path.parts or any(':' in p for p in path.parts):
        raise ValueError(f'Unsafe archive path: {name!r}')
    return path


def read_uleb128(data: bytes, offset: int) -> tuple[int, int]:
    result = 0
    for index in range(5):
        if offset >= len(data):
            raise ValueError('Truncated ULEB128')
        byte = data[offset]
        offset += 1
        if index == 4 and byte > 15:
            raise ValueError('ULEB128 exceeds 32 bits')
        result |= (byte & 0x7f) << (7 * index)
        if not byte & 0x80:
            return result, offset
    raise ValueError('Invalid ULEB128')


def dex_classes(data: bytes) -> list[dict[str, str | None]]:
    if len(data) < 112 or data[:4] != b'dex\n' or data[7] != 0:
        raise ValueError('Not a standard DEX file')
    file_size, header_size, endian = struct.unpack_from('<III', data, 32)
    if file_size != len(data) or header_size != 112 or endian != 0x12345678:
        raise ValueError('Unsupported or corrupt DEX header')
    strings_count, strings_off, types_count, types_off = struct.unpack_from('<IIII', data, 56)
    classes_count, classes_off = struct.unpack_from('<II', data, 96)
    for count, offset, width in [(strings_count, strings_off, 4), (types_count, types_off, 4), (classes_count, classes_off, 32)]:
        if offset > len(data) or count > (len(data) - offset) // width:
            raise ValueError('DEX table outside file bounds')
    strings: dict[int, str] = {}

    def string(index: int) -> str:
        if index >= strings_count:
            raise ValueError('Invalid DEX string index')
        if index not in strings:
            offset = struct.unpack_from('<I', data, strings_off + index * 4)[0]
            _, start = read_uleb128(data, offset)
            end = data.find(b'\0', start)
            if end < 0:
                raise ValueError('Unterminated DEX string')
            # Class descriptors/source filenames are ASCII in this artifact.
            # Keep arbitrary MUTF-8 bytes readable without claiming perfect decoding.
            strings[index] = data[start:end].decode('utf-8', 'backslashreplace')
        return strings[index]

    result = []
    for i in range(classes_count):
        at = classes_off + i * 32
        type_index = struct.unpack_from('<I', data, at)[0]
        if type_index >= types_count:
            raise ValueError('Invalid DEX type index')
        descriptor = string(struct.unpack_from('<I', data, types_off + type_index * 4)[0])
        source_index = struct.unpack_from('<I', data, at + 16)[0]
        result.append({'descriptor': descriptor, 'source_file': None if source_index == 0xffffffff else string(source_index)})
    return result


def inspect(apk: Path) -> dict:
    if not apk.is_file():
        raise ValueError(f'APK does not exist: {apk}')
    with apk.open('rb') as stream:
        digest = hashlib.file_digest(stream, 'sha256').hexdigest()
    entries = []
    dex = []
    text_metadata = {}
    with zipfile.ZipFile(apk) as archive:
        seen = set()
        for entry in archive.infolist():
            safe_archive_path(entry.filename)
            if entry.filename in seen:
                raise ValueError(f'Duplicate ZIP entry: {entry.filename}')
            seen.add(entry.filename)
            if entry.file_size > MAX_ENTRY_BYTES:
                raise ValueError(f'APK entry too large: {entry.filename}')
            if entry.is_dir():
                continue
            data = archive.read(entry)
            record = {'path': entry.filename, 'size': len(data), 'compressed_size': entry.compress_size, 'sha256': sha256(data)}
            entries.append(record)
            if entry.filename.startswith('classes') and entry.filename.endswith('.dex'):
                classes = dex_classes(data)
                app = [c for c in classes if c['descriptor'].startswith(APP_PREFIX)]
                packages = Counter('/'.join(c['descriptor'][1:].split('/')[:3]) for c in classes)
                dex.append({'path': entry.filename, 'class_count': len(classes),
                            'class_descriptors_sha256': sha256('\n'.join(sorted(c['descriptor'] for c in classes)).encode('utf-8')),
                            'application_class_count': len(app), 'application_classes': app,
                            'top_packages': packages.most_common(20)})
            if entry.filename in {'META-INF/version-control-info.textproto', 'META-INF/com/android/build/gradle/app-metadata.properties',
                                  'META-INF/xposed/java_init.list', 'META-INF/xposed/module.prop', 'META-INF/xposed/scope.list',
                                  'META-INF/xposed/native_init.list', 'kotlin-tooling-metadata.json'}:
                text_metadata[entry.filename] = data.decode('utf-8', 'replace')
    return {'schema_version': 1, 'artifact_name': apk.name, 'artifact_size': apk.stat().st_size,
            'artifact_sha256': digest, 'entry_count': len(entries), 'entries': entries, 'dex': dex,
            'text_metadata': text_metadata, 'limitations': ['Static inventory only; no runtime behavior or APK signature verification.',
            'Application prefix is artifact-specific, not a general first-party classifier.',
            'DEX source_file metadata is a compiler hint, not recovered source content.']}


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('apk', type=Path)
    parser.add_argument('--output', '-o', type=Path)
    args = parser.parse_args()
    result = inspect(args.apk)
    text = json.dumps(result, ensure_ascii=False, indent=2) + '\n'
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(text, encoding='utf-8')
        print(json.dumps({'output': str(args.output), 'sha256': result['artifact_sha256'],
                          'entries': result['entry_count'], 'app_classes': sum(x['application_class_count'] for x in result['dex'])}))
    else:
        print(text)

if __name__ == '__main__':
    main()
