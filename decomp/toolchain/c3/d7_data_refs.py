"""Version 1 identities of compiler-emitted data that a body references but the MAP does not name (d7-data-refs-v1).

The strict body proof binds a relocated operand only through a pinned binding, an internal target, a typed symbol span,
a read-only literal, an immortal AnsiString or a resource string. Delphi 7 also emits data that no MAP symbol names and
that the existing binders (AnsiString TypeInfo cells, d7_typeinfo_objects_v3, PChar literals with characters, VMT
self-pointers of TC<slot> classes, typed constants in code) do not cover. Each operand pair below is bound only when
both fields are relocated at the same body offset, the compiled target is not bound yet, and the data both targets
denote is proved identical byte for byte (relocated cells: bound to each other); the full body proof (instructions,
operand layout, CFG, every other operand) then runs unchanged. Six kinds, nothing else:

* ``typeinfo``: TypeInfo cells (`mov reg, [cell]` for SetLength/FinalizeArray/_VarClr/record helpers) compared by the
  d7_typeinfo_objects_v3 structure (SHA-pinned chain v1 -> v2 -> v3) with one addition, ``d7-typeinfo-objects-v4``: a
  compiled class element named ``TC<slot>`` (the accepted name of a class standing for the native VMT whose
  vmtSelfPtr slot is <slot>, as the VMT binder requires) matches a native tkClass record whose ClassType VMT is exactly
  <slot> + 76 and whose slot holds that VMT; parent chain and PropCount are still compared. Variant/OleVariant cells and
  dynamic-array cells are bound by the v3 structure; this module makes that identity available to the exception and
  case profiles too (the probe called it only on the plain path).
* ``class_ref``: a class reference `mov reg, [slot]` (e.g. `raise Exception.Create`) to a VMT self-pointer slot of a
  class that is not a TC<slot> stand-in: both slots hold slot + 76, the class names (vmtClassName) are equal and unique
  among all VMTs of the native code section, and the classes agree in InstanceSize, the nil-ness of the interface, auto,
  field, method and dynamic tables, the InitTable record structure (v4) and, recursively, the parent class.
* ``post_body_pool``: the empty PChar literal '' and a by-value GUID copy (CreateOleObject's IDispatch IID) that the
  compiler places after the body, before the next MAP point, addressed by `push imm32` / `mov r32, imm32`: the
  compiled pool [body end, next MAP point) is free of relocations and byte-identical to the native bytes of the same
  length after the native body end (also relocation free), and the target lies at the same distance past both body
  ends. AnsiString literal records and non-empty printable PChar literals are left to their binders; a referent is
  `guid` (4-aligned, 16 bytes inside the pool) or `empty_pchar` (a zero byte).
* ``local_tconst``: typed constants declared inside a routine. The MAP lists them under their bare names, which the
  probe's unit-qualified symbol bindings never match. The compiled target is the start of such a symbol (or of unnamed
  data) in the DATA contribution of the body's own unit, and no symbol of that contribution is a dep_ stand-in; every
  operand of the body into that contribution maps to its native operand by one common displacement; the whole
  contribution equals the native bytes at that displacement in an initialized native DATA section, relocated dwords at
  the same offsets in both images, each compiled relocated value bound to the native one.
* ``resstring_imports``: the compiler's resource-string import table of a unit initialization (`mov eax, table; call
  @InitResStringImports`): Count equal (1..4096), relocations exactly at the 2*Count entry dwords in both images, each
  variable address bound, each import cell relocated in both images and holding a resource-string record whose
  resource_string_identity (module bound, texts in all languages) is equal. The compiled table lies in the code
  contribution of the body's unit.
* ``resstring_import_cell``: the same family under {$G+}: `mov eax, [cell]` loading another unit's resourcestring
  record through a cell in initialized data, relocated in both images; the two records have the same
  resource_string_identity (module bound) and a bound compiled record is bound to the native one.

``bindings`` returns {compiled_va: record}; ``replay`` re-derives the records from the images and requires them to be
equal (the evidence a round's proof stores). The body keeps its own CFG profile, so the installer replays it unchanged.
"""
import hashlib
import re
import struct
import types
from pathlib import Path

from address_link import image_bytes, relocation_types, resource_string_identity, sha

