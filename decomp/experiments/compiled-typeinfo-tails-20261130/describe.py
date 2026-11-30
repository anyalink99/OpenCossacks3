"""Field models of record, interface, array and dynamic-array TypeInfo from a fresh compile of the installed layer.

A model is derived from the compiled TypeInfo of the same type. The native record is located by a placement only:
the reader binding of the installed layer (a pinned link_proof patch whose native and compiled targets are the two
self cells) or, for a named type, the unique TypeInfo of that kind and name in each image. A field becomes a model
only when the compiled and native records have the same kind and the same field layout (same relative offset and
width); its value always comes from the compiled image. A type reference resolves to a native self cell through
the same two kinds of placement. Nothing here reads a native field value: discover.py compares the emitted bytes
with the image afterwards.

Layouts (Delphi 7 TypInfo.pas, TTypeData):
  common      self cell dd, Kind db, Name ShortString
  tkArray     Size dd, ElCount dd, ElType PPTypeInfo
  tkRecord    Size dd, ManagedFldCount dd, then per managed field TypeInfo PPTypeInfo, FldOffset dd
  tkInterface IntfParent PPTypeInfo, IntfFlags db, Guid 16 bytes, IntfUnit ShortString, method count dw, RTTI count dw
  tkDynArray  elSize dd, elType PPTypeInfo, varType dd, elType2 PPTypeInfo, DynUnitName ShortString
"""
import re
import struct

KINDS = ('tkUnknown tkInteger tkChar tkEnumeration tkFloat tkString tkSet tkClass tkMethod tkWChar tkLString '
         'tkWString tkVariant tkArray tkRecord tkInterface tkInt64 tkDynArray').split()
WANTED = tuple(k for k in KINDS[1:] if k not in ('tkLString', 'tkWString', 'tkVariant'))
NAME = re.compile(r'(?:[A-Za-z_][A-Za-z0-9_]*|\.[0-9]+)\Z')


def require(test, message):
    if not test:
        raise ValueError(message)


class Image:
    """Read-only view of a PE file by virtual address."""

    def __init__(self, data):
        self.data = data
        pe = struct.unpack_from('<I', data, 0x3c)[0]
        count = struct.unpack_from('<H', data, pe + 6)[0]
        opt = struct.unpack_from('<H', data, pe + 20)[0]
        self.base = struct.unpack_from('<I', data, pe + 52)[0]
        self.sections = []
        for i in range(count):
            name, vsize, rva, rsize, raw = struct.unpack_from('<8sIIII', data, pe + 24 + opt + 40 * i)
            self.sections.append((self.base + rva, min(vsize or rsize, rsize), raw, name.rstrip(b'\0').decode('latin-1')))

    def off(self, va, size=1):
        for start, size_, raw, _ in self.sections:
            if start <= va and va + size <= start + size_:
                return raw + va - start
        raise ValueError('Address outside the file: %#x' % va)

    def bytes(self, va, size):
        at = self.off(va, size)
        return self.data[at:at + size]

    def u(self, va, width=4, signed=False):
        return int.from_bytes(self.bytes(va, width), 'little', signed=signed)

    def short(self, va):
        n = self.bytes(va, 1)[0]
        return self.bytes(va + 1, n).decode('latin-1')

    def is_cell(self, cell):
        try:
            return self.u(cell) == cell + 4 and 0 < self.bytes(cell + 4, 1)[0] < len(KINDS)
        except ValueError:
            return False

    def head(self, cell):
        """(kind, name) of the TypeInfo whose self cell is `cell`, or None."""
        if not self.is_cell(cell):
            return None
        try:
            kind = KINDS[self.bytes(cell + 4, 1)[0]]
            name = self.short(cell + 5)
        except (ValueError, IndexError):
            return None
        return (kind, name) if NAME.match(name) else None


