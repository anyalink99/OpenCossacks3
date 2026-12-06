"""dynamic-method-indices-20261207 (wave 14 THUNK14): the index words of dynamic method table entries whose method
pointer dynamic-method-pointers-20261130 owns, in tables whose count class-reflection-tables-20261124 owns.

class-reflection-tables-20261124 owns an entry's index word together with its method pointer when the method was an
installed Pascal symbol at the time (its `dynamic` family, field `dispatch-index`); dynamic-method-pointers-20261130
later owned the method pointers of entries whose methods were installed afterwards and left the index words ("stay with
their current owners": none). This batch derives those index words.

Inputs (read in place, SHA-pinned): the accepted families' selections and the class catalogue
decomp/reference/delphi_metadata.json.

* value = the entry's dynamic index in the catalogue (equal to the native word; a Smallint);
* the class's catalogue ancestor chain contains a stock Classes class of STOCK whose catalogue dynamic table holds the
  same index: the entry is an `override` of that inherited dynamic method, and DCC32 gives an override the index of
  the introducing declaration. verify.py oracle() compiles the stock Classes with the pinned DCC32 7.1 and requires
  the TPersistent/TComponent dynamic tables to be exactly STOCK (index and method name, table order).
A word is derivable only when the accepted families own the table's count and the entry's method pointer.
"""
import json
import struct

REFLECTION = 'decomp/experiments/class-reflection-tables-20261124/selection.json'
POINTERS = 'decomp/experiments/dynamic-method-pointers-20261130/dynamic.json'
META = 'decomp/reference/delphi_metadata.json'
ROLE = 'dispatch-index'
# Stock Delphi 7.1 Classes: dynamic methods in dynamic-table order (verify.py oracle() compiles and compares).
STOCK = {
    'TPersistent': [(-1, 'GetOwner'), (-2, 'GetNamePath')],
    'TComponent': [(-3, 'GetChildren'), (-4, 'GetChildOwner'), (-5, 'GetChildParent'), (-1, 'GetOwner'),
                   (-6, 'PaletteCreated'), (-7, 'SetChildOrder'), (-8, 'SetParentComponent'), (-9, 'Updating'),
                   (-10, 'Updated'), (-11, 'ValidateContainer'), (-12, 'ValidateInsert'), (-13, 'ExecuteAction'),
                   (-14, 'GetParentComponent'), (-2, 'GetNamePath'), (-15, 'HasParent'), (-16, 'UpdateAction')],
}
INTRODUCED = {'TPersistent': {-1, -2}, 'TComponent': set(range(-16, -2))}


def require(test, message):
    if not test:
        raise ValueError(message)


def entries(reader):
    """{(vmt, slot): dict(...)} of the index words whose table count and method pointer the accepted families own."""
    meta = {c['vmt']: c for c in json.loads(reader(META))['classes']}
    counts = {vmt for off, vmt, family, i, field, key in json.loads(reader(REFLECTION))
              if family == 'dynamic' and i == -1 and field == 'count'}
    stock = {c['name']: c for c in meta.values() if c['unit'] == 'Classes' and c['name'] in STOCK}
    require(sorted(stock) == sorted(STOCK), 'Stock classes missing from the catalogue')
    for name, rows in STOCK.items():
        require([(d['index']) for d in stock[name]['dynamic_methods']] == [i for i, _ in rows],
                'Catalogue dynamic table of %s differs from the stock compile' % name)
    out = {}
    for vmt, table, slot, index, method in json.loads(reader(POINTERS))['entries']:
        c = meta[vmt]
        dyn = c['dynamic_methods']
        if vmt not in counts or not (0 <= slot < len(dyn)) or dyn[slot]['index'] != index:
            continue
        chain, p = [], c['parent']
        while p in meta:
            chain.append(meta[p]['name'] if meta[p]['unit'] == 'Classes' else None)
            p = meta[p]['parent']
        intro = [a for a in chain if a in INTRODUCED and index in INTRODUCED[a]]
        if len(intro) != 1:
            continue
        name = dict(STOCK[intro[0]])[index]
        out[vmt, slot] = dict(cls=c['name'], unit=c['unit'], table=table, index=index, method=method,
                              ancestor=intro[0], inherited=name, site=table + 2 + 2 * slot)
    return out


def fields(reader, selection, delta):
    """`dw` index rows [offset, vmt, slot] of the selection."""
    known = entries(reader)
    out = []
    for off, vmt, slot in selection:
        e = known.get((vmt, slot))
        require(e is not None, 'Index word not derivable: %r' % [vmt, slot])
        require(off == e['site'] - delta, 'Index word placement')
        data = struct.pack('<h', e['index'])
        asm = 'dw %d ; %s.%s overrides Classes.%s.%s (%s)' % (e['index'], e['unit'], e['cls'], e['ancestor'],
                                                             e['inherited'], e['method'])
        out.append((off, '%s.%s.dynamic[%d].index' % (e['unit'], e['cls'], slot), ROLE, data, asm))
    return out