PROFILE = 'd7-data-refs-v1'
TYPEINFO_PROFILE = 'd7-typeinfo-objects-v4'
HERE = Path(__file__).resolve().parent
V1_SHA256 = '3f74522eade3c090b27cf6cc79c1002c0bb2f6ee2768fd699af15999022f1629'
V2_SHA256 = '8364f4eeabd2eefca11a84054f24a5bbd689e7b41d0373017df8367c89e3dd00'
V3_SHA256 = '8e3d16cfabc127fe384d791a87ec004439d4d42105238efb75ce7f475b7415d1'
CODE, UNINIT = 0x20000000, 0x80
_CLASS_OLD = "        return None if up is None else (kind, label, count, up)\n"
_CLASS_NEW = "        return None if up is None else (kind, label, count, up, ('vmt', _dword(pe, p)))\n"
_CMP_OLD = "        if a is None or a != b:\n"
_CMP_NEW = "        if a is None or not same(native_pe, a, b):\n"
_SAME = '''

_SLOT_NAME = re.compile(rb'TC([0-9A-F]{8})')


def same(native_pe, a, b):
    """d7-typeinfo-objects-v4 structural equality: v3 equality, except that a compiled tkClass node named TC<slot>
    matches a native tkClass node whose ClassType VMT is <slot> + 76 (and the slot holds that VMT). The VMT addresses
    themselves are never compared."""
    if isinstance(a, tuple) and isinstance(b, tuple):
        if len(a) != len(b):
            return False
        if len(a) == 5 and a[0] == 7 and isinstance(a[4], tuple) and a[4][:1] == ('vmt',):
            if b[0] != 7 or not (isinstance(b[4], tuple) and b[4][:1] == ('vmt',)):
                return False
            if a[1] != b[1]:
                m = _SLOT_NAME.fullmatch(b[1])
                vmt = a[4][1]
                if not m or vmt is None or int(m.group(1), 16) + 76 != vmt or _dword(native_pe, vmt - 76) != vmt:
                    return False
            return same(native_pe, a[2], b[2]) and same(native_pe, a[3], b[3])
        return all(same(native_pe, x, y) for x, y in zip(a, b))
    return a == b
'''


def _load_typeinfo_v4():
    v1, v2, v3 = (HERE / n for n in ('d7_typeinfo_objects.py', 'd7_typeinfo_objects_v2.py', 'd7_typeinfo_objects_v3.py'))
    for path, digest in ((v1, V1_SHA256), (v2, V2_SHA256), (v3, V3_SHA256)):
        assert hashlib.sha256(path.read_bytes()).hexdigest() == digest, path.name + ' changed'
    import d7_typeinfo_objects_v2 as V2
    import d7_typeinfo_objects_v3 as V3
    text = v1.read_bytes().decode('utf-8')
    for old, new in ((V2._OLD, V2._NEW), V3._DEPTH, (_CLASS_OLD, _CLASS_NEW), (_CMP_OLD, _CMP_NEW)):
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    text = text.replace("PROFILE = 'd7-typeinfo-objects-v1'", f"PROFILE = '{TYPEINFO_PROFILE}'") + _SAME
    text = text.replace('from address_link import image_bytes, relocation_types\n',
                        'import re\nfrom address_link import image_bytes, relocation_types\n')
    module = types.ModuleType('d7_typeinfo_objects_v4_impl')
    module.__file__ = str(v1)
    exec(compile(text, str(v1) + ' [v4 d7_data_refs]', 'exec'), module.__dict__)
    assert module.PROFILE == TYPEINFO_PROFILE
    return module


TI = _load_typeinfo_v4()


# ---------------------------------------------------------------------------------------------------------- helpers
def _section(pe, va):
    return pe.get_section_by_rva(va - pe.OPTIONAL_HEADER.ImageBase)


def _is_code(pe, va):
    s = _section(pe, va)
    return s is not None and bool(s.Characteristics & CODE)


def _is_data(pe, va, size=1):
    """Initialized, non-code data (raw bytes present for the whole span)."""
    s = _section(pe, va)
    if s is None or s.Characteristics & (CODE | UNINIT):
        return False
    lo = va - pe.OPTIONAL_HEADER.ImageBase - s.VirtualAddress
    return 0 <= lo and lo + size <= s.SizeOfRawData and _section(pe, va + size - 1) is s


