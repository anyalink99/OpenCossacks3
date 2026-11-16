"""A0 static evidence collector. Never compiles or executes native code.

The selected catalog intervals are research windows, not new ownership proofs.
Use --write to create evidence; otherwise verify it against the pinned image.
"""
import argparse
import hashlib
import json
import re
from pathlib import Path

import capstone
import pefile

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
BASELINE = '1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'
ENTRIES = [
    0x7089B8, 0x70816C, 0x707DDC, 0x7080A8, 0x709724, 0x709800,
    0x7098A8, 0x709000, 0x89A764, 0x897A90, 0x8978C0,
    0x4C32FC, 0x4C3618, 0x517400, 0x517458, 0x517CCC, 0x51F804,
    0x4C398C, 0x4C39A8, 0x8940FC, 0x8941A4, 0x89428C,
    0x892A9C, 0x892AB4, 0x892B44, 0x892B70, 0x89CE80, 0x89CEE4,
    0x4269FC, 0x42716C,
]


def sha(data):
    return hashlib.sha256(data).hexdigest()


def collect(entries):
    image = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    assert sha(image) == BASELINE, 'wrong native image'
    pe = pefile.PE(data=image)
    cs = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    catalog_path = ROOT / 'decomp/reference/native_index_v2.json'
    catalog = json.loads(catalog_path.read_bytes())
    owners = next(v for v in catalog.values() if isinstance(v, list) and v
                  and isinstance(v[0], dict) and 'ownership_status' in v[0])
    owners = {r['va']: r for r in owners}
    accepted = {r['va'] for r in json.loads((ROOT / 'recovery/accepted.json').read_bytes())['functions']}
    evidence = dict(schema=1, scope='A0 static research, no source credit or runtime proof',
                    native_sha256=BASELINE, capstone=capstone.__version__,
                    catalog_sha256=sha(catalog_path.read_bytes()), functions=[])
    evidence['literals'] = []
    for va in [0x708E24, 0x708E44, 0x708E50, 0x708E64, 0x709C08,
               0x709C14, 0x709C24, 0x894194, 0x8941A0, 0x426B20]:
        length = int.from_bytes(pe.get_data(va-0x400000-4, 4), 'little')
        assert length < 256
        raw = pe.get_data(va-0x400000, length)
        evidence['literals'].append(dict(va=f'{va:08X}', length=length, hex=raw.hex(),
                                         latin1=raw.decode('latin1')))
    evidence['pointer_occurrences'] = []
    for target in [0x8F4D3C, 0x8F4D40, 0x89428C, 0x8941A4, 0x905320]:
        start = 0
        while (pos := image.find(target.to_bytes(4, 'little'), start)) >= 0:
            va = pe.get_rva_from_offset(pos)+pe.OPTIONAL_HEADER.ImageBase
            containers = [f"{o['va']:08X}" for o in owners.values()
                          if any(r['start'] <= va < r['end'] for r in o['ranges'])]
            evidence['pointer_occurrences'].append(dict(target=f'{target:08X}', va=f'{va:08X}',
                                                        catalog_containers=containers,
                                                        interpretation='raw operand occurrence, inspect instruction before use'))
            start = pos+4
    evidence['vmt_slots'] = [dict(vmt='00422A24', slot=f'{slot:02X}',
                                  target=f"{int.from_bytes(pe.get_data(0x422A24+slot-0x400000, 4), 'little'):08X}")
                             for slot in [0x1C, 0x2C]]
    evidence['reference_inputs'] = {
        p: sha((ROOT / p).read_bytes()) for p in [
            'decomp/recovered/pascal-script-diagnostics/DsLocations.pas',
            'decomp/recovered/pascal-script-diagnostics/DsSourceFiles.pas',
            'decomp/reference/delphi7/Source/Rtl/Common/Classes.pas',
            'decompiled/_anonymous/0070.c', 'decompiled/_anonymous/0051.c',
            'decompiled/_anonymous/004c.c', 'decompiled/_anonymous/0089.c',
            'decompiled/mod.c',
        ]}
    pseudo = []
    for va in entries:
        owner = owners.get(va)
        assert owner and owner['ranges'], f'No proved catalog range for {va:08X}'
        row = dict(va=f'{va:08X}', ownership_status=owner['ownership_status'],
                   accepted_at_capture=va in accepted, ranges=[], disassembly=[])
        for extent in owner['ranges']:
            lo, hi = extent['start'], extent['end']
            data = pe.get_data(lo-pe.OPTIONAL_HEADER.ImageBase, hi-lo)
            row['ranges'].append(dict(start=f'{lo:08X}', end=f'{hi:08X}', sha256=sha(data)))
            row['disassembly'].extend(dict(va=f'{i.address:08X}', bytes=i.bytes.hex(),
                                           op=i.mnemonic, args=i.op_str) for i in cs.disasm(data, lo))
        evidence['functions'].append(row)
        path = ROOT / 'decompiled/_anonymous' / f'{va:08x}'[:4]
        path = path.with_suffix('.c')
        if path.exists():
            source = path.read_text(encoding='utf-8')
            match = re.search(r'^// --- [^\n]*?@'+f'{va:08x}'+r' .*?(?=^// --- |\Z)', source, re.M|re.S)
            if match:
                pseudo.append(f'// Reference-only pseudocode from {path.relative_to(ROOT).as_posix()}\n'+match[0])
    return evidence, '\n'.join(pseudo)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--write', action='store_true')
    parser.add_argument('--extra', nargs='*', default=[])
    args = parser.parse_args()
    evidence, pseudo = collect(ENTRIES + [int(v, 16) for v in args.extra])
    if args.write:
        (HERE / 'evidence.json').write_text(json.dumps(evidence, indent=2)+'\n', encoding='utf-8')
        (ROOT / '.local/diagnostics-A0-pseudocode.txt').write_text(pseudo, encoding='utf-8')
    else:
        assert json.loads((HERE / 'evidence.json').read_bytes()) == evidence, 'evidence changed'
    print(json.dumps(dict(result='written' if args.write else 'verified', functions=len(evidence['functions']),
                          native_sha256=BASELINE, native_execution=False)))


if __name__ == '__main__':
    main()
