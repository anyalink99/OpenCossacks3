"""Version 2 of the declared class list: predecessor lists (SHA-pinned) plus types-v2.json.

The predecessor lists are read in place from editor-type-declarations-20261126 and
detached-class-type-headers-20261128 (never copied); they do not overlap. types-v2.json adds
System.TObject, the root the earlier lists left undeclared: its declaration in the pinned Delphi 7
System.pas is `TObject = class` without an ancestor and without a published section, so its
published list is empty. placements-v2.json binds its TypeInfo self cell and VMT; verify.py checks the
binding against the native image structurally (unique tkClass record named TObject of unit System whose
ClassType is that VMT and whose VMT self pointer holds it).
"""
import json
import re

PREDECESSORS = ('decomp/experiments/editor-type-declarations-20261126/',
                'decomp/experiments/detached-class-type-headers-20261128/')
SYSTEM = 'decomp/reference/delphi7/Source/Rtl/Sys/System.pas'


def require(test, message):
    if not test:
        raise ValueError(message)


def system_tobject(reader):
    text = reader(SYSTEM).decode('latin-1').replace('\r\n', '\n')
    m = re.search(r'^  TObject = class\n(.*?)^  end;$', text, re.M | re.S)
    require(m is not None, 'TObject declaration missing from System.pas')
    require(not re.search(r'^\s*published\b', m.group(1), re.M), 'TObject declares published members')
    return dict(ancestor=None, kind='tkClass', name='TObject', published=[], unit='System')


def load(reader, exp):
    types, place = {}, {}
    for base in PREDECESSORS:
        t = json.loads(reader(base + 'types.json'))
        p = json.loads(reader(base + 'placements.json'))
        require(not set(t) & set(types) and not set(p) & set(place), 'Overlapping predecessor declarations')
        types.update(t)
        place.update(p)
    v2 = json.loads(reader(exp + 'types-v2.json'))
    v2p = json.loads(reader(exp + 'placements-v2.json'))
    require(set(v2) == {'tkClass.TObject'} and v2['tkClass.TObject'] == system_tobject(reader), 'v2 declaration differs from System.pas')
    require(set(v2p) == set(v2) and not set(v2) & set(types), 'v2 declarations overlap')
    types.update(v2)
    place.update(v2p)
    kinds = json.loads(reader(PREDECESSORS[0] + 'kinds.json'))
    return types, place, kinds


def names(entry):
    return [x if isinstance(x, str) else x['name'] for x in entry.get('published', ())]


def chain(types, key):
    """Ancestors of a class up to a declared root; None when the chain leaves the declarations."""
    out, seen = [], {key}
    a = types[key].get('ancestor')
    while a:
        if a not in types or a in seen:
            return None
        out.append(a)
        seen.add(a)
        a = types[a].get('ancestor')
    return out


def redeclares(types, key, ancestors):
    """A published property redeclared in a descendant replaces the inherited entry, so PropCount is not the
    sum of the published lists when any class of the chain redeclares an inherited name."""
    line = [key, *ancestors]
    for i, cls in enumerate(line):
        inherited = {n for a in line[i + 1:] for n in names(types[a])}
        if set(names(types[cls])) & inherited:
            return True
    return False


def fields(reader, exp, selection):
    import importlib.util
    from pathlib import Path
    types, place, kinds = load(reader, exp)
    root = Path(__file__).resolve().parents[3]
    spec = importlib.util.spec_from_file_location('_counts30_model', root / PREDECESSORS[0] / 'model.py')
    model = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(model)
    for off, key, role in selection:
        ancestors = chain(types, key)
        require(ancestors is not None and not redeclares(types, key, ancestors), 'Count not derivable for ' + key)
    return model.fields(types, place, kinds, selection)
