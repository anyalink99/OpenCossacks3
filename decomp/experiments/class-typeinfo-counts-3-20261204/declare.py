"""Version 3 (class-typeinfo-counts-3-20261204, wave 13 TINFO, owner question Q-TINFO-2): the version 2 declaration
list plus types-v3.json (TControl, TScrollingWinControl, TCustomForm, TGraphic read from the pinned official Delphi 7
units by official_class() and required to equal it), with the PropCount of every chain that reaches a declared root.

DCC32 7 counts a redeclared published property once: the descendant's PropInfo replaces the inherited entry, so
PropCount (TTypeData.PropCount) is the number of distinct published names of the class and its ancestors
(`distinct_count`). verify.py re-establishes this with the pinned compiler (oracle()): a probe class that redeclares
one of two inherited published properties and adds one must compile to PropCount 3, not 4. Without a redeclaration the
distinct count equals the version 2 sum (the accepted model's total_count), which this version leaves to version 2.

Version 2 of the declared class list: predecessor lists (SHA-pinned) plus types-v2.json.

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


OFFICIAL = {'Classes': 'decomp/reference/delphi7/Source/Rtl/Common/Classes.pas',
            'Controls': 'decomp/reference/delphi7/Source/Vcl/Controls.pas',
            'Forms': 'decomp/reference/delphi7/Source/Vcl/Forms.pas',
            'Graphics': 'decomp/reference/delphi7/Source/Vcl/Graphics.pas'}


def official_class(reader, unit, name):
    """Declaration entry (ancestor, kind, name, published names in order, unit) of a class of a pinned official Delphi 7
    unit, read from its interface section: the single non-forward `Name = class(Ancestor ...)` and its published
    property names (comments removed; the class body ends at the first `  end;`)."""
    text = reader(OFFICIAL[unit]).decode('latin-1').replace('\r\n', '\n')
    text = re.sub(r'\{[^}]*\}', '', text)
    text = re.sub(r'\(\*.*?\*\)', '', text, flags=re.S)
    text = re.sub(r'//[^\n]*', '', text)
    text = text[:re.search(r'^\s*implementation\b', text, re.M | re.I).start()]
    found = list(re.finditer(r'^\s*%s\s*=\s*class\b(?!\s+of\b)(?:\s*\((\w+)(?:\s*,[^)]*)?\))?(?!\s*;)' % name, text, re.M))
    require(len(found) == 1, 'Official class not found once: %s.%s' % (unit, name))
    body = text[found[0].end():]
    body = body[:re.search(r'^\s{2}end;', body, re.M).start()]
    published, section = [], None
    for line in body.split('\n'):
        s = line.strip()
        m = re.match(r'^(private|protected|public|published)\b', s, re.I)
        if m:
            section = m.group(1).lower()
            s = s[m.end():].strip()
        if section == 'published':
            p = re.match(r'property\s+(\w+)', s, re.I)
            if p:
                published.append(p.group(1))
    ancestor = found[0].group(1) or 'TObject'
    return dict(ancestor='tkClass.' + ancestor, kind='tkClass', name=name, published=published, unit=unit)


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
    v3 = json.loads(reader(exp + 'types-v3.json'))  # version 3: VCL ancestors from the pinned Delphi 7 sources
    require(not set(v3) & set(types), 'v3 declarations overlap')
    for key, entry in v3.items():
        require(entry == official_class(reader, entry['unit'], entry['name']) and key == 'tkClass.' + entry['name'],
                'v3 declaration differs from the official unit: ' + key)
    types.update(v3)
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


def distinct_count(types, key, ancestors):
    """PropCount of a class whose chain redeclares a published name: the distinct published names of the chain."""
    return len({n for k in [key, *ancestors] for n in names(types[k])})


def fields(reader, exp, selection):
    """Version 3: only total_count of chains that redeclare an inherited published name (`dw` distinct count)."""
    import struct
    types, place, kinds = load(reader, exp)
    out = []
    for off, key, role in selection:
        ancestors = chain(types, key)
        require(role == 'total_count' and ancestors is not None, 'Count not derivable for ' + key)
        value = distinct_count(types, key, ancestors)
        out.append((off, key + '.' + role, role, struct.pack('<H', value),
                    'dw %d ; published property count (distinct names of the chain)' % value))
    return out