def _bytes(pe, va, size):
    try:
        return image_bytes(pe, va, size)
    except Exception:
        return None


def _dword(pe, va):
    raw = _bytes(pe, va, 4)
    return None if raw is None else int.from_bytes(raw, 'little')


_RELOCS = {}


def _relocs(pe):
    key = id(pe)
    if key not in _RELOCS:
        _RELOCS[key] = (pe, set(relocation_types(pe)))
    return _RELOCS[key][1]


class Layout:
    """MAP segment contributions and public points of the compiled image (segment 1 = code, 2 = DATA/BSS)."""

    def __init__(self, map_text, pe):
        code = next(s for s in pe.sections if s.Characteristics & CODE)
        data = next(s for s in pe.sections if s.Name.rstrip(b'\0') == b'DATA')
        bases = {1: pe.OPTIONAL_HEADER.ImageBase + code.VirtualAddress, 2: pe.OPTIONAL_HEADER.ImageBase + data.VirtualAddress}
        self.contributions, self.points, self.names = [], {1: set(), 2: set()}, {}
        for line in map_text.splitlines():
            m = re.match(r'\s*(000[12]):([0-9A-Fa-f]{8})\s+([0-9A-Fa-f]{8})\s+C=(\w+).*\bM=(\S+)', line)
            if m:
                seg = int(m[1])
                lo = bases[seg] + int(m[2], 16)
                self.contributions.append(dict(segment=seg, start=lo, end=lo + int(m[3], 16), cls=m[4], unit=m[5]))
                continue
            m = re.match(r'\s*(000[12]):([0-9A-Fa-f]{8})\s+(\S+)\s*$', line)
            if m:
                self.points[int(m[1])].add(bases[int(m[1])] + int(m[2], 16))
                self.names.setdefault(bases[int(m[1])] + int(m[2], 16), set()).add(m[3])

    def contribution(self, va, segment, unit=None):
        hits = [c for c in self.contributions if c['segment'] == segment and c['start'] <= va < c['end']]
        if len(hits) != 1 or (unit is not None and hits[0]['unit'].lower() != unit.lower()):
            return None
        return hits[0]

    def code_upper(self, at):
        """The body's MAP upper bound: the next public point or contribution end after `at` (graph_link semantics)."""
        c = self.contribution(at, 1)
        if c is None:
            return None
        later = [p for p in self.points[1] if at < p < c['end']]
        return min(later + [c['end']])


# ------------------------------------------------------------------------------------------------------- class refs
_VMTS = {}


def _vmt_name(pe, vmt):
    p = _dword(pe, vmt - 44)
    if p is None or not _is_code(pe, p):
        return None
    head = _bytes(pe, p, 1)
    return None if head is None else _bytes(pe, p + 1, head[0])


