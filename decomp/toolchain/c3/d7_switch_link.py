"""Inspect reachable D7 switch targets and paired frame registrations."""
from collections import deque
from itertools import combinations
from struct import unpack_from

import capstone as cs
from capstone.x86_const import (
    X86_OP_IMM, X86_OP_MEM, X86_OP_REG, X86_REG_FS,
    X86_REG_EAX, X86_REG_ECX, X86_REG_EDX, X86_REG_EBX,
    X86_REG_AL, X86_REG_CL, X86_REG_DL, X86_REG_BL,
)
from address_link import Field, LinkFailure, address_fields, image_bytes, relocation_types
from graph_link import RECOVERY_INTEGER_OPS, RECOVERY_X87_OPS

MASK = 0xffffffff
BYTE_REGISTER = dict(zip((X86_REG_EAX, X86_REG_ECX, X86_REG_EDX, X86_REG_EBX),
                         (X86_REG_AL, X86_REG_CL, X86_REG_DL, X86_REG_BL)))


def require(ok, reason):
    if not ok:
        raise LinkFailure('d7_switch_'+reason)


def frame_entries(raw, start, upper, rel, runtime):
    frames = []
    for off in range(len(raw)-13):
        if raw[off] != 0x33 or raw[off+2:off+4] != b'\x55\x68':
            continue
        reg = {0xc0:0, 0xc9:1, 0xd2:2}.get(raw[off+1])
        if reg is None or raw[off+8:off+14] != bytes((0x64,0xff,0x30+reg,0x64,0x89,0x20+reg)):
            continue
        require(rel.get(start+off+4)==3, 'handler_relocation')
        handler, = unpack_from('<I', raw, off+4)
        h = handler-start
        require(off+14 <= h < len(raw)-7 and raw[h-1:h+1] == b'\xc3\xe9' and raw[h+5] == 0xeb,
                'handler_thunk')
        require(handler+5+unpack_from('<i',raw,h+1)[0] == runtime, 'finally_runtime')
        continuation = handler+7
        cleanup = continuation+unpack_from('<b',raw,h+6)[0]
        unlink = cleanup-start-13
        require(off+14<=unlink<h and raw[unlink:unlink+9]==bytes.fromhex('33c05a595964891068')
                and rel.get(start+unlink+9)==3, 'normal_unlink')
        resume,=unpack_from('<I',raw,unlink+9)
        require(continuation<=resume<upper, 'normal_resume')
        frames.append(dict(registration=off,handler=h,cleanup=cleanup-start,
                           continuation=continuation-start,normal_resume=resume-start,unlink=unlink))
    for outer, inner in combinations(frames,2):
        require(inner['continuation']<=outer['unlink'] or inner['registration']>=outer['continuation'],
                'noncrossing_frame')
    return frames


