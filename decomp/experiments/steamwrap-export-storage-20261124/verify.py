"""Verify loader ownership, independent DLL names, assembler output and poisoned input."""
import argparse
import json
from pathlib import Path
import shutil
import struct
import subprocess
import tempfile

import capstone
import pefile

from physical import BASE, MODULE, REC, declarations, digest, owners, render, require


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PROJECT = ROOT / REC
NATIVE = '1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'
PROVIDER = '4c6357a404a1ed68fa3bde8f216ef3808c1a65af2c1557c52d26917edb8bd258'
OLD = {'asm/00_006e101f_script_decls.asm': '5181e2642d241258b3b478d34e398578bb9d2d2ea59ca831e0807127c64f256e',
       'asm/00_006f101f_script_decls.asm': '350aa8a94bfd273057167104ab064e6e39dc2de33147384a88b2edf9a2d8d599'}
LOADER, RESOLVER = 0x6ED1F0, 0x6ED1E0


def write_json(path, data):
    path.write_bytes((json.dumps(data, indent=2) + '\n').encode())


def read(path):
    return (ROOT / path).read_bytes()


def check_provider(path, names):
    raw = path.read_bytes()
    require(digest(raw) == PROVIDER, 'Different Steam wrapper provider')
    provider = pefile.PE(data=raw, fast_load=True)
    provider.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_EXPORT']])
    exports = {s.ordinal: s.name for s in provider.DIRECTORY_ENTRY_EXPORT.symbols}
    require(all(exports[n] == name.encode('ascii') for n, name in names.items()), 'Provider export differs')


def measure(blob, names):
    pe = pefile.PE(data=blob)
    base = pe.OPTIONAL_HEADER.ImageBase
    def mem(va, size):
        return pe.get_data(va-base, size)
    def relative(ip):
        return ip + 5 + struct.unpack('<i', mem(ip+1, 4))[0]
    reloc = {base + entry.rva for block in pe.DIRECTORY_ENTRY_BASERELOC
             for entry in block.entries if entry.type == pefile.RELOCATION_TYPE['IMAGE_REL_BASED_HIGHLOW']}
    imports = {entry.address for library in pe.DIRECTORY_ENTRY_IMPORT if library.dll.lower() == b'kernel32.dll'
               for entry in library.imports if entry.name == b'GetProcAddress'}
    require(mem(RESOLVER, 2) == b'\x50\xa1' and mem(RESOLVER+6, 2) == b'\x50\xe8'
            and mem(RESOLVER+12, 1) == b'\xc3', 'Different export resolver')
    thunk = relative(RESOLVER + 7)
    require(mem(thunk, 2) == b'\xff\x25' and int.from_bytes(mem(thunk+2, 4), 'little') in imports,
            'Resolver does not dispatch to GetProcAddress')
    index = json.loads(read('decomp/reference/native_ranges.json'))
    chunk = index['ranges'][str(LOADER)]['chunks'][0]
    require(chunk['start'] == LOADER, 'Different loader ownership')
    code = mem(LOADER, chunk['end'] - LOADER)
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    starts = {i.address for i in md.disasm(code, LOADER)}
    by_name = {n.encode('ascii'): ordinal for ordinal, n in names.items()}
    slots = []
    for ip in sorted(starts):
        if ip+5 not in starts or ip+10 not in starts or ip+15 > chunk['end']:
            continue
        if mem(ip, 1) != b'\xb8' or mem(ip+5, 1) != b'\xe8' or mem(ip+10, 1) != b'\xa3' or relative(ip+5) != RESOLVER:
            continue
        va = int.from_bytes(mem(ip+1, 4), 'little')
        text = pe.get_string_at_rva(va-base)
        ordinal = by_name.get(text)
        if ordinal is None:
            continue
        target = int.from_bytes(mem(ip+11, 4), 'little')
        require({ip+1, ip+11} <= reloc and pe.get_section_by_rva(target-base).Characteristics & 0x80000000,
                'Missing loader relocation or writable callback slot')
        slots.append(dict(va=va, size=len(text)+1, file_offset=pe.get_offset_from_rva(va-base),
                          ordinal=ordinal, loader_instruction=ip, callback_slot=target))
    slots.sort(key=lambda s: s['va'])
    require(len(names) == len(slots) == len({s['callback_slot'] for s in slots}) == 485
            and {s['ordinal'] for s in slots} == names.keys(), 'Ambiguous loader mapping')
    require(all(a['va']+a['size'] <= b['va'] for a, b in zip(slots, slots[1:])), 'Overlapping names')
    return slots


