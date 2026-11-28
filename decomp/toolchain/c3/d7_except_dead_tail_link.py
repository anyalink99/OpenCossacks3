"""Version 1 Delphi exception frames with the compiler's two unreachable tails: the accepted d7-except-multiframe-stack-v2
graph (d7_except_cfg_v2 + d7_except_link_v2, both SHA-pinned) with procedure-variable calls (as d7_except_procvar_link)
and these two tails admitted as body code.

Delphi 7 emits, and both images carry, two instruction sequences no path reaches, so the pinned graph leaves their bytes
unowned (`unowned_body_bytes`):

* `call @DoneExcept` right after the `jmp` of an `Exit` from an except handler: the handler completes with
  `call @DoneExcept; jmp <exit>` and the compiler still appends the ordinary completion `call @DoneExcept`;
* a direct `jmp` right after a jump table (a `case` without `else` followed by more code).

After the walk, an unowned gap is admitted only in exactly these shapes: a `call` to the identified DoneExcept runtime
whose predecessor is a `jmp` that itself follows a reached DoneExcept call, or a direct `jmp` to a reached instruction at
the end of a guarded jump table. The admitted instruction becomes body code (its rel32 is an ordinary branch field of
the strict proof, bound like every runtime call); no edge enters it and the catch-envelope checks keep their reached
set. The profile is `d7-except-dead-tail-v1`; frames, runtimes, handler shapes, the proof and the replay are otherwise
the pinned code.
"""
import hashlib
from pathlib import Path
import types

import d7_except_procvar_link as PV

PROFILE = 'd7-except-dead-tail-v1'
_DEAD_OLD = "    end=max(off+ins.size for off,ins in insns.items())\n    require(len(occupied)==end"
_DEAD_NEW = ("    _admit_dead_tails(insns,occupied,runtime_calls,branches,decode,runtimes,start)\n"
             "    end=max(off+ins.size for off,ins in insns.items())\n    require(len(occupied)==end")
_HELPER = '''

def _admit_dead_tails(insns, occupied, runtime_calls, branches, decode, runtimes, start):
    """d7-except-dead-tail-v1: the compiler's unreachable DoneExcept completion after an Exit jmp, and the dead jmp
    after a jump table, as body code (see d7_except_dead_tail_link)."""
    table_ends = {b['offset'] + 4 * b['limit'] for b in branches}
    changed = True
    while changed:
        changed = False
        end = max(off + ins.size for off, ins in insns.items())
        for gap in sorted(k for k in range(end) if k not in occupied and (k - 1) in occupied):
            ins = decode(gap)
            if any(k in occupied for k in range(gap, gap + ins.size)):
                continue
            target = (ins.operands[0].imm & 0xffffffff) if len(ins.operands) == 1 and ins.operands[0].type == X86_OP_IMM else None
            before = next((i for o, i in insns.items() if o + i.size == gap), None)
            ok = False
            if ins.mnemonic == 'call' and target == runtimes['done'] and before is not None and before.mnemonic == 'jmp':
                prior = next((o for o, i in insns.items() if o + i.size == before.address - start), None)
                ok = prior is not None and runtime_calls.get(prior) == 'done'
            elif ins.mnemonic == 'jmp' and target is not None and gap in table_ends:
                ok = (target - start) in insns
            if ok:
                insns[gap] = ins
                occupied.update((k, 'instruction') for k in range(gap, gap + ins.size))
                changed = True
                break
'''


def _load():
    cfg_text = PV._text(PV.CFG, PV.CFG_SHA256, PV._CFG_EDITS + ((_DEAD_OLD, _DEAD_NEW),)) + _HELPER
    cfg = types.ModuleType('d7_except_cfg_dead_tail')
    cfg.__file__ = str(PV.CFG)
    exec(compile(cfg_text, str(PV.CFG) + ' [dead tail]', 'exec'), cfg.__dict__)
    link_edits = (PV._LINK_EDITS[0], ("PROFILE = 'd7-except-multiframe-stack-v2'", f"PROFILE = '{PROFILE}'"))
    link = types.ModuleType('d7_except_link_dead_tail')
    link.__file__ = str(PV.LINK)
    link.bounded, link.require = cfg.bounded, cfg.require
    exec(compile(PV._text(PV.LINK, PV.LINK_SHA256, link_edits), str(PV.LINK) + ' [dead tail]', 'exec'), link.__dict__)
    assert link.PROFILE == PROFILE
    return link


_impl = _load()
prove, replay, bounded = _impl.prove, _impl.replay, _impl.bounded
