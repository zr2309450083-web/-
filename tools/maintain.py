"""Repeatable maintenance commands for the recovered repository (Python 3.11+).

SPDX-License-Identifier: GPL-3.0-only
This tool never installs, launches, patches a device, or signs an APK.
"""
from __future__ import annotations
import argparse
import base64
import hashlib
import json
import os
from pathlib import Path
import shutil
import ssl
import subprocess
import sys
import urllib.error
import urllib.request
import xml.etree.ElementTree as ET
import zipfile

from inspect_apk import dex_classes, safe_archive_path

_ROOT = Path(__file__).resolve().parents[1]
# Smali compiler-generated filenames can exceed legacy Windows MAX_PATH.
# Extended paths are local to this process; no registry/system setting changes.
ROOT = Path('\\\\?\\' + str(_ROOT)) if os.name == 'nt' and not str(_ROOT).startswith('\\\\?\\') else _ROOT
DECODED = ROOT / 'rebuild' / 'apktool'
APKTOOL_URL = 'https://github.com/iBotPeaches/Apktool/releases/download/v3.0.3/apktool_3.0.3.jar'
APKTOOL_SHA256 = 'dbf930b076c6b9be08d57c449cacefc3bdd6b71ebd59b3066fc0e1f5b14f9423'


def digest(path: Path) -> str:
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def baseline() -> dict:
    return json.loads((ROOT / 'evidence/apk-inventory.json').read_text(encoding='utf-8'))


def local_tools() -> dict:
    path = ROOT / '.local-tools.json'
    return json.loads(path.read_text(encoding='utf-8')) if path.is_file() else {}


def java_path(value: str | None = None) -> str:
    found = value or os.environ.get('JAVA_HOME') or local_tools().get('java') or shutil.which('java')
    if found and Path(found).is_dir():
        found = str(Path(found) / 'bin' / ('java.exe' if os.name == 'nt' else 'java'))
    if not found or not Path(found).is_file():
        raise ValueError('Java 17+ not found. Set JAVA_HOME or pass --java /path/to/java.')
    return str(Path(found).resolve())


def download(url: str, path: Path, expected: str) -> Path:
    path.parent.mkdir(parents=True, exist_ok=True)
    if path.exists():
        if digest(path) != expected:
            raise ValueError(f'Cached checksum mismatch: {path}; do not execute this file.')
        return path
    partial = path.with_suffix(path.suffix + '.part')
    try:
        request = urllib.request.Request(url, headers={'User-Agent': 'Majmax-Recovery/1.0'})
        try:
            with urllib.request.urlopen(request, timeout=120) as response, partial.open('wb') as output:
                shutil.copyfileobj(response, output)
        except urllib.error.URLError as exc:
            # Windows Python builds sometimes lack the OS proxy's issuing CA.
            # Use Windows' normal trust store, never an unverified TLS context.
            if os.name != 'nt' or not isinstance(exc.reason, ssl.SSLError):
                raise
            script = "$ErrorActionPreference='Stop'; $ProgressPreference='SilentlyContinue'; Invoke-WebRequest -UseBasicParsing -Uri $env:MAJMAX_DOWNLOAD_URL -OutFile $env:MAJMAX_DOWNLOAD_PATH -TimeoutSec 180"
            encoded = base64.b64encode(script.encode('utf-16le')).decode('ascii')
            env = dict(os.environ, MAJMAX_DOWNLOAD_URL=url, MAJMAX_DOWNLOAD_PATH=str(partial))
            subprocess.run(['powershell.exe', '-NoProfile', '-NonInteractive', '-EncodedCommand', encoded], check=True, env=env)
        if digest(partial) != expected:
            raise ValueError(f'Downloaded checksum mismatch: {url}')
        partial.replace(path)
    except Exception:
        # Retain partial data for diagnosis; it is never used as an executable.
        raise
    return path


def apktool_path(value: str | None = None) -> Path:
    candidate = value or os.environ.get('APKTOOL_JAR') or local_tools().get('apktool')
    result = Path(candidate).resolve() if candidate else ROOT / '.tools/apktool_3.0.3.jar'
    if not result.is_file():
        raise ValueError('Apktool not found. Run: python tools/maintain.py bootstrap')
    if digest(result) != APKTOOL_SHA256:
        raise ValueError('Apktool hash differs from the pinned 3.0.3 tool; refusing execution.')
    return result


