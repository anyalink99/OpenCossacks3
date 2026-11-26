"""Version 1 bounds of very large ordinary Delphi bodies: the frozen regex-62 bit-set/finally proof, unchanged except for
its two resource limits.

`decomp/experiments/regex-62/bitset_finally.py` caps a body at 8192 bytes and its CFG walk at 4096 instructions. Both are
resource limits of the walk, not conditions of the proof: a few game routines (x87 animation and terrain code, 22-25 KB)
exceed them although every instruction is ordinary. This module loads the frozen source, verifies its SHA-256, replaces
exactly those two bounds (65536 bytes, 32768 instructions), admits the one-byte tail `movsb` of an inline record copy
(`movsd`... `movsb`, a record size not divisible by 4; the copy shape of the accepted save-replay-13 copy bounds) beside the
frozen `movsd`/`rep movsd`, and runs it as profile `d7-large-body-bounds-v1`. Every other requirement (opcode set, single finally frame shape, segment accesses, closed CFG,
owned bytes, relocated image immediates) is the frozen code itself; the unchanged prove_body still compares every byte.
"""
import hashlib
from pathlib import Path
import types

PROFILE = 'd7-large-body-bounds-v1'
# failures of the frozen walk this profile is used for (callers fall back only on these)
ERRORS = ('regex62_MAP_bound', 'regex62_CFG_bound', 'regex62_opcode')
SOURCE = Path(__file__).resolve().parents[2] / 'experiments/regex-62/bitset_finally.py'
SOURCE_SHA256 = '7a48c5e74e18f8b85d52842f22c3366e5fd8674ae655117adac005e0d19b8987'
LIMITS = (("require(start < upper <= start + 8192, 'MAP_bound')", "require(start < upper <= start + 65536, 'MAP_bound')"),
          ("require(start <= at < upper and len(seen) < 4096, 'CFG_bound')", "require(start <= at < upper and len(seen) < 32768, 'CFG_bound')"),
          ("PROFILE = 'd7-regex-bitset-finally62-v1'", "PROFILE = 'd7-large-body-bounds-v1'"),
          (r"[('movsd', b'\xa5'), ('rep movsd', b'\xf3\xa5')]", r"[('movsd', b'\xa5'), ('rep movsd', b'\xf3\xa5'), ('movsb', b'\xa4')]"))


def _load():
    raw = SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SOURCE_SHA256, 'frozen regex-62 source changed'
    text = raw.decode('utf-8')
    for old, new in LIMITS:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType('d7_large_bounds_impl')
    module.__file__ = str(SOURCE)
    exec(compile(text, str(SOURCE) + ' [large bounds]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = None


def bounded(pe, start, upper, handler):
    """Same result shape as bitset_finally.bounded: (code, shape)."""
    global _impl
    if _impl is None:
        _impl = _load()
    return _impl.bounded(pe, start, upper, handler)