def challenge(artifacts, slots, native, nasm):
    with tempfile.TemporaryDirectory(prefix='steam-export-', dir=ROOT/'.local') as tmp:
        stage = Path(tmp)
        (stage/'asm').mkdir()
        damaged = bytearray(native)
        for row in slots:
            lo, size = row['file_offset'], row['size']
            damaged[lo:lo+size] = bytes(v ^ 255 for v in damaged[lo:lo+size])
        (stage/'opaque.bin').write_bytes(damaged)
        def assemble(path):
            subprocess.run([str(nasm), '-f', 'bin', '-o', 'out.bin', path.name],
                           cwd=stage/'asm', check=True, capture_output=True)
            return (stage/'asm/out.bin').read_bytes()
        negatives = 0
        for chunk, asm in artifacts:
            path = stage/chunk['source']
            path.write_bytes(asm)
            require(digest(assemble(path)) == chunk['baseline_sha256'], 'Poisoned chunk differs')
            marker = b"    db 'Steam"
            if marker in asm:
                path.write_bytes(asm.replace(marker, b"    db 'Xteam", 1))
                require(digest(assemble(path)) != chunk['baseline_sha256'], 'Changed name escaped')
                negatives += 1
        require(negatives == len(artifacts), 'Missing changed-source check')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--dll', type=Path)
    args = parser.parse_args()
    names = declarations((HERE/'steamwrap.def').read_bytes())
    if args.dll:
        check_provider(args.dll, names)
    require(not args.install or args.dll, 'Initial attestation requires --dll')
    path = PROJECT/'project.json'
    manifest = json.loads(path.read_bytes())
    blob = read('decomp/game/cossacks.exe')
    require(digest(blob) == NATIVE, 'Wrong baseline image')
    slots = measure(blob, names)
    nasm = PROJECT/'tools/nasm.exe'
    require(digest(nasm.read_bytes()) == manifest['nasm_sha256'], 'Wrong assembler')
    pairs, artifacts, count = [], [], 0
    for oldname, expected in OLD.items():
        newname = oldname.replace('_script_decls.asm', '_steam_exports.asm')
        row, = [r for r in manifest['chunks'] if r['source'] in (oldname, newname)]
        template = (PROJECT/oldname).read_bytes()
        require(digest(template) == expected, 'Different historical producer')
        old = dict(row, source=oldname, source_sha256=expected)
        asm, emitted = render(template, old, slots, names)
        new = dict(old, source=newname, source_sha256=digest(asm))
        pairs.append(dict(old=old, new=new))
        artifacts.append((new, asm))
        count += emitted
        if args.install:
            require(row == old, 'Previous chunk differs')
        else:
            require(row == new and (PROJECT/newname).read_bytes() == asm, 'Different installed assembly')
    require(count == sum(s['size'] for s in slots) == 16063, 'Incomplete assembly ownership')
    challenge(artifacts, slots, blob, nasm)
    inputs = {BASE+f: digest((HERE/f).read_bytes()) for f in ('physical.py', 'verify.py', 'steamwrap.def')}
    proof = dict(module=MODULE, reference_sha256=NATIVE, provider_sha256=PROVIDER, provider_verified=True,
                 resolver=RESOLVER, loader=LOADER, physical_bytes=count, inputs=inputs, chunks=pairs, slots=slots)
    if args.install:
        require(not (HERE/'proof.json').exists(), 'Already frozen')
        for chunk, asm in artifacts:
            (PROJECT/chunk['source']).write_bytes(asm)
        for pair in pairs:
            manifest['chunks'][manifest['chunks'].index(pair['old'])] = pair['new']
        write_json(path, manifest)
        write_json(HERE/'proof.json', proof)
        write_json(HERE/'recovery-targets.json', {'targets': [dict(va=s['va'], ranges=[[s['va'],s['va']+s['size']]]) for s in slots]})
    else:
        require(json.loads((HERE/'proof.json').read_bytes()) == proof, 'Frozen proof differs')
    result = owners(read, manifest, blob)
    print(json.dumps(dict(passed=True, fields=len(result), bytes=count, poisoned_chunks=len(artifacts),
                          changed_name_controls=len(artifacts), external_dll_rechecked=bool(args.dll))))


if __name__ == '__main__':
    main()
