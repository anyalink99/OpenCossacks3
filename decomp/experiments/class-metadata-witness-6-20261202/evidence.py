"""Evidence gates of the sixth class-witness route (class-metadata-witness-6-20261202).

Versioned copy of class-metadata-witness-5-20261201/evidence.py (installed). Every fifth-route gate is kept
unchanged; four evidence kinds are added (owner decisions of 2026-12-02 B1/B2 and the lead's ruling on unit
routines), each re-checked against the native image, the IDR map and the accepted ledger at every discover and verify
run:

* UNIT EVIDENCE BY IDR UNIT SEGMENT (B1, the rule of class-metadata-witness-4-20261201): a class without TypeInfo
  (vmtTypeInfo = nil) and without IDR method prefix may take the IDR unit whose code segment holds its VMT: the IDR
  symbol right after the VMT block names the unit and the symbol right before it is of the same unit or is the
  preceding unit's Initialization/Finalization. Unnamed `_UnitNNN` segments are never evidence.
* UNIT ROUTINES AS FIELD EVIDENCE: a cited instruction may lie in an installed routine that the IDR map names as a
  unit-level routine (`Unit.Name_XXXXXXXX`, no class part, at exactly that address) of the class's own native unit;
  the access must still be [reg + offset] with exactly the field's width (routine_kind "unit routine").
* INITTABLE FIELDS: a managed (string) field whose offset and type the native InitTable of the class lists (game RTTI,
  like a FieldTable entry); the witness compile compares the InitTable bytes as before.
* FIELD TYPED AS ITS NEAREST DECLARABLE ANCESTOR (B2): a pointer field whose real class (`native_type`, a unique class
  of the game metadata) is not declarable in the witness group may be declared with an ancestor of that class
  (`type_rule: "nearest declarable ancestor"`); every class strictly between the two is named in `not_declarable`
  with its reason and is not declared by the group; `type_code` items (optional) cite an installed instruction of a
  cited routine that loads the real class reference (mov reg, [VMT self cell]).

Fifth-route notes:

The third route accepted a declared field only from the game RTTI (FieldTable, PropInfo field accessor) and no
published property with a method accessor. This route keeps every third-route gate and adds two evidence kinds,
both re-checked against the native image and the accepted ledger at every discover and verify run:

* the third-route evidence kinds (FieldTable published field, PropInfo field accessor) are re-checked too;
* code-evidenced fields (declarations.json `evidence: "code"`): each cited instruction lies inside the accepted
  range of an installed routine (recovery/accepted.json), decodes to a memory access [reg + offset] of exactly the
  field's width, and the routine belongs to the class (an entry of its VMT / dynamic table or an IDR method name of
  the class); the field list of each declared class covers [parent InstanceSize, InstanceSize) with only compiler alignment
  holes (shorter than the next field's alignment, ending at its aligned offset; a tail shorter than 4 bytes);
* published properties with method accessors: every own PropInfo record of the compiled witness equals the native
  one (name, PropType name, Index, Default, NameIndex; field accessors by offset; virtual accessors by VMT offset;
  the stored constant); a method accessor must be bound to an installed body: the native accessor (static code
  address, or the native VMT entry of a virtual accessor) is an accepted ledger entry, and the witness method at the
  same place is either the dep_<VA> boundary naming exactly that address (declared units) or the accepted layer's
  own method compiled to that address (accepted-layer units: project.json function name Class_Method at that VA).

Declared units may declare no methods other than such dep_<VA> accessor boundaries (empty bodies, as the code
layers' dep_<VA> boundaries); fields keep the third-route naming (RTTI name, or F<Property>; code-evidenced fields
carry the name the game's own strings or the evidence give, recorded in declarations.json).
"""
import bisect
import json
import re
import struct

DEP = re.compile(r'\bdep_([0-9A-F]{8})\b')


def require(ok, why):
    if not ok:
        raise ValueError(why)


def ledger(read):
    """Accepted entry VA -> accepted ranges."""
    data = json.loads(read('recovery/accepted.json'))
    return {r['va']: [tuple(x) for x in r['ranges']] for r in data['functions']}


def accepted_names(manifest):
    """VA -> names of the accepted Pascal functions compiled to it (every layer of the manifest)."""
    out = {}
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        for f in layer.get('functions', []):
            out.setdefault(f['va'], set()).add(f['name'])
    return out


