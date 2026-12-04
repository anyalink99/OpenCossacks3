"""Reproduce the Delphi 7.1 compiler with the deterministic address-space shim (toolchain profile delphi71-xpvm).

DCC32.EXE 7.1 reads an uninitialised byte of its own temporary arena when it chooses the leave form of an
Exit inside try..except (see decomp/recovered/tools/Delphi71-xpvm/README.md). On current Windows the
arena addresses come from randomised VirtualAlloc/LocalAlloc placement, so that byte, and with it the
emitted code, varies from run to run. The shim changes only where DCC32's own memory is placed:

  * LocalAlloc/LocalReAlloc blocks of at least 0x7EFF0 bytes become VirtualAlloc blocks (no random offset);
  * every VirtualAlloc(NULL, ...) of DCC32 takes the lowest free 64 KB-aligned address from 0x10000000
    (Windows XP bottom-up first-fit semantics).

Nothing of the compiler logic changes: the four import thunks (LocalAlloc, LocalFree, LocalReAlloc,
VirtualAlloc) of the official 7.1 DCC32.EXE jump into a new section `.w13` holding the assembled shim
(xpvm_stub.asm). The rest of the 7.1 `bin` is copied unchanged; libraries stay in tools/Delphi71/lib.

  python tools/delphi71_xpvm.py build [--out DIR]   (writes DIR/decomp/recovered/tools/Delphi71-xpvm/bin)
  python tools/delphi71_xpvm.py verify              (rebuilds in memory, compares with the committed tree)

Inputs are pinned: the official 7.1 tree (tools/delphi71_update.py, manifest), the repository NASM, the shim
source. The result must equal the pinned DCC32.EXE sha256 of the manifest. Child processes start without
a console window.
"""
import argparse
import hashlib
import json
import re
import struct
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
TOOLS = ROOT / 'decomp/recovered/tools'
D71 = TOOLS / 'Delphi71'
TREE = 'decomp/recovered/tools/Delphi71-xpvm'
SOURCE = ROOT / TREE / 'xpvm_stub.asm'
NASM = TOOLS / 'nasm.exe'
NO_WINDOW = 0x08000000

STOCK_DCC32_SHA256 = '6d2fdf4910777983707d5bf4caeafd03dbacdfecd2a14ba0d58923144a7246e9'  # official 7.1 (7.0.8.1)
NASM_SHA256 = '5f59c792cc3b92316a4e6d61cae192588a0d8f8fa30b33988a0f2230e5a9c22c'
SECTION = b'.w13'          # name of the added section (kept from the wave-13 measurement build)
SECTION_RVA = 0xC9000      # first free RVA of the official image = `org 0x4C9000` of the shim source
# shim entry label -> imported kernel32 function whose `jmp dword ptr [IAT]` thunk is redirected
ENTRIES = (('la', 'LocalAlloc'), ('lf', 'LocalFree'), ('lr', 'LocalReAlloc'), ('va', 'VirtualAlloc'))


def sha(data):
    return hashlib.sha256(data).hexdigest()


def manifest():
    return json.loads((ROOT / TREE / 'manifest.json').read_bytes())


def official_bin():
    """{name: bytes} of the official 7.1 bin, each checked against the Delphi71 manifest."""
    pins = {row['path']: row['sha256'] for row in json.loads((D71 / 'manifest.json').read_bytes())['files']}
    out = {}
    for path, digest in sorted(pins.items()):
        if path.startswith('bin/'):
            data = (D71 / path).read_bytes()
            if sha(data) != digest:
                raise SystemExit('Delphi 7.1 file differs from its manifest: ' + path)
            out[path[4:]] = data
    if sha(out['DCC32.EXE']) != STOCK_DCC32_SHA256:
        raise SystemExit('Not the official Delphi 7.1 DCC32.EXE')
    return out


def assemble(source):
    """Assemble the shim with the pinned NASM; return (code, {label: offset}) from the NASM listing."""
    if sha(NASM.read_bytes()) != NASM_SHA256:
        raise SystemExit('Repository NASM differs from its pin')
    with tempfile.TemporaryDirectory(prefix='xpvm-') as tmp:
        out, lst = Path(tmp) / 'stub.bin', Path(tmp) / 'stub.lst'
        subprocess.run([str(NASM), '-f', 'bin', '-o', str(out), '-l', str(lst), str(source)], check=True,
                       capture_output=True, creationflags=NO_WINDOW)
        code, listing = out.read_bytes(), lst.read_text(encoding='latin1')
    labels, pending = {}, []
    for line in listing.splitlines():
        m = re.match(r'\s*\d+ (?:([0-9A-F]{8}) [0-9A-F()\[\]]+\s+)?\s*(.*)$', line)
        if not m:
            continue
        offset, text = m.groups()
        text = text.split(';')[0].strip()
        label = re.match(r'([A-Za-z_]\w*):', text)
        if label:
            pending.append(label.group(1))
        if offset is not None:
            for name in pending:
                labels[name] = int(offset, 16)
            pending = []
    return code, labels


