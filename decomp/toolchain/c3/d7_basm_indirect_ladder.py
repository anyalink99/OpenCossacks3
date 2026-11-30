"""Version 1 profile of hand-written BASM bodies with an in-body computed store ladder: d7-basm-indirect-ladder-v1, on
d7-basm-indirect-v1 (d7_basm_indirect_link on the SHA-pinned d7_case_link).

FastCode FillChar (SSE 0041731C, MMX 004173C0, IA32 00417454, 004174F0) finishes a short fill with a computed jump into
its own ladder of equal-size stores: `AND EDX, -2; NEG EDX; LEA EDX, [@@Done + EDX*2]; JMP EDX` enters one of the
4-byte `MOV [EAX+n], CX` steps that end at @@Done (the routine's last `RET`). d7-basm-indirect-v1 treats `jmp reg` as
leaving the routine, so the ladder stays unwalked (`case_unowned_gap`) although every byte compiles identically.

This module takes the text d7_basm_indirect_link executes and makes exactly these asserted edits:

* the profile name `d7-basm-indirect-ladder-v1`;
* a `jmp reg` whose immediately preceding reached instruction is `lea reg, [reg*2 + disp32]` (the same register as
  destination, index and jump operand, scale 2, no base, no segment, the displacement relocated HIGHLOW) is a ladder:
  its label L is the displacement, which must lie after the jmp and inside the extent, or exactly at the extent's end
  when the byte there is a RET (0xC3: the routine's @@Done owned as a separate body). Its successors are L - 4j for
  j = 0 .. (L - end of jmp) // 4 (at most 64); each one inside the extent is walked (must decode as an instruction
  start, no overlap: the walk's own checks), L at the extent's end is not;
* a conditional jump to the extent's end is admitted only when it is such an end label (it may be walked before the
  ladder is reached: checked when the walk has drained, `basm_ladder_end_label_required`);
* the ladder label is an internal address of the strict proof (`same_internal_instruction`): an instruction start, or
  the end label at the same distance from both body starts with a RET in both images; 1..3 alignment nops before the
  ladder are padding as before a table;
* the shape records the ladders (dispatch, label, count, end) and the strict proof requires both shapes to be equal.

Everything else (closed walk, coverage of every byte, the field-by-field proof with `non_address_bytes_differ`, the
shape-checked replay) is the pinned code. Rows carry the case-style receipt with
`cfg_profile = 'd7-basm-indirect-ladder-v1'` and replay through `replay`.
"""
import hashlib
from pathlib import Path
import types

HERE = Path(__file__).resolve().parent
PINS = {'d7_basm_indirect_link.py': 'a73cb80d3813a47290c818471d3e00177f9be28d79a8bb30798df2cac866f054'}
for _name, _digest in PINS.items():
    assert hashlib.sha256((HERE / _name).read_bytes()).hexdigest() == _digest, _name + ' changed'

import d7_basm_indirect_link as BI  # noqa: E402  (after the pin)

