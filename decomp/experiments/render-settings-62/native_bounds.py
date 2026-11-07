"""Independent indexed owner + canonical single-finally thunk/epilogue extent."""
import struct,capstone
from address_link import image_bytes,relocation_types,LinkFailure

def upper(pe,va,index,runtime):
    row=next(q for q in index['snapshot']['functions']if q['ea']==va)
    data=image_bytes(pe,va,min(80,row['end']-va));rel=relocation_types(pe);candidates=[]
    for sig in [bytes.fromhex('33c05568'),bytes.fromhex('33d25568')]:
        off=data.find(sig)
        if off>=0 and rel.get(va+off+4)==3:candidates.append(int.from_bytes(data[off+4:off+8],'little'))
    if len(candidates)!=1:raise LinkFailure('render62_exactly_one_owner_frame')
    handler=candidates[0]
    if not va<handler or abs(handler-row['end'])>64:raise LinkFailure('render62_handler_index_owner')
    tail=image_bytes(pe,handler,7)
    if tail[0]!=0xe9 or tail[5]!=0xeb or handler+5+struct.unpack_from('<i',tail,1)[0]!=runtime:raise LinkFailure('render62_canonical_finally_runtime')
    md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32);end=None
    for z in md.disasm(image_bytes(pe,handler+7,32),handler+7):
        if z.mnemonic not in ['pop','mov','movzx','leave','ret']:raise LinkFailure('render62_epilogue_opcode')
        if z.mnemonic=='ret':end=z.address+z.size;break
    if not end or not row['end']<=end<row['end']+64:raise LinkFailure('render62_epilogue_index_owner')
    return end
