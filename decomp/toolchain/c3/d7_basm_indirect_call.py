"""Version 1 profile of hand-written BASM bodies whose only indirect transfers are calls and which push the address of
one of their own labels: d7-basm-indirect-call-v1, on d7-basm-indirect-condjump-v1 (d7_basm_indirect_condjump, itself
d7_basm_indirect_link on the SHA-pinned d7_case_link, with the conditional external jumps of d7_basm_condjump_bounds).

System._ExceptionHandler (Delphi 7.1, 00404EB8) is hand-written assembler that calls the language exception hook and
ExceptProc through registers (`CALL EDX`, `CALL ECX`), calls RtlUnwind through a procedure variable
(`CALL RtlUnwindProc` = `call dword ptr [abs]`), leaves through `JE _RunError`-style conditional jumps into other
routines and pushes the address of its own label as RtlUnwind's target IP (`PUSH offset @@returnAddress`). Every byte
compiles identically, but the walks refuse it: the accepted walks have no register calls
(`regex62_indirect_jump_or_call`), d7-basm-indirect-v1 / -condjump-v1 require a jump table or a computed jump
(`basm_indirect_required`) and refuse any relocated operand into the body other than a table base
(`basm_internal_address_operand`), because a computed jump's targets are not walked.

This module takes the text d7_basm_indirect_condjump executes and makes exactly these asserted edits:

* the profile name `d7-basm-indirect-call-v1`;
* the walk records the dynamic calls it admits (`call reg`, `call [reg+N]`, `call [abs]` relocated outside the body:
  the indirect-call encodings of d7_basm_indirect_link, unchanged); the profile requires at least one of them and
  refuses any jump table or computed jump (`basm_indirect_call_required`): those bodies stay the other profiles'
  business, and with no computed jump every control transfer that stays in the body is walked;
* a relocated imm32 of a `push imm32` (68 id) whose target is a reached instruction start of the body is an internal
  label: the strict proof binds it as `same_internal_instruction` (the same internal offset in both images, as a table
  base or a finally handler). Every other relocated operand into the body still refuses
  (`basm_internal_address_operand`);
* the shape records the labels and the dynamic calls (body offsets), and the strict proof requires both shapes to be
  equal (`case_layout_differs`), as for the instructions, tables, opaque jumps, padding and size.

Everything else (closed walk, coverage of every byte, external conditional jumps only into executable sections,
field-by-field proof with `non_address_bytes_differ`, the shape-checked replay) is the pinned code. Rows carry the
case-style receipt (compiled_case_shape) with `cfg_profile = 'd7-basm-indirect-call-v1'` and replay through `replay`.
"""
import hashlib
from pathlib import Path
import types

HERE = Path(__file__).resolve().parent
PINS = {
    'd7_basm_indirect_link.py': 'a73cb80d3813a47290c818471d3e00177f9be28d79a8bb30798df2cac866f054',
    'd7_basm_indirect_condjump.py': '62c1aeaf0caf6287bd70806dd23b1583a520cf552d1cd4138ecab30af1d1df8a',
    'd7_basm_condjump_bounds.py': '1075b35be78e76b96d9a021f8f740e8a6fdb09a168683c5d19505221566dab51',
}
for _name, _digest in PINS.items():
    assert hashlib.sha256((HERE / _name).read_bytes()).hexdigest() == _digest, _name + ' changed'

import d7_basm_indirect_link as BI  # noqa: E402  (after the pins)
import d7_basm_indirect_condjump as BIC  # noqa: E402
import d7_basm_condjump_bounds as CJ  # noqa: E402

PROFILE = 'd7-basm-indirect-call-v1'
EDITS = BIC.EDITS + (
    (f"PROFILE='{BIC.PROFILE}'\n", f"PROFILE='{PROFILE}'\n"),
    # the dynamic calls the walk admits are recorded
    ("unguarded=[];opaque=[]\n", "unguarded=[];opaque=[];calls=[]\n"),
    ("    if not dynamic:raise a.LinkFailure('case_indirect_call_encoding')\n",
     "    if not dynamic:raise a.LinkFailure('case_indirect_call_encoding')\n    calls.append(at)\n"),
    # indirect calls only: no jump table, no computed jump
    (" if not tables and not opaque:raise a.LinkFailure('basm_indirect_required')\n",
     " if tables or opaque or not calls:raise a.LinkFailure('basm_indirect_call_required')\n"),
    # `push offset @label` of a reached instruction start: an internal label
    (" if any(not f.relative and start<=f.target<end and f.target not in internal for f in fields):"
     "raise a.LinkFailure('basm_internal_address_operand')\n",
     " pushes={i.address-start+1 for i in ins if i.size==5 and i.bytes[0]==0x68}\n"
     " labels=sorted({f.target for f in fields if not f.relative and f.kind=='image_immediate' and f.width==4"
     " and f.offset in pushes and f.target in seen})\n"
     " if any(not f.relative and start<=f.target<end and f.target not in internal|set(labels) for f in fields):"
     "raise a.LinkFailure('basm_internal_address_operand')\n"),
    ("'padding':padding,'seh':seh,",
     "'padding':padding,'labels':[x-start for x in labels],'calls':[x-start for x in sorted(calls)],'seh':seh,"),
    ("('instructions','tables','opaque','padding','size')", "('instructions','tables','opaque','padding','labels','calls','size')"),
)


def _load():
    raw = BI.SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == BI.SOURCE_SHA256, 'd7_case_link source changed'
    text = raw.decode('utf-8')
    for old, new in EDITS:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType('d7_basm_indirect_call_impl')
    module.__file__ = str(BI.SOURCE)
    module.BASM_OPCODES, module.BASM_STRING = BI.OPCODES, BI.STRING
    module.CONDJUMP, module._executable = CJ.CONDITIONAL, CJ._executable
    exec(compile(text + BI._HELPER, str(BI.SOURCE) + ' [basm indirect call]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = _load()
bounded, prove, replay = _impl.bounded, _impl.prove, _impl.replay
