"""Reproduce the native-only map attribution of TXTerrainBorders.vmt[38]."""
import argparse
import hashlib
import json
import re
from collections import Counter, deque
from pathlib import Path

import capstone
import pefile
from capstone.x86 import X86_OP_IMM, X86_OP_MEM


ROOT = Path(__file__).resolve().parents[3]
START = 0x77CC40
END = 0x7827DB
NEXT_OWNER = 0x7827E4
IMAGE = 'decomp/game/cossacks.exe'
RELATIVE_BRANCH = re.compile(rb'(?=[\xe8\xe9]|\x0f[\x80-\x8f]|[\x70-\x7f\xe0-\xe3\xeb])')


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def require(condition, message):
    if not condition:
        raise ValueError(message)


def cfg(raw, decoder):
    todo = deque([START])
    visited = {}
    returns = []
    calls = Counter()
    conditional_edges = 0
    while todo:
        address = todo.popleft()
        if address in visited:
            continue
        require(START <= address < END, f'Control flow leaves the body at {address:#x}')
        offset = address - START
        ins = next(decoder.disasm(raw[offset:offset + 15], address, count=1), None)
        require(ins is not None, f'Invalid instruction at {address:#x}')
        implicit_es_copy = bytes(ins.bytes) in (b'\xa5', b'\xf3\xa5')
        require(implicit_es_copy or not any(op.type == X86_OP_MEM and op.mem.segment for op in ins.operands),
                f'Unhandled segment override at {address:#x}')
        visited[address] = ins
        if ins.group(capstone.CS_GRP_RET):
            returns.append([address, ins.bytes.hex()])
            continue
        require(not any(ins.group(group) for group in (capstone.CS_GRP_INT, capstone.CS_GRP_IRET))
                and ins.mnemonic not in {'hlt', 'ud2', 'ud2b', 'sysenter', 'sysexit'},
                f'Unexpected terminal instruction at {address:#x}')
        if ins.group(capstone.CS_GRP_CALL):
            require(ins.mnemonic == 'call' and len(ins.operands) == 1,
                    f'Unexpected call encoding at {address:#x}')
            op = ins.operands[0]
            if op.type == X86_OP_IMM:
                require(not START <= op.imm < END, f'Call enters the body at {op.imm:#x}')
                calls['direct'] += 1
            else:
                calls['indirect'] += 1
        elif ins.group(capstone.CS_GRP_JUMP) or ins.group(capstone.CS_GRP_BRANCH_RELATIVE):
            require(len(ins.operands) == 1 and ins.operands[0].type == X86_OP_IMM,
                    f'Unresolved branch at {address:#x}')
            todo.append(ins.operands[0].imm)
            if ins.mnemonic == 'jmp':
                continue
            conditional_edges += 1
        todo.append(address + ins.size)

    cursor = START
    for address, ins in sorted(visited.items()):
        require(address == cursor, f'CFG gap or overlapping instruction at {address:#x}')
        cursor += ins.size
    require(cursor == END and returns == [[END - 3, 'c20400']], 'Unexpected CFG extent or exit')
    return dict(instructions=len(visited), conditional_edges=conditional_edges,
                calls=dict(calls), returns=returns)


