"""Version 3 frame-aware bounds: d7_frames_bounds_v2 (SHA-pinned, frozen by earlier rounds) with the constructor-flag
window widened from the first 24 to the first 64 bytes.

v2 recognizes a constructor (whose `pop dword ptr fs:[0]` after the AfterConstruction call removes the constructor's
own frame) only when `test dl,dl` lies in the body's first 24 bytes. A constructor with many managed locals zeroes them
in a loop first (`mov ecx,N; push 0; push 0; dec ecx; jne`), which moves the flag test past that window, so the pop is
refused (`unrecognized_segment_reference`). This module loads the pinned v2 text, widens only that window, and names
the profile `d7-frames-bounds-v3`; the pop must still follow a direct call, and everything else is v2.
"""
import hashlib
from pathlib import Path
import types

PROFILE = 'd7-frames-bounds-v3'
V2 = Path(__file__).resolve().with_name('d7_frames_bounds_v2.py')
V2_SHA256 = 'a23e3585fd0b235995f82dc29a23cd5cd076fdb547a1d1d61f1afea4fc8e08cf'
EDITS = ((r"    constructor = raw.find(b'\x84\xd2', 0, 24) >= 0" + "\n", r"    constructor = raw.find(b'\x84\xd2', 0, 64) >= 0" + "\n"),
         ("PROFILE = 'd7-frames-bounds-v2'", f"PROFILE = '{PROFILE}'"))


def _load():
    raw = V2.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == V2_SHA256, 'd7_frames_bounds_v2 source changed'
    text = raw.decode('utf-8')
    for old, new in EDITS:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType('d7_frames_bounds_v3_impl')
    module.__file__ = str(V2)
    exec(compile(text, str(V2) + ' [v3]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = _load()
bounded, PROFILE = _impl.bounded, _impl.PROFILE
