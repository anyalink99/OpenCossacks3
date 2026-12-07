"""Tail of a Delphi 7 enumeration subrange TypeInfo from its declaration (version 2, wave 14 LIT15; version 1: wave 13 TINFO2).

An enumeration subrange (`TLeftRight = taLeftJustify..taRightJustify;`) has a tkEnumeration TypeInfo whose BaseType is
the parent enumeration, not itself: after the head (self cell, kind, name; owned by editor-type-declarations-20261126)
Delphi 7 writes OrdType (1), MinValue (4), MaxValue (4), BaseType (PPTypeInfo, 4) and the EnumUnitName ShortString,
with no name list (witness.py shows the layout with a fresh compile of the accepted declaring unit).
subranges.json describes each subrange semantically (ordinal type, bounds, parent type key, unit); verify.py compiles the
declaration and requires the description to equal the compiled record. BaseType is bound, never copied: the placed
native cell of the parent enumeration.

Version 2: a type is placed by editor-type-declarations-20261126 (placements.json) or, when that has no entry, by
the accepted delphi-type-descriptors-20261124 named bindings (bindings.json "types": kind, case-folded name, address of
the TypeInfo; the cell is the address - 4). verify.py checks every placed native record (self cell, kind, exact name).
"""
import json
import struct

PLACEMENTS = 'decomp/experiments/editor-type-declarations-20261126/placements.json'
DESCRIPTORS = 'decomp/experiments/delphi-type-descriptors-20261124/bindings.json'
ORD = {'otSByte': 0, 'otUByte': 1, 'otSWord': 2, 'otUWord': 3, 'otSLong': 4, 'otULong': 5}


def require(test, message):
    if not test:
        raise ValueError(message)


def code_delta(reader):
    manifest = json.loads(reader('decomp/recovered/project.json'))
    code = [s for s in manifest['sections'] if s['name'] == 'CODE'][0]
    return code['va'] - code['raw_offset']


def places(reader, keys):
    """{key: {'cell': va}} for every tkEnumeration key: editor placements first, else the descriptor bindings."""
    editor = json.loads(reader(PLACEMENTS))
    named = {}
    for kind, name, addr in json.loads(reader(DESCRIPTORS))['types']:
        if kind == 'enumeration':
            named[name] = addr
    out = {}
    for key in keys:
        require(key.startswith('tkEnumeration.'), 'Not an enumeration key: ' + key)
        if key in editor:
            out[key] = editor[key]
        elif key.split('.', 1)[1].casefold() in named:
            out[key] = {'cell': named[key.split('.', 1)[1].casefold()] - 4}
    return out


def layout(reader, exp):
    """[(file offset, key, role, bytes, asm)] of every described subrange tail."""
    described = json.loads(reader(exp + 'subranges.json'))
    placed = places(reader, set(described) | {d['base_type'] for d in described.values()})
    delta = code_delta(reader)
    out = []
    for key, d in sorted(described.items()):
        name = key.split('.', 1)[1]
        require(key in placed and d['base_type'] in placed, 'Unplaced subrange or parent: ' + key)
        lo, hi = d['minimum'], d['maximum']
        require(lo <= hi and d['ordinal_type'] in ORD, 'Bounds of ' + key)
        p = placed[key]['cell'] - delta + 4 + 1 + 1 + len(name)
        base = placed[d['base_type']]['cell']
        unit = d['unit'].encode('ascii')
        out += [(p, key, 'ordinal_type', bytes([ORD[d['ordinal_type']]]), 'db %d ; %s' % (ORD[d['ordinal_type']], d['ordinal_type'])),
                (p + 1, key, 'minimum', struct.pack('<i', lo), 'dd %d' % lo),
                (p + 5, key, 'maximum', struct.pack('<i', hi), 'dd %d' % hi),
                (p + 9, key, 'base_type', struct.pack('<I', base), 'dd %#x ; %s' % (base, d['base_type'])),
                (p + 13, key, 'unit', bytes([len(unit)]) + unit, 'db %d, "%s"' % (len(unit), d['unit']))]
    return out


def fields(reader, exp, selection):
    rows = {(off, key, role): (data, asm) for off, key, role, data, asm in layout(reader, exp)}
    out = []
    for off, key, role in selection:
        require((off, key, role) in rows, 'Field not derivable from the declarations: %s.%s' % (key, role))
        data, asm = rows[(off, key, role)]
        out.append((off, key + '.' + role, role, data, asm))
    return out
