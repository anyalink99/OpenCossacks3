"""Batch 31 type source `slot` (COORDINATOR 2026-12-08, DATA14W blocked cells): the type of an object that no
accepted instruction reads directly, fixed by the accepted readers of the pointer cells that hold its address.

slot_type(o, img, refs, readers, entries, bodies, read_source) -> (type name, evidence, None) or (None, evidence, problem).
Every condition must hold:
  * the object has no relocated cell, no direct accepted reader, and at least one relocated reference;
  * every relocated reference to the object is a 4-aligned DATA cell C whose relocated value is exactly the object
    start (an unrelocated dword is never a reference: such a cell gives no evidence);
  * every relocated reference to C lies in CODE and is the patched operand of an accepted reader: `mov r32, [C]`
    (no base, no index) of an installed, accepted plain interface routine (discover.code_entries);
  * in that routine, the first later instruction that uses r32 as a memory base dereferences [r32 + 0] (no index)
    before r32 is written again; any other displacement would reach a second target;
  * all dereferences (reads and writes) have one width W; no x87 operand there names another float type;
  * the routine's accepted Pascal source accesses `NativeSlot_<C>` (declared once in its unit's interface) only as
    `PField0_<T>(NativeSlot_<C>)^.Value`; every read names one scalar type R, and a write names R or stores an
    identifier declared `X: <T> absolute P` of a parameter/local `P: R` with SizeOf(T) = SizeOf(R);
  * SizeOf(R) = W = the object extent.
"""
import re

import capstone

import census

SIZES = {'Integer': 4, 'LongInt': 4, 'Cardinal': 4, 'LongWord': 4, 'DWORD': 4, 'Single': 4, 'Double': 8,
         'Byte': 1, 'ShortInt': 1, 'Word': 2, 'SmallInt': 2, 'Boolean': 1, 'Int64': 8, 'Extended': 10,
         'Pointer': 4}
FLOATS = {'Single', 'Double', 'Extended'}
REG32 = {'eax', 'ebx', 'ecx', 'edx', 'esi', 'edi', 'ebp'}
ACCESS = r'PField0_(\w+)\(\s*%s\s*\)\^\.Value'


def routine_text(text, name):
    """The text of the top-level routine `name` of a unit (header to the next top-level routine header)."""
    heads = list(re.finditer(r'(?im)^(?:function|procedure)\s+(\w+)\s*[(:;]', text))
    for i, m in enumerate(heads):
        if m[1].lower() == name.lower() and text.rfind('implementation', 0, m.start()) >= 0:
            return text[m.start():heads[i + 1].start() if i + 1 < len(heads) else len(text)]
    return None


def declared_types(routine):
    """identifier -> declared type text of the routine's parameters and locals (simple `a, b: T` lists)."""
    out = {}
    for names, ty in re.findall(r'(?i)([\w\s,]+?)\s*:\s*(\w+(?:\s+absolute\s+\w+)?)\s*(?=[;)=])', routine.split('begin', 1)[0]):
        for n in names.replace('var', ' ').replace('const', ' ').split(','):
            n = n.strip().split()[-1] if n.strip() else ''
            if n:
                out[n.lower()] = ty.strip()
    return out


def source_types(routine, ident):
    """(read types, write types) of the accesses to `ident` in one routine, or None when any other use exists."""
    pattern = ACCESS % re.escape(ident)
    uses = len(re.findall(r'\b%s\b' % re.escape(ident), routine))
    hits = list(re.finditer(pattern + r'(\s*:=\s*(\w+))?', routine))
    if not hits or len(hits) != uses:
        return None
    decl = declared_types(routine)
    reads, writes = [], []
    for m in hits:
        if m[2] is None:
            reads.append(m[1])
            continue
        alias = re.fullmatch(r'(\w+)\s+absolute\s+(\w+)', decl.get(m[3].lower(), ''), re.I)
        if alias and alias[1].lower() == m[1].lower():
            base = decl.get(alias[2].lower())
            writes.append(base if base in SIZES and SIZES[base] == SIZES.get(m[1]) else '?' + m[1])
        else:
            writes.append(m[1])
    return reads, writes


