"""Version 1 identities of Delphi 7 TypeInfo cells addressed by a relocated operand.

Managed-type helpers (`_DynArraySetLength`, `_DynArrayClear`, `_DynArrayAsg`, `_FinalizeRecord`,
`_FinalizeArray`, `_InitializeRecord`, `_CopyRecord`, `New`/`Dispose`) receive the address of a
compiler-emitted TypeInfo record through a PPTypeInfo cell: `mov reg, [cell]` / `push [cell]`, where
the cell lies in a code section and holds its own address + 4, the TypeInfo record that follows it.
The AnsiString cell rule of the template rounds binds only TypeInfo(AnsiString); dynamic-array,
record and static-array cells stayed `unresolved_address_identity`.

A compiled operand is bound to the native operand at the same body offset only when both fields are
relocated, both targets are such cells in a code section of their image, and the two TypeInfo
records are structurally identical: kind and name, and for each kind its whole type data (sizes,
counts, ordinal ranges, enumeration names), with every nested PPTypeInfo compared recursively the
same way (nil only with nil). Two names are not compared because a recovered unit cannot reproduce
them: the compiler's numbering of anonymous types ('.2') and a dynamic array's DynUnitName. No other operand is bound, and the full body proof still checks every instruction and
relocation.
"""
from address_link import image_bytes, relocation_types

PROFILE = 'd7-typeinfo-objects-v1'
CODE = 0x20000000
TK_INTEGER, TK_CHAR, TK_ENUMERATION, TK_FLOAT, TK_WCHAR, TK_INT64 = 1, 2, 3, 4, 9, 16
TK_LSTRING, TK_WSTRING, TK_VARIANT, TK_ARRAY, TK_RECORD, TK_INTERFACE, TK_DYNARRAY = 10, 11, 12, 13, 14, 15, 17
SIMPLE = {TK_LSTRING, TK_WSTRING, TK_VARIANT}


def _code(pe, va):
    section = pe.get_section_by_rva(va - pe.OPTIONAL_HEADER.ImageBase)
    return section is not None and bool(section.Characteristics & CODE)


def _bytes(pe, va, size):
    try:
        return image_bytes(pe, va, size)
    except Exception:
        return None


def _dword(pe, va):
    raw = _bytes(pe, va, 4)
    return None if raw is None else int.from_bytes(raw, 'little')


def _short(pe, va):
    head = _bytes(pe, va, 1)
    if head is None:
        return None, va
    text = _bytes(pe, va + 1, head[0])
    return text, va + 1 + head[0]


def typeinfo_of_cell(pe, cell):
    """TypeInfo address of a PPTypeInfo cell in a code section, or None."""
    if not _code(pe, cell):
        return None
    target = _dword(pe, cell)
    return target if target == cell + 4 else None


def shape(pe, ti, depth=0):
    """Structural description of the TypeInfo at `ti`, with nested types expanded; None if unsupported."""
    if depth > 6 or not _code(pe, ti):
        return None
    kind = _bytes(pe, ti, 1)
    if kind is None:
        return None
    kind = kind[0]
    name, p = _short(pe, ti + 1)
    if name is None:
        return None
    # compiler-numbered anonymous types ('.2', '.6') are named by declaration order inside the unit:
    # their identity is structural only
    label = b'<anonymous>' if name.startswith(b'.') else name

    def nested(cell_ptr):
        # a nested PPTypeInfo: a cell in a code section whose dword is the TypeInfo address (System's
        # built-in types keep their records elsewhere, so the +4 layout is required only at the top level)
        if cell_ptr == 0:
            return 'nil'
        if not _code(pe, cell_ptr):
            return None
        inner = _dword(pe, cell_ptr)
        return None if inner is None else shape(pe, inner, depth + 1)

    if kind in SIMPLE:
        return (kind, label)
    if kind in (TK_INTEGER, TK_CHAR, TK_WCHAR):
        data = _bytes(pe, p, 9)  # OrdType, MinValue, MaxValue
        return None if data is None else (kind, label, data)
    if kind == TK_FLOAT:
        data = _bytes(pe, p, 1)  # FloatType
        return None if data is None else (kind, label, data)
    if kind == TK_INT64:
        data = _bytes(pe, p, 16)  # MinInt64Value, MaxInt64Value
        return None if data is None else (kind, label, data)
    if kind == TK_ENUMERATION:
        data = _bytes(pe, p, 9)  # OrdType, MinValue, MaxValue; then BaseType and the value names
        base = _dword(pe, p + 9)
        if data is None or base is None:
            return None
        low, high = int.from_bytes(data[1:5], 'little', signed=True), int.from_bytes(data[5:9], 'little', signed=True)
        if not 0 <= high - low < 4096:
            return None
        names, q = [], p + 13
        for _ in range(high - low + 1):
            text, q = _short(pe, q)
            if text is None:
                return None
            names.append(text)
        return (kind, label, data, tuple(names))
    if kind == TK_DYNARRAY:
        el_size, el_type, var_type, el_type2 = (_dword(pe, p + 4 * k) for k in range(4))
        unit, _ = _short(pe, p + 16)
        if None in (el_size, el_type, var_type, el_type2) or unit is None:
            return None
        a, b = nested(el_type), nested(el_type2)
        # DynUnitName names the declaring unit, which a recovered unit cannot share: not compared
        return None if a is None or b is None else (kind, label, el_size, a, var_type, b)
    if kind == TK_RECORD:
        size, count = _dword(pe, p), _dword(pe, p + 4)
        if size is None or count is None or count > 4096:
            return None
        fields = []
        for k in range(count):
            cell, offset = _dword(pe, p + 8 + 8 * k), _dword(pe, p + 12 + 8 * k)
            if cell is None or offset is None:
                return None
            inner = nested(cell)
            if inner is None:
                return None
            fields.append((inner, offset))
        return (kind, label, size, tuple(fields))
    if kind == TK_ARRAY:
        size, count, el = _dword(pe, p), _dword(pe, p + 4), _dword(pe, p + 8)
        if None in (size, count, el):
            return None
        inner = nested(el)
        return None if inner is None else (kind, label, size, count, inner)
    return None


def bindings(compiled_pe, at, code, native_pe, va, raw, bind, native_relocations=None):
    """Add compiled->native identities of TypeInfo cells to `bind`; returns {compiled: (native, kind)}."""
    nrel = native_relocations if native_relocations is not None else set(relocation_types(native_pe))
    crel = set(relocation_types(compiled_pe))
    added = {}
    for off in range(len(raw) - 3):
        if va + off not in nrel or at + off not in crel:
            continue
        nt = int.from_bytes(raw[off:off + 4], 'little')
        ct = int.from_bytes(code[off:off + 4], 'little')
        if ct in bind:
            continue
        nti, cti = typeinfo_of_cell(native_pe, nt), typeinfo_of_cell(compiled_pe, ct)
        if nti is None or cti is None:
            continue
        a, b = shape(native_pe, nti), shape(compiled_pe, cti)
        if a is None or a != b:
            continue
        bind[ct] = nt
        added[ct] = (nt, a[0])
    return added