def verify(strict_baseline: bool = False) -> dict:
    inventory = baseline()
    android = '{http://schemas.android.com/apk/res/android}'
    manifest = ET.parse(DECODED / 'AndroidManifest.xml').getroot()
    if manifest.get('package') != 'com.yefeng.majmax.hookprobe':
        raise ValueError('Unexpected application package')
    permissions = sorted(e.get(android + 'name') for e in manifest.findall('uses-permission'))
    entries = inventory['entries']
    checked = 0
    for entry in entries:
        name = entry['path']
        if name.startswith('lib/') or name.startswith('assets/lspatch') or (strict_baseline and name.startswith('assets/')):
            target = DECODED / name
            if not target.is_file() or digest(target) != entry['sha256']:
                raise ValueError(f'Baseline content changed or absent: {name}')
            checked += 1
    meta = DECODED / 'unknown/META-INF/xposed'
    if not meta.is_dir():
        meta = DECODED / 'META-INF/xposed'
    for name in ['java_init.list', 'native_init.list', 'module.prop', 'scope.list']:
        target = meta / name
        expected = next(x['sha256'] for x in entries if x['path'] == 'META-INF/xposed/' + name)
        if not target.is_file() or digest(target) != expected:
            raise ValueError(f'Xposed entry metadata changed: {name}')
    catalog_dir = DECODED / 'assets/unlock-catalog'
    catalog = json.loads((catalog_dir / 'manifest.json').read_text(encoding='utf-8'))
    file_name = catalog['dataFile']
    safe_archive_path(file_name)
    if len(Path(file_name).parts) != 1:
        raise ValueError('Catalog dataFile must be a filename')
    data = catalog_dir / file_name
    if data.stat().st_size != catalog['size'] or digest(data) != catalog['sha256']:
        raise ValueError('Catalog size/SHA256 mismatch; update manifest when changing catalog')
    json.loads(data.read_text(encoding='utf-8'))
    json.loads((DECODED / 'assets/liqi_config/settings.mod.json').read_text(encoding='utf-8'))
    expected_classes = {c['descriptor'] for d in inventory['dex'] for c in d['application_classes']}
    actual_classes = set()
    smali_files = 0
    for directory in DECODED.glob('smali*'):
        for source in (directory / 'com/yefeng/majmax/hookprobe').rglob('*.smali'):
            smali_files += 1
            with source.open(encoding='utf-8') as stream:
                for line in stream:
                    if line.startswith('.class '):
                        descriptor = line.split()[-1]
                        if descriptor in actual_classes:
                            raise ValueError(f'Duplicate application class: {descriptor}')
                        actual_classes.add(descriptor)
                        break
    if actual_classes != expected_classes:
        raise ValueError(f'Application class inventory differs: missing={len(expected_classes-actual_classes)}, added={len(actual_classes-expected_classes)}')
    java_report = json.loads((ROOT / 'evidence/java-recovery.json').read_text(encoding='utf-8'))
    for record in java_report['files']:
        if digest(ROOT / record['path']) != record['sha256']:
            raise ValueError(f'Reference source changed: {record["path"]}; put maintained code in core/ instead')
    return {'result': 'passed', 'strict_baseline': strict_baseline, 'checked_binary_or_asset_files': checked,
            'application_smali_classes': smali_files, 'java_reference_files': len(java_report['files']),
            'permissions': permissions, 'catalog_sha256': catalog['sha256']}


def compare_apk(apk: Path) -> dict:
    inventory = baseline()
    mismatches = []
    preserved = 0
    dex_result = []
    with zipfile.ZipFile(apk) as archive:
        if len(set(archive.namelist())) != len(archive.namelist()):
            raise ValueError('Duplicate archive names in rebuilt APK')
        for entry in inventory['entries']:
            name = entry['path']
            if name.startswith(('assets/', 'lib/')) or name.startswith('META-INF/xposed/'):
                try:
                    data = archive.read(name)
                except KeyError:
                    mismatches.append({'path': name, 'reason': 'missing'})
                    continue
                if hashlib.sha256(data).hexdigest() != entry['sha256']:
                    mismatches.append({'path': name, 'reason': 'sha256 differs'})
                preserved += 1
        for dex in inventory['dex']:
            current = dex_classes(archive.read(dex['path']))
            expected_count = dex['class_count']
            expected_app = {c['descriptor'] for c in dex['application_classes']}
            actual_app = {c['descriptor'] for c in current if c['descriptor'].startswith('Lcom/yefeng/majmax/hookprobe/')}
            actual_class_hash = hashlib.sha256('\n'.join(sorted(c['descriptor'] for c in current)).encode('utf-8')).hexdigest()
            all_descriptors_match = actual_class_hash == dex['class_descriptors_sha256']
            if len(current) != expected_count or expected_app != actual_app or not all_descriptors_match:
                mismatches.append({'path': dex['path'], 'reason': 'class inventory differs'})
            dex_result.append({'path': dex['path'], 'original_class_count': expected_count, 'rebuilt_class_count': len(current),
                               'all_class_descriptors_match': all_descriptors_match,
                               'application_class_descriptors_match': expected_app == actual_app})
    report = {'schema_version': 1, 'result': 'passed' if not mismatches else 'failed', 'rebuilt_name': apk.name,
              'rebuilt_size': apk.stat().st_size, 'rebuilt_sha256': digest(apk),
              'assets_native_and_xposed_entries_compared': preserved, 'mismatches': mismatches, 'dex': dex_result,
              'limitations': ['DEX class inventory and asset byte parity do not establish runtime equivalence.',
                             'Unsigned, not zipaligned or signed for installation.',
                             'No Android device or game-client integration test was performed.']}
    return report


