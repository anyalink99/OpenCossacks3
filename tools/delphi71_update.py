"""Reproduce the Delphi 7.1 Update toolchain and sources from the official installer.

The official Borland update `d7_ent_upd1_1.exe` (Delphi 7 Enterprise Update 1, compiler 7.0.8.1) is an
InstallShield setup stream holding `Delphi 7 Update 1 Enterprise.msp`. The MSP cabinet `PCW_CAB_Family1`
holds binary deltas (PA19) against the Delphi 7.0 files. This tool applies those deltas, with the Windows
system `mspatcha.dll`, to the repository's Delphi 7.0 inputs only:

  decomp/recovered/tools/Delphi7/{bin,lib}  ->  decomp/recovered/tools/Delphi71/{bin,lib}
  decomp/reference/delphi7/Source          ->  decomp/reference/delphi7-update1/Source  (changed files)

Files the update does not change are copied unchanged, so the 7.1 tree is the complete updated install.
Every result is checked against the pinned manifests; nothing is executed from the installer.

  python tools/delphi71_update.py build  --installer PATH [--out DIR] [--7z PATH]
  python tools/delphi71_update.py verify                  (re-hash the committed trees)
"""
import argparse, ctypes, hashlib, json, shutil, struct, subprocess, sys, tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
D7 = ROOT / 'decomp/recovered/tools/Delphi7'
D71 = 'decomp/recovered/tools/Delphi71'
REF7 = ROOT / 'decomp/reference/delphi7/Source'
REF71 = 'decomp/reference/delphi7-update1'
INSTALLER_SHA256 = 'e346b45ecbb967a798fa4542a617f359b227dca2fcc11dafe9170a5d1f0c91f4'
INSTALLER_URL = ('https://altd.embarcadero.com/devsupport/delphi/d7/update1r2/'
                 'Delphi_71_Ent_Update_Inline/d7_ent_upd1_1.exe')
MSP_NAME = b'Delphi 7 Update 1 Enterprise.msp'
STREAM_OFFSET = 0x38000
SEED = bytes([0x13, 0x35, 0x86, 0x07])


def sha(data):
    return hashlib.sha256(data).hexdigest()


def setup_streams(data):
    """InstallShield setup stream: count at +14, entries from +46 (260-byte name, 52-byte header, data)."""
    count = struct.unpack_from('<H', data, STREAM_OFFSET + 14)[0]
    pos = STREAM_OFFSET + 46
    for _ in range(count):
        name = data[pos:pos + 260].split(b'\0')[0]
        size = struct.unpack_from('<13I', data, pos + 260)[2]
        raw = data[pos + 312:pos + 312 + size]
        key = bytes(name[i % len(name)] ^ SEED[i % 4] for i in range(len(name)))
        plain = bytes(((((~b) & 0xff) >> 4 | ((~b) & 0xff) << 4) & 0xff) ^ key[i % len(key)]
                      for i, b in enumerate(raw))
        yield name, plain
        pos += 312 + size


def run7z(seven, archive, out):
    subprocess.run([seven, 'x', '-y', '-o' + str(out), str(archive)], check=True,
                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)