def layout(img, cell):
    """[(role, relative offset, encoding, compiled value, width)] of the TypeInfo at `cell`; offsets from the cell."""
    kind, name = img.head(cell)
    rec = cell + 4
    out = [('self', 0, 'self', None, 4), ('kind', 4, 'u1', KINDS.index(kind), 1),
           ('name', 5, 'ss', name, 1 + len(name))]
    p = rec + 2 + len(name)

    def put(role, encoding, width):
        nonlocal p
        if encoding == 'ss':
            value = img.short(p)
            require(NAME.match(value) or value == '', 'Bad ShortString in ' + name)
            width = 1 + len(value)
        elif encoding == 'guid':
            value = img.bytes(p, 16).hex()
        else:
            value = img.u(p, width, encoding in ('i2', 'i4', 'i8'))
        out.append((role, p - cell, encoding, value, width))
        p += width
        return value
    if kind == 'tkArray':
        put('size', 'u4', 4); put('element_count', 'u4', 4); put('element_type', 'ref', 4)
    elif kind == 'tkRecord':
        put('size', 'u4', 4)
        count = put('managed_field_count', 'u4', 4)
        require(count < 4096, 'Unbounded managed field table')
        for i in range(count):
            put('field_%d_type' % i, 'ref', 4); put('field_%d_offset' % i, 'u4', 4)
    elif kind == 'tkInterface':
        put('parent', 'ref', 4); put('flags', 'u1', 1); put('guid', 'guid', 16); put('unit', 'ss', 0)
        put('method_count', 'u2', 2); put('method_rtti_count', 'u2', 2)
    elif kind == 'tkDynArray':
        put('element_size', 'u4', 4); put('element_type', 'ref', 4); put('variant_type', 'i4', 4)
        put('element_type2', 'ref', 4); put('unit', 'ss', 0)
    elif kind in ('tkInteger', 'tkChar', 'tkWChar'):
        put('ordinal_type', 'u1', 1); put('minimum', 'i4', 4); put('maximum', 'i4', 4)
    elif kind == 'tkEnumeration':
        put('ordinal_type', 'u1', 1)
        low = put('minimum', 'i4', 4)
        high = put('maximum', 'i4', 4)
        base = put('base_type', 'ref', 4)
        if base == cell:
            require(0 <= low <= high < 4096, 'Unbounded enumeration')
            for i in range(low, high + 1):
                put('name_%d' % i, 'ss', 0)
            put('unit', 'ss', 0)
    elif kind == 'tkSet':
        put('ordinal_type', 'u1', 1); put('element_type', 'ref', 4)
    elif kind == 'tkFloat':
        put('float_type', 'u1', 1)
    elif kind == 'tkString':
        put('maximum_length', 'u1', 1)
    elif kind == 'tkInt64':
        put('minimum', 'i8', 8); put('maximum', 'i8', 8)
    elif kind == 'tkMethod':
        method = put('method_kind', 'u1', 1)
        count = put('parameter_count', 'u1', 1)
        require(count <= 64, 'Unbounded parameter list')
        for i in range(count):
            put('parameter_%d_flags' % i, 'u1', 1); put('parameter_%d_name' % i, 'ss', 0)
            put('parameter_%d_type' % i, 'ss', 0)
        if method in (1, 5, 7):
            put('result_type', 'ss', 0); put('result_type_ref', 'ref', 4)
        put('calling_convention', 'u1', 1)
        for i in range(count):
            put('parameter_%d_type_ref' % i, 'ref', 4)
    elif kind == 'tkClass':
        put('class_type', 'addr', 4); put('parent', 'ref', 4); put('property_count', 'u2', 2); put('unit', 'ss', 0)
        own = put('own_property_count', 'u2', 2)
        require(own < 4096, 'Unbounded property list')
        for i in range(own):
            put('property_%d_type' % i, 'ref', 4)
            for role in ('get', 'set', 'stored'):
                put('property_%d_%s' % (i, role), 'proc', 4)
            put('property_%d_index' % i, 'i4', 4); put('property_%d_default' % i, 'i4', 4)
            put('property_%d_name_index' % i, 'i2', 2); put('property_%d_name' % i, 'ss', 0)
    else:
        raise ValueError('Unsupported kind ' + kind)
    return kind, name, out


