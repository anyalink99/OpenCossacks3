"""Independent MAP/registration bounds for nested ordinary D7 finally frames.

This discovers source-body extent; it does not normalize bytes or replace the
unchanged address linker / full CFG proof. No except handlers are supported.
"""
import struct,capstone
from capstone.x86_const import X86_OP_IMM,X86_OP_MEM,X86_REG_FS
from address_link import LinkFailure,address_fields,closed_cfg,decode,image_bytes,relocation_types
from graph_link import RECOVERY_INTEGER_OPS,RECOVERY_X87_OPS

PROFILE='d7-conditional-text-finally-bounds-v1'

def bounded(pe,start,upper,runtime,clear_string):
    frames=1;constructor_helpers=None
    if not start<upper<=start+8192:raise LinkFailure('map_finally_upper_invalid')
    raw=image_bytes(pe,start,upper-start)
    if raw[:3]!=bytes.fromhex('558bec'):raise LinkFailure('map_finally_prologue_missing')
    signature=bytes.fromhex('33c05568');first=raw.find(signature,3,80)
    if first<0:raise LinkFailure('map_finally_outer_registration_missing')
    handler=struct.unpack_from('<I',raw,first+4)[0]
    if not start<handler<upper-7:raise LinkFailure('map_finally_outer_handler_bound')
    # The registered outer thunk's short jump is followed only by this explicit
    # compiler epilogue grammar. Padding and the next MAP symbol are excluded.
    continuation=handler+14;epilogue=[]
    other=raw[handler+7-start:handler+14-start]
    if len(other)!=7 or other[:3]!=bytes.fromhex('8bc3e8') or handler+14+struct.unpack_from('<i',other,3)[0]!=clear_string:
        raise LinkFailure('conditional_text_else_clear_grammar')
    decoder=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32);decoder.detail=True
    constructor_fs=set()
    if constructor_helpers is not None:
        create,after=constructor_helpers
        if raw[:13]!=bytes.fromhex('558bec51535684d2740883c4f0') or raw[13]!=0xe8:
            raise LinkFailure('managed_ctor_allocation_guard')
        if start+18+struct.unpack_from('<i',raw,14)[0]!=create:
            raise LinkFailure('managed_ctor_create_identity')
        tail=raw[continuation-start:continuation-start+28]
        if len(tail)!=28 or tail[:7]!=bytes.fromhex('8bc684db740fe8') or tail[11:]!=bytes.fromhex('648f050000000083c40c8bc65e5b595dc3'):
            raise LinkFailure('managed_ctor_unlink_grammar')
        if continuation+11+struct.unpack_from('<i',tail,7)[0]!=after:
            raise LinkFailure('managed_ctor_after_identity')
        epilogue=list(decoder.disasm(tail,continuation));constructor_fs.add(continuation+11)
    else:
        # D7 by-value managed open arrays move ESP below the ordinary saved slots.
        # Accept only the complete exact restore suffix derived from the prologue,
        # not arbitrary frame loads or an inferred first-return boundary.
        suffix=raw[continuation-start:]
        if suffix[:2] in [b'\x8b\x7d',b'\x8b\x75',b'\x8b\x5d']:
            if raw[3:5]!=b'\x83\xc4' or raw[6:9]!=b'\x53\x56\x57':raise LinkFailure('open_array_restore_prologue')
            size=-struct.unpack('<b',raw[5:6])[0]
            if not 0<size<100:raise LinkFailure('open_array_frame_size')
            expected=b'\x8b\x7d'+bytes([(-size-12)&255])+b'\x8b\x75'+bytes([(-size-8)&255])+b'\x8b\x5d'+bytes([(-size-4)&255])+b'\x8b\xe5\x5d\xc2\x0c\x00'
            if suffix[:len(expected)]!=expected:raise LinkFailure('open_array_restore_suffix')
            epilogue=list(decoder.disasm(expected,continuation))
        for ins in ([] if epilogue else decoder.disasm(raw[continuation-start:],continuation)):
            epilogue.append(ins)
            if ins.mnemonic=='ret':break
            value=bytes(ins.bytes)
            if value in [b'\x5b',b'\x5e',b'\x5f',b'\x59',b'\x5d',b'\x8b\xe5',b'\x8a\xc3',b'\x8b\xc3',b'\x8b\xc6',b'\x8b\xc7']:continue
            if len(value)==3 and value[:2] in [b'\x8b\x45',b'\x8a\x45'] and value[2]>=0x80:continue
            if len(value)==3 and value[:2]in[b'\xd9\x45',b'\xdd\x45']and value[2]>=0x80:continue
            if len(value)==4 and value[:3]==b'\x66\x8b\x45'and value[3]>=0x80:continue
            raise LinkFailure('map_finally_epilogue_encoding')
    if not epilogue or epilogue[-1].mnemonic!='ret' or epilogue[-2].bytes!=b'\x5d':
        raise LinkFailure('map_finally_epilogue_return_missing')
    end=epilogue[-1].address+epilogue[-1].size
    code=raw[:end-start];instructions=decode(code,start);rows={i.address:i for i in instructions}
    relocs=relocation_types(pe);owned=[];expected_fs=set(constructor_fs);offset=0
    while True:
        at=code.find(signature,offset)
        if at<0:break
        offset=at+1;registration=start+at
        if registration not in rows or code[at+8:at+14]!=bytes.fromhex('64ff30648920') or relocs.get(registration+4)!=3:
            raise LinkFailure('map_finally_registration_encoding')
        h=struct.unpack_from('<I',code,at+4)[0];j=rows.get(h);back=rows.get(h+5)
        if not j or not back or j.mnemonic!='jmp' or j.size!=5 or len(j.operands)!=1 or j.operands[0].type!=X86_OP_IMM or j.operands[0].imm!=runtime:
            raise LinkFailure('map_finally_runtime_thunk')
        if back.mnemonic!='jmp' or back.size!=2 or back.operands[0].type!=X86_OP_IMM:
            raise LinkFailure('map_finally_cleanup_backjump')
        cont=h+14;unlink=bytes.fromhex('33c05a595964891068')+struct.pack('<I',cont)
        positions=[n for n in range(len(code))if code.startswith(unlink,n)]
        if len(positions)!=1:raise LinkFailure('map_finally_unlink_not_unique')
        un=start+positions[0];cleanup=un+len(unlink)
        if un not in rows or relocs.get(un+9)!=3 or not registration<un<cleanup<h<cont<=end:
            raise LinkFailure('map_finally_frame_order_or_relocation')
        if back.operands[0].imm!=cleanup or rows.get(h-1) is None or rows[h-1].bytes!=b'\xc3':
            raise LinkFailure('map_finally_cleanup_end')
        expected_fs.update([registration+8,registration+11,un+5])
        owned.append({'registration':registration,'unlink':un,'cleanup':cleanup,'handler':h,'continuation':cont})
    if len(owned)!=frames or owned[0]['handler']!=handler:
        raise LinkFailure('map_finally_frame_count')
    for i,a in enumerate(owned):
        for b in owned[i+1:]:
            if not (a['registration']<b['registration']<b['continuation']<=a['unlink'] or a['continuation']<=b['registration']):
                raise LinkFailure('map_finally_crossed_frames')
    actual_fs=set()
    for ins in instructions:
        string_copy=(ins.mnemonic,bytes(ins.bytes))in[('movsd',b'\xa5'),('rep movsd',b'\xf3\xa5')]
        if ins.mnemonic not in RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS and not string_copy:raise LinkFailure('map_finally_opcode')
        for op in ins.operands:
            if op.type==X86_OP_MEM and op.mem.segment:
                if string_copy:continue
                if op.mem.segment!=X86_REG_FS:raise LinkFailure('map_finally_foreign_segment')
                actual_fs.add(ins.address)
    if actual_fs!=expected_fs:raise LinkFailure('map_finally_unowned_fs_access')
    closed_cfg(instructions,start,address_fields(instructions,start,pe),[runtime])
    return code,{'profile':PROFILE,'constructor_helpers':constructor_helpers,'frames':owned,'end':end,'upper_bound':upper,'fs_instructions':sorted(actual_fs)}
