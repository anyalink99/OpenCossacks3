"""Delphi exception frames with compiler-generated early finally transitions AND the pop form of a try-block leave:
the accepted d7-except-compiler-tail-v4 graph and proof (d7_except_emitted_tails + d7_except_link_v4, both SHA-pinned)
with exactly one more frame-unlink shape. Profile `d7-except-pop-leave-v1` (wave 13, SYNPROF; owner decision
2026-12-04 Q-SYNORD4-1 = A for SynEditHighlighter.LoadNewStyle 008A1C88; versioned prover rule as decided 2026-11-30).

Delphi 7 leaves a try block with Exit/Break/Continue by unlinking the frame and jumping to the exit path. The compiler
has two encodings of that unlink and picks one from its register state at the leave (FreeRegs):

    xor eax,eax; pop edx; pop ecx; pop ecx; mov fs:[eax],edx; jmp EXIT     (33c0 5a 59 59 648910 eb/e9)
    pop dword ptr fs:[0]; add esp,8; jmp EXIT                               (648f0500000000 83c408 eb/e9)

Both pop the frame's three dwords (the next-frame link into fs:[0], then the handler and the saved ebp) and continue at
the same forward jump. The accepted walks admit only the first form as an alternate unlink; the second one is refused as
`unrecognized_segment_access`. SynEditHighlighter.LoadNewStyle (008A1C88, Exit #7 at 008A1F22) uses the pop form after
two @TryFinallyExit calls, so only the emitted-tails walk (early finally transitions) plus this shape owns it.

Rule (one admitted shape, every other check pinned):
* exactly the 10 bytes `64 8f 05 00 00 00 00 83 c4 08` (FS segment, displacement 0, no base/index, no other prefix;
  then `add esp,8`) followed directly by a `jmp` (eb/e9) whose target lies forward inside the body bound, the same
  branch condition as the xor form;
* the pop is an alternate unlink site: an FS site that must be reached (`incomplete_frame_reachability`), that pops
  the live top frame in the frame-stack walk (`wrong_top_frame_unlink` on an empty stack) and is recorded with its
  owner frame in `alternate_unlinks`; it may not coincide with a registration, a normal unlink or an xor-form site;
* its instruction sequence (pop, add, jmp at +0/+7/+10) is a frame sequence: no edge may enter the add or the jmp
  except the fallthrough (`branch_into_frame_sequence`);
* an early @TryFinallyExit call may continue directly into such a pop (the canonical continuations of the v4 walk are
  another early call, an xor-form unlink 5 bytes later or a jmp; the xor-form test now excludes pop sites).
Frames, runtimes, handler shapes, the frame-stack walk, the catch envelopes, the detached templates, the strict paired
proof (every non-address byte compared; the pop's displacement 0 is no address field) and the replay (the whole-image
installer's path: d7_case_record_copy_install._RULES_WAVE) are the pinned v4 code. The link is the pinned
d7_except_link_v4 text with its import line removed (bounded/require come from the edited walk) and its PROFILE renamed.
Any change of a pinned source refuses at import.
"""
import hashlib
from pathlib import Path
import types

PROFILE = 'd7-except-pop-leave-v1'
C3 = Path(__file__).resolve().parent
CFG = C3 / 'd7_except_emitted_tails.py'
CFG_SHA256 = '2f56861b210a708dc658c5df6fe77df4cebd0cdafef7a8cec144558884e2d736'
LINK = C3 / 'd7_except_link_v4.py'
LINK_SHA256 = 'b5342f957e2ae9ad7a1fa96c305a2b0eee08855698bb43ab6418fe4283e07563'
POP_LEAVE = bytes.fromhex('648f050000000083c408')

_CFG_EDITS = (
    # the pop-form leave sites: exact bytes + a forward jmp inside the bound (the xor form's branch condition)
    ("    alternate={}\n",
     "    alternate={}\n"
     "    pop_leaves={}\n"
     "    for off in range(0,len(raw)-11):\n"
     "        if raw[off:off+10]!=POP_LEAVE or raw[off+10] not in (0xeb,0xe9):\n"
     "            continue\n"
     "        skip=decode(off+10)\n"
     "        require(skip.mnemonic=='jmp' and start+off+10<destination(skip)<upper,'pop_leave_branch')\n"
     "        pop_leaves[off]=destination(skip)-start\n"),
    # they join the alternate unlink sites (FS sites that pop the live top frame), never sharing another frame site
    ("    fs.update(alternate)\n",
     "    require(not fs.intersection(pop_leaves) and not set(alternate).intersection(pop_leaves),'shared_pop_leave_sites')\n"
     "    alternate.update(pop_leaves)\n"
     "    fs.update(alternate)\n"),
    # their own frame sequence: pop +0, add +7, jmp +10
    ("        start_unlink=store-5\n        offsets=(0,2,3,4,5,8)\n",
     "        start_unlink=store if store in pop_leaves else store-5\n"
     "        offsets=(0,7,10) if store in pop_leaves else (0,2,3,4,5,8)\n"),
    # an early finally transition may continue directly into a pop-form leave
    ("            require(continuation in early_calls or continuation+5 in alternate\n",
     "            require(continuation in early_calls or continuation in pop_leaves\n"
     "                    or (continuation+5 in alternate and continuation+5 not in pop_leaves)\n"),
    # the shape records the admitted sites
    ("early_finally=[early_transitions[k] for k in sorted(early_transitions)])\n",
     "early_finally=[early_transitions[k] for k in sorted(early_transitions)],\n"
     "               pop_leaves=[[off,pop_leaves[off]] for off in sorted(pop_leaves)])\n"),
)
_LINK_EDITS = (("from d7_except_emitted_tails import bounded, require\n", ""),
               ("PROFILE = 'd7-except-compiler-tail-v4'", f"PROFILE = '{PROFILE}'"))


def _text(path, digest, edits):
    raw = path.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == digest, f'{path.name} source changed'
    text = raw.decode('utf-8')
    for old, new in edits:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    return text


def cfg_text():
    """The edited walk: the pinned emitted-tails text with the pop-leave edits (nothing else)."""
    return _text(CFG, CFG_SHA256, _CFG_EDITS) + f'\n\nPOP_LEAVE = bytes.fromhex({POP_LEAVE.hex()!r})\n'


def _load():
    cfg = types.ModuleType('d7_except_cfg_pop_leave')
    cfg.__file__ = str(CFG)
    exec(compile(cfg_text(), str(CFG) + ' [pop leave]', 'exec'), cfg.__dict__)
    link = types.ModuleType('d7_except_link_pop_leave')
    link.__file__ = str(LINK)
    link.bounded, link.require = cfg.bounded, cfg.require
    exec(compile(_text(LINK, LINK_SHA256, _LINK_EDITS), str(LINK) + ' [pop leave]', 'exec'), link.__dict__)
    assert link.PROFILE == PROFILE
    return cfg, link


_cfg, _impl = _load()
prove, replay, bounded = _impl.prove, _impl.replay, _impl.bounded
