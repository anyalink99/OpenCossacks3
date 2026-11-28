"""Version 2 of the guarded two-level case profile: d7_case_byte_link (d7-guarded-two-level-case-v1, frozen by round 172)
with the dead `jmp` after a jump table admitted.

Delphi 7 ends a case statement without `else` that is followed by more code with a direct `jmp` to the statement after
the case, emitted right after the jump table although no path reaches it (the guard's `ja` goes there directly). Both
images carry that jmp, and v1 refuses the body with `case_unowned_gap`. This module loads the SHA-pinned v1 module text,
applies exactly one more edit to the d7_case_link source it builds (a direct jmp right after a table, whose target is an
instruction of the body, becomes code of the body: the coverage map and the strict proof own its bytes), and names the
profile `d7-guarded-two-level-case-v2`. Tables, guards, byte tables, coverage, relocations, the strict proof and the
replay are otherwise v1 itself.
"""
import hashlib
from pathlib import Path
import types

PROFILE = 'd7-guarded-two-level-case-v2'
V1 = Path(__file__).resolve().with_name('d7_case_byte_link.py')
V1_SHA256 = 'e5eb82c17985331e9b1fa23f3045db1593becb64de41d5a97d2d2b73c2c7d4a3'
_DEAD_OLD = " if not tables:raise a.LinkFailure('case_table_required')\n"
_DEAD_NEW = (" if not tables:raise a.LinkFailure('case_table_required')\n"
             " for t0,t in sorted(tables.items()):\n"
             "  after=t0+4*t['count']\n"
             "  if after in seen or after>=upper:continue\n"
             "  j=next(md.disasm(raw[after-start:],after,count=1),None)\n"
             "  if j is None or j.mnemonic!='jmp' or j.operands[0].type!=X86_OP_IMM or after+j.size>upper:continue\n"
             "  dst=j.operands[0].imm&0xffffffff\n"
             "  if dst in seen:seen[after]=j;edges.append((after,dst))\n")


def _load():
    raw = V1.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == V1_SHA256, 'd7_case_byte_link (v1) source changed'
    v1 = types.ModuleType('d7_case_byte_v1_text')
    v1.__file__ = str(V1)
    # run v1 up to its EDITS table only (not its _load), then extend the table with the dead-jmp edit
    head = raw.decode('utf-8').split('\ndef _load():', 1)[0]
    exec(compile(head, str(V1) + ' [v1 edits]', 'exec'), v1.__dict__)
    assert v1.PROFILE == 'd7-guarded-two-level-case-v1'
    edits = [(o, n.replace("PROFILE='d7-guarded-two-level-case-v1'", f"PROFILE='{PROFILE}'")) for o, n in v1.EDITS]
    edits.append((_DEAD_OLD, _DEAD_NEW))
    src = v1.SOURCE.read_bytes()
    assert hashlib.sha256(src).hexdigest() == v1.SOURCE_SHA256, 'd7_case_link source changed'
    text = src.decode('utf-8')
    for old, new in edits:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType('d7_case_byte_v2_impl')
    module.__file__ = str(v1.SOURCE)
    exec(compile(text, str(v1.SOURCE) + ' [two-level v2]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = _load()
bounded, prove, replay = _impl.bounded, _impl.prove, _impl.replay
