"""Version 1 profile of the dead normal unlink of a try/except whose block ends in Break/Continue/Exit:
d7-except-dead-unlink-v1, the d7-except-dead-tail-v1 graph (d7_except_cfg_v2 + d7_except_link_v2 with the procvar and
dead-tail edits; all SHA-pinned) plus exactly one more frame shape.

Delphi 7 closes a try block with the normal unlink `xor eax,eax; pop edx; pop ecx; pop ecx; mov fs:[eax],edx` and a
`jmp` over the handler to the statement after `end` (the frame's resume). When the block's last statement leaves the
block (Break, Continue or Exit), the compiler first emits that statement's own unlink + jmp and then still the normal
unlink, but without the jmp: the unlink is unreachable and its jmp is dropped. Classes.TReader.ReadRootComponent
(0042A928) has `while True do try GlobalFixupReferences; Break; except ... end`:

    0042ABA1  33c0 5a 59 59 648910  eb2d     unlink + jmp 0042ABD8 (Break; alternate unlink of this frame)
    0042ABAB  33c0 5a 59 59 648910           dead normal unlink, no jmp
    0042ABB3  e9 .. (jmp @HandleAnyException) handler thunk
    0042ABD1  e8 .. (call @DoneExcept)        completion; 0042ABD6 (jmp loop head) is the frame's resume

The pinned graph requires `unlink + jmp(2|5)` right before a catch handler (`d7_except_catch_unlink`). This module
admits, only where that shape is absent:

* the 8 bytes right before the handler thunk are exactly the unlink and the instruction right before them is a `jmp`
  of 2 or 5 bytes that ends an unlink (an alternate unlink, popped by this frame in the frame-stack walk:
  `dead_unlink_exit_owner`);
* the frame's resume is the instruction right after the first `call @DoneExcept` in linear order from the first handler
  entry (the `any` entry, or the end of the typed table); the catch-envelope checks of the pinned code then require that
  every handler path stays below it and completes there or re-raises, as for a resume taken from the jmp;
* no path reaches the dead unlink (`dead_unlink_reached`: none of its bytes was walked); its five instructions become
  body code without edges, the frame records `dead_unlink` and the `exit_store` of its exit unlink, and its fs: store
  is the one frame site the walk need not reach. Its bytes have no address field, so the strict proof compares each.

Everything else (frame shapes, runtimes, alternate unlinks, frame-stack walk, catch envelopes, the strict paired proof
and the replay that re-runs this graph on the compiled image) is the pinned code. Rows carry the exception receipt with
`cfg_profile = 'd7-except-dead-unlink-v1'`.
"""
import hashlib
from pathlib import Path
import types

HERE = Path(__file__).resolve().parent
PINS = {'d7_except_procvar_link.py': 'b5e6083599d25f75bd85d33fb75b737b88a8ca4ec355eb153aba174ef910d92e',
        'd7_except_dead_tail_link.py': '33bcb3d6184f0205afa2b23eca854cdb514dc068eebe3fbbdab7bf300afb2b6a'}
for _name, _digest in PINS.items():
    assert hashlib.sha256((HERE / _name).read_bytes()).hexdigest() == _digest, _name + ' changed'

import d7_except_procvar_link as PV  # noqa: E402  (after the pins)
import d7_except_dead_tail_link as DT  # noqa: E402

PROFILE = 'd7-except-dead-unlink-v1'
_CATCH_OLD = "            require(unlink is not None and off+14<=unlink<handler<resume<len(raw),'catch_unlink')\n"
_CATCH_NEW = ("            dead=None\n"
              "            if unlink is None:\n"
              "                unlink,resume,dead=_dead_unlink(raw,handler,decode,destination,runtimes,word,runtime)\n"
              + _CATCH_OLD)
