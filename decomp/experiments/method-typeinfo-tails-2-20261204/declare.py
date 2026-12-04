"""tkMethod tails, version 2: version 1's declared layout plus two name sources (wave 13 TINFO2).

Version 1 (method-typeinfo-tails-20261130, SHA-pinned, loaded unchanged) computes every tail field from the declared
signatures of editor-typeinfo-signatures-20261128 and resolves a parameter/result type name only through placed
TypeInfo cells. Version 2 keeps that layout and those cells (Single, Boolean and TObject are already placed
there) and adds one name source:
  * typeless.json: type names that have NO TypeInfo record (records/static arrays without managed fields). Delphi 7
    writes nil (0) as their PPTypeInfo. Each name is declared in an accepted Pascal source (pinned), witness.py
    compiles that accepted layer with the declared signatures and requires a nil reference for exactly these
    names, and verify.py requires that the native image has no TypeInfo record of that name.
A name that is both placed and typeless is refused; a method with any other unresolved name is left out whole.
"""
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path
import struct

V1 = 'decomp/experiments/method-typeinfo-tails-20261130/'
_spec = spec_from_file_location('method_tails32_v1_declare',
                                Path(__file__).resolve().parent.parent / 'method-typeinfo-tails-20261130' / 'declare.py')
v1 = module_from_spec(_spec)
_spec.loader.exec_module(v1)
require = v1.require
layout = v1.layout
NIL = 0


def cells(reader, exp):
    names = v1.cells(reader, V1)
    for name in json.loads(reader(exp + 'typeless.json')):
        require(name.lower() not in names, 'Typeless type has a placed TypeInfo: ' + name)
        names[name.lower()] = {NIL}
    return names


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
        elif cell == NIL:
            out.append((off, key + '.' + role, role, b'\x00' * 4, 'dd 0 ; nil: type without TypeInfo'))
        else:
            out.append((off, key + '.' + role, role, struct.pack('<I', cell), 'dd %#x' % cell))
    return out
