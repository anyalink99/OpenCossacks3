"""Delphi exception CFG with compiler-generated early finally transitions."""
from collections import defaultdict, deque
from struct import unpack_from

import capstone as cs
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_OP_REG, X86_REG_FS, X86_REG_ES, X86_REG_DS

from address_link import Field, LinkFailure, address_fields, image_bytes, relocation_types
from graph_link import RECOVERY_INTEGER_OPS, RECOVERY_X87_OPS

UNLINK = bytes.fromhex('33c05a5959648910')
REGISTERS = {0xc0: 0, 0xc9: 1, 0xd2: 2}


def require(condition, reason):
    if not condition:
        raise LinkFailure('d7_except_'+reason)


def bounded(pe, start, upper, runtimes):
    """Use pinned runtime identities and admit only complete closed frame envelopes."""
    require(start < upper <= start+16384, 'map_bound')
    require(set(runtimes) >= {'finally', 'any', 'done', 'raise', 'exit_finally'}, 'runtime_contract')
    raw = image_bytes(pe, start, upper-start)
    rel = relocation_types(pe)
    decoder = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    decoder.detail = True
    frames = []
    tables = []
    branches=[]
    predecessors={}
    only_from={}
    table_fields = []
    marked_data = {}
    dead_typed=[]
    flag_ops=[]

    def decode(off):
        require(0 <= off < len(raw), 'decode_bound')
        item = next(decoder.disasm(raw[off:], start+off, count=1), None)
        require(item is not None, 'instruction')
        return item

    def destination(ins):
        require(len(ins.operands)==1 and ins.operands[0].type==X86_OP_IMM, 'direct_target')
        return ins.operands[0].imm & 0xffffffff

    def highlow(off):
        return rel.get(start+off)==3 and not any(start+off+k in rel for k in (1,2,3))

    def word(off):
        require(0<=off<=len(raw)-4,'data_bound')
        return unpack_from('<I',raw,off)[0]

    for off in range(len(raw)-13):
        if raw[off]!=0x33 or raw[off+2:off+4]!=b'\x55\x68':
            continue
        reg=REGISTERS.get(raw[off+1])
        if reg is None or raw[off+8:off+14]!=bytes((0x64,0xff,0x30+reg,0x64,0x89,0x20+reg)):
            continue
        require(highlow(off+4), 'handler_highlow')
        handler=word(off+4)-start
        require(off+14<=handler<len(raw)-5, 'handler_bound')
        jump=decode(handler)
        require(jump.mnemonic=='jmp' and jump.size==5,'handler_thunk')
        runtime=destination(jump)
        if runtime==runtimes['finally']:
            require(raw[handler-1]==0xc3,'finally_ret')
            back=decode(handler+5)
            require(back.mnemonic=='jmp' and back.size in (2,5),'finally_bridge')
            cleanup=destination(back)-start
            unlink=cleanup-13
            require(off+14<=unlink<cleanup<handler and raw[unlink:unlink+9]==UNLINK+b'\x68'
                    and highlow(unlink+9),'finally_unlink')
            resume=word(unlink+9)-start
            require(handler+5+back.size<=resume<len(raw),'finally_resume')
            frame=dict(role='finally',registration=off,handler=handler,unlink=unlink,cleanup=cleanup,
                       resume=resume,entries=[handler+5])
        else:
            require(runtime in (runtimes['any'],runtimes.get('typed')), 'unknown_handler_runtime')
            unlink=None
            for size in (2,5):
                probe=handler-8-size
                if raw[probe:probe+8]==UNLINK:
                    skip=decode(probe+8)
                    if skip.mnemonic=='jmp' and skip.size==size:
                        require(unlink is None,'duplicate_normal_unlink')
                        unlink=probe
                        resume=destination(skip)-start
            require(unlink is not None and off+14<=unlink<handler<resume<len(raw),'catch_unlink')
            if runtime==runtimes['any']:
                entry=handler+5
                require(entry<resume,'catch_entry')
                entries=[entry]
                role='any'
            else:
                table=handler+5
                count=word(table)
                end=table+4+8*count
                require(1<=count<=32 and end<resume,'typed_table_count')
                require(not any(start+table+k in rel for k in range(4)), 'typed_count_relocation')
                entries=[]
                classes=[]
                for cell in range(table+4,end,8):
                    cls=word(cell)
                    label=word(cell+4)-start
                    require(highlow(cell+4) and end<=label<resume,'typed_catch_address')
                    require((cls==0 and cell+8==end and not any(start+cell+k in rel for k in range(4)))
                            or (cls!=0 and highlow(cell)), 'typed_class_address')
                    if cls:
                        table_fields.append(Field(cell,4,'d7_catch_class',cls))
                    table_fields.append(Field(cell+4,4,'d7_catch_entry',start+label))
                    entries.append(label)
                    classes.append(bool(cls))
                require(len(set(entries))==count,'duplicate_typed_entries')
                if min(entries)!=end:
                    skip=decode(end)
                    require(min(entries)==end+2 and skip.mnemonic=='jmp' and skip.size==2
                            and raw[end]==0xeb and destination(skip)-start in entries,
                            'typed_compiler_tail')
                    dead_typed.append(end)
                require(not any(k in marked_data for k in range(table,end)),'overlapping_catch_tables')
                marked_data.update((k,'exception_table') for k in range(table,end))
                tables.append(dict(offset=table,entries=entries,classes=classes))
                role='typed'
            frame=dict(role=role,registration=off,handler=handler,unlink=unlink,resume=resume,entries=entries)
        frames.append(frame)

    require(frames,'delphi_frame_required')
    primary={f['unlink']+5:f['registration'] for f in frames}
    alternate={}
    for off in range(0,len(raw)-10):
        if off+5 in primary or raw[off:off+8]!=UNLINK or raw[off+8] not in (0xeb,0xe9,0xe8):
            continue
        skip=decode(off+8)
        if skip.mnemonic=='call':
            require(destination(skip)==runtimes['exit_finally'],'alternate_unlink_runtime')
            alternate[off+5]=off+8
        else:
            require(skip.mnemonic=='jmp' and start+off+8<destination(skip)<upper,'alternate_unlink_branch')
            alternate[off+5]=destination(skip)-start
    reg_at={f['registration']:f for f in frames}
    handler_at={f['handler']:f for f in frames}
    final_ret={f['handler']-1:f for f in frames if f['role']=='finally'}
    fs={k for f in frames for k in (f['registration']+8,f['registration']+11,f['unlink']+5)}
    require(len(fs)==3*len(frames) and len(handler_at)==len(frames) and not fs.intersection(alternate),
            'shared_frame_sites')
    fs.update(alternate)
    register_stores={off+11:off for off in reg_at}

    occupied=dict(marked_data)
    insns={}
    edges=defaultdict(set)
    pending=deque([0])
    reached_fs=set()
    runtime_calls={}
    early_calls=set()

    def edge(src,dst,role):
        edges[src].add((dst,role))
        pending.append(dst)

    def dispatch(ins, op):
        at=ins.address-start
        mem=op.mem
        require(op.type==X86_OP_MEM and op.size==4 and not mem.segment and not mem.base
                and mem.index and mem.scale==4 and highlow(at+ins.disp_offset),'indexed_branch_encoding')
        after=at+ins.size
        guard=predecessors.get(at)
        require(guard is not None and guard.mnemonic=='ja','indexed_branch_guard')
        compare=predecessors.get(guard.address-start)
        require(compare is not None and compare.mnemonic=='cmp' and len(compare.operands)==2
                and compare.operands[0].type==X86_OP_REG and compare.operands[0].reg==mem.index
                and compare.operands[0].size==4 and compare.operands[1].type==X86_OP_IMM,'indexed_branch_unsigned_limit')
        table=(mem.disp&0xffffffff)-start
        count=compare.operands[1].imm+1
        require(table==after and 2<=count<=256 and table+4*count<len(raw),'indexed_branch_table_bound')
        only_from[at]=guard.address-start
        only_from[guard.address-start]=compare.address-start
        targets=[]
        for cell in range(table,table+4*count,4):
            require(highlow(cell),'indexed_branch_target_highlow')
            target=word(cell)-start
            require(0<=target<len(raw),'indexed_branch_target_range')
            targets.append(target)
            edge(at,target,'switch_dispatch')
            table_fields.append(Field(cell,4,'d7_except_case_target',start+target))
        require(not any(k in occupied for k in range(table,table+4*count)),'indexed_branch_table_overlap')
        occupied.update((k,'jump_table') for k in range(table,table+4*count))
        branches.append(dict(offset=table,operand=at+ins.disp_offset,targets=targets,limit=count,
                             compare=compare.address-start,guard=guard.address-start,dispatch=at))

    while pending:
        at=pending.popleft()
        if at in insns:
            continue
        require(at not in occupied and len(insns)<8192,'cfg_overlap_or_limit')
        ins=decode(at)
        after=at+ins.size
        predecessors[after]=ins
        string_op=bytes(ins.bytes) in (b'\xa5',b'\xf3\xa5',b'\xa4',b'\xf3\xa4',b'\xab',b'\xf3\xab')
        carry=bytes(ins.bytes)==b'\xf5'
        require(ins.mnemonic in RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS or string_op or carry,
                'opcode_'+ins.mnemonic)
        if carry:
            before=predecessors.get(at)
            after_carry=decode(after)
            require(before is not None and before.mnemonic=='cmp'
                    and before.operands[-1].type==X86_OP_IMM and before.operands[-1].imm==1
                    and bytes(after_carry.bytes)==b'\x1b\xc0','carry_boolean_sequence')
            flag_ops.append(at)
            only_from[at]=before.address-start
            only_from[after]=at
        require(not any(k in occupied for k in range(at,after)),'instruction_data_overlap')
        occupied.update((k,'instruction') for k in range(at,after))
        insns[at]=ins
        for op in ins.operands:
            if op.type==X86_OP_MEM and op.mem.segment:
                if string_op and op.mem.segment in (X86_REG_ES,X86_REG_DS):
                    continue
                require(op.mem.segment==X86_REG_FS and at in fs,'unrecognized_segment_access')
                reached_fs.add(at)
        if at in reg_at:
            edge(at,reg_at[at]['handler'],'registered_exception')
        if ins.group(cs.CS_GRP_RET):
            if at in final_ret:
                edge(at,final_ret[at]['resume'],'normal_finally_resume')
            continue
        if ins.group(cs.CS_GRP_JUMP) or ins.group(cs.CS_GRP_CALL):
            op,=ins.operands
            if op.type==X86_OP_IMM:
                target=destination(ins)
                dst=target-start
                if 0<=dst<len(raw):
                    edge(at,dst,'local_call' if ins.group(cs.CS_GRP_CALL) else 'direct')
                elif ins.group(cs.CS_GRP_JUMP):
                    require(at in handler_at,'external_control_transfer')
                    frame=handler_at[at]
                    require(target==runtimes[frame['role']], 'different_handler_runtime')
                    for entry in frame['entries']:
                        edge(at,entry,'runtime_dispatch')
                elif target in (runtimes['done'],runtimes['raise']):
                    runtime_calls[at] = 'done' if target==runtimes['done'] else 'raise'
                elif target==runtimes['exit_finally']:
                    require(bytes(ins.bytes[:1])==b'\xe8' and ins.size==5,'early_finally_call_encoding')
                    early_calls.add(at)
                if ins.mnemonic=='jmp':
                    continue
            elif ins.group(cs.CS_GRP_JUMP):
                dispatch(ins,op)
                continue
            else:
                require(ins.group(cs.CS_GRP_CALL) and op.size==4
                        and (op.type==X86_OP_REG or (op.type==X86_OP_MEM and (op.mem.base or op.mem.index))),
                        'unresolved_indirect_control')
        edge(at,after,'fallthrough')

    detached=[]
    for f in frames:
        if f['role']=='finally' and f['unlink'] not in insns:
            require(f['cleanup'] in insns and f['handler'] in insns and early_calls,
                    'detached_finally_context')
            detached.append((f['unlink'],f['cleanup'],'compiler_normal_finally_tail'))
    for off in dead_typed:
        jump=decode(off)
        require(runtime_calls.get(destination(jump)-start)=='done','detached_typed_target')
        detached.append((off,off+2,'compiler_typed_empty_clause_skip'))
    for begin,stop,role in detached:
        require(not any(k in occupied for k in range(begin,stop)),'overlapping_detached_template')
        cursor=begin
        while cursor<stop:
            item=decode(cursor)
            insns[cursor]=item
            occupied.update((k,role) for k in range(cursor,cursor+item.size))
            cursor+=item.size
        require(cursor==stop,'detached_instruction_boundary')
        if role=='compiler_normal_finally_tail':
            reached_fs.add(begin+5)
    end=max(off+ins.size for off,ins in insns.items())
    require(len(occupied)==end and max(occupied)==end-1 and min(occupied)==0,'unowned_body_bytes')
    require(reached_fs==fs and all(q['registration'] in insns and q['resume'] in insns for q in frames),
            'incomplete_frame_reachability')
    frame_sequence={}
    for frame in frames:
        for begin, stop in ((frame['registration'],frame['registration']+14),
                            (frame['unlink'],frame['unlink']+(13 if frame['role']=='finally' else 8))):
            cursor=begin
            while cursor<stop:
                after=cursor+insns[cursor].size
                if after<stop:
                    frame_sequence[after]=cursor
                cursor=after
            require(cursor==stop,'invalid_frame_instruction_boundary')
        frame_sequence[frame['handler']]=frame['registration']
    for store in alternate:
        start_unlink=store-5
        offsets=(0,2,3,4,5,8)
        frame_sequence.update((start_unlink+after,start_unlink+before)
                              for before,after in zip(offsets,offsets[1:]))
    require(all(src==frame_sequence[dst] and kind in ('fallthrough','registered_exception')
                for src,outgoing in edges.items() for dst,kind in outgoing if dst in frame_sequence),
            'branch_into_frame_sequence')

    require(all(src==only_from[dst] and kind=='fallthrough'
                for src,outgoing in edges.items() for dst,kind in outgoing if dst in only_from),
            'indexed_branch_guard_bypass')

    # Every reachable normal exit pops the frame at the top of the live list.
    # A recognized runtime transfers to its handler with that frame unwound.
    # The expected depth also follows private local-call entries.
    work=deque([(0,(),(),None)])
    states={}
    extra_owners={}
    early_transitions={}
    while work:
        at,stack,inherited,exception_finally=work.popleft()
        key=(at,inherited,exception_finally)
        if key in states:
            require(states[key]==stack,'incompatible_frame_stack_join_'+str(at))
            continue
        require(len(states)<32768,'frame_state_bound')
        states[key]=stack
        if at in register_stores:
            frame=register_stores[at]
            require(frame not in stack,'duplicated_live_registration')
            stack=(*stack,frame)
        elif at in primary or at in alternate:
            require(bool(stack) and (at not in primary or stack[-1]==primary[at]),'wrong_top_frame_unlink')
            if at in alternate:
                extra_owners[at]=stack[-1]
            stack=stack[:-1]
        if at in early_calls:
            require(stack and reg_at[stack[-1]]['role']=='finally','early_exit_top_frame')
            frame=reg_at[stack[-1]]
            continuation=at+5
            require(continuation in early_calls or continuation+5 in alternate
                    or (continuation in insns and insns[continuation].mnemonic=='jmp'),
                    'noncanonical_early_finally_continuation')
            require(frame['cleanup'] in insns and frame['handler']-1 in final_ret,
                    'missing_verified_early_cleanup')
            transition=[at,frame['registration'],frame['cleanup'],continuation]
            require(early_transitions.setdefault(at,transition)==transition,'ambiguous_early_finally_frame')
            stack=stack[:-1]
        if insns[at].group(cs.CS_GRP_RET) and at not in final_ret:
            require(stack==inherited,'frame_stack_leaks_on_return')
        for target,kind in edges[at]:
            if runtime_calls.get(at)=='raise' or (at in final_ret and exception_finally==final_ret[at]['registration']):
                continue
            unwinding=exception_finally
            if kind=='runtime_dispatch' and handler_at[at]['role']=='finally':
                unwinding=handler_at[at]['registration']
            work.append((target,stack,stack if kind=='local_call' else inherited,unwinding))
    require(set(extra_owners)==set(alternate),'missing_alternate_unlink_owner')
    require(set(early_transitions)==early_calls,'missing_early_finally_transition')
    exited={q[1] for q in early_transitions.values()}
    require(all(f['unlink'] not in {lo for lo,_,_ in detached} or f['registration'] in exited for f in frames),
            'detached_finally_without_native_early_cleanup')

    # Catch handlers enter only through the registered thunk and leave via
    # DoneExcept or RaiseAgain in the physical handler envelope.
    used_runtime=set()
    for f in frames:
        if f['role']=='finally':
            continue
        handler=f['handler']
        begin=min(f['entries'])
        resume=f['resume']
        reachable=set()
        reverse=defaultdict(set)
        live=deque(f['entries'])
        finished=set()
        while live:
            off=live.popleft()
            if off in reachable:continue
            require(begin<=off<resume,'catch_exit_without_runtime')
            reachable.add(off)
            if off in runtime_calls:
                kind=runtime_calls[off]
                used_runtime.add(off)
                if kind=='raise':
                    # Delphi may emit unreachable DoneExcept immediately after RaiseAgain.
                    following=off+insns[off].size
                    require(runtime_calls.get(following)=='done','rethrow_compiler_completion_tail')
                    used_runtime.add(following)
                else:
                    after=off+insns[off].size
                    require(after==resume or (after in insns and insns[after].mnemonic=='jmp'
                            and destination(insns[after])==start+resume),'catch_done_target')
                finished.add(off)
                continue
            require(bool(edges[off]),'catch_return_without_runtime')
            for target,role in edges[off]:
                require(role not in ('registered_exception','runtime_dispatch'),'nested_catch_body')
                reverse[target].add(off)
                live.append(target)
        good=set(finished)
        done=deque(finished)
        while done:
            for predecessor in reverse[done.popleft()]-good:
                good.add(predecessor)
                done.append(predecessor)
        require(good==reachable,'catch_path_without_completion')
        require(all(src==handler or src in reachable or src in used_runtime
                    for src,outgoing in edges.items() for dst,_ in outgoing if dst in reachable),
                'normal_path_into_exception_body')
    require(used_runtime==set(runtime_calls),'unscoped_catch_runtime')
    require(detached or flag_ops or early_transitions,'compiler_tail_profile_scope')
    frame_sites=set(register_stores)|set(primary)|set(alternate)|set(final_ret)
    frame_states=[[at,list(inherited),unwinding,list(stack)]
                  for (at,inherited,unwinding),stack in sorted(
                      states.items(),key=lambda item:(item[0][0],item[0][1],item[0][2] if item[0][2] is not None else -1))
                  if at in frame_sites]

    instructions=[i for _,i in sorted(insns.items())]
    fields=sorted([*address_fields(instructions,start,pe),*table_fields],key=lambda f:f.offset)
    field_offsets={f.offset for f in fields if f.kind=='image_immediate'}
    for item in instructions:
        if item.group(cs.CS_GRP_JUMP) or item.group(cs.CS_GRP_CALL):
            continue
        if any(op.type==X86_OP_IMM and pe.get_section_by_rva((op.imm&0xffffffff)-pe.OPTIONAL_HEADER.ImageBase)
               for op in item.operands):
            require(item.address-start+item.imm_offset in field_offsets,'unrelocated_image_immediate')
    shape=dict(size=end,instructions=[[i.address-start,i.size] for i in instructions],frames=frames,tables=tables,branch_tables=branches,
               edges=[[off,dst,kind] for off in sorted(edges) for dst,kind in sorted(edges[off])],
               completions=[[off,kind] for off,kind in sorted(runtime_calls.items())],
               alternate_unlinks=[[store,extra_owners[store],target] for store,target in sorted(alternate.items())],
               frame_states=frame_states,detached_templates=[list(q) for q in detached],carry_boolean=sorted(flag_ops),early_finally=[early_transitions[k] for k in sorted(early_transitions)])
    return raw[:end], shape, instructions, fields
