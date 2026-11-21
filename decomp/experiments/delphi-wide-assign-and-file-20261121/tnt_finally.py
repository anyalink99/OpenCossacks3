"""Bound the two D7 finally frames in the TNT Assign and AssignTo layouts."""
import struct
from capstone.x86_const import X86_OP_MEM,X86_REG_FS
from address_link import LinkFailure,address_fields,closed_cfg,decode,image_bytes,relocation_types
from graph_link import RECOVERY_INTEGER_OPS,RECOVERY_X87_OPS
from runtime_slots import slot

PROFILE='tnt-wide-string-paired-finally-v1'
LAYOUTS={
    'tntwidestrings.twidestrings.assign':
        (((0x24,0x70,0x86,0x12c),(0xaa,0x105,0x11b,0x12c)),0x12c,bytes.fromhex('5e5b595dc3'),bytes.fromhex('8d4000')),
    'tntwidestrings.twidestrings.assignto':
        (((0x16,0x118,0x136,0x13d),(0x65,0xf1,0x107,0x118)),0x13d,bytes.fromhex('5f5e5b8be55dc3'),b''),
}

def bounded(pe, start, top, runtime, name, source):
    def require(condition,why):
        if not condition:raise LinkFailure('tnt_finally_'+why)
    frames,epilogue,tail,padding=LAYOUTS[name]
    require(source['declaration'].casefold() in ('procedure twidestrings.assign(source: tpersistent);',
                                                 'procedure twidestrings.assignto(dest: tpersistent);'),
            'pascal_signature')
    require(top-start==epilogue+len(tail)+len(padding),'independent_map_extent')
    all_bytes=image_bytes(pe,start,top-start)
    last=epilogue+len(tail)
    code=all_bytes[:last]
    require(code.startswith(b'\x55\x8b\xec') and all_bytes[epilogue:]==tail+padding,'ebp_and_return')
    ins=decode(code,start)
    by_va={i.address:i for i in ins}
    relocs=relocation_types(pe)
    expected=set()
    witnesses=[]
    for registration,unlink,handler,resume in frames:
        cleanup=unlink+13
        require(all(start+i in by_va for i in (registration,unlink,cleanup,handler,handler+5,resume)),
                'reachable_instruction_boundaries')
        require(code[registration:registration+4]==bytes.fromhex('33c05568')
                and code[registration+8:registration+14]==bytes.fromhex('64ff30648920')
                and relocs.get(start+registration+4)==3 and slot(pe,start+registration+4)==start+handler,
                'relocated_frame_registration')
        require(code[unlink:unlink+9]==bytes.fromhex('33c05a595964891068')
                and relocs.get(start+unlink+9)==3 and slot(pe,start+unlink+9)==start+resume
                and code[handler-1:handler+1]==b'\xc3\xe9',
                'unwind_restore_and_push')
        dest=start+handler+5+struct.unpack_from('<i',code,handler+1)[0]
        back=by_va[start+handler+5]
        require(dest==runtime and back.mnemonic=='jmp' and back.size==2
                and back.operands[0].imm==start+cleanup and registration<unlink<cleanup<handler<resume<=epilogue,
                'cleanup_runtime_and_continuation')
        expected.update((start+registration+8,start+registration+11,start+unlink+5))
        witnesses.append(dict(registration=start+registration,unlink=start+unlink,cleanup=start+cleanup,
                              handler=start+handler,continuation=start+resume))
    seen=set()
    for i in ins:
        require(i.mnemonic in RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS,'instruction_profile')
        for op in i.operands:
            if op.type==X86_OP_MEM and op.mem.segment:
                require(op.mem.segment==X86_REG_FS,'foreign_segment')
                seen.add(i.address)
    fields=address_fields(ins,start,pe)
    require(seen==expected,'complete_fs_ownership')
    closed_cfg(ins,start,fields,(runtime,))
    return code,dict(profile=PROFILE,frames=witnesses,end=start+last,upper_bound=top,
                     fs_instructions=sorted(expected),instructions=[[i.address-start,i.size] for i in ins])
