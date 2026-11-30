"""Version 1 Delphi exception frames with six more compiler constructs: the accepted d7-except-dead-tail-v1 graph
(d7_except_cfg_v2 + d7_except_link_v2 with the procvar and dead-tail edits, all SHA-pinned) extended by exact, asserted
text edits. Profile `d7-except-combo-v1`. Each construct is recognised in one exact shape and checked exactly; frames,
runtimes, handler shapes, the frame-stack walk, the catch envelopes, the strict paired proof and the replay are
otherwise the pinned code.

(a) Guarded two-level case table inside a frame (`indexed_branch_guard`): Delphi compiles a dense `case` whose labels
    share targets as `cmp r32,N; ja default; mov r8,byte ptr [r32+B]; jmp dword ptr [r32*4+T]` with the N+1 index bytes
    B right after the jmp and the dword table T right after B (the form d7_case_byte_link admits outside frames). The
    mov must load the low byte of the jmp's index register from B (no index register, no segment, HIGHLOW relocation on
    B), B holds N+1 unrelocated bytes, T = B+N+1 holds max(B)+1 relocated cells; both tables are data of the coverage
    map, no edge may enter the mov, the ja or the cmp (the guard chain `only_from`), and the mov's operand is an
    internal table address of the strict proof. The shape records the byte table, so both bodies must agree on it.
(b) Bodies whose frames are all try/finally (`catch_frame_required`): the pinned walk already checks finally frames
    exactly (registration, handler thunk to the identified HandleFinally, `ret` before the handler, back jump to the
    cleanup, unlink + relocated resume push, live frame stack); the profile requires at least one frame instead of one
    catch frame, so several finally frames around/inside case tables are walked by the same checks.
(c) A routine calling itself (`duplicated_live_registration`, `catch_exit_without_runtime`): a direct `call` whose
    target is the body's own entry is an opaque call returning to its successor (the callee is this very body, whose
    every return the walk checks to leave the frame stack it inherited); it is not walked as a local call into the
    prologue. Its rel32 targets the body start, an internal instruction of the strict proof.
(d) Frames registered through ebx (`xor ebx,ebx; push ebp; push handler; push fs:[ebx]; mov fs:[ebx],esp`): the
    registration table gains ebx (33 db .. 64 ff 33 64 89 23) beside eax/ecx/edx; every other frame check is unchanged.
(e) The constructor frame unlink (`pop dword ptr fs:[0]` of the frame that @ClassCreate registered): admitted only as
    `call <@AfterConstruction>; pop dword ptr fs:[0]; add esp,0Ch` (exact bytes, the call's target the identified
    runtime, no other edge into the pop or the add) in a body whose first 64 bytes hold the constructor prologue
    `test dl,dl; je +8; add esp,-10h; call <@ClassCreate>` (walked instructions, identified runtime), and only where the
    walk's live frame stack is empty (every body frame unlinked).
(f) A protected block that ends in `jmp <@RaiseExcept>` (`regex62_incomplete_finally`): that jmp never returns (no
    edge); the finally frame's normal unlink right after it is then unreachable. Exactly that unlink (the frame's own
    verified 13-byte `xor eax,eax; pop edx; pop ecx; pop ecx; mov fs:[eax],edx; push resume` up to its reached cleanup)
    is admitted as body code when the instruction ending at it is such a jmp; its fs store counts as the frame's unlink.
Runtime identities for (e) and (f) are optional keys `class_create`, `after_construction`, `raise_except` of the
runtime maps (pinned like the others); without them those shapes stay refused.
"""
import hashlib
from pathlib import Path
import types

import d7_except_procvar_link as PV
import d7_except_dead_tail_link as DT

PROFILE = 'd7-except-combo-v1'
HERE = Path(__file__).resolve().parent
_PINNED = {HERE / 'd7_except_procvar_link.py': 'b5e6083599d25f75bd85d33fb75b737b88a8ca4ec355eb153aba174ef910d92e',
           HERE / 'd7_except_dead_tail_link.py': '33bcb3d6184f0205afa2b23eca854cdb514dc068eebe3fbbdab7bf300afb2b6a'}

