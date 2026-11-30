"""Version 1 typed-symbol spans of `dep_` globals over their whole MAP extent (d7-dep-span-extent-v1).

tools/d7_lifter/dep_spans.py gives the strict proof one span per `dep_<VA>` global: its MAP address up to the next MAP
symbol of the same segment, capped at 256 bytes (LIMIT). An interior field beyond that cap is refused
(`unresolved_address_identity`) although every byte compiles identically: _Unit214's initialization 005A282C fills
`dep_009039CC: array[Byte] of string` (1 KB) with constant indices, e.g. KeyNames[$BA] at +2E8h.

This binder admits exactly the fields the capped span cannot reach, under the same span condition on the variable's
whole extent:

* a relocated (HIGHLOW) memory displacement or immediate at the same body offset in both images, of the same instruction
  (same length, same operand text apart from the address, same access width: the operand size for an absolute memory
  operand, else 0), the compiled target not bound yet;
* exactly one compiled `dep_` global X with start <= compiled target < start + extent, where the extent is X's MAP
  extent up to the next symbol of its segment (the declared type size plus at most the alignment the compiler adds
  before the next variable) and the offset k = compiled target - start is at least 256 (dep_spans.LIMIT: below it the
  accepted span already decides);
* k + max(access width, 1) <= extent and the native target is native(X) + k, X's start being bound to native(X).

The body proof then runs unchanged (`pinned_symbol_binding` for these fields); the row keeps its link proof.
`replay` re-derives the records.
"""
from address_link import decode, relocation_types

PROFILE = 'd7-dep-span-extent-v1'
LIMIT = 256  # tools/d7_lifter/dep_spans.LIMIT: the accepted span covers offsets below it


def _fields(instructions, relocs):
    out = {}
    for i in instructions:
        for op in i.operands:
            if op.type == 3 and i.disp_size == 4 and relocs.get(i.address + i.disp_offset) == 3:  # memory
                width = op.size if not op.mem.base and not op.mem.index else 0
                out[i.address + i.disp_offset] = (i, op.mem.disp & 0xffffffff, width)
            elif op.type == 2 and i.imm_size == 4 and relocs.get(i.address + i.imm_offset) == 3 and \
                    not (i.group(1) or i.group(2)):  # immediate, not a branch
                out[i.address + i.imm_offset] = (i, op.imm & 0xffffffff, 0)
    return out


def bindings(compiled_pe, at, code, native_pe, va, raw, bind, dep_extents):
    """`dep_extents`: [(compiled start, native start, extent)] (d7_array_low_bound.extents). Returns {target: record}."""
    if len(code) != len(raw):
        return {}
    try:
        cins, nins = decode(code, at), decode(raw, va)
    except Exception:
        return {}
    cf, nf = _fields(cins, relocation_types(compiled_pe)), _fields(nins, relocation_types(native_pe))
    found = {}
    for field, (ci, ct, width) in sorted(cf.items()):
        hit = nf.get(va + field - at)
        if hit is None:
            continue
        ni, nt, nwidth = hit
        if ci.address - at != ni.address - va or ci.size != ni.size or ci.mnemonic != ni.mnemonic or width != nwidth:
            continue
        if ci.op_str.replace(hex(ct), 'A') != ni.op_str.replace(hex(nt), 'A'):
            continue
        if ct in bind or ct in found:
            continue
        owners = [(lo, native, size) for lo, native, size in dep_extents if lo <= ct < lo + size]
        if len(owners) != 1:
            continue
        lo, native, size = owners[0]
        k = ct - lo
        if k < LIMIT or k + max(width, 1) > size or bind.get(lo) != native or nt != native + k:
            continue
        found[ct] = dict(kind='dep_span_extent', native_va=nt, compiled_variable=lo, native_variable=native, offset=k,
                         extent=size, profile_rule=PROFILE)
    for ct, rec in found.items():
        assert bind.setdefault(ct, rec['native_va']) == rec['native_va'], ('span extent field bound twice', hex(ct))
    return found


def replay(compiled_pe, at, code, native_pe, va, raw, bind, dep_extents, found):
    base = {k: v for k, v in bind.items() if k not in found}
    again = bindings(compiled_pe, at, code, native_pe, va, raw, base, dep_extents)
    for k, rec in found.items():
        if again.get(k) != rec:
            raise AssertionError('d7_dep_span_extent_replay_mismatch_%08x' % k)
    return again