def _vmt_names(pe):
    """{class name: [VMT, ...]} over every 4-aligned self-pointer slot (slot holds slot + 76) of the code sections."""
    key = id(pe)
    if key not in _VMTS:
        names = {}
        for s in pe.sections:
            if not s.Characteristics & CODE:
                continue
            base = pe.OPTIONAL_HEADER.ImageBase + s.VirtualAddress
            data = s.get_data()[:s.Misc_VirtualSize]
            words = struct.unpack('<%dI' % (len(data) // 4), data[:len(data) // 4 * 4])
            for k, w in enumerate(words):
                if w == base + 4 * k + 76:
                    nm = _vmt_name(pe, w)
                    if nm:
                        names.setdefault(nm, []).append(w)
        _VMTS[key] = (pe, names)
    return _VMTS[key][1]


def _init_shape(pe, ti):
    """A class InitTable: an unnamed tkRecord (kind 14, empty name) with Size, Count and (field TypeInfo cell, offset)
    pairs; every field type is compared by the v4 structure."""
    head = _bytes(pe, ti, 2)
    if head is None or head != bytes([14, 0]) or not _is_code(pe, ti):
        return None
    size, count = _dword(pe, ti + 2), _dword(pe, ti + 6)
    if size is None or count is None or count > 4096:
        return None
    fields = []
    for k in range(count):
        cell, offset = _dword(pe, ti + 10 + 8 * k), _dword(pe, ti + 14 + 8 * k)
        if cell is None or offset is None or not _is_code(pe, cell):
            return None
        inner = TI.shape(pe, _dword(pe, cell))
        if inner is None:
            return None
        fields.append((inner, offset))
    return (14, b'', size, tuple(fields))


def _class_shape(pe, vmt, depth=0):
    """InstanceSize, table nil-ness, InitTable structure and parent chain of the class at `vmt`; None if unsupported."""
    if depth > 32 or vmt is None or _dword(pe, vmt - 76) != vmt:
        return None
    name = _vmt_name(pe, vmt)
    fields = [_dword(pe, vmt + off) for off in (-72, -68, -64, -60, -56, -52, -48, -40, -36)]
    if name is None or None in fields:
        return None
    intf, auto, init, typeinfo, ftable, mtable, dtable, size, parent = fields
    init_shape = _init_shape(pe, init) if init else 'nil'
    if init_shape is None:
        return None
    if parent:
        parent_vmt = _dword(pe, parent)
        up = _class_shape(pe, parent_vmt, depth + 1)
        if up is None:
            return None
    else:
        up = 'nil'
    flags = tuple(bool(x) for x in (intf, auto, typeinfo, ftable, mtable, dtable))
    return (name, size, flags, init_shape, up)


def _class_ref(cc, ct, n, nt):
    if not (_is_code(cc, ct) and _is_code(n, nt)):
        return None
    if _dword(cc, ct) != ct + 76 or _dword(n, nt) != nt + 76:
        return None
    cname = _vmt_name(cc, ct + 76)
    if cname is None or re.fullmatch(rb'TC[0-9A-F]{8}', cname):
        return None  # TC<slot> stand-ins are the VMT binder's business
    if _vmt_names(n).get(cname) != [nt + 76]:
        return None  # the native class name must be unique among the native VMTs
    a, b = _class_shape(n, nt + 76), _class_shape(cc, ct + 76)
    if a is None or not TI.same(n, a, b):
        return None
    return dict(kind='class_ref', class_name=cname.decode('latin-1'), native_vmt=nt + 76,
                native_vmt_sha256=sha(image_bytes(n, nt, 76)))


# ------------------------------------------------------------------------------------------------- post-body pool
def _address_immediate(code, at, field):
    """The relocated field at body offset `field` is the imm32 of `push imm32` (68) or `mov r32, imm32` (B8+r)."""
    from address_link import decode
    if field < 1 or code[field - 1] not in (0x68, *range(0xb8, 0xc0)):
        return False
    try:
        ins = decode(bytes(code), at)
    except Exception:
        return False
    return any(i.address - at == field - 1 and i.size == 5 for i in ins)


def _pool(cc, at, code, n, va, raw, ct, nt, layout, field):
    cend, nend = at + len(code), va + len(raw)
    upper = layout.code_upper(at)
    if upper is None or not cend <= ct < upper or nt - nend != ct - cend or upper - cend > 4096:
        return None
    size = upper - cend
    cb, nb = _bytes(cc, cend, size), _bytes(n, nend, size)
    if cb is None or cb != nb or not (_is_code(cc, cend) and _is_code(n, nend)):
        return None
    if any(x in _relocs(cc) for x in range(cend - 3, upper)) or any(x in _relocs(n) for x in range(nend - 3, nend + size)):
        return None  # relocation free (no field of the pool, nor one straddling its start)
    off = ct - cend
    if not _address_immediate(code, at, field):
        return None  # only `push imm32` / `mov r32, imm32` take the address of '' or of a GUID copy
    if off >= 8 and nb[off - 8:off - 4] == bytes([0xff] * 4):
        return None  # an AnsiString literal record: the literal binders' business
    end = nb.find(0, off)
    if nb[off] != 0 and end > off and all(0x20 <= x < 0x7f for x in nb[off:end]):
        return None  # a non-empty PChar literal: the PChar binder's business
    if ct % 4 == 0 and off + 16 <= size:
        referent = 'guid'  # a 16-byte by-value constant (CreateOleObject's IID_IDispatch copy)
    elif nb[off] == 0:
        referent = 'empty_pchar'
    else:
        return None
    return dict(kind='post_body_pool', referent=referent, offset=off, pool_size=size, pool_sha256=sha(nb),
                referent_hex=nb[off:off + (16 if referent == 'guid' else 1)].hex())


# ------------------------------------------------------------------------------------------------- local tconsts
def _local_tconsts(cc, at, code, n, va, raw, pairs, bind, layout, unit):
    """{ct: record} for the operands of this body into its unit's anonymous DATA contribution(s)."""
    out = {}
    groups = {}
    for ct, nt in pairs:
        c = layout.contribution(ct, 2, unit)
        if c is None or c['cls'] != 'DATA':
            continue
        groups.setdefault((c['start'], c['end']), []).append((ct, nt))
    crel, nrel = _relocs(cc), _relocs(n)
    for (lo, hi), refs in groups.items():
        deltas = {nt - ct for ct, nt in refs}
        named = {p for p in layout.points[2] if lo <= p < hi}
        # the MAP lists routine-local typed constants under their bare names; a dep_ stand-in for a native global is
        # bound by name instead, and every operand must address the start of a listed constant (or of an unnamed one)
        if len(deltas) != 1 or any(nm.lower().startswith('dep_') for p in named for nm in layout.names.get(p, ())):
            continue
        if named and any(ct not in named for ct, _ in refs):
            continue
        d = deltas.pop()
        size = hi - lo
        if not (_is_data(cc, lo, size) and _is_data(n, lo + d, size)):
            continue
        cb, nb = _bytes(cc, lo, size), _bytes(n, lo + d, size)
        if cb is None or nb is None:
            continue
        cr = {x - lo for x in crel if lo - 3 <= x < hi}
        nr = {x - lo - d for x in nrel if lo + d - 3 <= x < hi + d}
        if cr != nr or any(o < 0 or o + 4 > size for o in cr):
            continue
        ok, masked_c, masked_n = True, bytearray(cb), bytearray(nb)
        for o in sorted(cr):
            cv, nv = int.from_bytes(cb[o:o + 4], 'little'), int.from_bytes(nb[o:o + 4], 'little')
            if bind.get(cv) != nv:
                ok = False
                break
            masked_c[o:o + 4] = masked_n[o:o + 4] = bytes(4)
        if not ok or masked_c != masked_n:
            continue
        for ct, nt in refs:
            out[ct] = dict(kind='local_tconst', native_va=nt, contribution=[lo, hi], displacement=d,
                           native_sha256=sha(nb), relocated_offsets=sorted(cr))
    return out


# --------------------------------------------------------------------------------------------- resstring imports
def _resstring_imports(cc, ct, n, nt, bind, layout, unit):
    if not (_is_code(cc, ct) and _is_code(n, nt)) or layout.contribution(ct, 1, unit) is None:
        return None
    count = _dword(cc, ct)
    if count is None or count != _dword(n, nt) or not 1 <= count <= 4096:
        return None
    size = 4 + 8 * count
    crel, nrel = _relocs(cc), _relocs(n)
    want = {4 + 4 * k for k in range(2 * count)}
    if {x - ct for x in crel if ct - 3 <= x < ct + size} != want or {x - nt for x in nrel if nt - 3 <= x < nt + size} != want:
        return None
    entries = []
    for k in range(count):
        cvar, ccell = _dword(cc, ct + 4 + 8 * k), _dword(cc, ct + 8 + 8 * k)
        nvar, ncell = _dword(n, nt + 4 + 8 * k), _dword(n, nt + 8 + 8 * k)
        if None in (cvar, ccell, nvar, ncell) or bind.get(cvar) != nvar:
            return None
        if not (_is_data(cc, ccell, 4) and _is_data(n, ncell, 4)) or ccell not in crel or ncell not in nrel:
            return None
        a, b = resource_string_identity(cc, _dword(cc, ccell)), resource_string_identity(n, _dword(n, ncell))
        if not a or not b or bind.get(a[0]) != b[0] or a[1] != b[1]:
            return None
        entries.append(dict(native_variable=nvar, native_import_cell=ncell, native_record=_dword(n, ncell),
                            texts_sha256=sha(repr(sorted(b[1].items())).encode())))
    return dict(kind='resstring_imports', count=count, entries=entries)


def _resstring_cell(cc, ct, n, nt, bind):
    """{$G+} access to another unit's resourcestring: `mov eax, [cell]` where the cell, in initialized data of both
    images and relocated in both, holds the address of a resource-string record; the two records have the same
    resource_string_identity (module bound, texts in all languages) and, if the compiled record is bound, it is bound
    to the native one."""
    if not (_is_data(cc, ct, 4) and _is_data(n, nt, 4)) or ct not in _relocs(cc) or nt not in _relocs(n):
        return None
    cv, nv = _dword(cc, ct), _dword(n, nt)
    if cv in bind and bind[cv] != nv:
        return None
    a, b = resource_string_identity(cc, cv), resource_string_identity(n, nv)
    if not a or not b or bind.get(a[0]) != b[0] or a[1] != b[1]:
        return None
    return dict(kind='resstring_import_cell', native_record=nv, texts_sha256=sha(repr(sorted(b[1].items())).encode()))


# ------------------------------------------------------------------------------------------------------ bindings
def bindings(compiled_pe, at, code, native_pe, va, raw, bind, layout, unit, native_relocations=None):
    """Add compiled->native identities of the five data kinds to `bind`; returns {compiled_va: record}."""
    cc, n = compiled_pe, native_pe
    if len(code) != len(raw):
        return {}
    nrel = native_relocations if native_relocations is not None else _relocs(n)
    crel = _relocs(cc)
    pairs, seen, fields = [], {}, {}
    for off in range(len(raw) - 3):
        if va + off not in nrel or at + off not in crel:
            continue
        ct, nt = int.from_bytes(code[off:off + 4], 'little'), int.from_bytes(raw[off:off + 4], 'little')
        if ct in bind:
            continue
        if seen.setdefault(ct, nt) != nt:
            seen[ct] = None  # one compiled target, two native ones: never bound here
        pairs.append((ct, nt))
        fields.setdefault(ct, []).append(off)
    pairs = [(ct, nt) for ct, nt in dict.fromkeys(pairs) if seen.get(ct) is not None]
    added = {}
    for ct, nt in pairs:
        if ct in added:
            continue
        rec = None
        nti, cti = TI.typeinfo_of_cell(n, nt), TI.typeinfo_of_cell(cc, ct)
        if nti is not None and cti is not None:
            a, b = TI.shape(n, nti), TI.shape(cc, cti)
            if a is not None and TI.same(n, a, b):
                rec = dict(kind='typeinfo', type_kind=a[0], profile=TYPEINFO_PROFILE,
                           native_cell_sha256=sha(image_bytes(n, nt, 12)))
        if rec is None:
            rec = _class_ref(cc, ct, n, nt)
        if rec is None:
            rec = _resstring_imports(cc, ct, n, nt, bind, layout, unit)
        if rec is None:
            rec = _resstring_cell(cc, ct, n, nt, bind)
        if rec is None and all(_address_immediate(code, at, f) for f in fields[ct]):
            rec = _pool(cc, at, code, n, va, raw, ct, nt, layout, fields[ct][0])
        if rec is not None:
            rec['native_va'] = nt
            added[ct] = rec
    rest = [(ct, nt) for ct, nt in pairs if ct not in added]
    added.update(_local_tconsts(cc, at, code, n, va, raw, rest, {**bind, **{k: v['native_va'] for k, v in added.items()}},
                                layout, unit))
    for ct, rec in added.items():
        rec['profile_rule'] = PROFILE
        assert bind.setdefault(ct, rec['native_va']) == rec['native_va'], ('data ref bound twice', hex(ct))
    return added


def replay(compiled_pe, at, code, native_pe, va, raw, bind, layout, unit, records):
    """Re-derive the stored records from the images: every record must be produced again, identically."""
    base = {k: v for k, v in bind.items() if k not in records}
    again = bindings(compiled_pe, at, code, native_pe, va, raw, base, layout, unit)
    norm = lambda r: {str(k): v for k, v in sorted(r.items())}
    for k, rec in records.items():
        if k not in again or norm(again[k]) != norm(rec):
            raise AssertionError('d7_data_refs_replay_mismatch_%08x' % k)
    return again