def type_name(image, cell):
    try:
        ti = image.u32(cell)
        return image.u8(ti), image.raw(ti + 2, image.u8(ti + 1)).decode('latin1')
    except (ValueError, IndexError, struct.error):
        return None


def bound(target, symbol, kind, accepted, names):
    """A method accessor of the witness is bound to the installed native body at `target`."""
    if target not in accepted or not symbol:
        return False
    if symbol.endswith('.dep_%08X' % target):
        return True
    parts = symbol.split('.')
    return kind == 'accepted-layer' and len(parts) >= 2 and '%s_%s' % (parts[-2], parts[-1]) in names.get(target, ())


def properties(native, image, v, wv, kind, accepted, names):
    """None when every own published property of the witness class equals the native one, else the reason."""
    nt, wt = native.u32(v - 60), image.u32(wv - 60)
    if not nt or not wt:
        return None if not nt and not wt else 'TypeInfo presence'
    nps, wps = native.props(nt), image.props(wt)
    if len(nps) != len(wps):
        return 'own published property count %d != %d' % (len(wps), len(nps))
    for a, b in zip(nps, wps):
        if a[0] != b[0] or a[5:] != b[5:]:
            return 'property %s: name/index/default/nameindex' % a[0]
        ta, tb = type_name(native, a[1]), type_name(image, b[1])
        if ta is None or ta != tb:
            return 'property %s: type %s != %s' % (a[0], tb, ta)
        for i, role in ((2, 'read'), (3, 'write'), (4, 'stored')):
            x, y = a[i], b[i]
            if x >> 24 == 0xFF or x in (0, 1):
                if x != y:
                    return 'property %s: %s accessor %#x != %#x' % (a[0], role, y, x)
            elif x >> 24 == 0xFE:
                if x != y:
                    return 'property %s: %s virtual slot %#x != %#x' % (a[0], role, y, x)
                target = native.u32(v + (x & 0xFFFF))
                symbol = image.publics.get(image.u32(wv + (y & 0xFFFF)))
                if not bound(target, symbol, kind, accepted, names):
                    return 'property %s: %s slot method %s not bound to installed %#x' % (a[0], role, symbol, target)
            else:
                if y >> 24 in (0xFE, 0xFF) or y in (0, 1) or not bound(x, image.publics.get(y), kind, accepted, names):
                    return 'property %s: %s method %s not bound to installed %#x' % (a[0], role, image.publics.get(y), x)
    return None


def _routines(native, meta_class, idr_methods):
    out = {s['address'] for s in meta_class['virtual_methods']} | {d['address'] for d in meta_class['dynamic_methods']}
    return out | idr_methods.get(meta_class['name'], set())


def idr_methods(idr_text):
    out = {}
    for off, cls in re.findall(r'^\s*0001:([0-9A-Fa-f]{8})\s+\w+\.(\w+)\.\w+_[0-9A-Fa-f]{8}\s*$', idr_text, re.M):
        out.setdefault(cls, set()).add(int(off, 16) + 0x401000)
    return out