PROFILE = 'd7-basm-indirect-ladder-v1'
MAX_STEPS = 64
EDITS = BI.EDITS + (
    (f"PROFILE='{BI.PROFILE}'\n", f"PROFILE='{PROFILE}'\n"),
    ("unguarded=[];opaque=[]\n", "unguarded=[];opaque=[];ladders={};endjumps=[]\n"),
    ("    elif jump and i.mnemonic!='jmp':raise a.LinkFailure('case_external_condition')\n",
     "    elif jump and i.mnemonic!='jmp' and target==upper and _ret_at(pe,upper):endjumps.append(at)\n"
     "    elif jump and i.mnemonic!='jmp':raise a.LinkFailure('case_external_condition')\n"),
    ("     opaque.append(at);continue\n",
     "     ladder=_ladder(pe,start,upper,relocs,seen,i,op,at)\n"
     "     if ladder:\n"
     "      ladders[at]=ladder\n"
     "      for target in ladder['targets']:\n"
     "       edges.append((at,target))\n"
     "       if target<upper:pending.append(target)\n"
     "      continue\n"
     "     opaque.append(at);continue\n"),
    (" if not tables and not opaque:raise a.LinkFailure('basm_indirect_required')\n",
     " if not tables and not opaque and not ladders:raise a.LinkFailure('basm_indirect_required')\n"
     " if endjumps and not any(l['label']==upper for l in ladders.values()):raise a.LinkFailure('basm_ladder_end_label_required')\n"),
    (" padding=_padding(start,end,raw,relocs,seen,covered,tables)\n",
     " padding=_padding(start,end,raw,relocs,seen,covered,tables or {k:{'table':l['label']} for k,l in ladders.items()})\n"),
    (" internal={t['base'] for t in tables.values()}|({seh['handler'],seh['continuation']} if seh else set())\n",
     " internal={t['base'] for t in tables.values()}|({seh['handler'],seh['continuation']} if seh else set())"
     "|{l['label'] for l in ladders.values()}\n"),
    ("'padding':padding,'seh':seh,",
     "'padding':padding,'ladders':[{'dispatch':k-start,'label':l['label']-start,'count':len(l['targets']),"
     "'end':l['label']==end} for k,l in sorted(ladders.items())],'seh':seh,"),
    ("('instructions','tables','opaque','padding','size')", "('instructions','tables','opaque','padding','ladders','size')"),
    # the strict proof: a ladder's end label is an internal address at the same distance from both body starts
    ("    table_offsets = {t['offset'] for t in left_shape['tables']} | {t['base'] for t in left_shape['tables']}\n",
     "    table_offsets = {t['offset'] for t in left_shape['tables']} | {t['base'] for t in left_shape['tables']}\n"
     "    end_labels = {l['label'] for l in left_shape['ladders'] if l['end']}\n"),
    ("        if compiled_va <= left.target < compiled_va + len(compiled_code):\n",
     "        if compiled_va <= left.target < compiled_va + len(compiled_code) or left.target - compiled_va in end_labels:\n"),
    ("            if (offset in boundaries or (left.kind=='image_memory' and offset in table_offsets)) and right.target == native_va + offset:\n",
     "            if (offset in boundaries or offset in end_labels or (left.kind=='image_memory' and offset in table_offsets)) and right.target == native_va + offset:\n"),
)
_LADDER = '''


def _ret_at(pe, va):
    """d7-basm-indirect-ladder-v1: the byte at `va` is a RET (the routine's @@Done owned as a separate body)."""
    try:
        return a.image_bytes(pe, va, 1) == b'\\xc3'
    except Exception:
        return False


def _ladder(pe, start, upper, relocs, seen, i, op, at):
    """d7-basm-indirect-ladder-v1: `lea reg, [reg*2 + L]; jmp reg` into the 4-byte steps ending at L (module text)."""
    if op.type != X86_OP_REG:
        return None
    prev = [q for q in seen.values() if q.address + q.size == at]
    if len(prev) != 1 or prev[0].mnemonic != 'lea' or len(prev[0].operands) != 2:
        return None
    lea = prev[0]
    dst, mem = lea.operands
    if (dst.type != X86_OP_REG or dst.reg != op.reg or mem.type != X86_OP_MEM or mem.mem.base or mem.mem.index != op.reg
            or mem.mem.scale != 2 or mem.mem.segment or lea.disp_size != 4
            or relocs.get(lea.address + lea.disp_offset) != 3):
        return None
    label, after = mem.mem.disp & 0xffffffff, at + i.size
    if not (after < label < upper or (label == upper and _ret_at(pe, upper))):
        return None
    steps = (label - after) // 4
    if steps > MAX_STEPS:
        raise a.LinkFailure('basm_ladder_steps')
    return {'label': label, 'targets': [label - 4 * j for j in range(steps + 1)]}
'''


def _load():
    raw = BI.SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == BI.SOURCE_SHA256, 'd7_case_link source changed'
    text = raw.decode('utf-8')
    for old, new in EDITS:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType('d7_basm_indirect_ladder_impl')
    module.__file__ = str(BI.SOURCE)
    module.BASM_OPCODES, module.BASM_STRING = BI.OPCODES, BI.STRING
    module.MAX_STEPS = MAX_STEPS
    exec(compile(text + BI._HELPER + _LADDER, str(BI.SOURCE) + ' [basm indirect ladder]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = _load()
bounded, prove, replay = _impl.bounded, _impl.prove, _impl.replay
