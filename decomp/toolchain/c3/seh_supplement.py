"""Conservative ownership repair for an omitted Delphi 7 finally thunk.

Only contiguous Ghidra bodies ending immediately before their relocated,
registered handler qualify. Require the stock HandleFinally identity, an exact
back-jump to cleanup, the relocated normal continuation and a pop/RET epilogue.
Other EH layouts remain unresolved. Never changes the Ghidra database.
"""
import copy
import json
import struct

import capstone
from capstone.x86_const import X86_OP_IMM

from inventory import ROOT, TARGET, image, save


def finally_tail(data, start, end, runtime, relocations, after_construction=None, recovery_epilogue=False):
    decoder = capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
    decoder.detail = True
    owned = end-start
    if owned <= 0 or len(data) < owned+8 or data[:3] != bytes.fromhex('558bec'):
        return None
    installation = bytes.fromhex('33c05568')+struct.pack('<I',end)+bytes.fromhex('64ff30648920')
    install_offset = data[:min(owned,80)].find(installation)
    if install_offset < 0 or start+install_offset+4 not in relocations:
        return None
    prefix = list(decoder.disasm(data[:owned],start))
    if not prefix or sum(i.size for i in prefix) != owned or prefix[-1].mnemonic != 'ret':
        return None
    boundaries = {i.address for i in prefix}
    if start+install_offset not in boundaries:
        return None
    tail = list(decoder.disasm(data[owned:owned+80],end))
    if len(tail) < 4 or tail[0].mnemonic != 'jmp' or tail[1].mnemonic != 'jmp':
        return None
    if tail[0].size != 5 or tail[1].size != 2:
        return None
    if any(not i.operands or i.operands[0].type != X86_OP_IMM for i in tail[:2]):
        return None
    if tail[0].operands[0].imm != runtime:
        return None
    continuation = tail[1].address+tail[1].size
    unlink = bytes.fromhex('33c05a595964891068')+struct.pack('<I',continuation)
    unlink_offset = data[:owned].find(unlink)
    if unlink_offset < 0 or start+unlink_offset+9 not in relocations:
        return None
    cleanup = start+unlink_offset+len(unlink)
    if start+unlink_offset not in boundaries or tail[1].operands[0].imm != cleanup or cleanup not in boundaries:
        return None
    epilogue_start = 2
    kind = 'ordinary'
    if after_construction is not None and len(tail) >= 9:
        candidate = tail[2:9]
        if (candidate[0].mnemonic == 'mov' and candidate[0].op_str in ('eax, ebx','eax, esi','eax, edi')
            and candidate[1].bytes == bytes.fromhex('84db')
            and candidate[2].mnemonic == 'je' and candidate[2].size == 2
            and candidate[2].operands[0].type == X86_OP_IMM
            and candidate[2].operands[0].imm == candidate[6].address
            and candidate[3].mnemonic == 'call' and candidate[3].size == 5
            and candidate[3].operands[0].type == X86_OP_IMM
            and candidate[3].operands[0].imm == after_construction
            and candidate[4].bytes == bytes.fromhex('648f0500000000')
            and candidate[5].bytes == bytes.fromhex('83c40c')
            and candidate[6].bytes == candidate[0].bytes):
            kind, epilogue_start = 'constructor', 9
    epilogue = []
    for instruction in tail[epilogue_start:]:
        epilogue.append(instruction)
        if instruction.mnemonic == 'ret':
            if len(epilogue) < 2 or epilogue[-2].mnemonic != 'pop' or epilogue[-2].op_str != 'ebp':
                return None
            last = instruction.address+instruction.size
            return {'start':start,'old_end':end,'end':last,'handler':end,
                    'runtime':runtime,'cleanup':cleanup,'continuation':continuation,
                    'epilogue_kind':kind,
                    'instructions':[[i.address,i.size] for i in prefix+tail[:epilogue_start]+epilogue]}
        if recovery_epilogue:
            # D7 managed-local functions may restore a saved Integer result,
            # callee-saved registers, then reset ESP before POP EBP / RET.
            raw=bytes(instruction.bytes)
            if len(epilogue)==1 and len(raw)==3 and raw[:2]==b'\x8b\x45' and raw[2]>=0x80:
                continue
            if raw==b'\x8b\xe5':
                following=tail[epilogue_start+len(epilogue):]
                if len(following)<2 or bytes(following[0].bytes)!=b'\x5d' or following[1].mnemonic!='ret':
                    return None
                continue
        if instruction.mnemonic != 'pop':
            return None
    return None