_CFG_EDITS = (
    # (d) ebx registrations
    ("REGISTERS = {0xc0: 0, 0xc9: 1, 0xd2: 2}\n", "REGISTERS = {0xc0: 0, 0xc9: 1, 0xd2: 2, 0xdb: 3}\n"),
    # (b) at least one frame, finally-only frame sets included
    ("    require(any(f['role']!='finally' for f in frames),'catch_frame_required')\n",
     "    require(bool(frames),'frame_required')\n"),
    # (a) the byte index table of a two-level dispatch
    ("        after=at+ins.size\n"
     "        guard=predecessors.get(at)\n"
     "        require(guard is not None and guard.mnemonic=='ja','indexed_branch_guard')\n",
     "        after=at+ins.size\n"
     "        guard=predecessors.get(at)\n"
     "        byte=_byte_index(guard,mem.index,after,start,highlow)\n"
     "        if byte is not None:\n"
     "            guard=predecessors.get(byte.address-start)\n"
     "        require(guard is not None and guard.mnemonic=='ja','indexed_branch_guard')\n"),
    ("        require(table==after and 2<=count<=256 and table+4*count<len(raw),'indexed_branch_table_bound')\n"
     "        only_from[at]=guard.address-start\n",
     "        bytes_entry=None\n"
     "        if byte is not None:\n"
     "            nbytes=count\n"
     "            require(2<=nbytes<=256 and table==after+nbytes and table<len(raw),'byte_index_table_bound')\n"
     "            require(not any(start+k in rel for k in range(after-3,table)),'byte_index_table_relocated')\n"
     "            count=max(raw[after:table])+1\n"
     "            require(not any(k in occupied for k in range(after,table)),'byte_index_table_overlap')\n"
     "            occupied.update((k,'byte_index_table') for k in range(after,table))\n"
     "            only_from[at]=byte.address-start\n"
     "            only_from[byte.address-start]=guard.address-start\n"
     "            bytes_entry=[after,nbytes,byte.address-start,byte.address-start+byte.disp_offset]\n"
     "        else:\n"
     "            require(table==after and 2<=count,'indexed_branch_table_bound')\n"
     "            only_from[at]=guard.address-start\n"
     "        require(1<=count<=256 and table+4*count<len(raw),'indexed_branch_table_bound')\n"),
    ("                             compare=compare.address-start,guard=guard.address-start,dispatch=at))\n",
     "                             compare=compare.address-start,guard=guard.address-start,dispatch=at,bytes=bytes_entry))\n"),
    # state for (c), (e), (f)
    ("    runtime_calls={}\n",
     "    runtime_calls={}\n    recursive_calls=set()\n    noreturn_jumps=set()\n    ctor_pops=set()\n"),
    # (e) constructor frame pop: recorded here, verified after the walk
    ("                require(op.mem.segment==X86_REG_FS and at in fs,'unrecognized_segment_access')\n",
     "                if op.mem.segment==X86_REG_FS and at not in fs and bytes(ins.bytes)==CTOR_POP:\n"
     "                    ctor_pops.add(at)\n"
     "                    continue\n"
     "                require(op.mem.segment==X86_REG_FS and at in fs,'unrecognized_segment_access')\n"),
    # (c) self-recursive calls
    ("                if 0<=dst<len(raw):\n"
     "                    edge(at,dst,'local_call' if ins.group(cs.CS_GRP_CALL) else 'direct')\n",
     "                if dst==0 and ins.group(cs.CS_GRP_CALL):\n"
     "                    recursive_calls.add(at)\n"
     "                elif 0<=dst<len(raw):\n"
     "                    edge(at,dst,'local_call' if ins.group(cs.CS_GRP_CALL) else 'direct')\n"),
    # (f) jmp to the identified RaiseExcept never returns
    ("                elif ins.group(cs.CS_GRP_JUMP):\n"
     "                    require(at in handler_at,'external_control_transfer')\n",
     "                elif (ins.group(cs.CS_GRP_JUMP) and at not in handler_at and runtimes.get('raise_except') is not None\n"
     "                      and target==runtimes['raise_except']):\n"
     "                    noreturn_jumps.add(at)\n"
     "                elif ins.group(cs.CS_GRP_JUMP):\n"
     "                    require(at in handler_at,'external_control_transfer')\n"),
    # (f) dead unlinks and (e) constructor pops, after the walk and before the coverage check
    ("    _admit_dead_tails(insns,occupied,runtime_calls,branches,decode,runtimes,start)\n",
     "    _admit_dead_tails(insns,occupied,runtime_calls,branches,decode,runtimes,start)\n"
     "    dead_unlinks=_admit_dead_unlinks(insns,occupied,frames,noreturn_jumps,decode,reached_fs)\n"
     "    _check_ctor_pops(insns,edges,ctor_pops,raw,runtimes,start,destination)\n"),
    # (e) the constructor frame is unlinked only with no body frame live
    ("        if at in register_stores:\n            frame=register_stores[at]\n",
     "        if at in ctor_pops:\n"
     "            require(stack==inherited,'ctor_pop_with_live_frame')\n"
     "        if at in register_stores:\n            frame=register_stores[at]\n"),
    ("               frame_states=frame_states)\n",
     "               frame_states=frame_states,combo=dict(recursive_calls=sorted(recursive_calls),\n"
     "               noreturn_jumps=sorted(noreturn_jumps),ctor_pops=sorted(ctor_pops),dead_unlinks=dead_unlinks))\n"),
)