def vmt_head(img, vmt):
    """Class name of the VMT at `vmt` (self pointer at -76, ClassName at -44), or None."""
    try:
        if img.u(vmt - 76) != vmt:
            return None
        name = img.short(img.u(vmt - 44))
    except (ValueError, IndexError):
        return None
    return name if NAME.match(name) and not name.startswith('.') else None


def vmt_layout(img, vmt):
    """('VMT', class name, rows) of the class data hanging off a VMT; offsets are relative to the VMT address.

    Fields: vmtInstanceSize; the ClassName ShortString; the InitTable (Kind db 14, empty Name, Size dd, Count dd,
    then TypeInfo PPTypeInfo / Offset dd per managed field); the published FieldTable (Count dw, class table
    pointer, then Offset dd / class index dw / Name ShortString per field); the IntfTable (count dd, then GUID,
    VTable pointer, IOffset and ImplGetter per interface); the DynamicTable count and index words
    (its method pointers are left to their owners). Header slots: vmtInitTable -64, vmtFieldTable -56,
    vmtDynamicTable -48, vmtIntfTable -72, vmtClassName -44, vmtInstanceSize -40. A sub-table is placed by the VMT
    header pointer, which must be at the same distance from the VMT in both images (model() checks this).
    """
    name = vmt_head(img, vmt)
    require(name is not None, 'Not a VMT')
    out = [('instance_size', -40, 'u4', img.u(vmt - 40), 4)]
    at = img.u(vmt - 44)
    out.append(('class_name', at - vmt, 'ss', name, 1 + len(name)))
    init = img.u(vmt - 64)
    if init:
        require(img.bytes(init, 2) == b'\x0e\x00', 'InitTable header')
        out += [('init_kind', init - vmt, 'u1', 14, 1), ('init_name', init + 1 - vmt, 'ss', '', 1),
                ('init_size', init + 2 - vmt, 'u4', img.u(init + 2), 4)]
        count = img.u(init + 6)
        require(count < 4096, 'Unbounded InitTable')
        out.append(('init_count', init + 6 - vmt, 'u4', count, 4))
        for i in range(count):
            p = init + 10 + 8 * i
            out += [('init_%d_type' % i, p - vmt, 'ref', img.u(p), 4), ('init_%d_offset' % i, p + 4 - vmt, 'u4', img.u(p + 4), 4)]
    table = img.u(vmt - 56)
    if table:
        count = img.u(table, 2)
        require(count < 4096, 'Unbounded FieldTable')
        out += [('field_count', table - vmt, 'u2', count, 2), ('field_classes', table + 2 - vmt, 'rel', img.u(table + 2), 4)]
        p = table + 6
        for i in range(count):
            n = img.bytes(p + 6, 1)[0]
            out += [('field_%d_offset' % i, p - vmt, 'u4', img.u(p), 4), ('field_%d_class' % i, p + 4 - vmt, 'u2', img.u(p + 4, 2), 2),
                    ('field_%d_name' % i, p + 6 - vmt, 'ss', img.short(p + 6), 1 + n)]
            p += 7 + n
    table = img.u(vmt - 72)
    if table:
        count = img.u(table)
        require(count < 256, 'Unbounded IntfTable')
        out.append(('interface_count', table - vmt, 'u4', count, 4))
        for i in range(count):
            p = table + 4 + 28 * i
            out += [('interface_%d_guid' % i, p - vmt, 'guid', img.bytes(p, 16).hex(), 16),
                    ('interface_%d_vtable' % i, p + 16 - vmt, 'rel', img.u(p + 16), 4),
                    ('interface_%d_offset' % i, p + 20 - vmt, 'u4', img.u(p + 20), 4),
                    ('interface_%d_getter' % i, p + 24 - vmt, 'proc', img.u(p + 24), 4)]
        try:
            out += interface_stubs(img, vmt, table, count)
        except (ValueError, IndexError):
            pass
    table = img.u(vmt - 48)
    if table:
        count = img.u(table, 2)
        require(count < 4096, 'Unbounded DynamicTable')
        out.append(('dynamic_count', table - vmt, 'u2', count, 2))
        for i in range(count):
            p = table + 2 + 2 * i
            out.append(('dynamic_%d_index' % i, p - vmt, 'i2', img.u(p, 2, True), 2))
    return 'VMT', name, out