def dereference(img, body, reader):
    """(displacement, width, element, write) of the first access through the loaded register, or a problem str."""
    reg = reader['text'].split()[1].rstrip(',')
    if reg not in REG32:
        return 'slot_reader_not_r32_load'
    va, size = body
    code = img.read(va, size)
    cs = census.CS
    cs.detail = True
    started = False
    for ins in cs.disasm(code, va):
        if not started:
            started = ins.address == reader['va']
            continue
        for op in ins.operands:
            if op.type == capstone.x86.X86_OP_MEM and op.mem.base and ins.reg_name(op.mem.base) == reg:
                if op.mem.index:
                    return 'slot_indexed_dereference'
                return (op.mem.disp, op.size, census.element(ins, op), bool(op.access & capstone.CS_AC_WRITE))
        _, written = ins.regs_access()
        if any(ins.reg_name(r) in (reg, {'eax': 'ax', 'ebx': 'bx', 'ecx': 'cx', 'edx': 'dx'}.get(reg)) for r in written):
            return 'slot_register_overwritten'
        if ins.mnemonic in ('ret', 'jmp'):
            break
    return 'slot_not_dereferenced'


def slot_type(o, img, refs, readers, entries, bodies, read_source):
    evid = []
    if o['cells'] or o['readers']:
        return None, evid, 'slot_object_has_cells_or_readers'
    sites = refs.get(o['va'], [])
    if not sites:
        return None, evid, 'slot_no_pointer_cell'
    kinds, widths = set(), set()
    for c in sorted(sites):
        if img.secname(c) != 'DATA' or c % 4 or c not in img.relocs or img.u32(c) != o['va']:
            return None, evid, 'slot_reference_not_a_data_cell:%08X' % c
        rd = readers.get(c, [])
        if not rd:
            return None, evid, 'slot_cell_without_accepted_reader:%08X' % c
        covered = {r['body'] + r['offset'] for r in rd}
        if set(refs.get(c, [])) != covered or any(img.secname(s) != 'CODE' for s in covered):
            return None, evid, 'slot_cell_other_reference:%08X' % c
        ident = 'NativeSlot_%08X' % c
        for r in rd:
            if (r.get('form') != 'mem' or r.get('base') or r.get('index') or r.get('write') or r.get('size') != 4
                    or r.get('disp') != c or not r['text'].startswith('mov ')):
                return None, evid, 'slot_reader_not_r32_load:%08X' % r.get('va', 0)
            entry = entries.get(r['body'])
            if entry is None:
                return None, evid, 'slot_reader_not_accepted_entry:%08X' % r['body']
            unit, routine, src, module = entry
            text = read_source(src)
            interface = text.split('implementation', 1)[0]
            if len(re.findall(r'(?im)^\s*var\s+%s\s*:' % ident, interface)) != 1:
                return None, evid, 'slot_identifier_not_declared:' + ident
            body_text = routine_text(text, routine)
            types = source_types(body_text, ident) if body_text else None
            if types is None:
                return None, evid, 'slot_source_access_not_typed:%s.%s' % (unit, routine)
            d = dereference(img, (r['body'], bodies[r['body']]), r)
            if isinstance(d, str):
                return None, evid, d
            disp, width, element, write = d
            if disp != 0:
                return None, evid, 'slot_second_target:%+d' % disp
            reads, writes = types
            kinds.update(reads + writes)
            widths.add(width)
            if element in FLOATS:
                kinds.add(element)
            evid.append(dict(cell='%08X' % c, body='%08X' % r['body'], symbol='%s.%s' % (unit, routine),
                             ins='%08X' % r['va'], text=r['text'], deref=dict(disp=disp, width=width, write=write),
                             source_reads=reads, source_writes=writes))
    if len(widths) != 1:
        return None, evid, 'slot_mixed_width:' + '/'.join(map(str, sorted(widths)))
    if len(kinds) != 1:
        return None, evid, 'slot_types_disagree:' + '/'.join(sorted(kinds))
    t = kinds.pop()
    if t not in SIZES or SIZES[t] != widths.pop() or SIZES[t] != o['size']:
        return None, evid, 'slot_width_differs_from_type:' + t
    return t, evid, None