_HELPER = '''

CTOR_POP = bytes.fromhex('648f0500000000')
CTOR_PROLOGUE = bytes.fromhex('84d2740883c4f0e8')
from capstone.x86_const import (X86_REG_EAX, X86_REG_ECX, X86_REG_EDX, X86_REG_EBX, X86_REG_AL, X86_REG_CL,
                                X86_REG_DL, X86_REG_BL)
LOW8 = {X86_REG_EAX: X86_REG_AL, X86_REG_ECX: X86_REG_CL, X86_REG_EDX: X86_REG_DL, X86_REG_EBX: X86_REG_BL}


def _byte_index(ins, index, after, start, highlow):
    """d7-except-combo-v1 (a): `mov r8, byte ptr [r32 + B]` right before the dispatch jmp, r8 the low byte of the jmp's
    index register r32, B the jmp's end, HIGHLOW relocation on B; None for any other instruction."""
    if ins is None or ins.mnemonic != 'mov' or len(ins.operands) != 2:
        return None
    d, s = ins.operands
    if not (d.type == X86_OP_REG and d.size == 1 and s.type == X86_OP_MEM and s.size == 1 and s.mem.base == index
            and not s.mem.index and not s.mem.segment and LOW8.get(index) == d.reg
            and (s.mem.disp & 0xffffffff) == start + after):
        return None
    require(ins.disp_size == 4 and highlow(ins.address - start + ins.disp_offset), 'byte_index_table_relocation')
    return ins


def _admit_dead_unlinks(insns, occupied, frames, noreturn_jumps, decode, reached_fs):
    """d7-except-combo-v1 (f): a finally frame's verified normal unlink that follows a jmp to RaiseExcept."""
    admitted = []
    for f in frames:
        if f['role'] != 'finally' or f['unlink'] in insns:
            continue
        before = next((o for o, i in insns.items() if o + i.size == f['unlink']), None)
        if before is None or before not in noreturn_jumps:
            continue
        require(f['cleanup'] in insns and f['cleanup'] == f['unlink'] + 13, 'dead_unlink_cleanup')
        cursor, sequence = f['unlink'], []
        while cursor < f['cleanup']:
            ins = decode(cursor)
            require(not any(k in occupied for k in range(cursor, cursor + ins.size)), 'dead_unlink_overlap')
            sequence.append((cursor, ins))
            cursor += ins.size
        require(cursor == f['cleanup'] and [i.size for _, i in sequence] == [2, 1, 1, 1, 3, 5], 'dead_unlink_shape')
        for off, ins in sequence:
            insns[off] = ins
            occupied.update((k, 'instruction') for k in range(off, off + ins.size))
        reached_fs.add(f['unlink'] + 5)
        admitted.append([f['registration'], f['unlink'], before])
    return admitted


def _check_ctor_pops(insns, edges, ctor_pops, raw, runtimes, start, destination):
    """d7-except-combo-v1 (e): `call @AfterConstruction; pop dword ptr fs:[0]; add esp,0Ch` in a constructor body."""
    if not ctor_pops:
        return
    create, after_construction = runtimes.get('class_create'), runtimes.get('after_construction')
    require(create is not None and after_construction is not None, 'unrecognized_segment_access')
    prologue = raw.find(CTOR_PROLOGUE, 0, 64)
    require(prologue >= 0 and all(prologue + k in insns for k in (0, 2, 4, 7))
            and destination(insns[prologue + 7]) == create, 'ctor_prologue')
    incoming = {}
    for src, outgoing in edges.items():
        for dst, kind in outgoing:
            incoming.setdefault(dst, set()).add((src, kind))
    for pop in sorted(ctor_pops):
        call = next((o for o, i in insns.items() if o + i.size == pop), None)
        require(call is not None and insns[call].mnemonic == 'call' and insns[call].size == 5
                and bytes(insns[call].bytes[:1]) == b'\\xe8' and destination(insns[call]) == after_construction,
                'ctor_pop_call')
        require(pop + 7 in insns and bytes(insns[pop + 7].bytes) == bytes.fromhex('83c40c'), 'ctor_pop_stack')
        require(incoming.get(pop) == {(call, 'fallthrough')} and incoming.get(pop + 7) == {(pop, 'fallthrough')},
                'ctor_pop_entry')
'''

