"""class-reflection-tables-2-20261205 (wave 13 PROP): the two published-field table words that
class-reflection-tables-20261124 leaves to the native image, for every class whose field table that family owns
completely: the class-table pointer (field table + 2) and the class-table count (first word of the class table).

Inputs (read in place, SHA-pinned): the accepted family's selection.json (which rows it owns) and the class catalogue
decomp/reference/delphi_metadata.json it serialized them from (published fields with `TypeIndex(n)`).

* count = number of distinct component classes of the published fields = the distinct TypeIndex values, required to be
  exactly 0..n-1 (DCC32 numbers the class table densely in first-use order).
* pointer = address of the class table = the class's own ClassName ShortString (owned by the accepted family:
  row `class -1 name`) + 1 + its length: DCC32 7 emits the field class table directly after the class name.
  verify.py oracle() ties both facts to the pinned compiler.
A class is selected only when the accepted family owns its field-table count, every field entry (offset, type index,
name) and every class-table cell, and its class name string; the class table then has no other unowned word.
"""
import json
import re
import struct

ACCEPTED = 'decomp/experiments/class-reflection-tables-20261124/'
META = 'decomp/reference/delphi_metadata.json'
ROLES = ('class-table-pointer', 'class-table-count')


def require(test, message):
    if not test:
        raise ValueError(message)


def tables(reader, delta):
    """{vmt: dict(name, field_table, class_table, count)} of the classes whose field table the accepted family owns
    completely; addresses are computed from the accepted rows (file offsets) and the catalogue only."""
    rows = json.loads(reader(ACCEPTED + 'selection.json'))
    meta = {c['vmt']: c for c in json.loads(reader(META))['classes']}
    by = {}
    for off, vmt, family, i, field, key in rows:
        by.setdefault(vmt, {})[(family, i, field)] = (off, key)
    out = {}
    for vmt, got in sorted(by.items()):
        c = meta[vmt]
        fields = c['fields'] or []
        if not fields or ('published-field', -1, 'count') not in got or ('class', -1, 'name') not in got:
            continue
        index = [int(re.fullmatch(r'TypeIndex\((\d+)\)', f['type_ref_debug']).group(1)) for f in fields]
        n = len(set(index))
        if sorted(set(index)) != list(range(n)):
            continue
        if not all((('published-field', i, r) in got) for i in range(len(fields))
                   for r in ('field-offset', 'type-index', 'name')):
            continue
        cells = {}
        for i in range(len(fields)):
            k = got.get(('published-field', i, 'component-class-cell'))
            if k is not None:
                cells[k[0]] = index[i]
        name_va = got[('class', -1, 'name')][0] + delta
        table = name_va + 1 + len(c['name'])
        # every class-table cell (table + 2 + 4 * k, k < n) must be an accepted component-class-cell row
        if sorted(cells) != [table - delta + 2 + 4 * k for k in range(n)]:
            continue
        ft = got[('published-field', -1, 'count')][0] + delta
        out[vmt] = dict(name=c['name'], unit=c['unit'], field_table=ft, class_table=table, count=n)
    return out


def fields(reader, selection, delta):
    """`dd` class-table pointer / `dw` class-table count of the selected classes (rows [offset, vmt, role])."""
    known = tables(reader, delta)
    out = []
    for off, vmt, role in selection:
        t = known.get(vmt)
        require(t is not None and role in ROLES, 'Class table not derivable: %r' % vmt)
        if role == 'class-table-pointer':
            require(off == t['field_table'] + 2 - delta, 'Class-table pointer placement')
            data, asm = struct.pack('<I', t['class_table']), 'dd 0x%08x ; class table of %s (after its ClassName)' % (t['class_table'], t['name'])
        else:
            require(off == t['class_table'] - delta, 'Class-table count placement')
            data, asm = struct.pack('<H', t['count']), 'dw %d ; distinct published-field classes of %s' % (t['count'], t['name'])
        out.append((off, '%s.%s.%s' % (t['unit'], t['name'], role), role, data, asm))
    return out