def build_apk(args) -> None:
    verify()
    output = args.output.resolve() if args.output else ROOT / 'build/MajsoulMax-Hook-0.9.8-recovered-unsigned.apk'
    output.parent.mkdir(parents=True, exist_ok=True)
    command = [java_path(args.java), '-Xmx4g', '-jar', external_path(apktool_path(args.apktool)), 'b', '-j', '4',
               '-p', external_path(ROOT / '.tools/framework'), '-o', external_path(output), external_path(DECODED)]
    log = ROOT / 'build/apktool-build.log'
    with log.open('wb') as stream:
        result = subprocess.run(command, stdout=stream, stderr=subprocess.STDOUT)
    if result.returncode:
        raise ValueError(f'Apktool failed ({result.returncode}); see {log}')
    print(json.dumps({'result': 'built', 'output': str(output), 'sha256': digest(output), 'signed': False}))


def external_path(path: Path) -> str:
    """JVM classpath parsing does not support Win32 extended-path prefixes."""
    value = str(path)
    return value[4:] if value.startswith('\\\\?\\') else value


def test_core(args) -> None:
    java = Path(java_path(args.java))
    compiler = java.with_name('javac.exe' if os.name == 'nt' else 'javac')
    if not compiler.is_file():
        raise ValueError('JDK required for core tests; a JRE cannot compile Java sources')
    sources = sorted((ROOT / 'core/src/main/java').rglob('*.java')) + sorted((ROOT / 'core/src/test/java').rglob('*.java'))
    if not sources:
        raise ValueError('Core Java sources are absent')
    destination = ROOT / 'build/core-classes'
    destination.mkdir(parents=True, exist_ok=True)
    subprocess.run([str(compiler), '--release', '17', '-encoding', 'UTF-8', '-d', external_path(destination), *map(external_path, sources)], check=True)
    subprocess.run([str(java), '-cp', external_path(destination), 'dev.majmax.recovered.core.CoreBehaviorTest'], check=True)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest='command', required=True)
    commands.add_parser('bootstrap', help='Download and checksum-verify pinned Apktool into .tools/')
    doctor = commands.add_parser('doctor', help='Report tool availability')
    doctor.add_argument('--java')
    check = commands.add_parser('verify', help='Validate source corpus, binary baseline and catalog')
    check.add_argument('--baseline', action='store_true', help='Also require every extracted asset to match original APK')
    build = commands.add_parser('build-apk', help='Rebuild unsigned APK from smali/resources/prebuilt native libraries')
    build.add_argument('--java')
    build.add_argument('--apktool')
    build.add_argument('--output', type=Path)
    compare = commands.add_parser('compare-apk', help='Compare APK against baseline assets/native/DEX inventory')
    compare.add_argument('apk', type=Path)
    compare.add_argument('--output', type=Path)
    test = commands.add_parser('test-core', help='Compile and run core behavior tests with JDK 17+, offline')
    test.add_argument('--java')
    args = parser.parse_args()
    try:
        if args.command == 'bootstrap':
            print(download(APKTOOL_URL, ROOT / '.tools/apktool_3.0.3.jar', APKTOOL_SHA256))
        elif args.command == 'doctor':
            print(json.dumps({'python': sys.version, 'java': java_path(args.java), 'apktool': str(apktool_path())}, indent=2))
        elif args.command == 'verify':
            print(json.dumps(verify(args.baseline), ensure_ascii=False, indent=2))
        elif args.command == 'build-apk':
            build_apk(args)
        elif args.command == 'test-core':
            test_core(args)
        elif args.command == 'compare-apk':
            result = compare_apk(args.apk)
            text = json.dumps(result, ensure_ascii=False, indent=2) + '\n'
            if args.output:
                args.output.parent.mkdir(parents=True, exist_ok=True)
                args.output.write_text(text, encoding='utf-8')
            print(text)
            if result['result'] != 'passed':
                sys.exit(1)
    except (OSError, ValueError, KeyError, zipfile.BadZipFile, subprocess.CalledProcessError) as exc:
        print(f'ERROR: {exc}', file=sys.stderr)
        sys.exit(1)

if __name__ == '__main__':
    main()