def declared_fields(read, native, decl, meta, idr_text):
    """Re-check the declarations.json evidence of every declared class; returns the number of checked items."""
    import capstone
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    md.detail = True
    accepted = ledger(read)
    byvmt = {c['vmt']: c for c in meta['classes']}
    methods = idr_methods(idr_text)
    units = {}
    for unit, cls in re.findall(r'^\s*0001:[0-9A-Fa-f]+\s+(\w+)\.(\w+)\.\w+_[0-9A-Fa-f]{8}\s*$', idr_text, re.M):
        units.setdefault(cls, set()).add(unit)
    checked = 0
    for c in decl['classes']:
        v = int(c['vmt'], 16)
        mc = byvmt[v]
        require(mc['name'] == c['cls'] and native.u32(v - 40) == c['instance_size'], 'Class record: ' + c['cls'])
        parent = byvmt[mc['parent']]
        require(parent['name'] == c['parent'] and parent['size'] == c['parent_instance_size'], 'Parent: ' + c['cls'])
        if c['unit_evidence'] == 'IDR method prefix':  # third-route rule: no RTTI unit, one IDR unit prefix
            require(not mc['unit'] and units.get(c['cls']) == {c['unit']} and not re.match(r'_Unit\d+$', c['unit']),
                    'Unit evidence: ' + c['cls'])
        elif c['unit_evidence'] == 'IDR unit segment':  # sixth route (B1): no TypeInfo, no IDR method prefix
            require(not mc['unit'] and not units.get(c['cls']) and segment_unit(native, v, idr_text) == c['unit'],
                    'Unit evidence: ' + c['cls'])
        else:
            require(c['unit_evidence'] == 'RTTI unit name' and mc['unit'] == c['unit'], 'Unit evidence: ' + c['cls'])
        pos = c['parent_instance_size']
        nprops = native.props(native.u32(v - 60)) if native.u32(v - 60) else []
        readers = {}
        for p in nprops:
            for acc in (p[2], p[3]):
                if acc >> 24 == 0xFF:
                    readers.setdefault(acc & 0xFFFFFF, set()).add(p[0])
        routines = _routines(native, mc, methods)
        local = unit_routines(idr_text).get(c['unit'].lower(), set())  # sixth route: unit-level routines
        nit, init = native.u32(v - 64), {}
        if nit and native.u8(nit) == 14:  # InitTable: managed field offset -> type name
            for a, _, r in native.record(nit):
                if r.startswith('field_type#'):
                    init[native.u32(a + 4)] = type_name(native, native.u32(a))
        for f in sorted(c['fields'], key=lambda f: f['offset']):
            gap = f['offset'] - pos
            align = f.get('align', min(4, f['size']))  # compiler alignment of the field (8 for a method pointer under $A8)
            require(align in (1, 2, 4, 8) and 0 <= gap < align and f['offset'] % align == 0 or gap == 0,
                    'Field hole before %s.%s' % (c['cls'], f['name']))
            if f['evidence'] == 'PropInfo field accessor':
                require(f['offset'] in readers, 'No PropInfo field accessor: %s.%s' % (c['cls'], f['name']))
            elif f['evidence'] == 'FieldTable':
                require(field_table(native, v).get(f['offset']) == f['name'], 'No FieldTable entry: %s.%s' % (c['cls'], f['name']))
            elif f['evidence'] == 'InitTable':  # sixth route: a managed field that the native InitTable lists
                tn = init.get(f['offset'])
                require(tn is not None and f['size'] == 4 and tn[1].lower() == MANAGED.get(f['type'].lower(), '?'),
                        'No InitTable entry: %s.%s' % (c['cls'], f['name']))
            else:
                require(f['evidence'] == 'code' and f['code'], 'Unknown field evidence: %s.%s' % (c['cls'], f['name']))
                for item in f['code']:
                    va, routine = int(item['va'], 16), int(item['routine'], 16)
                    kind = item.get('routine_kind', 'method')
                    require(kind in ('method', 'unit routine'), 'Routine kind at %#x' % va)
                    require(routine in (routines if kind == 'method' else local),
                            'Routine %#x is not a %s of %s' % (routine, kind, c['cls']))
                    require(any(a <= va < b for a, b in accepted.get(routine, ())), 'Not inside an installed routine: %#x' % va)
                    ins = next(md.disasm(native.raw(va, 16), va), None)
                    require(ins is not None and ins.mnemonic == item['insn'].split()[0], 'Instruction at %#x' % va)
                    mem = [op for op in ins.operands if op.type == capstone.x86.X86_OP_MEM]
                    width = f.get('element_size', f['size'])  # array fields: element accesses inside the field
                    require(len(mem) == 1 and f['offset'] <= mem[0].mem.disp < f['offset'] + f['size']
                            and (mem[0].mem.disp - f['offset']) % width == 0 and mem[0].mem.index == 0
                            and mem[0].size == width and f['size'] % width == 0, 'Field access at %#x' % va)
                    checked += 1
            if f.get('type_rule') or f.get('native_type'):
                checked += ancestor_type(native, f, c, decl, byvmt, accepted, md)
            pos = f['offset'] + f['size']
        require(0 <= c['instance_size'] - pos < 4, 'Unexplained tail bytes: ' + c['cls'])
    return checked


MANAGED = {'string': 'string', 'ansistring': 'string'}
_SYMS = {}


def _symbols(idr_text):
    if idr_text not in _SYMS:
        _SYMS.clear()
        _SYMS[idr_text] = sorted((int(a, 16) + 0x401000, s)
                                 for a, s in re.findall(r'^\s*0001:([0-9A-Fa-f]{8})\s+(\S+)\s*$', idr_text, re.M))
    return _SYMS[idr_text]


