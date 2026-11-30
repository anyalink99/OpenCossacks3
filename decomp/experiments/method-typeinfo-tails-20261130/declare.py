"""tkMethod tails from the declared signatures of editor-typeinfo-signatures-20261128 (read in place, SHA-pinned).

For a declared method type, the tail begins after its parameter list and ResultType. Its offset follows from
the declaration alone: the parameter_count field + 1 + per parameter (1 + 1 + len(name) + 1 + len(type)) + for a
function (1 + len(result type)). Fields (witness.py shows the layout):
  result_type_ref        dd cell of the result type (functions only)
  calling_convention     db 0 (register: the declarations carry no directive)
  parameter_<i>_type_ref dd cell of the parameter type
A type name resolves to a cell only when exactly one declared and placed type carries it: the class placements of
editor-type-declarations-20261126 and detached-class-type-headers-20261128, TObject of class-typeinfo-counts-20261130
(placements-v2.json), the signature bindings, and builtins-v2.json (the System types String, Double, Cardinal;
verify.py checks each cell structurally). A method with any unresolved type is left out whole.
"""
import json
import struct

SIGNATURES = 'decomp/experiments/editor-typeinfo-signatures-20261128/'
PLACEMENTS = ('decomp/experiments/editor-type-declarations-20261126/placements.json',
              'decomp/experiments/detached-class-type-headers-20261128/placements.json',
              'decomp/experiments/class-typeinfo-counts-20261130/placements-v2.json')


def require(test, message):
    if not test:
        raise ValueError(message)


def cells(reader, exp):
    names = {}
    for path in PLACEMENTS:
        for key, place in json.loads(reader(path)).items():
            names.setdefault(key.split('.', 1)[1].lower(), set()).add(place['cell'])
    for key, cell in json.loads(reader(SIGNATURES + 'bindings.json')).items():
        names.setdefault(key.split(':', 1)[1].lower(), set()).add(cell)
    for name, entry in json.loads(reader(exp + 'builtins-v2.json')).items():
        names.setdefault(name.lower(), set()).add(entry['cell'])
    return names


def layout(reader, exp):
    """[(offset, method key, role, type name or None)] for every declared method type, from the declarations."""
    types = json.loads(reader(SIGNATURES + 'types.json'))
    counts = {name: off for off, name, role in json.loads(reader(SIGNATURES + 'selection.json'))
              if name.startswith('tkMethod.') and role == 'parameter_count'}
    out = []
    for key, off in sorted(counts.items()):
        t = types[key]
        n = t['parameter_count'][1]
        p = off + 1
        params = []
        for i in range(n):
            name, typ = t[f'parameter_{i}_name'][1], t[f'parameter_{i}_type'][1]
            p += 1 + 1 + len(name.encode('ascii')) + 1 + len(typ.encode('ascii'))
            params.append(typ)
        if t['calling_kind'][1] == 'mkFunction':
            p += 1 + len(t['result_type'][1].encode('ascii'))
            out.append((p, key, 'result_type_ref', t['result_type'][1]))
            p += 4
        out.append((p, key, 'calling_convention', None))
        for i, typ in enumerate(params):
            out.append((p + 1 + 4 * i, key, f'parameter_{i}_type_ref', typ))
    return out


def resolved(reader, exp):
    names = cells(reader, exp)
    plan, unresolved = {}, {}
    for off, key, role, typ in layout(reader, exp):
        plan.setdefault(key, []).append((off, role, typ))
    out = []
    for key, rows in plan.items():
        missing = [typ for _, _, typ in rows if typ is not None and len(names.get(typ.lower(), ())) != 1]
        if missing:
            unresolved[key] = missing
            continue
        for off, role, typ in rows:
            out.append((off, key, role, None if typ is None else next(iter(names[typ.lower()]))))
    return out, unresolved


def fields(reader, exp, selection):
    rows = {(off, key, role): cell for off, key, role, cell in resolved(reader, exp)[0]}
    out = []
    for off, key, role in selection:
        require((off, key, role) in rows, 'Field not derivable from the declarations: %s.%s' % (key, role))
        cell = rows[(off, key, role)]
        if role == 'calling_convention':
            out.append((off, key + '.' + role, role, b'\x00', 'db 0 ; ccReg'))
        else:
            out.append((off, key + '.' + role, role, struct.pack('<I', cell), 'dd %#x' % cell))
    return out