def bounded(pe, start, upper, handlers=()):
    require(start<upper<=start+32768 and len(handlers)<=1, 'map_bounds')
    runtime=next(iter(handlers),None)
    raw=image_bytes(pe,start,upper-start)
    reloc=relocation_types(pe)
    frames=frame_entries(raw,start,upper,reloc,runtime)
    decoder=cs.Cs(cs.CS_ARCH_X86,cs.CS_MODE_32)
    decoder.detail=True
    pending=deque([start])
    seen={}
    prior={}
    covered={}
    data_fields=[]
    layouts=[]
    edges=[]
    must_fallthrough={}
    frames_at={start+q['handler']:q for q in frames}
    fs={start+off for f in frames for off in (f['registration']+8,f['registration']+11,f['unlink']+5)}
    observed_fs=set()
    observed_frame_entries=set()

    def word(addr):
        return unpack_from('<I',raw,addr-start)[0]

    def highlow(addr):
        return reloc.get(addr)==3 and not any(addr+k in reloc for k in (1,2,3))

    def mark(at,size,role):
        require(start<=at and at+size<=upper,'bounded_'+role)
        require(not any(x in covered for x in range(at,at+size)), 'overlap_'+role)
        covered.update((x,role) for x in range(at,at+size))

    def edge(src,dest,kind):
        edges.append((src,dest,kind))
        pending.append(dest)

    def dispatch(i,op):
        at=i.address
        mem=op.mem
        require(op.type==X86_OP_MEM and op.size==4 and not mem.base and mem.index and mem.scale==4 and not mem.segment
                and highlow(at+i.disp_offset),'indirect_branch_encoding')
        register=mem.index
        table=mem.disp&MASK
        after=at+i.size
        predecessor=prior.get(at)
        require(predecessor is not None,'dispatch_predecessor')
        mapped=predecessor.mnemonic in ('mov','movzx')
        guard=prior.get(predecessor.address) if mapped else predecessor
        require(guard is not None and guard.mnemonic=='ja' and guard.operands[0].type==X86_OP_IMM,
                'unsigned_default_guard')
        cmp=prior.get(guard.address)
        require(cmp is not None and cmp.mnemonic=='cmp' and len(cmp.operands)==2
                and cmp.operands[0].type==X86_OP_REG and cmp.operands[0].reg==register
                and cmp.operands[0].size==4 and cmp.operands[1].type==X86_OP_IMM,
                'unsigned_index_compare')
        count=cmp.operands[1].imm+1
        require(2<=count<=256,'switch_index_count')
        must_fallthrough[guard.address]=cmp.address
        must_fallthrough[at]=predecessor.address
        row=dict(offset=table-start,dispatch=at-start,guard=guard.address-start,compare=cmp.address-start,
                 jump_operand=at+i.disp_offset-start)
        if mapped:
            dest,source=predecessor.operands
            require(dest.type==X86_OP_REG and source.type==X86_OP_MEM and source.size==1
                    and source.mem.base==register and not source.mem.index and not source.mem.segment
                    and source.mem.disp&MASK==after and highlow(predecessor.address+predecessor.disp_offset)
                    and ((predecessor.mnemonic=='mov' and dest.reg==BYTE_REGISTER.get(register))
                         or (predecessor.mnemonic=='movzx' and dest.reg==register)),
                    'byte_switch_translation')
            require(table==after+count,'byte_map_layout')
            mark(after,count,'byte_map')
            require(not any(off in reloc for off in range(after,table)),'byte_map_relocations')
            translation=raw[after-start:table-start]
            must_fallthrough[predecessor.address]=guard.address
            row.update(byte_map_offset=after-start,byte_map=translation.hex(),index_count=count,
                       byte_map_operand=predecessor.address+predecessor.disp_offset-start)
            count=max(translation)+1
        else:
            require(table==after,'direct_table_layout')
        require(2<=count<=256,'pointer_count')
        mark(table,4*count,'jump_table')
        targets=[]
        for cell in range(table,table+4*count,4):
            require(highlow(cell),'jump_table_cell_relocation')
            target=word(cell)
            require(start<=target<upper,'owned_table_target')
            data_fields.append(Field(cell-start,4,'d7_case_target',target))
            targets.append(target-start)
            edge(at,target,'case')
        row.update(count=count,targets=targets)
        layouts.append(row)

    while pending:
        at=pending.popleft()
        if at in seen:
            continue
        require(start<=at<upper and len(seen)<8192 and at not in covered,'cfg_start_or_table')
        i=next(decoder.disasm(raw[at-start:],at,count=1),None)
        require(i is not None and at+i.size<=upper,'instruction_decode')
        mark(at,i.size,'instruction')
        seen[at]=i
        after=at+i.size
        prior[after]=i
        copy=bytes(i.bytes) in (b'\xa5',b'\xf3\xa5')
        require(i.mnemonic in RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS or copy,'opcode_'+i.mnemonic)
        for operand in i.operands:
            if operand.type==X86_OP_MEM and operand.mem.segment and not copy:
                require(operand.mem.segment==X86_REG_FS and at in fs,'fs_access')
                observed_fs.add(at)
        for frame in frames:
            if at==start+frame['registration']:
                observed_frame_entries.add(at)
                edge(at,start+frame['handler'],'registered_handler')
                edge(at,start+frame['normal_resume'],'verified_unwind_resume')
        if i.group(cs.CS_GRP_RET):
            continue
        if i.group(cs.CS_GRP_JUMP) or i.group(cs.CS_GRP_CALL):
            require(len(i.operands)==1,'control_operand')
            op=i.operands[0]
            if op.type==X86_OP_IMM:
                dest=op.imm&MASK
                if start<=dest<upper:
                    edge(at,dest,'direct')
                elif i.group(cs.CS_GRP_JUMP):
                    require(i.mnemonic=='jmp' and at in frames_at and dest==runtime,'external_jump')
                    edge(at,after,'finally_runtime_resume')
                if i.mnemonic=='jmp':
                    continue
            elif i.group(cs.CS_GRP_JUMP):
                dispatch(i,op)
                continue
            else:
                require(op.size==4 and (op.type==X86_OP_REG or
                                       op.type==X86_OP_MEM and (op.mem.base or op.mem.index)),'indirect_call')
        edge(at,after,'fallthrough')
    require(layouts,'switch_required')
    require(observed_fs==fs and len(observed_frame_entries)==len(frames),'complete_fs_extent')
    end=max(at+i.size for at,i in seen.items())
    require(min(covered)==start and max(covered)==end-1 and len(covered)==end-start,'complete_code_and_table_coverage')
    require(all(at in seen for f in frames for at in
                (start+f['registration'],start+f['cleanup'],start+f['unlink'],start+f['handler'],
                 start+f['normal_resume'],start+f['continuation'])),'complete_finally_edges')
    require(all(src==must_fallthrough[dst] and kind=='fallthrough'
                for src,dst,kind in edges if dst in must_fallthrough),'guard_bypass')
    instructions=[i for _,i in sorted(seen.items())]
    fields=address_fields(instructions,start,pe)+data_fields
    fields.sort(key=lambda f:f.offset)
    for i in instructions:
        if i.group(cs.CS_GRP_JUMP) or i.group(cs.CS_GRP_CALL):
            continue
        if any(op.type==X86_OP_IMM and pe.get_section_by_rva((op.imm&MASK)-pe.OPTIONAL_HEADER.ImageBase)
               for op in i.operands):
            require(any(f.kind=='image_immediate' and f.offset==i.address-start+i.imm_offset for f in fields),
                    'unrelocated_address_immediate')
    shape=dict(size=end-start,instructions=[[i.address-start,i.size] for i in instructions],
               tables=sorted(layouts,key=lambda t:t['offset']),frames=frames,
               edges=[[a-start,b-start,kind] for a,b,kind in sorted(set(edges))])
    return raw[:end-start],shape,instructions,fields

