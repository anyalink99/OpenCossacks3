"""Version 1 of d7-except-combo with one more compiler tail: d7_except_combo (d7-except-combo-v1, SHA-pinned, itself on
the SHA-pinned d7_except_cfg_v2/d7_except_link_v2 with the procvar and dead-tail edits) plus the dead `jmp` that
completes an if-branch already left by an unconditional jump. Profile `d7-except-combo-jmp-v1`.

Delphi 7 ends the `then` branch of an if/else with a direct `jmp` over the `else` branch even when the branch already
left with an unconditional jump (`Exit`, `Break`, `Continue`, a jump to the end of a case arm): the second jmp is
emitted right after the first and no path reaches it; both images carry it and the pinned walk leaves its bytes unowned
(`unowned_body_bytes`). After the walk, an unowned gap is admitted only as exactly that instruction: a direct `jmp`
(rel8 or rel32) whose target is an instruction the walk reached, starting at the end of a reached direct `jmp`
(immediate operand, not a jump-table dispatch). The admitted jmp becomes body code (its displacement is an ordinary
relative branch field of the strict proof); no edge enters it, frames and catch envelopes keep their reached sets, and
the shape records it (`combo.dead_jumps`), so both bodies must carry it at the same offset. Everything else is
d7-except-combo-v1.
"""
import hashlib
from pathlib import Path
import types

import d7_except_procvar_link as PV
import d7_except_dead_tail_link as DT
import d7_except_combo as CB

PROFILE = 'd7-except-combo-jmp-v1'
COMBO = Path(__file__).resolve().with_name('d7_except_combo.py')
COMBO_SHA256 = 'd8ba5795fc9eb7105f225e6625c4ad41d82b90c09c1bc77b78aa87c8baca2f87'
_JMP_EDITS = (
    ("    _check_ctor_pops(insns,edges,ctor_pops,raw,runtimes,start,destination)\n",
     "    _check_ctor_pops(insns,edges,ctor_pops,raw,runtimes,start,destination)\n"
     "    dead_jumps=_admit_dead_jumps(insns,occupied,decode,start)\n"),
    ("noreturn_jumps=sorted(noreturn_jumps),ctor_pops=sorted(ctor_pops),dead_unlinks=dead_unlinks))\n",
     "noreturn_jumps=sorted(noreturn_jumps),ctor_pops=sorted(ctor_pops),dead_unlinks=dead_unlinks,\n"
     "               dead_jumps=dead_jumps))\n"),
)
_HELPER = '''


def _admit_dead_jumps(insns, occupied, decode, start):
    """d7-except-combo-jmp-v1: the unreachable direct jmp right after a reached direct jmp, to a reached instruction."""
    admitted = []
    changed = True
    while changed:
        changed = False
        end = max(off + ins.size for off, ins in insns.items())
        for gap in sorted(k for k in range(end) if k not in occupied and (k - 1) in occupied):
            before = next((o for o, i in insns.items() if o + i.size == gap), None)
            if before is None:
                continue
            prior = insns[before]
            if prior.mnemonic != 'jmp' or len(prior.operands) != 1 or prior.operands[0].type != X86_OP_IMM:
                continue
            ins = decode(gap)
            if ins.mnemonic != 'jmp' or len(ins.operands) != 1 or ins.operands[0].type != X86_OP_IMM:
                continue
            if any(k in occupied for k in range(gap, gap + ins.size)):
                continue
            target = (ins.operands[0].imm & 0xffffffff) - start
            if target not in insns:
                continue
            insns[gap] = ins
            occupied.update((k, 'instruction') for k in range(gap, gap + ins.size))
            admitted.append([gap, before, target])
            changed = True
            break
    return sorted(admitted)
'''


def _load():
    raw = COMBO.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == COMBO_SHA256, 'd7_except_combo source changed'
    cfg_text = PV._text(PV.CFG, PV.CFG_SHA256, PV._CFG_EDITS + ((DT._DEAD_OLD, DT._DEAD_NEW),) + CB._CFG_EDITS)
    for old, new in _JMP_EDITS:
        assert cfg_text.count(old) == 1, old
        cfg_text = cfg_text.replace(old, new)
    cfg_text += DT._HELPER + CB._HELPER + _HELPER
    cfg = types.ModuleType('d7_except_cfg_combo_jmp')
    cfg.__file__ = str(PV.CFG)
    exec(compile(cfg_text, str(PV.CFG) + ' [combo jmp]', 'exec'), cfg.__dict__)
    link_edits = (PV._LINK_EDITS[0], ("PROFILE = 'd7-except-multiframe-stack-v2'", f"PROFILE = '{PROFILE}'"),
                  CB._LINK_EDITS[2])
    link = types.ModuleType('d7_except_link_combo_jmp')
    link.__file__ = str(PV.LINK)
    link.bounded, link.require = cfg.bounded, cfg.require
    exec(compile(PV._text(PV.LINK, PV.LINK_SHA256, link_edits), str(PV.LINK) + ' [combo jmp]', 'exec'), link.__dict__)
    assert link.PROFILE == PROFILE
    return link


_impl = _load()
prove, replay, bounded = _impl.prove, _impl.replay, _impl.bounded