def build(args):
    installer = Path(args.installer).read_bytes()
    if sha(installer) != INSTALLER_SHA256:
        raise SystemExit('Not the official Delphi 7.1 Update installer (sha256 mismatch)')
    out = Path(args.out).resolve() if args.out else ROOT
    with tempfile.TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        msp = dict(setup_streams(installer))[MSP_NAME]
        if msp[:8] != bytes.fromhex('d0cf11e0a1b11ae1'):
            raise SystemExit('Decoded MSP is not an OLE compound file')
        (tmp / 'update.msp').write_bytes(msp)
        run7z(args.seven, tmp / 'update.msp', tmp / 'msp')
        run7z(args.seven, tmp / 'msp/PCW_CAB_Family1', tmp / 'cab')
        apply = ctypes.WinDLL('mspatcha.dll').ApplyPatchToFileW
        apply.argtypes = [ctypes.c_wchar_p] * 3 + [ctypes.c_ulong]
        apply.restype = ctypes.c_bool
        bases = {}
        for d, dest in ((D7 / 'bin', D71 + '/bin'), (D7 / 'lib', D71 + '/lib')):
            for f in d.iterdir():
                if f.is_file():
                    bases.setdefault(f.name.lower(), []).append((f, dest + '/' + f.name))
        for f in REF7.rglob('*'):
            if f.is_file():
                bases.setdefault(f.name.lower(), []).append((f, REF71 + '/Source/' + f.relative_to(REF7).as_posix()))
        patched = {}
        for delta in sorted((tmp / 'cab').iterdir()):
            if delta.read_bytes()[:4] != b'PA19':
                continue
            name = delta.name[:-2] if delta.name.endswith('_1') else delta.name
            for base, rel in bases.get(name.lower(), []):
                if rel in patched:
                    continue
                target = tmp / 'new' / rel
                target.parent.mkdir(parents=True, exist_ok=True)
                if apply(str(delta), str(base), str(target), 0):
                    patched[rel] = target
                    break
        for d, dest in ((D7 / 'bin', D71 + '/bin'), (D7 / 'lib', D71 + '/lib')):
            for f in sorted(d.iterdir()):
                if f.is_file():
                    rel = dest + '/' + f.name
                    target = out / rel
                    target.parent.mkdir(parents=True, exist_ok=True)
                    shutil.copyfile(patched.get(rel, f), target)
        for rel, src in patched.items():
            if rel.startswith(REF71):
                target = out / rel
                target.parent.mkdir(parents=True, exist_ok=True)
                shutil.copyfile(src, target)
        readme = tmp / 'cab/readme_upd1.txt'
        if readme.is_file():
            shutil.copyfile(readme, out / REF71 / 'readme_upd1.txt')
    print('patched', len(patched), 'files into', out)
    if args.pin:
        pin(out, sorted(rel for rel in patched))
    return verify(argparse.Namespace(root=str(out)))


def pin(out, patched):
    """Record the produced trees (first reproduction only; review the diff before committing)."""
    for rel, note in ((D71, 'Complete Delphi 7.1 Update bin/lib: Delphi 7.0 files with the official deltas applied'),
                      (REF71, 'Delphi 7.0 reference sources changed by the official Delphi 7.1 Update')):
        base = out / rel
        files = [dict(path=f.relative_to(base).as_posix(), size=f.stat().st_size, sha256=sha(f.read_bytes()))
                 for f in sorted(base.rglob('*')) if f.is_file() and f.name not in ('manifest.json', 'README.md', '.gitattributes')]
        m = dict(schema=1, note=note, installer=dict(url=INSTALLER_URL, sha256=INSTALLER_SHA256),
                 producer='tools/delphi71_update.py',
                 patched=[p[len(rel) + 1:] for p in patched if p.startswith(rel + '/')], files=files)
        (ROOT / rel).mkdir(parents=True, exist_ok=True)
        (ROOT / rel / 'manifest.json').write_bytes((json.dumps(m, indent=1) + '\n').encode())


def verify(args):
    root = Path(args.root).resolve() if getattr(args, 'root', None) else ROOT
    bad = 0
    for manifest in (ROOT / D71 / 'manifest.json', ROOT / REF71 / 'manifest.json'):
        m = json.loads(manifest.read_text(encoding='utf-8'))
        base = root / manifest.parent.relative_to(ROOT)
        for row in m['files']:
            f = base / row['path']
            if not f.is_file() or sha(f.read_bytes()) != row['sha256']:
                print('MISMATCH', manifest.parent.name, row['path'])
                bad += 1
        print(manifest.relative_to(ROOT).as_posix(), len(m['files']), 'files checked')
    if bad:
        raise SystemExit(f'{bad} files differ from the pinned Delphi 7.1 manifests')
    print('Delphi 7.1 Update trees match their manifests')


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    s = p.add_subparsers(dest='cmd', required=True)
    b = s.add_parser('build')
    b.add_argument('--installer', required=True)
    b.add_argument('--out', help='destination root (default: repository root)')
    b.add_argument('--7z', dest='seven', default=r'C:\Program Files\7-Zip\7z.exe')
    b.add_argument('--pin', action='store_true', help='write the manifests from this build (first time only)')
    v = s.add_parser('verify')
    v.add_argument('--root', help='tree root to verify (default: repository root)')
    a = p.parse_args()
    {'build': build, 'verify': verify}[a.cmd](a)


if __name__ == '__main__':
    sys.exit(main())
