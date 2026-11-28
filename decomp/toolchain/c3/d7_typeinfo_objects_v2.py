"""Version 2 identities of Delphi 7 TypeInfo cells: d7_typeinfo_objects (v1, SHA-pinned) with class, interface and
method-pointer kinds.

v1 compares the structure of integer, char, float, Int64, enumeration, string, Variant, record, static-array and
dynamic-array TypeInfo records and leaves every other kind unbound, so a dynamic array of class references, of
interfaces or of method pointers (`array of TFoo`, `array of IFoo`, `array of TNotifyEvent`) stayed
`unresolved_address_identity` although both images hold the same declaration. This module loads the v1 source text,
adds exactly three kinds to its `shape`, and names the profile `d7-typeinfo-objects-v2`:

* tkClass: the class name (not anonymous), PropCount, and the parent class TypeInfo compared recursively (nil only with
  nil). The ClassType VMT pointer and UnitName are not compared: the VMT is an address in its own image, and a
  recovered unit cannot share the original unit name; the published-property table is covered by PropCount only.
* tkInterface: the interface name, IntfFlags, the 16-byte GUID and the parent interface compared recursively.
* tkMethod: MethodKind, ParamCount, every parameter's flags, name and type name, and the result type name.

Everything else (cell rule, kinds of v1, relocation pairing, the full body proof) is the v1 code.
"""
import hashlib
from pathlib import Path
import types

PROFILE = 'd7-typeinfo-objects-v2'
V1 = Path(__file__).resolve().with_name('d7_typeinfo_objects.py')
V1_SHA256 = '3f74522eade3c090b27cf6cc79c1002c0bb2f6ee2768fd699af15999022f1629'
_OLD = "    return None\n\n\ndef bindings("
_NEW = '''    if kind == 7 and label != b'<anonymous>':  # tkClass
        parent = _dword(pe, p + 4)
        count = _bytes(pe, p + 8, 2)
        if parent is None or count is None:
            return None
        up = nested(parent)
        return None if up is None else (kind, label, count, up)
    if kind == 15:  # tkInterface
        parent = _dword(pe, p)
        flags_guid = _bytes(pe, p + 4, 17)
        if parent is None or flags_guid is None:
            return None
        up = nested(parent)
        return None if up is None else (kind, label, flags_guid, up)
    if kind == 8:  # tkMethod
        head = _bytes(pe, p, 2)
        if head is None or head[1] > 64:
            return None
        params, q = [], p + 2
        for _ in range(head[1]):
            flags = _bytes(pe, q, 1)
            pname, q = _short(pe, q + 1)
            tname, q = _short(pe, q)
            if flags is None or pname is None or tname is None:
                return None
            params.append((flags, pname, tname))
        result = None
        if head[0] in (1, 3, 5):  # mkFunction, mkClassFunction, mkSafeFunction
            result, q = _short(pe, q)
            if result is None:
                return None
        return (kind, label, head, tuple(params), result)
    return None


def bindings('''


def _load():
    raw = V1.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == V1_SHA256, 'd7_typeinfo_objects (v1) source changed'
    text = raw.decode('utf-8')
    assert text.count(_OLD) == 1
    text = text.replace(_OLD, _NEW).replace("PROFILE = 'd7-typeinfo-objects-v1'", f"PROFILE = '{PROFILE}'")
    module = types.ModuleType('d7_typeinfo_objects_v2_impl')
    module.__file__ = str(V1)
    exec(compile(text, str(V1) + ' [v2]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = _load()
shape, bindings, typeinfo_of_cell = _impl.shape, _impl.bindings, _impl.typeinfo_of_cell
