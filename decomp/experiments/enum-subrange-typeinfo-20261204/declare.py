"""Tail of a Delphi 7 enumeration subrange TypeInfo from its declaration (wave 13 TINFO2).

An enumeration subrange (`TLeftRight = taLeftJustify..taRightJustify;`) has a tkEnumeration TypeInfo whose BaseType is
the parent enumeration, not itself: after the head (self cell, kind, name; owned by editor-type-declarations-20261126)
Delphi 7 writes OrdType (1), MinValue (4), MaxValue (4), BaseType (PPTypeInfo, 4) and the EnumUnitName ShortString,
with no name list (witness.py shows the layout with a fresh compile of the accepted declaring unit).
subranges.json describes each subrange semantically (ordinal type, bounds, parent type key, unit); verify.py compiles the
declaration and requires the description to equal the compiled record. BaseType is bound, never copied: the placed
native cell of the parent enumeration (editor-type-declarations-20261126 placements).
"""
import json
import struct

PLACEMENTS = 'decomp/experiments/editor-type-declarations-20261126/placements.json'
ORD = {'otSByte': 0, 'otUByte': 1, 'otSWord': 2, 'otUWord': 3, 'otSLong': 4, 'otULong': 5}


def require(test, message):
    if not test:
        raise ValueError(message)


def code_delta(reader):
    manifest = json.loads(reader('decomp/recovered/project.json'))
    code = [s for s in manifest['sections'] if s['name'] == 'CODE'][0]
    return code['va'] - code['raw_offset']


def layout(reader, exp):
    """[(file offset, key, role, bytes, asm)] of every described subrange tail."""
    places = json.loads(reader(PLACEMENTS))
    delta = code_delta(reader)
    out = []
    for key, d in sorted(json.loads(reader(exp + 'subranges.json')).items()):
        name = key.split('.', 1)[1]
        require(key in places and d['base_type'] in places, 'Unplaced subrange or parent: ' + key)
        lo, hi = d['minimum'], d['maximum']
        require(lo <= hi and d['ordinal_type'] in ORD, 'Bounds of ' + key)
        p = places[key]['cell'] - delta + 4 + 1 + 1 + len(name)
        base = places[d['base_type']]['cell']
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
