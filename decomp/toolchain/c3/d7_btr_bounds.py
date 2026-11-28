"""Version 1 bounds of ordinary Delphi bodies that use `btr` (Exclude on a set): the cmc bounds with `btr` admitted.

Delphi 7 compiles `Exclude(S, E)` on a set held in memory or a register as `btr`. The frozen regex-62 walk admits the
bit-test instructions `bt` and `bts` (its EXTRA set) but not `btr`, so such bodies fail with `regex62_opcode` although
every byte is compiled. `btr` resets one bit of its destination operand: it has no control flow and no relocation of its
own (a memory operand is an ordinary field the proof binds like any other). This module loads the frozen source,
verifies its SHA-256, applies exactly the edits of d7_cmc_bounds and adds `btr` to EXTRA, as profile
`d7-large-body-btr-bounds-v1`. Every other requirement and the byte proof are the frozen code. Only the round's bounds
step uses it; installed rows replay as ordinary bodies.
"""
import hashlib
import types

import d7_cmc_bounds as CMC

PROFILE = 'd7-large-body-btr-bounds-v1'
ERRORS = ('regex62_opcode',)
SOURCE, SOURCE_SHA256 = CMC.SOURCE, CMC.SOURCE_SHA256
EDITS = (*CMC.EDITS[:2],
         ("PROFILE = 'd7-regex-bitset-finally62-v1'", f"PROFILE = '{PROFILE}'"),
         *CMC.EDITS[3:-1],
         ("EXTRA = frozenset({'bt', 'bts'})", "EXTRA = frozenset({'bt', 'bts', 'cmc', 'btr'})"))


def _load():
    raw = SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SOURCE_SHA256, 'frozen regex-62 source changed'
    text = raw.decode('utf-8')
    for old, new in EDITS:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType('d7_btr_bounds_impl')
    module.__file__ = str(SOURCE)
    exec(compile(text, str(SOURCE) + ' [btr bounds]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = None


def bounded(pe, start, upper, handler):
    """Same result shape as bitset_finally.bounded: (code, shape)."""
    global _impl
    if _impl is None:
        _impl = _load()
    return _impl.bounded(pe, start, upper, handler)