# the link: the profile name, and the byte index table's operand (the mov's B) as an internal table address
_LINK_EDITS = (PV._LINK_EDITS[0], ("PROFILE = 'd7-except-multiframe-stack-v2'", f"PROFILE = '{PROFILE}'"),
               ("    branch_cells={table['operand']:table['offset'] for table in lshape['branch_tables']}\n",
                "    branch_cells={table['operand']:table['offset'] for table in lshape['branch_tables']}\n"
                "    branch_cells.update((t['bytes'][3],t['bytes'][0]) for t in lshape['branch_tables'] if t.get('bytes'))\n"))


def _load():
    for path, digest in _PINNED.items():
        assert hashlib.sha256(path.read_bytes()).hexdigest() == digest, f'{path.name} source changed'
    cfg_text = PV._text(PV.CFG, PV.CFG_SHA256, PV._CFG_EDITS + ((DT._DEAD_OLD, DT._DEAD_NEW),) + _CFG_EDITS)
    cfg_text += DT._HELPER + _HELPER
    cfg = types.ModuleType('d7_except_cfg_combo')
    cfg.__file__ = str(PV.CFG)
    exec(compile(cfg_text, str(PV.CFG) + ' [combo]', 'exec'), cfg.__dict__)
    link = types.ModuleType('d7_except_link_combo')
    link.__file__ = str(PV.LINK)
    link.bounded, link.require = cfg.bounded, cfg.require
    exec(compile(PV._text(PV.LINK, PV.LINK_SHA256, _LINK_EDITS), str(PV.LINK) + ' [combo]', 'exec'), link.__dict__)
    assert link.PROFILE == PROFILE
    return link


_impl = _load()
prove, replay, bounded = _impl.prove, _impl.replay, _impl.bounded
