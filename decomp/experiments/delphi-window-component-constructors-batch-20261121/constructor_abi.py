"""Exact paired D7 constructor allocation, managed cleanup and return ABI."""
from struct import unpack_from

import capstone as cs
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_REG_FS
from address_link import LinkFailure, address_fields, closed_cfg, decode, image_bytes, relocation_types
from graph_link import RECOVERY_INTEGER_OPS, RECOVERY_X87_OPS
from runtime_slots import call

GUARD=bytes.fromhex('84d2740883c4f0')
UNLINK=bytes.fromhex('648f050000000083c40c')
PADDING=(b'',b'\x90',bytes.fromhex('8bc0'),bytes.fromhex('6690'),bytes.fromhex('8d4000'),bytes.fromhex('8d4900'))


def require(condition, reason):
    if not condition:
        raise LinkFailure('constructor_pair_'+reason)


def bounded(pe,start,top,size,finally_at,allocation,after,*,literal_tail=False):
    require(start+size<=top and size>=30,'distinct_map_boundary')
    gap=top-start-size
    if literal_tail:
        # Aligned immutable Delphi ': ' AnsiString.
        expected=bytes.fromhex('000000ffffffff020000003a200000')
        tail=image_bytes(pe,start+size,gap)
        require(tail==expected,'typed_colon_string_after_return')
        require(not any(start+size<=a<top for a in relocation_types(pe)),'nonrelocated_literal_tail')
    else:
        require(gap<=3 and (not gap or image_bytes(pe,start+size,gap) in PADDING),'map_alignment')
    code=image_bytes(pe,start,size)
    ins=decode(code,start)
    require(bytes(ins[0].bytes)==b'\x55' and bytes(ins[1].bytes)==b'\x8b\xec','standard_ebp')
    by={i.address-start:i for i in ins}
    openings=[off for off in by if code.startswith(GUARD,off)]
    op,=openings
    require(op<=48 and call(pe,start+op+7)==allocation,'guarded_ClassCreate')
    require(by[op+2].operands[0].imm==start+op+12,'nonallocating_branch')
    ranges=relocation_types(pe)
    fields=address_fields(ins,start,pe)
    fs={off for off,i in by.items() if any(o.type==X86_OP_MEM and o.mem.segment==X86_REG_FS for o in i.operands)}
    endings=[off for off in fs if code.startswith(UNLINK,off)]
    unlink,=endings
    require(call(pe,start+unlink-5)==after and code[unlink-7:unlink-5]==b'\x74\x0f'
            and by[unlink-7].operands[0].imm==start+unlink+10,'guarded_AfterConstruction')
    if code[unlink-9:unlink-7]==b'\x84\xdb':
        require(any(off in by and bytes(by[off].bytes)==b'\x8b\xda' for off in range(op+12,op+34)),
                'register_allocation_flag')
        test=unlink-9
        flag='bl'
    else:
        test=unlink-11
        check=code[test:unlink-7]
        require(len(check)==4 and check[:2]==b'\x80\x7d' and check[2]>=0x80 and check[3]==0
                and any(off in by and bytes(by[off].bytes)==b'\x88\x55'+check[2:3]
                        for off in range(op+12,op+34)), 'stack_allocation_flag')
        flag=check[2:].hex()
    setup=[i for off,i in by.items() if 3<=off<op]
    locals_bytes=0
    saved=[]
    initialized=[]
    zero=''
    for i in setup:
        opbytes=bytes(i.bytes)
        if i.mnemonic=='push':
            if i.op_str in ('ebx','esi','edi'):
                require(not saved or saved[-1]<opbytes[0],'callee_save_order')
                saved.append(opbytes[0])
            else:
                require(not saved and i.op_str in ('0','ecx'),'local_push_before_saves')
                locals_bytes+=4
        elif i.mnemonic=='add':
            require(not saved and i.op_str.startswith('esp, ') and opbytes[:2] in (b'\x83\xc4',b'\x81\xc4'),
                    'local_stack_allocation')
            amount=-int.from_bytes(opbytes[2:],'little',signed=True)
            require(0<amount<0x10000 and amount%4==0,'aligned_local_stack')
            locals_bytes+=amount
        elif i.mnemonic=='xor':
            left,right=i.op_str.split(', ')
            require(left==right and left in ('ecx','ebx','eax'),'local_zero_source')
            zero=left
        else:
            require(i.mnemonic=='mov' and i.operands[0].type==X86_OP_MEM and i.op_str.endswith(', '+zero)
                    and i.reg_name(i.operands[0].mem.base)=='ebp'
                    and -locals_bytes<=i.operands[0].mem.disp<=-4,'local_zero_destination')
            initialized.append(i.address-start)
    result=by[unlink+10]
    before=next(i for i in ins if i.address-start+i.size==test)
    require(result.mnemonic=='mov' and result.op_str.startswith('eax, ') and bytes(result.bytes)==bytes(before.bytes),
            'same_Self_result_before_and_after_unlink')
    a=unlink+10+result.size
    restored=bytes(b+8 for b in reversed(saved))
    require(code[a:a+len(restored)]==restored,'callee_save_stack_restoration')
    a+=len(restored)
    if code.startswith(bytes.fromhex('8be5'),a):
        require(locals_bytes>0,'needed_ebp_stack_restore')
        a+=2
    else:
        dropped=b'\x59'*(locals_bytes//4)
        require(code[a:a+len(dropped)]==dropped,'local_stack_restore')
        a+=len(dropped)
    require(code[a:a+1]==b'\x5d','ebp_restore')
    final=code[a+1:]
    require(final==b'\xc3' or len(final)==3 and final[0]==0xc2 and int.from_bytes(final[1:],'little') in range(4,129,4),
            'register_constructor_return')
    for runtime in (allocation,after):
        require(sum(1 for i in ins if i.mnemonic=='call' and len(i.operands)==1
                    and i.operands[0].type==X86_OP_IMM and i.operands[0].imm==runtime)==1,'unique_ABI_runtime')
    frames=[]
    owned={unlink}
    for off in fs-{unlink}:
        if by[off].mnemonic!='push':
            continue
        reg={b'\x64\xff\x30':0,b'\x64\xff\x31':1,b'\x64\xff\x32':2}.get(bytes(by[off].bytes))
        require(reg is not None and off>=8,'finally_FS_registration')
        begin=off-8
        require(begin in by and code[begin:begin+4]==bytes([0x33,0xc0+9*reg,0x55,0x68])
                and ranges.get(start+begin+4)==3 and code[off+3:off+6]==bytes([0x64,0x89,0x20+reg]),
                'typed_finally_registration')
        h=unpack_from('<I',code,begin+4)[0]-start
        require(off+6<h<test-6 and h in by and code[h-1:h+1]==b'\xc3\xe9' and code[h+5]==0xeb
                and h+5+unpack_from('<i',code,h+1)[0]+start==finally_at,'typed_finally_dispatch')
        cleanup=h+7+unpack_from('<b',code,h+6)[0]
        u=cleanup-13
        require(off+6<=u<cleanup<h and u in by and cleanup in by
                and code[u:u+9]==bytes.fromhex('33c05a595964891068')
                and ranges.get(start+u+9)==3,'typed_finally_unlink')
        resume=unpack_from('<I',code,u+9)[0]-start
        require(h+7<=resume<=before.address-start and resume in by,'forward_finally_resume')
        owned.update((off,off+3,u+5))
        frames.append((begin,u,cleanup,h,resume))
    require(fs==owned,'complete_fs_frame_ownership')
    ordered=sorted(frames)
    for i,(a,u,_,h,_) in enumerate(ordered):
        for b,v,_,k,_ in ordered[i+1:]:
            require(k+7<=u or b>=h+7,'disjoint_or_nested_finally')
    for i in ins:
        copy=bytes(i.bytes) in (b'\xa5',b'\xf3\xa5')
        require(i.mnemonic in RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS or copy,'known_opcode')
        if i.group(cs.CS_GRP_JUMP):
            require(len(i.operands)==1 and i.operands[0].type==X86_OP_IMM
                    and (start<=i.operands[0].imm<start+size
                         or i.operands[0].imm==finally_at and i.address-start in {p[3] for p in frames}),
                    'closed_constructor_branch')
        if not copy:
            require(not any(o.type==X86_OP_MEM and o.mem.segment not in (0,X86_REG_FS) for o in i.operands),
                    'owned_segment')
    closed_cfg(ins,start,fields,(finally_at,))
    return code,dict(size=size,allocation_guard=op,allocation_flag=flag,fs_unlink=unlink,
                     local_bytes=locals_bytes,saved_registers=saved,initialized=initialized,
                     frames=ordered,return_opcode=final.hex(),instruction_sizes=[i.size for i in ins]),fields
