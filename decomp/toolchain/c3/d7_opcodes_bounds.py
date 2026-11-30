"""Version 1 bounds of ordinary (and BASM) bodies with the d7_opcodes instructions: d7_basm_bounds (the frozen regex-62
walk with the large/cmc/btr/basm edits) plus the exact instruction rule of d7_opcodes.

d7_basm_bounds admits the assembler's instruction set but not `int3` (`asm int 3 end` in a Pascal routine, e.g. a debug
unit's breakpoint helper), so such bodies fail with `regex62_opcode` although every byte is compiled. This module loads
the frozen source (SHA-256 checked), applies exactly the edits of d7_basm_bounds and one more: an instruction outside
the walk's opcode set is admitted only when d7_opcodes.admit accepts it (exact encodings: `int3` is the one-byte CC,
`fnclex` DB E2, bit tests and SSE logic operations without segment override, absolute memory operands relocated; no
branch). int3 falls through like any non-branching instruction (closed_cfg treats it so), its successor is walked.

The profile is `d7-basm-opcodes-v1`. Every other requirement (finally frame shape, segment accesses, closed CFG, owned
bytes, relocated image immediates) is the frozen code; the unchanged prove_body compares every byte. Only the bounds
step uses it; installed rows replay as ordinary bodies (address_link.replay_link).
"""
import hashlib
import types

import d7_basm_bounds as BASM
import d7_opcodes as OPC

PROFILE = 'd7-basm-opcodes-v1'
ERRORS = ('regex62_opcode',)
SOURCE, SOURCE_SHA256 = BASM.SOURCE, BASM.SOURCE_SHA256
_OPCODE = "        require(q.mnemonic in RECOVERY_INTEGER_OPS | RECOVERY_X87_OPS | EXTRA or copy, 'opcode')\n"
EDITS = tuple((o, n.replace(repr(BASM.PROFILE), repr(PROFILE))) for o, n in BASM.EDITS) + (
    (_OPCODE, _OPCODE.replace("or copy, 'opcode')", "or copy or bool(_OPC.admit(q, relocs)), 'opcode')")),)


def _load():
    raw = SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SOURCE_SHA256, 'frozen regex-62 source changed'
    text = raw.decode('utf-8')
    for old, new in EDITS:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType('d7_opcodes_bounds_impl')
    module.__file__ = str(SOURCE)
    module.BASM_EXTRA, module.BASM_STRING, module._OPC = BASM.BASM, frozenset(BASM._STRING), OPC
    exec(compile(text, str(SOURCE) + ' [opcodes bounds]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = None


def bounded(pe, start, upper, handler):
    """Same result shape as bitset_finally.bounded: (code, shape)."""
    global _impl
    if _impl is None:
        _impl = _load()
    return _impl.bounded(pe, start, upper, handler)
