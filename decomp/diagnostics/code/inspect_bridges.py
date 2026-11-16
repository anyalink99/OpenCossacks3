"""Bounded static debugger/parser witnesses for B. No installation/source credit."""
import argparse
import hashlib
import json
from pathlib import Path

import capstone
import pefile

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
BASELINE = '1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'
WINDOWS = {0x51d010: 0xb4, 0x51d0c4: 0xb0, 0x51d174: 0xb0, 0x51b6fc: 0x3b}


def collect():
    raw = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    assert hashlib.sha256(raw).hexdigest() == BASELINE
    pe = pefile.PE(data=raw)
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    windows, instructions = [], {}
    for va, length in WINDOWS.items():
        code = pe.get_data(va - pe.OPTIONAL_HEADER.ImageBase, length)
        rows = [dict(va=i.address, bytes=i.bytes.hex(), op=i.mnemonic, args=i.op_str)
                for i in decoder.disasm(code, va)]
        assert sum(len(bytes.fromhex(i['bytes'])) for i in rows) == length
        windows.append(dict(start=va, length=length, sha256=hashlib.sha256(code).hexdigest(), instructions=rows))
        instructions.update({i['va']: i for i in rows})
    expected = {
        0x51d074: ('call', 'dword ptr [ecx + 0x10]'),
        0x51d124: ('call', 'dword ptr [ecx + 0xc]'),
        0x51d1d4: ('call', 'dword ptr [ecx + 0x14]'),
        0x51d0c0: ('ret', '0x10'), 0x51d170: ('ret', '8'), 0x51d220: ('ret', '8'),
        0x51b70b: ('mov', 'dword ptr [eax + 8], ecx'),
        0x51b711: ('mov', 'dword ptr [eax + 4], ecx'),
        0x51b717: ('mov', 'dword ptr [eax + 0xc], ecx'),
        0x51b71d: ('mov', 'dword ptr [eax + 0x10], ecx'),
    }
    for va, pair in expected.items(): assert (instructions[va]['op'], instructions[va]['args']) == pair
    prior = json.loads((ROOT / 'decomp/experiments/diagnostics-code/evidence.json').read_bytes())
    sites = []
    for window in prior['windows']:
        if window['va'] not in (0x535774, 0x535b90): continue
        token, parser = ('edi', 'esi') if window['va'] == 0x535774 else ('esi', 'edi')
        rows = window['instructions']
        for n, ins in enumerate(rows):
            if (ins['op'], ins['args']) != ('call', '0x534988'): continue
            before = rows[n-5:n]
            patterns = [('mov', f'eax, dword ptr [{token} + 0x15]'), ('push', 'eax'),
                        ('mov', f'ecx, dword ptr [{token} + 0x19]')]
            assert [(r['op'], r['args']) for r in before[:3]] == patterns
            assert (before[3]['op'], before[3]['args']) in (('xor', 'edx, edx'), ('mov', 'dl, 1'))
            assert (before[4]['op'], before[4]['args']) == ('mov', f'eax, dword ptr [{parser} + 0x38]')
            for row in before + [ins]:
                assert pe.get_data(row['va'] - pe.OPTIONAL_HEADER.ImageBase, len(bytes.fromhex(row['bytes']))).hex() == row['bytes']
            sites.append(dict(call_va=ins['va'], parser_register=parser, token_register=token,
                              token_position_offset=4, skip=before[3]['op'] == 'mov',
                              note='Token+04 value must be captured before token reuse; no native hook installed'))
    assert len(sites) == 24
    return dict(schema=1, scope='bounded static witnesses, not complete CFG/ownership/runtime proof',
                binary_sha256=BASELINE, windows=windows, source_dispatch=sites)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--freeze', action='store_true')
    args = parser.parse_args()
    result = collect()
    path = HERE / 'bridge-evidence.json'
    if args.freeze:
        with path.open('x', encoding='utf-8') as stream: json.dump(result, stream, indent=2)
    else:
        assert json.loads(path.read_bytes()) == result
    print(json.dumps(dict(result='frozen' if args.freeze else 'verified', windows=4,
                          source_calls=24, native_execution=False)))


if __name__ == '__main__':
    main()
