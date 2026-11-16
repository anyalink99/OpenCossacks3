"""B0 bounded static evidence. Reads pinned PE; never executes generated code."""
import argparse
import hashlib
import json
import struct
from pathlib import Path

import capstone
import pefile

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
BASELINE = '1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'
# Inspection windows only, not newly proved function ownership.
WINDOWS = {
    0x51d3bc: (0x3c, 'TDSProgram destructor entry from VMT'),
    0x51f1a0: (0x1d, 'FlushInstructionCache then FreeMem boundary'),
    0x51f1c0: (0x25, 'Buffer realloc boundary'),
    0x51f7c8: (0x3a, 'TDSTypeCompileBase destructor clears installer slot'),
    0x51f8a8: (0x5b, 'Replace code, protect new buffer, store owner fields'),
    0x51f904: (0x2c, 'Reset code through virtual installer'),
    0x529208: (0x5d, 'Append packed command'),
    0x529268: (0x2b, 'Copy command to indexed slot'),
    0x52ad2c: (0x193, 'Debug location command emitter'),
    0x52d9b4: (0x94, 'Instruction stream destructor window'),
    0x52dfe4: (0x46, 'Grow compares requested size to Position'),
    0x52e2f0: (0x87, 'Finish encode/relocate/transfer and reset'),
    0x52e454: (0x170, 'Resolve rewrites arguments in place'),
    0x52e890: (0x3c, 'Finalize programs loop'),
    0x52e8cc: (0x3c, 'Prepare symbols loop'),
    0x52e908: (0x3c, 'Prepare code loop'),
    0x534988: (0x7a, 'Compile option gated source-point dispatch'),
    0x535774: (0x338, 'Statement parser location callsites'),
    0x535b90: (0x3b5, 'Alternate statement parser location callsites'),
}


def collect():
    raw = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    assert hashlib.sha256(raw).hexdigest() == BASELINE, 'Wrong native image'
    pe = pefile.PE(data=raw)
    image_base = pe.OPTIONAL_HEADER.ImageBase
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    index_path = ROOT / 'decomp/reference/native_ranges.json'
    index = json.loads(index_path.read_bytes())
    rows = []
    instructions = {}
    for va, (size, purpose) in WINDOWS.items():
        chunks = (index['ranges'][str(va)]['chunks'] if va in (0x535774, 0x535b90)
                  else [dict(start=va, end=va + size)])
        decoded, ranges = [], []
        for chunk in chunks:
            lo, hi = chunk['start'], chunk['end']
            data = pe.get_data(lo - image_base, hi - lo)
            instructions_in_chunk = list(md.disasm(data, lo))
            if va in (0x535774, 0x535b90):
                assert sum(i.size for i in instructions_in_chunk) == hi - lo, 'Parser code chunk did not decode'
            decoded += [dict(va=i.address, bytes=i.bytes.hex(), op=i.mnemonic, args=i.op_str)
                        for i in instructions_in_chunk]
            ranges.append(dict(start=lo, end=hi, sha256=hashlib.sha256(data).hexdigest()))
        instructions.update({i['va']: i for i in decoded})
        rows.append(dict(va=va, purpose=purpose, inspection_chunks=ranges, instructions=decoded))
    def witness(va, op, args):
        item = instructions[va]
        assert item['op'] == op and item['args'] == args, (hex(va), item)
        return dict(va=va, op=op, args=args, bytes=item['bytes'])
    witnesses = [
        witness(0x51f8b3, 'mov', 'eax, dword ptr [ebx + 0x4c]'),
        witness(0x51f8bd, 'call', '0x51f1a0'),
        witness(0x51f8d5, 'call', '0x51f148'),
        witness(0x51f8ee, 'mov', 'dword ptr [ebx + 0x4c], esi'),
        witness(0x51f8f1, 'mov', 'dword ptr [ebx + 0x5c], edi'),
        witness(0x51f1b5, 'call', '0x402eac'),
        witness(0x51f7f0, 'call', 'dword ptr [edi + 0x54]'),
        witness(0x51f925, 'call', 'dword ptr [esi + 0x54]'),
        witness(0x52dfee, 'cmp', 'esi, dword ptr [ebx + 0x18]'),
        witness(0x52dff1, 'jle', '0x52e025'),
        witness(0x52e304, 'call', '0x52e454'),
        witness(0x52e318, 'imul', 'eax, edi, 0x39'),
        witness(0x52e322, 'call', '0x52da48'),
        witness(0x52e331, 'call', '0x52de34'),
        witness(0x52e34e, 'mov', 'edx, dword ptr [ebp + 0x14]'),
        witness(0x52e355, 'mov', 'dword ptr [ebp + 0x10], eax'),
        witness(0x52e369, 'mov', 'dword ptr [ebp + 0x18], eax'),
    ]
    vmt = []
    for name, address in [('TDSProgram', 0x51cafc), ('TX64_InstrStream', 0x52d954)]:
        destructor = struct.unpack('<I', pe.get_data(address - 4 - image_base, 4))[0]
        vmt.append(dict(name=name, vmt=address, destructor=destructor))
    assert [r['destructor'] for r in vmt] == [0x51d3bc, 0x52d9b4]
    calls = [i for row in rows if row['va'] in (0x535774, 0x535b90)
             for i in row['instructions'] if i['op'] == 'call' and i['args'] == '0x534988']
    assert len(calls) == 24, len(calls)
    old_path = ROOT / 'decomp/experiments/script-diagnostics-20261116/mechanism.json'
    old = json.loads(old_path.read_bytes())
    for row in old:
        for ins in row['disassembly']:
            data = bytes.fromhex(ins['bytes'])
            assert pe.get_data(ins['va'] - image_base, len(data)) == data
    return dict(schema=1, task='B0', binary_sha256=BASELINE,
                frozen_index_sha256=hashlib.sha256(index_path.read_bytes()).hexdigest(),
                claim='Static observations only; no new source credit or complete ownership proof',
                reused_mechanism_sha256=hashlib.sha256(old_path.read_bytes()).hexdigest(),
                vmt=vmt, witnesses=witnesses, source_dispatch_calls=calls, windows=rows)


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--freeze', action='store_true')
    args = ap.parse_args()
    result = collect()
    path = HERE / 'evidence.json'
    if args.freeze:
        with path.open('x', encoding='utf-8', newline='\n') as out:
            json.dump(result, out, indent=2); out.write('\n')
    else:
        assert result == json.loads(path.read_bytes()), 'Static evidence changed'
    print(json.dumps(dict(status='passed', windows=len(result['windows']),
                         witnesses=len(result['witnesses']), source_dispatch_calls=len(result['source_dispatch_calls']),
                         game_executed=False)))