def incoming_branches(pe, highlow):
    image_base = pe.OPTIONAL_HEADER.ImageBase
    false_hits = []
    root_transfers = []
    scanned = 0
    for section in pe.sections:
        if not section.Characteristics & 0x20000000:
            continue
        raw = section.get_data()
        base = image_base + section.VirtualAddress
        scanned += len(raw)
        for match in RELATIVE_BRANCH.finditer(raw):
            offset = match.start()
            address = base + offset
            if START <= address < END:
                continue
            op = raw[offset]
            prefix, width = (2, 4) if op == 0x0F else (1, 4 if op in (0xE8, 0xE9) else 1)
            displacement_at = offset + prefix
            finish = displacement_at + width
            if finish > len(raw):
                continue
            dest = base + finish + int.from_bytes(raw[displacement_at:finish], 'little', signed=True)
            if not START <= dest < END:
                continue
            if dest == START:
                root_transfers.append(address)
                continue
            # The apparent E8 occupies byte 1 of a HIGHLOW-relocated pointer.
            require(address == 0x53E919 and dest == 0x77E971 and 0x53E918 in highlow
                    and highlow[0x53E918] == 0x53E8D0, f'Possible interior entry at {address:#x}')
            false_hits.append(dict(address=address, apparent_target=dest, relocation=0x53E918))
    return dict(scanned_executable_file_bytes=scanned, root_transfers=root_transfers,
                false_hits=false_hits)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--write', action='store_true', help='Write the evidence JSON after verification')
    args = parser.parse_args()
    evidence_path = Path(__file__).with_name('terrain-borders-native.json')
    inputs = {}

    def read(path):
        data = (ROOT / path).read_bytes()
        inputs[path] = sha(data)
        return data

    blob = read(IMAGE)
    pe = pefile.PE(data=blob, fast_load=True)
    base = pe.OPTIONAL_HEADER.ImageBase
    ledger = json.loads(read('recovery/accepted.json'))
    require(inputs[IMAGE] == ledger['binary_sha256'], 'Wrong image')
    metadata = json.loads(read('decomp/reference/delphi_metadata.json'))
    require(metadata['input_sha256'] == inputs[IMAGE], 'Metadata is for another image')
    index = json.loads(read('decomp/reference/native_index_v2.json'))['rows']
    require(any(r['va'] == START and 'XTerrainBorders.sub_0077CC40' in r['names'] for r in index),
            'Missing independent IDR entry')
    require(any(r['va'] == NEXT_OWNER and r['ownership_status'] == 'frozen_owner' for r in index),
            'Missing adjacent indexed owner')
    require(not any(START < r['va'] < END for r in index), 'An indexed entry is inside the body')
    require(not any(p['start'] < END and START < p['end'] for r in index for p in r['ranges']),
            'Body overlaps a catalog owner')
    require(not any(a < END and START < b for r in ledger['functions'] for a, b in r['ranges']),
            'Body overlaps the accepted ledger')
    vmt = next(c['vmt'] for c in metadata['classes'] if c['name'] == 'TXTerrainBorders')
    slot = vmt + 38 * 4
    require([r['name'] for r in metadata['entrypoints'] if START <= r['address'] < END]
            == ['TXTerrainBorders.vmt[38]'], 'Unexpected metadata entry in the body')
    pe.parse_data_directories([pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_BASERELOC']])
    highlow = {e.rva + base: int.from_bytes(pe.get_data(e.rva, 4), 'little')
               for block in pe.DIRECTORY_ENTRY_BASERELOC for e in block.entries
               if e.type == pefile.RELOCATION_TYPE['IMAGE_REL_BASED_HIGHLOW']}
    require(highlow.get(vmt - 76) == vmt and highlow.get(slot) == START, 'VMT pointers differ')
    require(not any(START < target < END for target in highlow.values()),
            'Relocated pointer into the body')
    offset = pe.get_offset_from_rva(START - base)
    raw = pe.get_data(START - base, END - START)
    require(raw == blob[offset:offset + END - START], 'Body is not contiguous in the file')
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    decoder.detail = True
    report = dict(input_sha256=inputs, capstone=capstone.__version__, symbol='TXTerrainBorders.vmt[38]',
                  va_range=[START, END], file_range=[offset, offset + len(raw)], sha256=sha(raw),
                  vmt=vmt, slot=slot, next_indexed_owner=NEXT_OWNER, cfg=cfg(raw, decoder),
                  incoming=incoming_branches(pe, highlow))
    if args.write:
        evidence_path.write_text(json.dumps(report, indent=2) + '\n', encoding='utf-8', newline='\n')
    else:
        require(json.loads(evidence_path.read_bytes()) == report, 'Native map evidence differs')
    print(f'{report["symbol"]}: {len(raw)} bytes, {report["cfg"]["instructions"]} instructions')


if __name__ == '__main__':
    main()