def kernel_thunks(pe, image):
    """{function: file offset of its unique `jmp dword ptr [IAT slot]` thunk} for the shimmed imports."""
    slots = {imp.name.decode(): imp.address for d in pe.DIRECTORY_ENTRY_IMPORT
             if d.dll.decode().lower() == 'kernel32.dll' for imp in d.imports if imp.name}
    text = next(s for s in pe.sections if s.Name.rstrip(b'\0') == b'.text')
    found = {}
    for _, name in ENTRIES:
        pattern = b'\xff\x25' + struct.pack('<I', slots[name])
        start, end = text.PointerToRawData, text.PointerToRawData + text.SizeOfRawData
        hits = [m.start() for m in re.finditer(re.escape(pattern), image[start:end])]
        if len(hits) != 1:
            raise SystemExit('Expected one import thunk for ' + name)
        found[name] = start + hits[0]
    return found


def patch(official, code, labels):
    import pefile
    pe = pefile.PE(data=official)
    image = bytearray(official)
    oh, fh = pe.OPTIONAL_HEADER, pe.FILE_HEADER
    if fh.NumberOfSections != 8 or oh.SizeOfImage != SECTION_RVA or len(image) % oh.FileAlignment:
        raise SystemExit('Unexpected official DCC32 layout')
    header = pe.DOS_HEADER.e_lfanew + 4 + 20 + fh.SizeOfOptionalHeader + 40 * fh.NumberOfSections
    if header + 40 > oh.SizeOfHeaders or any(image[header:header + 40]):
        raise SystemExit('No free section header slot')
    raw_size = -(-len(code) // oh.FileAlignment) * oh.FileAlignment
    thunks = kernel_thunks(pe, official)
    image[header:header + 40] = struct.pack('<8sIIIIIIHHI', SECTION, oh.SectionAlignment, SECTION_RVA, raw_size,
                                            len(official), 0, 0, 0, 0, 0x60000020)
    struct.pack_into('<H', image, pe.DOS_HEADER.e_lfanew + 4 + 2, fh.NumberOfSections + 1)
    struct.pack_into('<I', image, oh.get_file_offset() + 56, SECTION_RVA + oh.SectionAlignment)  # SizeOfImage
    base = oh.ImageBase
    for label, name in ENTRIES:
        at = thunks[name]
        source_va = base + pe.get_rva_from_offset(at)
        target = base + SECTION_RVA + labels[label]
        image[at:at + 6] = b'\xe9' + struct.pack('<i', target - (source_va + 5)) + b'\x90'
    return bytes(image) + code + b'\xcc' * (raw_size - len(code))  # int3 fill to the file alignment


def build_tree():
    files = official_bin()
    code, labels = assemble(SOURCE)
    files['DCC32.EXE'] = patch(files['DCC32.EXE'], code, labels)
    return files, code, labels


def check(files, code, labels):
    pins = manifest()
    if sha(SOURCE.read_bytes()) != pins['shim']['source_sha256'] or sha(code) != pins['shim']['code_sha256']:
        raise SystemExit('Shim source or assembled code differs from the manifest')
    if {k: labels[k] for k, _ in ENTRIES} != pins['shim']['entries']:
        raise SystemExit('Shim entry offsets differ from the manifest')
    actual = {'bin/' + name: sha(data) for name, data in files.items()}
    expected = {row['path']: row['sha256'] for row in pins['files']}
    if actual != expected:
        raise SystemExit('Rebuilt tree differs from the manifest: ' +
                         ', '.join(sorted(k for k in set(actual) | set(expected) if actual.get(k) != expected.get(k))))


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('command', choices=('build', 'verify'))
    parser.add_argument('--out', type=Path, help='repository root to write into (default: this repository)')
    args = parser.parse_args()
    files, code, labels = build_tree()
    check(files, code, labels)
    if args.command == 'build':
        out = (args.out.resolve() if args.out else ROOT) / TREE / 'bin'
        out.mkdir(parents=True, exist_ok=True)
        for name, data in files.items():
            (out / name).write_bytes(data)
        print(json.dumps({'built': str(out), 'files': len(files), 'DCC32.EXE': sha(files['DCC32.EXE'])}))
        return
    for name, data in files.items():
        if sha((ROOT / TREE / 'bin' / name).read_bytes()) != sha(data):
            raise SystemExit('Committed file differs from the rebuild: ' + name)
    print(json.dumps({'verified': TREE, 'files': len(files), 'DCC32.EXE': sha(files['DCC32.EXE'])}))


if __name__ == '__main__':
    main()
