"""Class resolver for the lifters (discovery only, no source credit).

Joins decomp/reference/delphi_metadata.json (VMT slots, published methods, managed fields)
with the class-layout oracle (tools/recovery_class_oracle.py output: RTTI field types and
property accessors) to answer:
  owner(va)            -> class names whose VMT/method table/accessors introduce this address
  routine_class(x)     -> the class of a lifted routine (IDR name, else unique owner)
  field_type(cls, off, width) -> Pascal type of a field when the metadata knows it
  slot_target(cls, off)-> address in the class's virtual slot at byte offset off
"""
import json, os
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
META = ROOT / 'decomp/reference/delphi_metadata.json'
ORACLE = Path(os.environ.get('CLASS_ORACLE', ROOT / '.local/class-oracle.json'))

_meta = json.loads(META.read_bytes())['classes']
_by_vmt = {c['vmt']: c for c in _meta}
_by_name = {}
for c in _meta:
    _by_name.setdefault(c['name'], c)
_oracle = {int(k, 16): v for k, v in json.loads(ORACLE.read_bytes()).items()} if ORACLE.exists() else {}

_owner = {}
for c in _meta:
    p = _by_vmt.get(c['parent']) if c['parent'] else None
    inherited = {s['offset']: s['address'] for s in (p['virtual_methods'] if p else [])}
    for s in c['virtual_methods']:
        if inherited.get(s['offset']) != s['address']:
            _owner.setdefault(s['address'], set()).add(c['name'])
    for s in c['methods']:
        _owner.setdefault(s['address'], set()).add(c['name'])
for v, c in _oracle.items():
    for acc in c.get('methods', {}).values():
        for a in acc.values():
            if a:
                _owner.setdefault(int(a, 16), set()).add(c['name'])


def owner(va):
    return _owner.get(va, set())


def routine_class(x):
    parts = x.get('name', '').split('.')
    if len(parts) >= 3 and parts[-2] in _by_name:
        return parts[-2]
    o = owner(x['va'])
    return next(iter(o)) if len(o) == 1 else None


def _fields(cls):
    c = _by_name.get(cls)
    if c is None:
        return {}
    o = _oracle.get(c['vmt'], {})
    out = {int(k, 16): f for k, f in o.get('fields', {}).items()}
    return out


_INT = {1: {'Byte', 'ShortInt', 'Char', 'AnsiChar'}, 2: {'Word', 'SmallInt'}, 4: {'Integer', 'Cardinal', 'LongInt', 'LongWord', 'DWORD'}}


def field_type(cls, off, width):
    """Pascal type of a field, or None when the metadata does not know it or the width disagrees."""
    if cls is None:
        return None
    f = _fields(cls).get(off)
    if not f:
        return None
    kind, typ = f.get('kind'), f.get('type')
    if kind == 'AnsiString' and width == 4:
        return 'AnsiString'
    if kind == 'Float' and typ == 'Single' and width == 4:
        return 'Single'
    if kind == 'Enum' and typ == 'Boolean' and width == 1:
        return 'Boolean'
    if kind in ('Integer', 'Char') and typ in _INT.get(width, ()):
        return typ
    return None


def slot_target(cls, off):
    c = _by_name.get(cls)
    if c is None:
        return None
    return next((s['address'] for s in c['virtual_methods'] if s['offset'] == off), None)


def class_size(cls):
    c = _by_name.get(cls)
    return c['size'] if c else None
