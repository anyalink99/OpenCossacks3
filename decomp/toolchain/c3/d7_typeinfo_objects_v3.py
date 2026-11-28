"""Version 3 identities of Delphi 7 TypeInfo cells: v2 (class, interface, method kinds; SHA-pinned, frozen by rounds
185+) with the recursion depth raised from 6 to 12.

A class element type whose parent chain is deep (a TComponent grandchild inside `array of array of TFoo`: array, array,
class, ..., TComponent, TPersistent, TObject) passes v1's depth guard of 6 and stays unbound although both images hold
the same declarations. The guard only bounds the walk; every level is still compared in full. This module loads the
v2 module's edit table, applies it to the SHA-pinned v1 text, changes the guard to 12 and names the profile
`d7-typeinfo-objects-v3`; nothing else changes.
"""
import hashlib
import types

import d7_typeinfo_objects_v2 as V2

PROFILE = 'd7-typeinfo-objects-v3'
V2_SHA256 = '8364f4eeabd2eefca11a84054f24a5bbd689e7b41d0373017df8367c89e3dd00'
_DEPTH = ("    if depth > 6 or not _code(pe, ti):\n", "    if depth > 12 or not _code(pe, ti):\n")


def _load():
    assert hashlib.sha256(V2.__file__ and open(V2.__file__, 'rb').read()).hexdigest() == V2_SHA256, 'v2 changed'
    raw = V2.V1.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == V2.V1_SHA256, 'd7_typeinfo_objects (v1) source changed'
    text = raw.decode('utf-8')
    for old, new in ((V2._OLD, V2._NEW), _DEPTH):
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    text = text.replace("PROFILE = 'd7-typeinfo-objects-v1'", f"PROFILE = '{PROFILE}'")
    module = types.ModuleType('d7_typeinfo_objects_v3_impl')
    module.__file__ = str(V2.V1)
    exec(compile(text, str(V2.V1) + ' [v3]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = _load()
shape, bindings, typeinfo_of_cell = _impl.shape, _impl.bindings, _impl.typeinfo_of_cell
