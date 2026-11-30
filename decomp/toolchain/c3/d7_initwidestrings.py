"""Version 1 binder for the compiler's @InitWideStrings tables (d7-initwidestrings-v1).

A unit with initialized WideString variables (`var SWideYes: WideString = 'Yes';` ...) gets a compiler-generated
initialization that passes a table to System.@InitWideStrings: `mov eax, offset Table; call @InitWideStrings` (Tnt
_Unit461.Initialization 008DFDA0). The table (no MAP symbol) is `Count: Integer` followed by Count pairs
(address of the variable, address of the WideChar literal), the literals being length-prefixed (byte length) UTF-16
records ending in #0#0 in the code section. No accepted binder covers this table, so the strict proof refuses the
`mov eax, imm32` operand (`unresolved_address_identity`) although every byte compiles identically.

The rule binds the compiled table to the native table of the same instruction, and nothing else, when:

* the operand is the relocated imm32 of `mov eax, imm32` at the same body offset in both images, immediately followed
  by a `call` whose compiled target is System.@InitWideStrings of the compiled image (MAP) bound to the native call's
  target;
* both tables lie in executable sections, Count is equal in both (1..4096), and the relocations over the table
  [table, table + 4 + 8*Count) are exactly the 2*Count entry dwords (HIGHLOW), in both images;
* every variable address of the compiled table is bound to the native variable address of the same entry (dep_ name
  or item binding), in table order;
* every literal is in an executable section of its image, unrelocated, with an even byte length 0..8192, and the
  length dword, the characters and the #0#0 terminator are byte-identical in both images.

The body proof then runs unchanged (`pinned_symbol_binding` for the table operand); the row keeps its ordinary link
proof. The record lists the native table, its variables and the literals' hash; `replay` re-derives it.
"""
import hashlib

from address_link import decode, image_bytes, relocation_types

PROFILE = 'd7-initwidestrings-v1'
SYMBOL = 'System.@InitWideStrings'
_CODE = 0x20000000


def _executable(pe, va):
    section = pe.get_section_by_rva(va - pe.OPTIONAL_HEADER.ImageBase)
    return section is not None and bool(section.Characteristics & _CODE)


def _dword(pe, va):
    return int.from_bytes(image_bytes(pe, va, 4), 'little')


def _literal(pe, va, relocs):
    """Length dword + UTF-16 characters + #0#0 of the WideChar literal at `va`, or None."""
    if not _executable(pe, va - 4):
        return None
    size = _dword(pe, va - 4)
    if size % 2 or size > 8192:
        return None
    if any(r in relocs for r in range(va - 4, va + size + 2)):
        return None
    data = image_bytes(pe, va - 4, size + 6)
    return data if data[-2:] == b'\0\0' else None


def _table(pe, table, relocs):
    """(count, [(variable, literal)]) of a table whose relocations are exactly its entry dwords, or None."""
    if not _executable(pe, table):
        return None
    count = _dword(pe, table)
    if not 1 <= count <= 4096:
        return None
    end = table + 4 + 8 * count
    cells = {table + 4 + 4 * k for k in range(2 * count)}
    if any((r in relocs) != (r in cells) for r in range(table, end)) or any(relocs.get(r) != 3 for r in cells):
        return None
    return count, [(_dword(pe, table + 4 + 8 * k), _dword(pe, table + 8 + 8 * k)) for k in range(count)]


def bindings(compiled_pe, at, code, native_pe, va, raw, bind, init_widestrings):
    """Bind @InitWideStrings tables; `init_widestrings` is the compiled address of System.@InitWideStrings (MAP).
    Returns {compiled table: record}."""
    c, n = compiled_pe, native_pe
    if len(code) != len(raw) or init_widestrings is None:
        return {}
    try:
        cins, nins = decode(code, at), decode(raw, va)
    except Exception:
        return {}
    if [i.size for i in cins] != [i.size for i in nins]:
        return {}
    crel, nrel = relocation_types(c), relocation_types(n)
    found = {}
    for k in range(len(cins) - 1):
        a, b, ca, nb = cins[k], nins[k], cins[k + 1], nins[k + 1]
        if a.size != 5 or a.bytes[0] != 0xb8 or b.bytes[0] != 0xb8:
            continue
        if crel.get(a.address + 1) != 3 or nrel.get(b.address + 1) != 3:
            continue
        if ca.mnemonic != 'call' or nb.mnemonic != 'call' or ca.size != 5 or nb.size != 5:
            continue
        ctarget, ntarget = ca.operands[0].imm & 0xffffffff, nb.operands[0].imm & 0xffffffff
        if ctarget != init_widestrings or bind.get(ctarget) != ntarget:
            continue
        ct, nt = int.from_bytes(a.bytes[1:5], 'little'), int.from_bytes(b.bytes[1:5], 'little')
        if ct in bind or ct in found:
            continue
        left, right = _table(c, ct, crel), _table(n, nt, nrel)
        if left is None or right is None or left[0] != right[0]:
            continue
        digest = hashlib.sha256()
        ok = True
        for (cv, cl), (nv, nl) in zip(left[1], right[1]):
            if bind.get(cv) != nv:
                ok = False
                break
            x, y = _literal(c, cl, crel), _literal(n, nl, nrel)
            if x is None or x != y:
                ok = False
                break
            digest.update(y)
        if not ok:
            continue
        found[ct] = dict(kind='initwidestrings', native_va=nt, count=right[0], native_call=ntarget,
                         variables=[nv for nv, _ in right[1]], literals=[nl for _, nl in right[1]],
                         literals_sha256=digest.hexdigest(), profile_rule=PROFILE)
    for ct, rec in found.items():
        assert bind.setdefault(ct, rec['native_va']) == rec['native_va'], ('widestring table bound twice', hex(ct))
    return found


def replay(compiled_pe, at, code, native_pe, va, raw, bind, init_widestrings, found):
    base = {k: v for k, v in bind.items() if k not in found}
    again = bindings(compiled_pe, at, code, native_pe, va, raw, base, init_widestrings)
    for k, rec in found.items():
        if again.get(k) != rec:
            raise AssertionError('d7_initwidestrings_replay_mismatch_%08x' % k)
    return again