def main():
    pe, _ = image()
    index = json.loads((ROOT/'.local/native_ranges.json').read_text())
    fingerprints = json.loads((ROOT/'reference/compiler_fingerprints.json').read_text())
    if index['snapshot']['sha256'] != TARGET or fingerprints['input_sha256'] != TARGET:
        raise ValueError('EH evidence belongs to a different binary')
    signatures = [r for v in fingerprints['versions'] if v['version']==7 for r in v['matches']
                  if r['symbol'].lower() == 'system.@handlefinally' and len(r['addresses'])==1]
    if len(signatures) != 1:
        raise ValueError('A unique D7 HandleFinally identity is required')
    runtime = signatures[0]['addresses'][0]
    constructor_signatures = [r for v in fingerprints['versions'] if v['version']==7 for r in v['matches']
                              if r['symbol'].lower() == 'system.@afterconstruction' and len(r['addresses'])==1]
    after_construction = constructor_signatures[0]['addresses'][0] if len(constructor_signatures)==1 else None
    relocations = {pe.OPTIONAL_HEADER.ImageBase+entry.rva for block in pe.DIRECTORY_ENTRY_BASERELOC
                   for entry in block.entries if entry.type == 3}
    intervals = [(lo,hi,f['ea']) for f in index['snapshot']['functions'] for lo,hi in f['chunks']]
    added = []
    for function in index['snapshot']['functions']:
        if len(function['chunks']) != 1:
            continue
        start, end = function['chunks'][0]
        if start != function['ea']:
            continue
        evidence = finally_tail(pe.get_data(start-pe.OPTIONAL_HEADER.ImageBase,end-start+80),
                                start,end,runtime,relocations,after_construction)
        if evidence is None:
            continue
        last = evidence['end']
        if not any(s.Characteristics & 0x20000000
                   and pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress <= start
                   and last <= pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress+min(s.Misc_VirtualSize,s.SizeOfRawData)
                   for s in pe.sections):
            continue
        if any(end < hi and lo < last and owner != start for lo,hi,owner in intervals):
            continue
        function['ownership_extension'] = {k:v for k,v in evidence.items() if k != 'instructions'}
        function['ownership_extension']['proof'] = 'relocated_D7_finally_registration_cleanup_and_pop_ret_epilogue'
        function['end'], function['size'] = last, last-start
        function['chunks'] = [[start,last]]
        function['instructions'] = evidence['instructions']
        index['ranges'][str(start)]['chunks'] = [{'start':start,'end':last}]
        intervals.append((end,last,start))
        added.append(function['ownership_extension'])
    save('.local/native_ranges.json',index)
    public = copy.deepcopy(index)
    for function in public['snapshot']['functions']:
        function.pop('instructions',None)
    save('reference/native_ranges.json',public)
    all_extensions = [f['ownership_extension'] for f in index['snapshot']['functions'] if 'ownership_extension' in f]
    save('reference/seh_supplement.json',{'input_sha256':TARGET,
         'method':'Strict D7 finally tail ownership, not source recovery or callee body proof',
         'extensions':all_extensions,'last_added':added})
    print('D7 finally tails: {} repaired bodies, {} added owned bytes; {} total repairs'.format(
        len(added),sum(r['end']-r['old_end'] for r in added),len(all_extensions)))
    return 0