PROFILE = 'd7-guarded-switch-multiframe-v1'


def _signature(field):
    return (field.offset, field.width, field.kind, field.relative, field.read_width,field.literal_read)


def _receipt_signature(patch):
    return (patch['offset'],patch['width'],patch['kind'],patch['relative'],
            patch['access_width'],patch['literal_read'])


def _indexed_data_references(shape):
    references={}
    for table in shape['tables']:
        references[table['jump_operand']]=table['offset']
        if 'byte_map_offset' in table:
            references[table['byte_map_operand']]=table['byte_map_offset']
    return references


def prove(compiled_code, compiled_va, compiled, native_code, native_va, native, bindings, *,
          compiled_finally=(), native_finally=()):
    """Link only paired executable fields, validated dispatch data and named identities."""
    from address_link import ansi_literal, readonly_literal, resource_string_identity, sha

    lbody,lshape,ins,lfields=bounded(compiled,compiled_va,compiled_va+len(compiled_code),compiled_finally)
    rbody,rshape,_,rfields=bounded(native,native_va,native_va+len(native_code),native_finally)
    require(lbody==compiled_code and rbody==native_code and lshape==rshape,'paired_complete_extent')
    require([_signature(f) for f in lfields]==[_signature(f) for f in rfields],'paired_address_roles')
    boundaries={i.address-compiled_va for i in ins}
    indexed=_indexed_data_references(lshape)
    output=bytearray(lbody)
    patches=[]
    for a,b in zip(lfields,rfields):
        evidence=None
        dependency=None
        if compiled_va<=a.target<compiled_va+len(lbody):
            offset=a.target-compiled_va
            if b.target==native_va+offset and (offset in boundaries or indexed.get(a.offset)==offset):
                evidence='same_internal_instruction' if offset in boundaries else 'same_scoped_switch_table'
        elif bindings.get(a.target)==b.target:
            evidence='pinned_symbol_binding'
        elif a.literal_read and a.kind=='image_memory':
            ls=readonly_literal(compiled,a.target,a.read_width)
            rs=readonly_literal(native,b.target,b.read_width)
            if ls is not None and ls==rs:
                evidence='readonly_literal_'+sha(ls)
                dependency=dict(va=a.target,size=len(ls),sha256=sha(ls))
        elif a.kind=='image_immediate':
            ls,rs=ansi_literal(compiled,a.target),ansi_literal(native,b.target)
            if ls is not None and ls==rs:
                evidence='immortal_ansi_string_'+sha(ls)
                dependency=dict(va=a.target-8,size=len(ls),sha256=sha(ls))
            else:
                x,y=resource_string_identity(compiled,a.target),resource_string_identity(native,b.target)
                if x and y and x[1]==y[1] and bindings.get(x[0])==y[0]:
                    evidence='resourcestring_all_languages_'+sha(repr(sorted(x[1].items())).encode())
                    dependency=dict(resource_descriptor=a.target,module=x[0],texts=x[1])
        require(evidence is not None,'unbound_operand_'+hex(a.target)+'_'+hex(b.target)+'_'+str(a.offset))
        value=b.target
        if a.relative:
            i=next(i for i in ins if i.address-compiled_va<=a.offset<i.address+i.size-compiled_va)
            value-=native_va+i.address-compiled_va+i.size
            require(-(1<<(a.width*8-1))<=value<(1<<(a.width*8-1)),'branch_width')
        encoded=(value&((1<<(8*a.width))-1)).to_bytes(a.width,'little')
        output[a.offset:a.offset+a.width]=encoded
        patches.append(dict(offset=a.offset,width=a.width,kind=a.kind,relative=a.relative,
                            compiled_target=a.target,native_target=b.target,access_width=a.read_width,
                            literal_read=a.literal_read,native_field_hex=encoded.hex(),
                            dependency=dependency,evidence=evidence))
    require(bytes(output)==rbody,'non_address_bytes')
    return dict(cfg_profile=PROFILE,compiled_va=compiled_va,native_va=native_va,size=len(lbody),
                compiled_sha256=sha(lbody),native_sha256=sha(rbody),compiled_graph=lshape,native_graph=rshape,
                compiled_finally_handlers=list(compiled_finally),native_finally_handlers=list(native_finally),
                instruction_sizes=[i.size for i in ins],patches=patches)


