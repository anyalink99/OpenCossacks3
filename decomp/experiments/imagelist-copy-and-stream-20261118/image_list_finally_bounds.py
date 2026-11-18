"""Bound the two ordinary finally frames and the trailing Change call in ImgList.Add."""
import struct

from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_REG_FS
from address_link import LinkFailure, address_fields, closed_cfg, decode, image_bytes, relocation_types
from graph_link import RECOVERY_INTEGER_OPS, RECOVERY_X87_OPS

PROFILE = 'd7-map-imagelist-add-finally-and-change-v1'


def bounded_add(pe, start, upper, runtime):
    if not start < upper <= start + 8192:
        raise LinkFailure('imagelist_add_upper_invalid')
    raw = image_bytes(pe, start, upper - start)
    signature = bytes.fromhex('33c05568')
    first = raw.find(signature, 3, 80)
    if raw[:3] != bytes.fromhex('558bec') or first < 0:
        raise LinkFailure('imagelist_add_prologue_or_registration_missing')
    handler = struct.unpack_from('<I', raw, first + 4)[0]
    continuation = handler + 7
    end = continuation + 21
    if not start + first + 14 <= handler < continuation < end <= upper:
        raise LinkFailure('imagelist_add_epilogue_bound')
    tail = raw[continuation-start:end-start]
    if tail[:8] != bytes.fromhex('8b45fc66beefffe8') or tail[12:] != bytes.fromhex('8b45f85e5b8be55dc3'):
        raise LinkFailure('imagelist_add_epilogue_encoding')
    code=raw[:end-start];instructions=decode(code,start);rows={i.address:i for i in instructions}
    relocs=relocation_types(pe);owned=[];expected_fs=set();offset=0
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
        cont=h+7;unlink=bytes.fromhex('33c05a595964891068')+struct.pack('<I',cont)
        positions=[n for n in range(len(code))if code.startswith(unlink,n)]
        if len(positions)!=1:raise LinkFailure('map_finally_unlink_not_unique')
        un=start+positions[0];cleanup=un+len(unlink)
        if un not in rows or relocs.get(un+9)!=3 or not registration<un<cleanup<h<cont<=end:
            raise LinkFailure('map_finally_frame_order_or_relocation')
        if back.operands[0].imm!=cleanup or rows.get(h-1) is None or rows[h-1].bytes!=b'\xc3':
            raise LinkFailure('map_finally_cleanup_end')
        expected_fs.update([registration+8,registration+11,un+5])
        owned.append({'registration':registration,'unlink':un,'cleanup':cleanup,'handler':h,'continuation':cont})
    if len(owned)!=2 or owned[0]['handler']!=handler:
        raise LinkFailure('map_finally_frame_count')
    for i,a in enumerate(owned):
        for b in owned[i+1:]:
            if not (a['registration']<b['registration']<b['continuation']<=a['unlink']):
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
    return code,{'profile':PROFILE,'frames':owned,'end':end,'upper_bound':upper,'fs_instructions':sorted(actual_fs)}
