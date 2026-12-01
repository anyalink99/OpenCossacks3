"""Evidence gates of the fifth class-witness route (class-metadata-witness-5-20261201).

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
        for f in sorted(c['fields'], key=lambda f: f['offset']):
            gap = f['offset'] - pos
            align = f.get('align', min(4, f['size']))  # compiler alignment of the field (8 for a method pointer under $A8)
            require(align in (1, 2, 4, 8) and 0 <= gap < align and f['offset'] % align == 0 or gap == 0,
                    'Field hole before %s.%s' % (c['cls'], f['name']))
            if f['evidence'] == 'PropInfo field accessor':
                require(f['offset'] in readers, 'No PropInfo field accessor: %s.%s' % (c['cls'], f['name']))
            elif f['evidence'] == 'FieldTable':
                require(field_table(native, v).get(f['offset']) == f['name'], 'No FieldTable entry: %s.%s' % (c['cls'], f['name']))
            else:
                require(f['evidence'] == 'code' and f['code'], 'Unknown field evidence: %s.%s' % (c['cls'], f['name']))
                for item in f['code']:
                    va, routine = int(item['va'], 16), int(item['routine'], 16)
                    require(routine in routines, 'Routine %#x is not a method of %s' % (routine, c['cls']))
                    require(any(a <= va < b for a, b in accepted.get(routine, ())), 'Not inside an installed routine: %#x' % va)
                    ins = next(md.disasm(native.raw(va, 16), va), None)
                    require(ins is not None and ins.mnemonic == item['insn'].split()[0], 'Instruction at %#x' % va)
                    mem = [op for op in ins.operands if op.type == capstone.x86.X86_OP_MEM]
                    width = f.get('element_size', f['size'])  # array fields: element accesses inside the field
                    require(len(mem) == 1 and f['offset'] <= mem[0].mem.disp < f['offset'] + f['size']
                            and (mem[0].mem.disp - f['offset']) % width == 0 and mem[0].mem.index == 0
                            and mem[0].size == width and f['size'] % width == 0, 'Field access at %#x' % va)
                    checked += 1
            pos = f['offset'] + f['size']
        require(0 <= c['instance_size'] - pos < 4, 'Unexplained tail bytes: ' + c['cls'])
    return checked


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
