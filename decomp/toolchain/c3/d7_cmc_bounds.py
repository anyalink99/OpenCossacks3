"""Version 1 bounds of ordinary Delphi bodies that use `cmc`: the large-body bounds (d7_large_bounds) with `cmc` admitted.

Delphi 7 compiles a Boolean-to-ByteBool comparison and some `not B` / carry idioms as `cmp ..; cmc; sbb eax, eax`.
The frozen regex-62 walk (`decomp/experiments/regex-62/bitset_finally.py`) admits only its integer/x87 opcode set plus
the EXTRA set {bt, bts}, so such bodies fail with `regex62_opcode` although every byte is compiled. `cmc` complements the
carry flag: no operands, no memory access, no control flow, no relocation. This module loads the frozen source, verifies
its SHA-256, applies exactly the edits of d7_large_bounds (resource limits, movsb copy tail) and adds `cmc` to EXTRA, and
runs it as profile `d7-large-body-cmc-bounds-v1`. Every other requirement (closed CFG, finally frame shape, segment
accesses, owned bytes, relocated image immediates) is the frozen code itself; the unchanged prove_body still compares
every byte. Only the round's bounds step uses it; the installed row is an ordinary relocation-replayed body.
"""
import hashlib
from pathlib import Path
import types

import d7_large_bounds as LARGE

PROFILE = 'd7-large-body-cmc-bounds-v1'
ERRORS = ('regex62_opcode',)
SOURCE = LARGE.SOURCE
SOURCE_SHA256 = LARGE.SOURCE_SHA256
EDITS = (*LARGE.LIMITS[:2],
         ("PROFILE = 'd7-regex-bitset-finally62-v1'", "PROFILE = 'd7-large-body-cmc-bounds-v1'"),
         LARGE.LIMITS[3],
         ("EXTRA = frozenset({'bt', 'bts'})", "EXTRA = frozenset({'bt', 'bts', 'cmc'})"))


def _load():
    raw = SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SOURCE_SHA256, 'frozen regex-62 source changed'
    text = raw.decode('utf-8')
    for old, new in EDITS:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType('d7_cmc_bounds_impl')
    module.__file__ = str(SOURCE)
    exec(compile(text, str(SOURCE) + ' [cmc bounds]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = None


def bounded(pe, start, upper, handler):
    """Same result shape as bitset_finally.bounded: (code, shape)."""
    global _impl
    if _impl is None:
        _impl = _load()
    return _impl.bounded(pe, start, upper, handler)
