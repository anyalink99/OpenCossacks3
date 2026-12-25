"""Delphi 7 exception frames nested inside an except handler: the accepted d7-except-combo-v1 graph (d7_except_cfg_v2 +
d7_except_link_v2 with the procvar, dead-tail and combo edits, all SHA-pinned) with one asserted text edit of the
catch-envelope check. Profile `d7-except-nested-catch-body-v1`.

The pinned walk checks every catch handler body (the code reached from the handler thunk's runtime dispatch up to the
frame's resume) and refuses a body that registers a frame of its own (`nested_catch_body`), e.g.

    try ... except
      ...
      try X.Free; except end;   // inner try/except inside the outer handler
      ...
    end;

Here a frame G is admitted inside the handler envelope of a catch frame F exactly when every offset of G
(registration, normal unlink, handler thunk, resume, catch entries / finally cleanup) lies in F's envelope
[min(F.entries), F.resume) and G.resume < F.resume. Envelopes are then checked innermost first, each with the pinned
rules unchanged (entries only through the thunk, every path ends in DoneExcept/RaiseAgain of that envelope, DoneExcept
falls into / jumps to the frame's own resume, no normal edge into the body). In F's walk:
  * the `registered_exception` edge of a nested frame's registration and the `runtime_dispatch` edges of a nested
    frame's handler thunk are followed (any other such edge still refuses `nested_catch_body`);
  * a DoneExcept call that completes a nested catch envelope (already checked in that envelope's own walk) is an
    ordinary instruction continuing to the nested resume; a nested RaiseAgain ends the path (the exception leaves F's
    handler, as for F's own RaiseAgain).
Frames, runtimes, handler shapes, the live frame-stack walk (registration pushes, unlinks of the top frame, handler
entry with the frame unwound), the coverage of every body byte, the strict paired proof (only address fields differ,
every field bound) and the replay are the pinned code.
"""
import hashlib
from pathlib import Path
import types

import d7_except_procvar_link as PV
import d7_except_dead_tail_link as DT
import d7_except_combo as CB

PROFILE = 'd7-except-nested-catch-body-v1'
HERE = Path(__file__).resolve().parent
_PINNED = {HERE / 'd7_except_procvar_link.py': 'b5e6083599d25f75bd85d33fb75b737b88a8ca4ec355eb153aba174ef910d92e',
           HERE / 'd7_except_dead_tail_link.py': '33bcb3d6184f0205afa2b23eca854cdb514dc068eebe3fbbdab7bf300afb2b6a',
           HERE / 'd7_except_combo.py': 'd8ba5795fc9eb7105f225e6625c4ad41d82b90c09c1bc77b78aa87c8baca2f87'}

_OLD = (
    "    used_runtime=set()\n"
    "    for f in frames:\n"
    "        if f['role']=='finally':\n"
    "            continue\n"
    "        handler=f['handler']\n"
    "        begin=min(f['entries'])\n"
    "        resume=f['resume']\n"
    "        reachable=set()\n"
    "        reverse=defaultdict(set)\n"
    "        live=deque(f['entries'])\n"
    "        finished=set()\n"
    "        while live:\n"
    "            off=live.popleft()\n"
    "            if off in reachable:continue\n"
    "            require(begin<=off<resume,'catch_exit_without_runtime')\n"
    "            reachable.add(off)\n"
    "            if off in runtime_calls:\n"
)
_NEW = (
    "    used_runtime=set()\n"
    "    nested_in,catch_reach=_nested_frames(frames),{}\n"
    "    for f in sorted(frames,key=lambda q:(q['resume']-min(q['entries']),q['registration'])):\n"
    "        if f['role']=='finally':\n"
    "            continue\n"
    "        handler=f['handler']\n"
    "        begin=min(f['entries'])\n"
    "        resume=f['resume']\n"
    "        inner=nested_in[f['registration']]\n"
    "        inner_reg={g['registration'] for g in inner}\n"
    "        inner_handler={g['handler'] for g in inner}\n"
    "        inner_done=set()\n"
    "        for g in inner:\n"
    "            if g['role']!='finally':\n"
    "                inner_done.update(o for o in catch_reach[g['registration']] if runtime_calls.get(o)=='done')\n"
    "        reachable=set()\n"
    "        reverse=defaultdict(set)\n"
    "        live=deque(f['entries'])\n"
    "        finished=set()\n"
    "        while live:\n"
    "            off=live.popleft()\n"
    "            if off in reachable:continue\n"
    "            require(begin<=off<resume,'catch_exit_without_runtime')\n"
    "            reachable.add(off)\n"
    "            if off in runtime_calls and off not in inner_done:\n"
)
_OLD2 = ("                require(role not in ('registered_exception','runtime_dispatch'),'nested_catch_body')\n")
_NEW2 = ("                require(role not in ('registered_exception','runtime_dispatch')\n"
         "                        or (role=='registered_exception' and off in inner_reg)\n"
         "                        or (role=='runtime_dispatch' and off in inner_handler),'nested_catch_body')\n")