ADJUST = ((b'\x83\xc0', 1), (b'\x05', 4), (b'\x83\x44\x24\x04', 1), (b'\x81\x44\x24\x04', 4))


def interface_stubs(img, vmt, table, count):
    """The method tables (IMT) of the IntfTable entries and the adjustor thunks they point to.

    D7 lays out, before the IntfTable: the thunks, then one IMT (array of thunk pointers) per interface. An IMT
    runs to the next IMT or to the IntfTable; a thunk runs to the next thunk or to the first IMT, so its padding
    belongs to it. A thunk adjusts Self (`add eax,imm` or `add [esp+4],imm`) and continues either with
    `jmp rel32` to the implementing method (field `target`, a placed code address) or with position-independent
    bytes (a virtual dispatch). Every byte except the rel32 is a compiled byte run.
    """
    tables = sorted({img.u(table + 4 + 28 * i + 16) for i in range(count)} - {0})
    if not tables:
        return []
    out, slots = [], []
    for n, imt in enumerate(tables):
        end = tables[n + 1] if n + 1 < len(tables) else table
        require(imt < end and (end - imt) % 4 == 0 and end - imt <= 4096, 'IMT extent')
        for k in range((end - imt) // 4):
            at = imt + 4 * k
            out.append(('imt_%d_slot_%d' % (n, k), at - vmt, 'rel', img.u(at), 4))
            slots.append(img.u(at))
    thunks = sorted(set(slots))
    require(thunks and thunks[-1] < tables[0] and tables[0] - thunks[0] <= 8192, 'Thunk extent')
    for n, t in enumerate(thunks):
        end = thunks[n + 1] if n + 1 < len(thunks) else tables[0]
        code = img.bytes(t, end - t)
        head = None
        for prefix, width in ADJUST:
            if code.startswith(prefix) and len(code) >= len(prefix) + width:
                head = len(prefix) + width
        require(head is not None, 'Unknown interface thunk')
        if code[head:head + 1] == b'\xe9' and len(code) >= head + 5:
            out.append(('thunk_%d_head' % n, t - vmt, 'raw', code[:head + 1].hex(), head + 1))
            target = t + head + 5 + int.from_bytes(code[head + 1:head + 5], 'little', signed=True)
            out.append(('thunk_%d_target' % n, t + head + 1 - vmt, 'branch', target, 4))
            if len(code) > head + 5:
                out.append(('thunk_%d_tail' % n, t + head + 5 - vmt, 'raw', code[head + 5:].hex(), len(code) - head - 5))
        else:
            out.append(('thunk_%d_body' % n, t - vmt, 'raw', code.hex(), len(code)))
    return out


def named_cells(img, lo, hi):
    """{(kind, name casefold): {cells}} of every TypeInfo self cell in [lo, hi), plus ('VMT', class name): {VMTs}."""
    out = {}
    data = img.data
    start, size, raw, _ = next(s for s in img.sections if s[0] <= lo < s[0] + s[1])
    hi = min(hi, start + size)
    for at in range(raw + (lo - start), raw + (hi - start) - 8, 1):
        cell = start + at - raw
        if struct.unpack_from('<I', data, at)[0] != cell + 4:
            continue
        h = img.head(cell)
        if h:
            out.setdefault((h[0], h[1].casefold()), set()).add(cell)
    for at in range(raw + (lo - start), raw + (hi - start) - 80, 4):
        vmt = start + at - raw + 76
        if struct.unpack_from('<I', data, at)[0] != vmt:
            continue
        name = vmt_head(img, vmt)
        if name:
            out.setdefault(('VMT', name.casefold()), set()).add(vmt)
    return out


def target_head(img, at, kind):
    """(kind, name) of a TypeInfo cell or ('VMT', class name) of a VMT, or None."""
    if kind == 'VMT':
        name = vmt_head(img, at)
        return name and ('VMT', name)
    return img.head(at)


def code_range(img):
    start, size, raw, name = img.sections[0]
    return start, start + size


def model(compiled, ccell, native, ncell, resolve, self_key, resolve_address=lambda value: None):
    """Field models of the compiled TypeInfo at `ccell` placed at the native cell `ncell`.

    resolve(compiled ref) -> placement key or None. Returns (kind, name, rows, refused) where each row is
    (role, native va, width, model) and model is ['self', key] / ['nil'] / ['ref', key] / [encoding, value].
    """
    shape = vmt_layout if self_key.startswith('VMT:') else layout
    kind, name, left = shape(compiled, ccell)
    nkind, nname, right = shape(native, ncell)
    require(kind == nkind, 'Different kind')
    rows, refused = [], []
    shape = {role: (rel, width) for role, rel, _, _, width in right}
    for role, rel, encoding, value, width in left:
        if shape.get(role) != (rel, width):
            refused.append((role, 'layout'))
            continue
        if encoding == 'self':
            m = ['self', self_key]
        elif encoding == 'addr' or (encoding == 'proc' and value and value < 0xFE000000 and value != 1):
            key = resolve_address(value)
            if key is None:
                refused.append((role, 'unbound address'))
                continue
            m = ['addr', key]
        elif encoding == 'proc':
            m = ['u4', value]
        elif encoding == 'rel':
            m = ['rel', self_key, value - ccell] if value else ['nil']
        elif encoding == 'branch':
            key = resolve_address(value)
            if key is None:
                refused.append((role, 'unbound branch target'))
                continue
            m = ['branch', key, self_key, rel + 4]
        elif encoding == 'ref':
            if value == 0:
                m = ['nil']
            else:
                key = resolve(value)
                if key is None:
                    refused.append((role, 'unresolved reference'))
                    continue
                m = ['ref', key]
        else:
            m = [encoding, value]
        rows.append((role, ncell + rel, width, m))
    return kind, name, rows, refused


def encode(m, place, width):
    """(bytes, nasm) of one model; `place` maps a placement key to its native self cell."""
    tag = m[0]
    if tag == 'self':
        cell = place[m[1]]
        return struct.pack('<I', cell + 4), 'dd %#x+4' % cell
    if tag == 'rel':
        value = place[m[1]] + m[2]
        return struct.pack('<I', value), 'dd %#x%+d' % (place[m[1]], m[2])
    if tag == 'branch':
        value = place[m[1]] - (place[m[2]] + m[3])
        return struct.pack('<i', value), 'dd %#x-(%#x%+d)' % (place[m[1]], place[m[2]], m[3])
    if tag == 'raw':
        raw = bytes.fromhex(m[1])
        require(len(raw) == width, 'Raw run width')
        return raw, 'db ' + ', '.join('%#x' % b for b in raw)
    if tag == 'nil':
        return b'\0\0\0\0', 'dd 0'
    if tag in ('ref', 'addr'):
        cell = place[m[1]]
        return struct.pack('<I', cell), 'dd %#x' % cell
    if tag == 'ss':
        raw = m[1].encode('ascii')
        require(1 + len(raw) == width, 'ShortString width')
        return bytes([len(raw)]) + raw, ('db %d, "%s"' % (len(raw), m[1])) if raw else 'db 0'
    if tag == 'guid':
        raw = bytes.fromhex(m[1])
        return raw, 'db ' + ', '.join('%#x' % b for b in raw)
    fmt = {'u1': '<B', 'u2': '<H', 'i2': '<h', 'u4': '<I', 'i4': '<i', 'i8': '<q'}[tag]
    data = struct.pack(fmt, m[1])
    require(len(data) == width, 'Width of ' + tag)
    return data, ('%s %d' % ({'u1': 'db', 'u2': 'dw', 'i2': 'dw', 'i8': 'dq'}.get(tag, 'dd'), m[1]))
