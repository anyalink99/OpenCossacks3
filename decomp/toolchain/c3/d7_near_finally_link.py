"""Version 1 profile of ordinary Delphi bodies whose finally handler thunk jumps back with a near `jmp`.

Delphi 7 ends a try/finally with the handler thunk `jmp System.@HandleFinally; jmp <cleanup>`. The back jump is the
2-byte short form when the cleanup is within 127 bytes before the thunk; a longer finally block (many string or
WideString clears) gets the 5-byte near form (E9 rel32). Three places of the accepted chain require the short form:
the frozen regex-62 bounds walk (`regex62_finally_thunk`) and `address_link.closed_cfg`, which both the strict proof
(`prove_body`) and the whole-image replay (`replay_link`) use to treat the instruction after `jmp @HandleFinally` as the
runtime's continuation. This module loads both SHA-pinned sources and admits a back jump of 2 or 5 bytes in exactly those
checks (regex-62: decode the two thunk instructions from up to 10 bytes, admit size 2 or 5, place the continuation after
it; closed_cfg: admit size 2 or 5 for the following jmp). The back jump must still be a direct jump to an earlier address
of the body after the checked registration, its first jump must still target @HandleFinally, and the byte proof and the
relocation replay are the pinned code. Rows proved this way carry `cfg_profile` d7-near-finally-v1 and are installed by
the dedicated-layer installer of the iteration-149 chain head (d7_case_record_copy_install).
"""
import hashlib
from pathlib import Path
import types

import d7_cmc_bounds as CMC

PROFILE = 'd7-near-finally-v1'
BOUNDS_PROFILE = 'd7-large-body-near-finally-bounds-v1'
ERRORS = ('regex62_finally_thunk',)
LINK = Path(__file__).resolve().with_name('address_link.py')
LINK_SHA256 = 'b403f64cc13eb3e5304a6797694cb50235a7c20ad7f0bcaa6f64cb9d5fdced65'
LINK_EDITS = (("                        and following.mnemonic == 'jmp' and following.size == 2\n",
               "                        and following.mnemonic == 'jmp' and following.size in (2, 5)\n"),)
BOUNDS_EDITS = (*CMC.EDITS[:2],
                ("PROFILE = 'd7-regex-bitset-finally62-v1'", f"PROFILE = '{BOUNDS_PROFILE}'"),
                *CMC.EDITS[3:],
                ("tail = list(md.disasm(raw[h-start:h-start+7], h))", "tail = list(md.disasm(raw[h-start:h-start+10], h, 2))"),
                ("tail[1].mnemonic == 'jmp' and tail[1].size == 2 and", "tail[1].mnemonic == 'jmp' and tail[1].size in (2, 5) and"),
                ("cont = h+7\n", "cont = h+5+tail[1].size\n"))


def _load(path, digest, edits, name, closed_cfg=None):
    raw = path.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == digest, f'{path.name} source changed'
    text = raw.decode('utf-8')
    for old, new in edits:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType(name)
    module.__file__ = str(path)
    exec(compile(text, str(path) + ' [near finally]', 'exec'), module.__dict__)
    if closed_cfg is not None:
        module.closed_cfg = closed_cfg
    return module


link = _load(LINK, LINK_SHA256, LINK_EDITS, 'address_link_near_finally')
_bounds = None


def bounded(pe, start, upper, handler):
    """Bounds as bitset_finally.bounded, (code, shape), with the near thunk and the near closed CFG."""
    global _bounds
    if _bounds is None:
        _bounds = _load(CMC.SOURCE, CMC.SOURCE_SHA256, BOUNDS_EDITS, 'd7_near_finally_bounds_impl')
        _bounds.closed_cfg = link.closed_cfg
        assert _bounds.PROFILE == BOUNDS_PROFILE
    return _bounds.bounded(pe, start, upper, handler)


FRAMES = Path(__file__).resolve().with_name('d7_frames_bounds_v2.py')
FRAMES_SHA256 = 'a23e3585fd0b235995f82dc29a23cd5cd076fdb547a1d1d61f1afea4fc8e08cf'
FRAMES_ERRORS = ('frames_handler_shape',)
FRAMES_EDITS = (("PROFILE = 'd7-frames-bounds-v2'", "PROFILE = 'd7-frames-bounds-near-finally-v1'"),
                ("        if h + 7 > len(raw) or raw[h] != 0xE9 or raw[h + 5] != 0xEB:\n",
                 "        near = h + 10 <= len(raw) and raw[h + 5] == 0xE9\n"
                 "        if h + 7 > len(raw) or raw[h] != 0xE9 or raw[h + 5] != 0xEB and not near:\n"),
                ("        cleanup = handler + 7 + struct.unpack_from('<b', raw, h + 6)[0]\n",
                 "        cleanup = (handler + 10 + struct.unpack_from('<i', raw, h + 6)[0] if near\n"
                 "                   else handler + 7 + struct.unpack_from('<b', raw, h + 6)[0])\n"))
_frames = None


def bounded_frames(pe, address, upper, runtimes):
    """Frame-aware bounds as d7_frames_bounds_v2.bounded with the near handler thunk and the near closed CFG
    (several try/finally frames in one body)."""
    global _frames
    if _frames is None:
        _frames = _load(FRAMES, FRAMES_SHA256, FRAMES_EDITS, 'd7_frames_bounds_near_finally_impl')
        _frames.closed_cfg = link.closed_cfg
    return _frames.bounded(pe, address, upper, runtimes)


prove_body = link.prove_body


def replay(code, va, pe, native_va, proof, allow_changes=False):
    if proof.get('cfg_profile') != PROFILE:
        raise link.LinkFailure('near_finally_profile_changed')
    return link.replay_link(code, va, pe, native_va, proof, allow_changes)
