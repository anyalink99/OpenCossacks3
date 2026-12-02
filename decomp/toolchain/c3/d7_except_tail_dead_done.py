"""Delphi exception frames with compiler-generated early finally transitions AND the compiler's unreachable DoneExcept
completion after a handler that leaves with Break/Exit: the accepted d7-except-compiler-tail-v4 graph and proof
(d7_except_emitted_tails + d7_except_link_v4, both SHA-pinned) with exactly the dead-tail admission of the accepted
d7-except-dead-tail-v1 (d7_except_dead_tail_link._DEAD_OLD -> _DEAD_NEW and _HELPER, SHA-pinned). Profile
`d7-except-compiler-tail-dead-done-v1` (wave 10, CODEB design, TOOLS2 integration; owner decision 2026-11-30: versioned
prover rules).

Why a composition: TDSManager.Compile (00534F30) leaves its user try/finally with Exit in the header part (`call
@TryFinallyExit; jmp`, an early finally transition: only the emitted-tails/v3 walks pop the finally frame there; the
cfg_v2 walk of the dead-tail profile keeps the user frame on the stack and refuses with `wrong_top_frame_unlink` at the
string finally's unlink), and its try/except handler ends with Break (`call @DoneExcept; jmp <exit>; call @DoneExcept`,
the second call unreachable: the emitted-tails walk leaves those 5 bytes unowned and refuses with
`unowned_body_bytes`). No accepted walk owns both; neither admission is new.

Rule (no new admission): the walk is the pinned d7_except_emitted_tails text with one edit, the dead-tail module's own
`_DEAD_OLD -> _DEAD_NEW` (a call of `_admit_dead_tails` right before the walk's final ownership check) and its
`_HELPER` appended verbatim. After the walk, an unowned gap is admitted only in the dead-tail profile's two shapes: a
`call` to the identified DoneExcept runtime whose predecessor is a `jmp` that itself follows a reached DoneExcept call,
or a direct `jmp` to a reached instruction at the end of a guarded jump table. The admitted instruction becomes body code
(its rel32 is an ordinary branch field of the strict proof, bound like every runtime call); no edge enters it and the
catch-envelope checks keep their reached set. The link is the pinned d7_except_link_v4 text with only its import line
removed (bounded/require come from the edited walk) and its PROFILE renamed. Frames, runtimes, handler shapes, the
frame-stack walk, the catch envelopes, the strict paired proof (every non-address byte compared) and the replay (the
whole-image installer's path: d7_case_record_copy_install._RULES_WAVE) are the pinned v4 code. Any change of a pinned
source refuses at import.
"""
import hashlib
from pathlib import Path
import types

PROFILE = 'd7-except-compiler-tail-dead-done-v1'
C3 = Path(__file__).resolve().parent
CFG = C3 / 'd7_except_emitted_tails.py'
CFG_SHA256 = '2f56861b210a708dc658c5df6fe77df4cebd0cdafef7a8cec144558884e2d736'
LINK = C3 / 'd7_except_link_v4.py'
LINK_SHA256 = 'b5342f957e2ae9ad7a1fa96c305a2b0eee08855698bb43ab6418fe4283e07563'
DEAD = C3 / 'd7_except_dead_tail_link.py'
DEAD_SHA256 = '33bcb3d6184f0205afa2b23eca854cdb514dc068eebe3fbbdab7bf300afb2b6a'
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


def _dead_tail():
    """The accepted dead-tail module (its _DEAD_OLD/_DEAD_NEW/_HELPER texts): the imported file itself is SHA-pinned."""
    import d7_except_dead_tail_link as DT
    assert hashlib.sha256(Path(DT.__file__).read_bytes()).hexdigest() == DEAD_SHA256, 'dead tail source changed'
    return DT


def cfg_text():
    """The edited walk: the pinned emitted-tails text with the dead-tail edit and helper (nothing else)."""
    DT = _dead_tail()
    return _text(CFG, CFG_SHA256, ((DT._DEAD_OLD, DT._DEAD_NEW),)) + DT._HELPER


def _load():
    cfg = types.ModuleType('d7_except_cfg_tail_dead_done')
    cfg.__file__ = str(CFG)
    exec(compile(cfg_text(), str(CFG) + ' [dead done]', 'exec'), cfg.__dict__)
    link = types.ModuleType('d7_except_link_tail_dead_done')
    link.__file__ = str(LINK)
    link.bounded, link.require = cfg.bounded, cfg.require
    exec(compile(_text(LINK, LINK_SHA256, _LINK_EDITS), str(LINK) + ' [dead done]', 'exec'), link.__dict__)
    assert link.PROFILE == PROFILE
    return cfg, link


_cfg, _impl = _load()
prove, replay, bounded = _impl.prove, _impl.replay, _impl.bounded
