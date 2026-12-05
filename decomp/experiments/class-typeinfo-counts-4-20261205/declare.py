"""Version 4 (class-typeinfo-counts-4-20261205, wave 13 PROP): the PropInfo NameIndex word of every published property
of a declared, placed class whose chain reaches a declared root, computed from the version 3 declaration list.

The declaration list is version 3's, read in place (class-typeinfo-counts-3-20261204: the editor-type-declarations and
detached-class-type-headers lists, types-v2.json TObject and the types-v3.json VCL ancestors checked against the pinned
official Delphi 7 units); this version adds no declaration.

DCC32 7 numbers the published properties of a chain from the root down in declaration order: a property gets the next
free number (the count of distinct names published so far) unless an ancestor already publishes the same name, in which
case the redeclaration keeps the ancestor's number (`name_indices`). The PropData table of a class lists its own published
declarations in declaration order; each TPropInfo is PropType(4) GetProc(4) SetProc(4) StoredProc(4) Index(4)
Default(4) NameIndex(2) Name(ShortString), so the NameIndex word of the k-th own property is at
record + 15 + len(class name) + len(unit name) + sum(27 + len(name) of the earlier own properties) + 24, where record is
the placed TypeInfo self cell + 4 (`name_index_offsets`). verify.py re-establishes the numbering with the pinned
compiler (oracle()). Without a redeclaration the number is the parent's count + own position, the rule the accepted
editor-published-schema model uses; version 4 is needed for chains that redeclare an inherited published name, where
that model left the word to its prior owner.
"""
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path
import struct

V3 = 'decomp/experiments/class-typeinfo-counts-3-20261204/'
_spec = spec_from_file_location('typeinfo_counts33_declare_v3', Path(__file__).resolve().parents[1] /
                                'class-typeinfo-counts-3-20261204' / 'declare.py')
v3 = module_from_spec(_spec)
_spec.loader.exec_module(v3)
require = v3.require
names = v3.names
chain = v3.chain


def load(reader, exp=None):
    """The version 3 declaration list, read in place (exp is ignored: version 4 declares nothing new)."""
    return v3.load(reader, V3)


def name_indices(types, key, ancestors):
    """NameIndex of every published name visible in the class: root first, declaration order, a redeclared
    name keeps its ancestor's number."""
    numbers = {}
    for k in reversed([key, *ancestors]):
        for n in names(types[k]):
            if n not in numbers:
                numbers[n] = len(numbers)
    return numbers


def name_index_offsets(types, place, key, delta):
    """File offset of the NameIndex word of each own published property of the class, from its declaration."""
    t = types[key]
    r = place[key]['cell'] + 4 - delta
    pos = r + 15 + len(t['name']) + len(t['unit'])
    out = {}
    for n in names(t):
        out[n] = pos + 24
        pos += 27 + len(n)
    return out


def fields(reader, exp, selection, delta):
    """Version 4: `dw` NameIndex of the selected published properties (selection rows [offset, class key, role, name])."""
    types, place, kinds = load(reader)
    out = []
    for off, key, role, prop in selection:
        ancestors = chain(types, key)
        require(role == 'name_index' and ancestors is not None, 'NameIndex not derivable for ' + key)
        require(name_index_offsets(types, place, key, delta).get(prop) == off,
                'NameIndex placement differs from the declaration: %s.%s' % (key, prop))
        value = name_indices(types, key, ancestors)[prop]
        out.append((off, '%s.%s.%s' % (key, prop, role), role, struct.pack('<H', value),
                    'dw %d ; NameIndex of published %s (chain numbering, redeclared names keep the ancestor number)'
                    % (value, prop)))
    return out
