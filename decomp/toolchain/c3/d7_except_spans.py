"""Version 1 typed-symbol span binder for the exception-frame link profiles (d7-except-spans-v1).

The ordinary strict proof (address_link.prove_body), the case profiles and the BASM profiles take the typed `dep_`
spans of tools/d7_lifter/dep_spans.py: an operand into the interior of a declared native global (a record field, an
array element) is bound when the compiled target lies inside one compiled span at offset k (with its access width) and
the native target is the native start + k (`typed_symbol_span`). The exception-frame link profiles (d7_except_link and
its versions, the combo profiles built on them) have no spans parameter, so such an operand is refused there
(`d7_except_unbound_operand`): SysUtils.ScanDate 0040FF6C reads `SysLocale.FarEast`, field +0Ch of
`dep_008FF964: TSysLocale`, inside a try/finally body proved by d7-except-combo-jmp-v1.

This binder gives those profiles the same evidence through their pinned-binding path, with exactly the typed span
condition and nothing more: a relocated (HIGHLOW) displacement or immediate at the same body offset in both images,
of the same instruction (same length, same operand text apart from the address); the compiled target not bound yet;
exactly one span with rebuilt <= compiled < rebuilt + size, native + (compiled - rebuilt) == native target and
compiled - rebuilt + max(access width, 1) <= size (access width: the memory operand size when neither base nor index
is present, else 0, as address_link.address_fields). The exception profile's own proof then runs unchanged
(`pinned_symbol_binding` for these fields); its receipt and replay are the profile's. The callers pass decoding views
(table cells, inline data as nops) of the extent, like the other binders of the combo paths.
"""
from address_link import decode, relocation_types

PROFILE = 'd7-except-spans-v1'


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


def bindings(compiled_pe, at, code, native_pe, va, raw, bind, spans):
    """Bind interior fields of typed `dep_` spans; returns {compiled target: record}."""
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
        owners = [s for s in spans if s['rebuilt'] <= ct < s['rebuilt'] + s['size']
                  and s['native'] + ct - s['rebuilt'] == nt and ct - s['rebuilt'] + max(width, 1) <= s['size']]
        if len(owners) != 1:
            continue
        s = owners[0]
        found[ct] = dict(kind='typed_symbol_span', native_va=nt, span_rebuilt=s['rebuilt'], span_native=s['native'],
                         span_size=s['size'], offset=ct - s['rebuilt'], profile_rule=PROFILE)
    for ct, rec in found.items():
        assert bind.setdefault(ct, rec['native_va']) == rec['native_va'], ('span field bound twice', hex(ct))
    return found


def replay(compiled_pe, at, code, native_pe, va, raw, bind, spans, found):
    base = {k: v for k, v in bind.items() if k not in found}
    again = bindings(compiled_pe, at, code, native_pe, va, raw, base, spans)
    for k, rec in found.items():
        if again.get(k) != rec:
            raise AssertionError('d7_except_spans_replay_mismatch_%08x' % k)
    return again