_OLD3 = ("        require(good==reachable,'catch_path_without_completion')\n")
_NEW3 = ("        require(good==reachable,'catch_path_without_completion')\n"
         "        catch_reach[f['registration']]=reachable\n")
_OLD4 = ("               frame_states=frame_states,combo=dict(")
_NEW4 = ("               frame_states=frame_states,nested_frames=sorted([f['registration'],sorted(g['registration']\n"
         "               for g in gs)] for f in frames for gs in [nested_in.get(f['registration'],())] if gs),combo=dict(")
_OLD5 = ("    require(used_runtime==set(runtime_calls),'unscoped_catch_runtime')\n")
_NEW5 = ("    require(used_runtime==set(runtime_calls),'unscoped_catch_runtime')\n"
         "    require(any(nested_in.values()),'nested_frame_required')\n")

_HELPER = '''


def _frame_offsets(g):
    """Every body offset a frame owns (d7-except-nested-catch-body-v1)."""
    keys = [g['registration'], g['unlink'], g['handler'], g['resume'], *g['entries']]
    if g['role'] == 'finally':
        keys.append(g['cleanup'])
    return keys


def _nested_frames(frames):
    """{catch frame registration: [frames G wholly inside its handler envelope [min(entries), resume)]} (finally
    frames map to []). G nested in F: every offset of G in the envelope and G's resume before F's resume."""
    out = {}
    for f in frames:
        inner = []
        if f['role'] != 'finally':
            begin, resume = min(f['entries']), f['resume']
            for g in frames:
                if g is f:
                    continue
                offs = _frame_offsets(g)
                inside = [begin <= o < resume for o in offs]
                require(all(inside) or not any(inside), 'nested_frame_crosses_catch_envelope')
                if all(inside):
                    require(g['resume'] < resume, 'nested_frame_resume')
                    inner.append(g)
        out[f['registration']] = inner
    return out
'''

_LINK_EDITS = (PV._LINK_EDITS[0], ("PROFILE = 'd7-except-multiframe-stack-v2'", f"PROFILE = '{PROFILE}'"),
               CB._LINK_EDITS[2])


def _cfg_text():
    for path, digest in _PINNED.items():
        assert hashlib.sha256(path.read_bytes()).hexdigest() == digest, f'{path.name} source changed'
    text = PV._text(PV.CFG, PV.CFG_SHA256, PV._CFG_EDITS + ((DT._DEAD_OLD, DT._DEAD_NEW),) + CB._CFG_EDITS)
    text += DT._HELPER + CB._HELPER
    for old, new in ((_OLD, _NEW), (_OLD2, _NEW2), (_OLD3, _NEW3), (_OLD4, _NEW4), (_OLD5, _NEW5)):
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    return text + _HELPER


def _load():
    cfg = types.ModuleType('d7_except_cfg_nested_catch')
    cfg.__file__ = str(PV.CFG)
    exec(compile(_cfg_text(), str(PV.CFG) + ' [nested-catch]', 'exec'), cfg.__dict__)
    link = types.ModuleType('d7_except_link_nested_catch')
    link.__file__ = str(PV.LINK)
    link.bounded, link.require = cfg.bounded, cfg.require
    exec(compile(PV._text(PV.LINK, PV.LINK_SHA256, _LINK_EDITS), str(PV.LINK) + ' [nested-catch]', 'exec'),
         link.__dict__)
    assert link.PROFILE == PROFILE
    return link


_impl = _load()
prove, replay, bounded = _impl.prove, _impl.replay, _impl.bounded
