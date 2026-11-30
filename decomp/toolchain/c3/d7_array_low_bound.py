"""Version 1 binder for arrays with a non-zero low bound addressed below their start (d7-array-low-bound-v1).

Delphi addresses `A[I]` of `A: array[L..H] of T` as `[index register(s) + (@A - L*SizeOf(T)) + field]`: the
displacement of an element access lies *below* the variable when L > 0 (SndKey32 StringToVKey 005F9DE8 reads
`SendKeyRecs[Middle].Name` of `array[1..41] of TSendKey` as `[reg + @SendKeyRecs - 257]`). A recovered unit declares
the native global as `var dep_<VA>: array[1..41] of TSendKey`, so the variable start is pinned, but no evidence of the
strict proof covers a displacement before the start (typed_symbol_span starts at the variable), and the operand is
refused (`unresolved_address_identity`) although every byte compiles identically.

The rule binds such a displacement to the native displacement by the same distance below the same variable, and
nothing else:

* the operand is a relocated (HIGHLOW) displacement of a memory operand with a base or an index register (an indexed
  element access, `lea` included), or the relocated imm32 of `add r32, imm32` (the element address computed into a
  register that holds the scaled index), in both images: the same instruction at the same body offset with the same
  length and the same operand text apart from the address;
* the compiled target is not bound yet, lies inside no compiled `dep_` variable, and exactly one compiled `dep_`
  variable X starts above it by d with 0 < d <= SizeOf(X) (its MAP extent up to the next symbol of its segment);
* the native target is exactly native(X) - d, X's start being bound to native(X) by its `dep_` name;
* every relocated operand of the body with that compiled target satisfies the same conditions (a compiled address
  that the body also uses absolutely is never bound here).

The body proof (instructions, operand layout, CFG, every other operand) then runs unchanged; the row keeps its ordinary
link proof. `extents` computes the compiled `dep_` extents from the MAP entries; `replay` re-derives the records.
"""
import re

from address_link import decode, relocation_types

PROFILE = 'd7-array-low-bound-v1'
_DEP = re.compile(r'[\w.]+\.dep_([0-9A-F]{8})$', re.I)


def extents(entries):
    """[(compiled start, native start, size)] of the `dep_` globals: MAP address up to the next symbol of the segment."""
    data = sorted((q['address'], q['segment'], q['symbol']) for q in entries if q['segment'] != 1)
    out = []
    for j, (address, segment, symbol) in enumerate(data):
        m = _DEP.match(symbol)
        if not m:
            continue
        following = next((b for b, s, _ in data[j + 1:] if s == segment and b > address), None)
        if following is None:
            continue  # the last symbol of its segment has no known extent
        out.append((address, int(m.group(1), 16), following - address))
    return out


def _memory_fields(instructions, relocs):
    """{field VA: (instruction, address, indexed)} of relocated 4-byte displacements of memory operands (indexed: a
    base or an index register) and of relocated imm32 operands of `add r32, imm32` (indexed: the register)."""
    out = {}
    for i in instructions:
        for op in i.operands:
            if op.type == 3 and i.disp_size == 4 and relocs.get(i.address + i.disp_offset) == 3:  # X86_OP_MEM
                out[i.address + i.disp_offset] = (i, op.mem.disp & 0xffffffff, bool(op.mem.base or op.mem.index))
        if (i.mnemonic == 'add' and len(i.operands) == 2 and i.operands[0].type == 1 and i.operands[0].size == 4
                and i.operands[1].type == 2 and i.imm_size == 4 and relocs.get(i.address + i.imm_offset) == 3):
            out[i.address + i.imm_offset] = (i, i.operands[1].imm & 0xffffffff, True)
    return out


def bindings(compiled_pe, at, code, native_pe, va, raw, bind, dep_extents):
    """Bind indexed displacements below a `dep_` array; returns {compiled target: record}."""
    c, n = compiled_pe, native_pe
    if len(code) != len(raw):
        return {}
    try:
        cins, nins = decode(code, at), decode(raw, va)
    except Exception:
        return {}
    if [i.size for i in cins] != [i.size for i in nins]:
        return {}
    crel, nrel = relocation_types(c), relocation_types(n)
    cf, nf = _memory_fields(cins, crel), _memory_fields(nins, nrel)
    # every relocated field of the body by compiled target (memory displacements and immediates alike)
    users = {}
    for off in range(len(code) - 3):
        if at + off in crel:
            users.setdefault(int.from_bytes(code[off:off + 4], 'little'), []).append(off)
    found = {}
    for field, (ci, ct, cindexed) in sorted(cf.items()):
        off = field - at
        if va + off not in nf:
            continue
        ni, nt, nindexed = nf[va + off]
        if ci.address - at != ni.address - va or ci.size != ni.size or ci.mnemonic != ni.mnemonic:
            continue
        if ct in bind or ct in found:
            continue
        if ci.op_str.replace(hex(ct), 'D') != ni.op_str.replace(hex(nt), 'D'):
            continue
        if any(lo <= ct < lo + size for lo, _, size in dep_extents):
            continue
        owners = [(lo, native, size) for lo, native, size in dep_extents if 0 < lo - ct <= size]
        if len(owners) != 1:
            continue
        lo, native, size = owners[0]
        if bind.get(lo) != native or nt != native - (lo - ct):
            continue
        # every use of the compiled target in this body is such an indexed displacement
        ok = True
        for u in users.get(ct, []):
            hit = cf.get(at + u)
            if hit is None or not hit[2]:
                ok = False
        if not ok or not cindexed or not nindexed:
            continue
        found[ct] = dict(kind='array_low_bound', native_va=nt, compiled_variable=lo, native_variable=native,
                         below=lo - ct, variable_size=size, profile_rule=PROFILE)
    for ct, rec in found.items():
        assert bind.setdefault(ct, rec['native_va']) == rec['native_va'], ('array low bound bound twice', hex(ct))
    return found


def replay(compiled_pe, at, code, native_pe, va, raw, bind, dep_extents, found):
    """Re-derive the records from the images (without the recorded bindings): every record must come back identically."""
    base = {k: v for k, v in bind.items() if k not in found}
    again = bindings(compiled_pe, at, code, native_pe, va, raw, base, dep_extents)
    for k, rec in found.items():
        if again.get(k) != rec:
            raise AssertionError('d7_array_low_bound_replay_mismatch_%08x' % k)
    return again