def replay(code,at,pe,target,proof,allow_changes=False):
    from address_link import resource_string_identity, sha

    require(proof.get('cfg_profile')==PROFILE and (at,target,len(code))==
            (proof['compiled_va'],proof['native_va'],proof['size']),'replay_identity')
    # The current ABI attestation is exact. Source edits need a new paired proof.
    require(sha(code)==proof['compiled_sha256'],'edited_body_requires_fresh_switch_proof')
    body,shape,ins,fields=bounded(pe,at,at+len(code),proof['compiled_finally_handlers'])
    require(body==code and shape==proof['compiled_graph'] and
            [i.size for i in ins]==proof['instruction_sizes'],'replay_complete_graph')
    expected=[(*_receipt_signature(p),p['compiled_target']) for p in proof['patches']]
    require([(*_signature(f),f.target) for f in fields]==expected,'replay_address_fields')
    result=bytearray(body)
    for patch in proof['patches']:
        dep=patch['dependency']
        if dep and 'resource_descriptor' in dep:
            texts={int(k):v for k,v in dep['texts'].items()}
            require(resource_string_identity(pe,dep['resource_descriptor'])==(dep['module'],texts),
                    'replay_resource_identity')
        elif dep:
            require(sha(image_bytes(pe,dep['va'],dep['size']))==dep['sha256'],'replay_literal_identity')
        a,b=patch['offset'],patch['offset']+patch['width']
        result[a:b]=bytes.fromhex(patch['native_field_hex'])
    require(sha(result)==proof['native_sha256'],'replay_exact_native_digest')
    return bytes(result)
