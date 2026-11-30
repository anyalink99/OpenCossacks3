"""Version 1 guarded case tables (also inside a finally frame) with the d7_opcodes instructions: d7-guarded-case-finally-v1
(d7_case_finally_link: the SHA-pinned d7_case_link source with the d7_case_byte_link v1 edits, the v2 dead-jmp edit and
the table-aware finally discovery of the pinned seh_supplement/recovery_seh) plus the exact instruction rule of
d7_opcodes.

The case walk admits the recovery integer/x87 set, the copies movsd/rep movsd/movsb, `cmc` and `bts`/`btr`; `bt`
(`c in LeadBytes`, SysUtils.DateTimeToString's AppendFormat), `movsw`, `rep movsb`, `fnclex`, `int3` and SSE logic
operations in a case body fail with `case_opcode` although both images carry the same bytes. This module applies the
case-finally edits and exactly two more:

* an instruction outside the walk's set is admitted only when d7_opcodes.admit accepts it (exact encodings, no branch,
  only the prefixes its encoding needs, no segment override, absolute memory operands with a HIGHLOW relocation, which
  the strict proof binds like any global operand);
* the exact string moves of d7_opcodes.STRING have implicit es:/ds: operands (the flat data segment), beside the
  pinned copy set; any other segment access is still only the recognized finally frame's FS instructions.

The profile is `d7-guarded-case-opcodes-v1`. Tables, guards, byte tables, coverage, the finally frame, relocations, the
strict proof and the replay (which re-runs this walk on the compiled image) are the pinned code.
"""
import hashlib
import types

import d7_case_byte_link_v2 as V2
import d7_case_finally_link as CF
import d7_opcodes as OPC

PROFILE = 'd7-guarded-case-opcodes-v1'
_OPCODE_OLD = "and not copy and i.mnemonic not in SETBITS:raise a.LinkFailure('case_opcode'"
_OPCODE_NEW = "and not copy and i.mnemonic not in SETBITS and not _OPC.admit(i,relocs):raise a.LinkFailure('case_opcode'"
_SEGMENT_OLD = "  if any(op.type==X86_OP_MEM and op.mem.segment for op in i.operands) and not copy:\n"
_SEGMENT_NEW = "  if any(op.type==X86_OP_MEM and op.mem.segment for op in i.operands) and not copy and not _OPC.string_move(i):\n"


def _load():
    raw = V2.V1.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == V2.V1_SHA256, 'd7_case_byte_link (v1) source changed'
    v1 = types.ModuleType('d7_case_byte_v1_text_o')
    v1.__file__ = str(V2.V1)
    exec(compile(raw.decode('utf-8').split('\ndef _load():', 1)[0], str(V2.V1) + ' [v1 edits]', 'exec'), v1.__dict__)
    edits = [(o, n.replace("PROFILE='d7-guarded-two-level-case-v1'", f"PROFILE='{PROFILE}'")) for o, n in v1.EDITS]
    edits += [(V2._DEAD_OLD, V2._DEAD_NEW), (_OPCODE_OLD, _OPCODE_NEW), (_SEGMENT_OLD, _SEGMENT_NEW)]
    src = v1.SOURCE.read_bytes()
    assert hashlib.sha256(src).hexdigest() == v1.SOURCE_SHA256, 'd7_case_link source changed'
    text = src.decode('utf-8')
    for old, new in edits:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType('d7_case_opcodes_impl')
    module.__file__ = str(v1.SOURCE)
    module._OPC = OPC
    exec(compile(text, str(v1.SOURCE) + ' [case opcodes]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    module.finally_layout = CF._frames()  # the table-aware finally discovery of d7-guarded-case-finally-v1
    return module


_impl = _load()
bounded, prove, replay = _impl.bounded, _impl.prove, _impl.replay
