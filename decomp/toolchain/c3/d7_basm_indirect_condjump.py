"""Version 1 profile of hand-written BASM bodies with indirect control flow and conditional jumps into other routines:
d7-basm-indirect-v1 (d7_basm_indirect_link, SHA-pinned) composed with the conditional external jump admission of
d7-basm-condjump-bounds-v1 (d7_basm_condjump_bounds, SHA-pinned).

SysUtils.FormatBuf / WideFormatBuf dispatch their format letters through an asm jump table (`JMP @Table[ECX*4]`, the
construct of d7-basm-indirect-v1) and leave the routine through conditional jumps into other routines' entries
(`JE CvtInt`, `JZ CvtInt64`, ...: the construct of d7-basm-condjump-bounds-v1). Each rule alone refuses them: the
indirect profile is the d7_case_link walk, which refuses every conditional jump whose target lies outside the body
(`case_external_condition`), and the condjump profile is the regex-62 walk, which has no jump tables.

This module takes the text d7_basm_indirect_link executes (the SHA-pinned d7_case_link source with its asserted edits
and helper) and makes exactly two more asserted edits:

* the profile name `d7-basm-indirect-condjump-v1`;
* the one line that refuses an external conditional jump admits it when the mnemonic is one of the conditional jumps
  of d7_basm_condjump_bounds (ja/jae/jb/jbe/je/jne/jg/jge/jl/jle/jo/jno/js/jns/jp/jnp; never loop/jecxz/jcxz) and the
  target lies in an executable section of the same image (d7_basm_condjump_bounds._executable: a routine, not data).
  The target is not walked; the fall-through is. Its rel8/rel32 is an ordinary relative branch field of the case
  link's strict proof, bound to the native target by a pinned symbol binding exactly like a tail `jmp` or a `call`
  (unbound or differently bound: `unresolved_address_identity`).

Everything else (closed walk, table cells, padding, coverage of every byte, field-by-field proof with
`non_address_bytes_differ`, the shape-checked replay) is d7_basm_indirect_link's. Rows carry the case-style receipt
(compiled_case_shape) with `cfg_profile = 'd7-basm-indirect-condjump-v1'` and replay through this module's `replay`.
"""
import hashlib
from pathlib import Path
import types

HERE = Path(__file__).resolve().parent
PINS = {
    'd7_basm_indirect_link.py': 'a73cb80d3813a47290c818471d3e00177f9be28d79a8bb30798df2cac866f054',
    'd7_basm_condjump_bounds.py': '1075b35be78e76b96d9a021f8f740e8a6fdb09a168683c5d19505221566dab51',
}
for _name, _digest in PINS.items():
    assert hashlib.sha256((HERE / _name).read_bytes()).hexdigest() == _digest, _name + ' changed'

import d7_basm_indirect_link as BI  # noqa: E402  (after the pins)
import d7_basm_condjump_bounds as CJ  # noqa: E402

PROFILE = 'd7-basm-indirect-condjump-v1'
_CONDITION_OLD = "    elif jump and i.mnemonic!='jmp':raise a.LinkFailure('case_external_condition')\n"
_CONDITION_NEW = ("    elif jump and i.mnemonic!='jmp' and not (i.mnemonic in CONDJUMP and _executable(pe,target)):"
                  "raise a.LinkFailure('case_external_condition')\n")
EDITS = BI.EDITS + (
    (f"PROFILE='{BI.PROFILE}'\n", f"PROFILE='{PROFILE}'\n"),
    (_CONDITION_OLD, _CONDITION_NEW),
)


def _load():
    raw = BI.SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == BI.SOURCE_SHA256, 'd7_case_link source changed'
    text = raw.decode('utf-8')
    for old, new in EDITS:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType('d7_basm_indirect_condjump_impl')
    module.__file__ = str(BI.SOURCE)
    module.BASM_OPCODES, module.BASM_STRING = BI.OPCODES, BI.STRING
    module.CONDJUMP, module._executable = CJ.CONDITIONAL, CJ._executable
    exec(compile(text + BI._HELPER, str(BI.SOURCE) + ' [basm indirect condjump]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = _load()
bounded, prove, replay = _impl.bounded, _impl.prove, _impl.replay
