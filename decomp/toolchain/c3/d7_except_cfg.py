"""Bounded Delphi 7 try/except and try/finally control-flow discovery."""
from collections import defaultdict, deque
from struct import unpack_from

import capstone as cs
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_OP_REG, X86_REG_FS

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
    require(set(runtimes) >= {'finally', 'any', 'done', 'raise'}, 'runtime_contract')
    raw = image_bytes(pe, start, upper-start)
    rel = relocation_types(pe)
    decoder = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    decoder.detail = True
    frames = []
    tables = []
    table_fields = []
    marked_data = {}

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
                require(len(set(entries))==count and min(entries)==end,'typed_entries')
                require(not any(k in marked_data for k in range(table,end)),'overlapping_catch_tables')
                marked_data.update((k,'exception_table') for k in range(table,end))
                tables.append(dict(offset=table,entries=entries,classes=classes))
                role='typed'
            frame=dict(role=role,registration=off,handler=handler,unlink=unlink,resume=resume,entries=entries)
        frames.append(frame)

    require(any(f['role']!='finally' for f in frames),'catch_frame_required')
    for f in frames:
        for g in frames:
            if f['registration']<g['registration']<f['resume']:
                require(g['resume']<=f['unlink'],'unsupported_crossing_or_catch_nested_frame')
    reg_at={f['registration']:f for f in frames}
    handler_at={f['handler']:f for f in frames}
    final_ret={f['handler']-1:f for f in frames if f['role']=='finally'}
    fs={k for f in frames for k in (f['registration']+8,f['registration']+11,f['unlink']+5)}
    require(len(fs)==3*len(frames) and len(handler_at)==len(frames),'shared_frame_sites')

    occupied=dict(marked_data)
    insns={}
    edges=defaultdict(set)
    pending=deque([0])
    reached_fs=set()
    runtime_calls={}

    def edge(src,dst,role):
        edges[src].add((dst,role))
        pending.append(dst)

    while pending:
        at=pending.popleft()
        if at in insns:
            continue
        require(at not in occupied and len(insns)<8192,'cfg_overlap_or_limit')
        ins=decode(at)
        after=at+ins.size
        require(ins.mnemonic in RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS or bytes(ins.bytes) in (b'\xa5',b'\xf3\xa5'),
                'opcode_'+ins.mnemonic)
        require(not any(k in occupied for k in range(at,after)),'instruction_data_overlap')
        occupied.update((k,'instruction') for k in range(at,after))
        insns[at]=ins
        for op in ins.operands:
            if op.type==X86_OP_MEM and op.mem.segment:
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
                    edge(at,dst,'direct')
                elif ins.group(cs.CS_GRP_JUMP):
                    require(at in handler_at,'external_control_transfer')
                    frame=handler_at[at]
                    require(target==runtimes[frame['role']], 'different_handler_runtime')
                    for entry in frame['entries']:
                        edge(at,entry,'runtime_dispatch')
                elif target in (runtimes['done'],runtimes['raise']):
                    runtime_calls[at] = 'done' if target==runtimes['done'] else 'raise'
                if ins.mnemonic=='jmp':
                    continue
            else:
                require(ins.group(cs.CS_GRP_CALL) and op.size==4
                        and (op.type==X86_OP_REG or (op.type==X86_OP_MEM and (op.mem.base or op.mem.index))),
                        'unresolved_indirect_control')
        edge(at,after,'fallthrough')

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
    require(all(src==frame_sequence[dst] and kind in ('fallthrough','registered_exception')
                for src,outgoing in edges.items() for dst,kind in outgoing if dst in frame_sequence),
            'branch_into_frame_sequence')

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
                    if runtime_calls.get(following)=='done':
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

    instructions=[i for _,i in sorted(insns.items())]
    fields=sorted([*address_fields(instructions,start,pe),*table_fields],key=lambda f:f.offset)
    field_offsets={f.offset for f in fields if f.kind=='image_immediate'}
    for item in instructions:
        if item.group(cs.CS_GRP_JUMP) or item.group(cs.CS_GRP_CALL):
            continue
        if any(op.type==X86_OP_IMM and pe.get_section_by_rva((op.imm&0xffffffff)-pe.OPTIONAL_HEADER.ImageBase)
               for op in item.operands):
            require(item.address-start+item.imm_offset in field_offsets,'unrelocated_image_immediate')
    shape=dict(size=end,instructions=[[i.address-start,i.size] for i in instructions],frames=frames,tables=tables,
               edges=[[off,dst,kind] for off in sorted(edges) for dst,kind in sorted(edges[off])],
               completions=[[off,kind] for off,kind in sorted(runtime_calls.items())])
    return raw[:end], shape, instructions, fields
