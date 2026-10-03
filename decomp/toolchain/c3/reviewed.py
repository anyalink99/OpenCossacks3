"""Apply independently reviewed, hash-pinned native function ownership.

Useful for nested Delphi EH layouts and VMT header entries omitted by Ghidra.
This never derives ownership from a rebuilt function's length, never modifies
Ghidra, and does not count as matching source or proof of any called function.
"""
import copy
import hashlib
import json
import capstone
from capstone.x86_const import X86_OP_IMM
from inventory import ROOT, TARGET, image, save


def main():
    pe, _ = image()
    manifest = json.loads((ROOT/'reference/reviewed_ranges.json').read_text())
    index = json.loads((ROOT/'.local/native_ranges.json').read_text())
    if manifest['input_sha256'] != TARGET or index['snapshot']['sha256'] != TARGET:
        raise ValueError('Reviewed ownership targets another binary')
    decoder = capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
    decoder.detail = True
    functions = {f['ea']:f for f in index['snapshot']['functions']}
    for row in manifest['functions']:
        start, end = int(row['start'],16), int(row['end'],16)
        if not start < end or not any(s.Characteristics & 0x20000000 and
                pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress <= start and
                end <= pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress+min(s.SizeOfRawData,s.Misc_VirtualSize)
                for s in pe.sections):
            raise ValueError('Reviewed span is outside executable raw storage')
        data = pe.get_data(start-pe.OPTIONAL_HEADER.ImageBase,end-start)
        if hashlib.sha256(data).hexdigest() != row['sha256']:
            raise ValueError('Reviewed function bytes changed')
        instructions = list(decoder.disasm(data,start))
        boundaries = {i.address for i in instructions}
        if sum(i.size for i in instructions) != end-start or instructions[-1].mnemonic != 'ret':
            raise ValueError('Reviewed function must fully decode through terminal RET')
        for i in instructions:
            if i.group(capstone.CS_GRP_JUMP) and i.operands[0].type == X86_OP_IMM:
                target = i.operands[0].imm
                if start <= target < end and target not in boundaries:
                    raise ValueError('Reviewed branch is not on an instruction boundary')
        if any(lo < end and start < hi and f['ea'] != start
               for f in functions.values() for lo,hi in f['chunks']):
            raise ValueError('Reviewed function overlaps another owned body')
        f = functions.get(start)
        if f is None:
            f = {'ea':start,'name':row['name'],'library':False,'import_thunk':False,
                 'origin':'independently_reviewed_native_range'}
            index['snapshot']['functions'].append(f)
            functions[start] = f
        elif any(lo < start or hi > end for lo,hi in f['chunks']):
            raise ValueError('Review cannot silently discard existing ownership')
        f.update(end=end,size=end-start,chunks=[[start,end]],
                 instructions=[[i.address,i.size] for i in instructions],
                 reviewed_ownership=row,
                 returns=[[i.address,int(i.op_str,0) if i.op_str else 0]
                          for i in instructions if i.mnemonic=='ret'])
        index['ranges'][str(start)]={'name':f['name'],'chunks':[{'start':start,'end':end}]}
    save('.local/native_ranges.json',index)
    public = copy.deepcopy(index)
    for f in public['snapshot']['functions']:
        f.pop('instructions',None)
    save('reference/native_ranges.json',public)
    print('Applied {} hash-pinned, independently reviewed ownership spans'.format(len(manifest['functions'])))


if __name__ == '__main__':
    main()
