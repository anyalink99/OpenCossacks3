"""Version 1 guarded dense-case tables in bodies with inline record copies and no finally frame: the accepted d7_case_link profile with
`movsd`/`rep movsd`/`movsb` admitted as copy instructions.

`d7_case_link` (d7-guarded-dense-case-v1) admits only the ordinary integer and x87 opcode sets, so a case body that
assigns a record (`F := G.R`, compiled as `rep movsd` or `movsd`... `movsb` with es:/ds: string operands) is refused
although the regex-62 ordinary walk admits the same copies (d7_case_copy_link covers such copies only inside a
finally envelope). This module loads the SHA-pinned d7_case_link source,
admits exactly those three copy encodings (and exempts only them from the segment-operand check, as the regex-62 walk
does), names the profile `d7-guarded-dense-case-record-copy-v1`, and changes nothing else: tables, guards, coverage,
relocations, the strict proof and the replay are the accepted code itself.
"""
import hashlib
from pathlib import Path
import types

PROFILE = 'd7-guarded-dense-case-record-copy-v1'
SOURCE = Path(__file__).resolve().parent / 'd7_case_link.py'
SOURCE_SHA256 = '10db449806cff31d7dd39e8120058beaade08d73fb747ce577f7d7927df13a58'
EDITS = (("PROFILE='d7-guarded-dense-case-v1'\n",
          "PROFILE='d7-guarded-dense-case-record-copy-v1'\nCOPY=frozenset([('movsd',b'\\xa5'),('rep movsd',b'\\xf3\\xa5'),('movsb',b'\\xa4')])\n"),
         ("  if i.mnemonic not in RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS:raise a.LinkFailure('case_opcode',i.mnemonic)\n"
          "  if any(op.type==X86_OP_MEM and op.mem.segment for op in i.operands):\n",
          "  copy=(i.mnemonic,bytes(i.bytes)) in COPY\n"
          "  if i.mnemonic not in RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS and not copy:raise a.LinkFailure('case_opcode',i.mnemonic)\n"
          "  if any(op.type==X86_OP_MEM and op.mem.segment for op in i.operands) and not copy:\n"))


def _load():
    raw = SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SOURCE_SHA256, 'd7_case_link source changed'
    text = raw.decode('utf-8')
    for old, new in EDITS:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType('d7_case_record_copy_impl')
    module.__file__ = str(SOURCE)
    exec(compile(text, str(SOURCE) + ' [copy]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = _load()
bounded, prove, replay = _impl.bounded, _impl.prove, _impl.replay