def segment_unit(native, v, idr_text):
    """B1: the IDR unit whose code segment holds the VMT of a class without TypeInfo (None when not evidenced)."""
    syms = _symbols(idr_text)
    vas = [a for a, _ in syms]
    if native.u32(v - 76) != v or native.u32(v - 60):
        return None
    i = bisect.bisect_right(vas, v - 76)
    if i == 0 or i >= len(syms):
        return None
    unit = syms[i][1].split('.')[0]
    before = syms[i - 1][1]
    if re.match(r'_Unit\d+$', unit) or not (before.split('.')[0] == unit
                                             or re.search(r'\.(Initialization|Finalization)_[0-9A-F]{8}$', before)):
        return None
    return unit


def unit_routines(idr_text):
    """Unit (lower case) -> entry VAs of the IDR unit-level routines `Unit.Name_XXXXXXXX` (no class part) whose suffix
    is their own address."""
    out = {}
    for off, unit, name, va in re.findall(r'^\s*0001:([0-9A-Fa-f]{8})\s+(\w+)\.(\w+)_([0-9A-F]{8})\s*$', idr_text, re.M):
        a = int(off, 16) + 0x401000
        if a == int(va, 16) and not re.match(r'_Unit\d+$', unit) and name not in ('Initialization', 'Finalization'):
            out.setdefault(unit.lower(), set()).add(a)
    return out


def ancestor_type(native, f, c, decl, byvmt, accepted, md):
    """B2: the declared class type of a pointer field is an ancestor of its real class; returns the checked items."""
    require(f.get('type_rule') == 'nearest declarable ancestor' and f['size'] == 4 and f.get('native_type'),
            'Type rule: %s.%s' % (c['cls'], f['name']))
    real = [m for m in byvmt.values() if m['name'] == f['native_type'] and native.u32(m['vmt'] - 76) == m['vmt']]
    require(len(real) == 1, 'Native type is not a unique game class: ' + f['native_type'])
    chain, p = [], real[0]['vmt']
    while p in byvmt:
        chain.append(byvmt[p]['name'])
        p = byvmt[p]['parent']
    require(f['type'] in chain[1:], 'Declared type %s is not an ancestor of %s' % (f['type'], f['native_type']))
    between = chain[:chain.index(f['type'])]
    declared = {x['cls'] for x in decl['classes']}
    require(set(between) == set(f.get('not_declarable', {})) and not set(between) & declared,
            'Classes between %s and %s: %s' % (f['native_type'], f['type'], between))
    n = 0
    routines = {int(x['routine'], 16) for x in f.get('code', [])}
    for item in f.get('type_code', []):  # mov reg, [VMT self cell of the real class] in a cited routine
        va, routine = int(item['va'], 16), int(item['routine'], 16)
        require(routine in routines and any(a <= va < b for a, b in accepted.get(routine, ())),
                'Type evidence routine at %#x' % va)
        ins = next(md.disasm(native.raw(va, 16), va), None)
        mem = [op for op in (ins.operands if ins else []) if op.type == 3]
        require(ins is not None and ins.mnemonic == 'mov' and len(mem) == 1 and mem[0].mem.base == 0
                and mem[0].mem.index == 0 and native.u32(mem[0].mem.disp & 0xFFFFFFFF) == real[0]['vmt'],
                'Class reference load at %#x' % va)
        n += 1
    return n


def field_table(native, v):
    """Published fields of a class (FieldTable): offset -> name."""
    ft = native.u32(v - 56)
    out = {}
    if ft:
        p = ft + 6
        for _ in range(native.u16(ft)):
            out[native.u32(p)] = native.raw(p + 7, native.u8(p + 6)).decode('latin1')
            p += 7 + native.u8(p + 6)
    return out


def declared_methods(text):
    """Method names declared by a declared unit: only dep_<VA> accessor boundaries are allowed."""
    head = re.split(r'^\s*implementation\b', text, flags=re.I | re.M)[0]
    head = re.sub(r"\{[^}]*\}|//[^\n]*|\(\*.*?\*\)", ' ', head, flags=re.S)
    names = re.findall(r'\b(?:procedure|function|constructor|destructor)\s+(\w+)', head, re.I)
    for n in names:
        require(DEP.fullmatch(n), 'Declared unit declares a method other than a dep_<VA> boundary: ' + n)
    used = set(re.findall(r'\b(?:read|write|stored)\s+(dep_[0-9A-F]{8})\b', head))
    require(set(names) == used, 'A dep_<VA> boundary is not a property accessor: %s' % sorted(set(names) - used))
    return {int(DEP.fullmatch(n).group(1), 16) for n in names}