_FRAME_OLD = "            frame=dict(role=role,registration=off,handler=handler,unlink=unlink,resume=resume,entries=entries)\n"
_FRAME_NEW = _FRAME_OLD + "            if dead is not None:frame.update(dead_unlink=True,exit_store=dead)\n"
_ADMIT_OLD = "    _admit_dead_tails(insns,occupied,runtime_calls,branches,decode,runtimes,start)\n"
_ADMIT_NEW = "    _admit_dead_unlinks(frames,insns,occupied,decode)\n" + _ADMIT_OLD
_REACH_OLD = "    require(reached_fs==fs and all(q['registration'] in insns"
_REACH_NEW = ("    require(reached_fs==fs-{f['unlink']+5 for f in frames if f.get('dead_unlink')} and all(q['registration'] in insns")
_OWNER_OLD = "    require(set(extra_owners)==set(alternate),'missing_alternate_unlink_owner')\n"
_OWNER_NEW = _OWNER_OLD + ("    require(all(extra_owners.get(f['exit_store'])==f['registration'] for f in frames if f.get('dead_unlink')),\n"
                           "            'dead_unlink_exit_owner')\n")
CFG_EDITS = PV._CFG_EDITS + ((DT._DEAD_OLD, DT._DEAD_NEW), (_CATCH_OLD, _CATCH_NEW), (_FRAME_OLD, _FRAME_NEW),
                             (_ADMIT_OLD, _ADMIT_NEW), (_REACH_OLD, _REACH_NEW), (_OWNER_OLD, _OWNER_NEW))
_HELPER = '''

def _dead_unlink(raw, handler, decode, destination, runtimes, word, runtime):
    """d7-except-dead-unlink-v1: (unlink, resume, exit_store) of a catch frame whose normal unlink right before the
    handler thunk has no jmp because the block's last statement left it (see d7_except_dead_unlink)."""
    unlink = handler - 8
    require(unlink >= 10 and raw[unlink:handler] == UNLINK, 'catch_unlink')
    exit_jmp = None
    for size in (2, 5):
        if raw[unlink - size - 8:unlink - size] == UNLINK and raw[unlink - size] == (0xeb if size == 2 else 0xe9):
            ins = decode(unlink - size)
            if ins.mnemonic == 'jmp' and ins.size == size:
                require(exit_jmp is None, 'dead_unlink_ambiguous_exit')
                exit_jmp = unlink - size
    require(exit_jmp is not None, 'catch_unlink')
    if runtime == runtimes['any']:
        at = handler + 5
    else:
        count = word(handler + 5)
        require(1 <= count <= 32, 'typed_table_count')
        at = handler + 5 + 4 + 8 * count
    resume = None
    while resume is None:
        require(at < len(raw), 'dead_unlink_resume')
        ins = decode(at)
        if (ins.mnemonic == 'call' and bytes(ins.bytes[:1]) == b'\\xe8' and ins.size == 5
                and destination(ins) == runtimes['done']):
            resume = at + 5
        at += ins.size
    return unlink, resume, exit_jmp - 3


def _admit_dead_unlinks(frames, insns, occupied, decode):
    """d7-except-dead-unlink-v1: the unreached normal unlink of such a frame as body code without edges."""
    for f in frames:
        if not f.get('dead_unlink'):
            continue
        u = f['unlink']
        require(not any(k in insns or k in occupied for k in range(u, u + 8)), 'dead_unlink_reached')
        at = u
        while at < u + 8:
            ins = decode(at)
            insns[at] = ins
            occupied.update((k, 'instruction') for k in range(at, at + ins.size))
            at += ins.size
        require(at == u + 8, 'dead_unlink_instruction_boundary')
'''


def _load():
    cfg = types.ModuleType('d7_except_cfg_dead_unlink')
    cfg.__file__ = str(PV.CFG)
    exec(compile(PV._text(PV.CFG, PV.CFG_SHA256, CFG_EDITS) + DT._HELPER + _HELPER, str(PV.CFG) + ' [dead unlink]',
                 'exec'), cfg.__dict__)
    link_edits = (PV._LINK_EDITS[0], ("PROFILE = 'd7-except-multiframe-stack-v2'", f"PROFILE = '{PROFILE}'"))
    link = types.ModuleType('d7_except_link_dead_unlink')
    link.__file__ = str(PV.LINK)
    link.bounded, link.require = cfg.bounded, cfg.require
    exec(compile(PV._text(PV.LINK, PV.LINK_SHA256, link_edits), str(PV.LINK) + ' [dead unlink]', 'exec'), link.__dict__)
    assert link.PROFILE == PROFILE
    return link


_impl = _load()
prove, replay, bounded = _impl.prove, _impl.replay, _impl.bounded
