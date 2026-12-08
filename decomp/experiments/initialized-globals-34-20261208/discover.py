"""Select the initialized DATA objects whose Pascal type is fixed by accepted evidence (batch 2).

Batch 2 of initialized-globals-20261130 (same rules, same code; see that family's README). The pool is
the unowned DATA of the current tree, so objects whose readers were accepted after batch 1 are selected
by exactly the batch-1 evidence rules. One addition: a pointer cell may also name an object of the
installed batch-1 unit (`@InitializedGlobals.G<VA>`), whose VA binding is batch 1's frozen proof
(objects_list) and whose chunks are installed exactly as that proof's intervals (`batch1()`).

Three further additions (owner questions in the README):
  * bound name - a pointer cell whose target is a DATA/BSS variable that an accepted, installed layer binds
                 by name in its bindings.json (`{"kind": "symbol", "name": "Unit.Ident", "native": VA}`,
                 pinned by that layer's proof) names it (`@Unit.Ident`, `@@` for a procedural variable).
                 Ident must be declared once in the interface of the layer's unit `Unit`;
  * code entry - a pointer cell whose target is the entry of an accepted, installed Pascal body names
                 that routine (`@Unit.Routine`). The binding is the installed layer's function row (the
                 layer's MAP symbol `Unit.Routine` placed at that VA by its link proof). Only plain
                 unit-level routines declared once in the unit's interface qualify (no methods, no
                 overloads, no template call stubs);
  * relocation - an object whose every dword is a relocated cell (the base relocation table says each one
                 holds an address) and that no accepted reader types otherwise is `Pointer`, or
                 `array[0..N-1] of Pointer` for N cells.

python discover.py --inventory DIR [--reservations excluded-reservations.json] [--out DIR]

Type sources (never chosen to fit the bytes):
  * instruction  - every accepted reader instruction of the object start fixes one scalar type
                   (x87 m32/m64/m80 = Single/Double/Extended, fild/fist = SmallInt/Integer/Int64,
                   movsx = ShortInt/SmallInt, movzx/8/16/32-bit ALU = Byte/Word/Integer, setcc = Boolean);
                   a plain mov/push of the same width is a copy and does not contradict an x87 type;
                   an indexed reader (base/index register) makes the object an array of that element;
  * companion    - an accepted template layer declares the object as `dep_<VA>` in its companion unit and
                   its targets.json binds that declaration to the VA (the reader body was proved against it);
               batch 33: or an accepted installed layer binds its own interface variable `Unit.Ident` to the
                   VA by name in native-bindings.json (used by its build, recorded unchanged in its proof.json);
  * cell         - a relocated dword read as a dword is a Pointer; its value must name a declared symbol:
                   an object of this unit, or a companion variable bound to the target VA.
Extent: SizeOf(type) equals the census extent, or the extent is SizeOf rounded up to 4 with zero fill
(dcc32 starts every typed constant of DATA on a 4-byte boundary, see the compiler oracle in README).
Everything else stays in remaining.json with its reason.
"""
import argparse
import collections
import json
import math
import re
import struct
import sys
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import census  # noqa: E402
import slot as slots  # noqa: E402  (batch 31)

ROOT = census.ROOT
REC = census.REC
SCALAR = {'Integer': (4, '<i'), 'LongInt': (4, '<i'), 'Cardinal': (4, '<I'), 'LongWord': (4, '<I'),
          'DWORD': (4, '<I'), 'Single': (4, '<f'), 'Double': (8, '<d'), 'Byte': (1, '<B'),
          'ShortInt': (1, '<b'), 'Word': (2, '<H'), 'SmallInt': (2, '<h'), 'Boolean': (1, 'bool'),
          'Int64': (8, '<q'), 'Extended': (10, 'ext'), 'Pointer': (4, 'ptr'), 'CodePointer': (4, 'ptr'),
          'AnsiString': (4, 'str')}  # batch 33: only the empty literal '' (nil, 4 zero bytes, no fill: oracle)
FLOATS = {'Single', 'Double', 'Extended'}
COPY = {'mov', 'push', 'pop', 'xchg'}


def named(text):
    """A declared (companion) type name rather than a scalar or an inline array type."""
    return bool(re.fullmatch(r'\w+', text)) and text not in SCALAR


# ---------------------------------------------------------------- type model
class Ty:
    """kind: scalar | array | record. `text` is the Pascal type, `name` the declared type name if any."""

    def __init__(self, kind, text, size, elem=None, count=0, low=0, fields=None):
        self.kind, self.text, self.size, self.elem, self.count, self.low, self.fields = kind, text, size, elem, count, low, fields

    def scalars(self):
        if self.kind == 'scalar':
            return [self.text]
        if self.kind == 'classref':  # batch 34: an object reference of a declared class type (4 bytes)
            return ['Pointer']
        if self.kind == 'array':
            return self.elem.scalars() * self.count
        return [s for _, t in self.fields for s in t.scalars()]


def scalar(name):
    return Ty('scalar', name, SCALAR[name][0])


def array(elem, count, low=0):
    return Ty('array', f'array[{low}..{low + count - 1}] of {elem.text}', elem.size * count, elem, count, low)


def extended_literal(raw):
    mant, = struct.unpack('<Q', raw[:8])
    se, = struct.unpack('<H', raw[8:])
    sign, exp = se >> 15, se & 0x7fff
    if exp == 0 and mant == 0:
        return '-0.0' if sign else '0.0'
    if exp == 0x7fff or not mant >> 63:
        return None
    value = Fraction(mant, 1 << 63) * (Fraction(2) ** (exp - 16383))
    value = -value if sign else value
    f = float(value)
    if Fraction(f) != value:
        return None  # needs more than 53 significant bits: no exact short decimal is guaranteed
    return repr(f)


def literal(name, raw):
    size, fmt = SCALAR[name]
    if fmt == 'bool':
        return {0: 'False', 1: 'True'}.get(raw[0])
    if fmt == 'ext':
        return extended_literal(raw)
    if fmt == 'ptr':
        return None
    if fmt == 'str':  # batch 33: a non-empty typed AnsiString constant points at its literal: not expressible here
        return "''" if raw == bytes(4) else None
    v, = struct.unpack(fmt, raw)
    if name in FLOATS:
        if not math.isfinite(v) or (v == 0 and math.copysign(1, v) < 0):
            return None
        s = repr(v)
        return s if struct.pack(fmt, float(s)) == raw else None
    if (name, v) in (('Integer', -2 ** 31), ('LongInt', -2 ** 31), ('Int64', -2 ** 63)):
        return f'Low({name})'  # dcc32 parses -2147483648 as -(Int64 2147483648): overflow (oracle)
    return str(v)


# ---------------------------------------------------------------- companion declarations
VARIABLES = (0x008F2000, 0x00906071)  # DATA .. end of BSS of the pinned image (checked in census.Image)
STOCK_PROCEDURAL = None


def stock_procedural_types():
    """Procedure/function type names declared by the reference Delphi 7 sources (e.g. System.TAssertErrorProc)."""
    global STOCK_PROCEDURAL
    if STOCK_PROCEDURAL is None:
        names = set()
        for path in (ROOT / 'decomp/reference/delphi7/Source').rglob('*.pas'):
            text = path.read_text(encoding='latin1')
            names.update(m.lower() for m in re.findall(r'(?im)^\s*(\w+)\s*=\s*(?:procedure|function)\b', text))
        STOCK_PROCEDURAL = names
    return STOCK_PROCEDURAL


def companions(manifest, ledger):
    """VA -> [(unit, identifier, source path, experiment)]: unit-level `dep_<VA>` variables of accepted
    template layers (companion units GC<key> and the body units' own variables), bound to the VA by the
    layer's targets.json (compiled <unit>.dep_<VA> -> native <VA>)."""
    accepted = set(ledger['experiments'])
    layers = {l.get('module'): l for l in manifest['pascal_layers']}
    found = collections.defaultdict(list)
    for path in sorted((ROOT / 'decomp/experiments').glob('*/targets.json')):
        exp = path.parent.name
        if f'decomp/experiments/{exp}/proof.json' not in accepted or exp not in layers:
            continue
        try:
            targets = json.loads(path.read_bytes())['targets']
        except (KeyError, ValueError):
            continue
        if not isinstance(targets, dict):
            continue
        sources = {Path(s['path']).stem.lower(): s['path'] for s in layers[exp]['sources']}
        for key, va in targets.items():
            m = re.fullmatch(r'(\w+)\.(dep_[0-9A-F]{8})', key)
            # variables only: DATA/BSS targets (code targets of templates are call stubs, never sources)
            if m and int(m[2][4:], 16) == va and m[1].lower() in sources and VARIABLES[0] <= va < VARIABLES[1]:
                found[va].append((m[1], m[2], sources[m[1].lower()], exp))
    # batch 33: an accepted, installed layer that binds its own unit variables by name in native-bindings.json
    # ({"Unit.Ident": VA}, read by the layer's build and recorded unchanged in its accepted proof.json)
    for path in sorted((ROOT / 'decomp/experiments').glob('*/native-bindings.json')):
        exp = path.parent.name
        if f'decomp/experiments/{exp}/proof.json' not in accepted or exp not in layers:
            continue
        try:
            entries = json.loads(path.read_bytes())
        except ValueError:
            continue
        if not isinstance(entries, dict):
            continue
        proof = (path.parent / 'proof.json').read_text(encoding='utf-8')
        sources = {Path(s['path']).stem.lower(): s['path'] for s in layers[exp]['sources']
                   if s['path'].lower().endswith('.pas')}
        for key, va in entries.items():
            m = re.fullmatch(r'(\w+)\.(\w+)', key)
            if not (m and isinstance(va, int) and VARIABLES[0] <= va < VARIABLES[1] and m[1].lower() in sources):
                continue
            entry = (m[1], m[2], sources[m[1].lower()], exp)
            if '"%s": %d' % (key, va) in proof and interface_variable(entry):
                found[va].append(entry)
                COMPANION_FILE[entry] = 'native-bindings.json'
    for va in found:  # companion units (declarations only) before body units
        found[va].sort(key=lambda e: (not e[0].startswith('GC'), e[2]))
    return found


COMPANION_FILE = {}


def companion_file(entry):
    """The pinned binding file of a companion entry (unit, identifier, source, experiment)."""
    return COMPANION_FILE.get(tuple(entry), 'targets.json')


BATCH1 = 'initialized-globals-20261130'
BATCH1_UNIT = 'InitializedGlobals'
BATCH1_SOURCE = 'source-initialized-data/InitializedGlobals.pas'


def batch1(manifest, ledger):
    """VA -> 'G<VA>' of the installed batch-1 objects, and the unit closure batch 1 compiles with.
    Batch 1 must be installed exactly as its frozen proof (chunk rows = proof intervals, and the unit and
    every pinned input of that proof unchanged); otherwise there is no binding."""
    import hashlib
    exp = ROOT / 'decomp/experiments' / BATCH1
    if not (exp / 'proof.json').exists():
        return {}, {}
    proof = json.loads((exp / 'proof.json').read_bytes())
    rows = [r for r in manifest['chunks'] if r['source'].startswith('asm/initialized_globals_')]
    if rows != proof['intervals'] or proof['unit'] != 'decomp/recovered/' + BATCH1_SOURCE:
        return {}, {}
    if any(hashlib.sha256((ROOT / p).read_bytes()).hexdigest() != h for p, h in proof['inputs'].items()):
        return {}, {}
    sel = json.loads((exp / 'selection.json').read_bytes())
    support = dict(sel['support'])
    support[BATCH1_UNIT] = BATCH1_SOURCE
    return {o['va']: o['name'] for o in proof['objects_list']}, support


def code_entries(manifest, ledger):
    """VA -> (unit, routine, source path, module) of installed, accepted Pascal bodies that are plain
    unit-level routines declared exactly once in their unit's interface section."""
    acc = {f['va'] for f in ledger['functions']}
    out = {}
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('origin') != 'recovered_pascal':
            continue
        sources = {Path(s['path']).stem.lower(): s['path'] for s in layer['sources']
                   if s['path'].lower().endswith('.pas')}
        for f in layer['functions']:
            sym = f.get('map_symbol') or ''
            parts = sym.split('.')
            if f['va'] not in acc or len(parts) != 2 or parts[0].lower() not in sources:
                continue
            if not re.fullmatch(r'\w+', parts[1]) or parts[1].startswith(('dep_', 'TC')):
                continue
            out.setdefault(f['va'], []).append((parts[0], parts[1], sources[parts[0].lower()], layer.get('module')))
    return {va: e[0] for va, e in out.items() if len(e) == 1 and interface_routine(e[0])}


def bound_symbols(manifest, ledger):
    """VA -> (unit, identifier, source path, experiment) of DATA/BSS variables bound by name in the
    bindings.json of an accepted, installed layer (unit-level declarations in the unit's interface)."""
    accepted = set(ledger['experiments'])
    layers = {l.get('module'): l for l in manifest['pascal_layers']}
    found = collections.defaultdict(list)
    for path in sorted((ROOT / 'decomp/experiments').glob('*/bindings.json')):
        exp = path.parent.name
        if f'decomp/experiments/{exp}/proof.json' not in accepted or exp not in layers:
            continue
        try:
            entries = json.loads(path.read_bytes())
        except ValueError:
            continue
        if not isinstance(entries, list):
            continue
        sources = {Path(s['path']).stem.lower(): s['path'] for s in layers[exp]['sources']
                   if s['path'].lower().endswith('.pas')}
        for e in entries:
            if not isinstance(e, dict) or e.get('kind') != 'symbol' or not isinstance(e.get('native'), int):
                continue
            m = re.fullmatch(r'(\w+)\.(\w+)', e.get('name') or '')
            if m and VARIABLES[0] <= e['native'] < VARIABLES[1] and m[1].lower() in sources:
                found[e['native']].append((m[1], m[2], sources[m[1].lower()], exp))
    out = {}
    for va, entries in found.items():
        if len({x[:3] for x in entries}) == 1 and interface_variable(entries[0]):
            out[va] = entries[0]
    return out


def interface_variable(entry):
    """True when `identifier` is declared exactly once as a variable/typed constant in the interface."""
    unit, name, src, exp = entry
    if src not in _IFACE:
        interface_routine((unit, '', src, exp))
    iface = _IFACE[src]
    hits = re.findall(r'(?i)(?:^|[;\s,])' + name + r'\s*(?:,\s*\w+\s*)*:', iface)
    return len(hits) == 1


_IFACE = {}


def interface_routine(entry):
    """True when `routine` is declared exactly once, as a procedure/function, in the unit's interface."""
    unit, name, src, module = entry
    if src not in _IFACE:
        text = re.sub(r'\{[^}]*\}|\(\*.*?\*\)|//[^\n]*', '', (REC / src).read_text(encoding='latin1'), flags=re.S)
        m = re.search(r'(?is)\binterface\b(.*?)\bimplementation\b', text)
        _IFACE[src] = m[1] if m else ''
    iface = _IFACE[src]
    decls = re.findall(r'(?i)\b(?:procedure|function)\s+(\w+)\b', iface)
    if [d.lower() for d in decls].count(name.lower()) != 1:
        return False
    return not re.search(r'(?i)\b(?:procedure|function)\s+' + name + r'\b[^;]*;\s*overload', iface)


def unit_closure(src, manifest):
    """unit name -> source path of `src` and every unit it uses from its own layer (stock units excluded)."""
    layer_dir = src.split('/')[0]
    layer = [l for l in manifest['pascal_layers']
             if any(s['path'].split('/')[0] == layer_dir for s in l['sources'])]
    names = {Path(s['path']).stem.lower(): s['path'] for l in layer for s in l['sources']
             if s['path'].lower().endswith('.pas')}
    out, todo = {}, [src]
    while todo:
        path = todo.pop()
        name = Path(path).stem
        if name in out:
            continue
        out[name] = path
        text = re.sub(r'\{[^}]*\}|//[^\n]*', '', (REC / path).read_text(encoding='latin1'))
        for clause in re.findall(r'(?is)\buses\b(.*?);', text):
            for u in clause.split(','):
                u = re.sub(r'\s+in\s+.*', '', u.strip(), flags=re.S).strip()
                if u.lower() in names:
                    todo.append(names[u.lower()])
    return out


def parse_unit_types(text):
    """Record and alias types of a companion unit: name -> Ty (only scalar fields / scalar arrays)."""
    types = {}
    body = re.sub(r'\{[^}]*\}|//[^\n]*', '', text)
    for m in re.finditer(r'\b(\w+)\s*=\s*(packed\s+)?record\b(.*?)\bend\s*;', body, re.S | re.I):
        fields, off, ok = [], 0, True
        for part in m[3].split(';'):
            if not part.strip():
                continue
            if ':' not in part:
                ok = False
                break
            names, typ = part.split(':', 1)
            t = resolve(typ.strip(), types)
            if t is None or t.kind == 'record':
                ok = False
                break
            for n in names.split(','):
                fields.append((n.strip(), t))
        if ok and fields:
            # natural alignment of scalar fields as dcc32 {$A+} lays them out (checked again by SizeOf)
            size = 0
            laid = []
            for n, t in fields:
                a = min(t.size if t.kind == 'scalar' else t.elem.size, 4 if not m[2] else 1)
                a = a if not m[2] else 1
                size = -(-size // a) * a
                laid.append((n, t))
                size += t.size
            types[m[1]] = Ty('record', m[1], size, fields=laid)
    # batch 34: class types declared in the unit (`TX = class`, `TX = class(TBase) ... end`; not `class of`): a variable
    # of such a type is a 4-byte object reference
    for m in re.finditer(r'\b(\w+)\s*=\s*class\b(?!\s+of\b)', body, re.I):
        types.setdefault(m[1], Ty('classref', m[1], 4))
    for m in re.finditer(r'\b(\w+)\s*=\s*(array\s*\[[^\]]+\]\s*of\s*\w+)\s*;', body, re.I):
        t = resolve(m[2], types)
        if t is not None:
            types[m[1]] = Ty(t.kind, m[1], t.size, t.elem, t.count, t.low)
    return types


def resolve(text, types):
    text = text.strip()
    for k in SCALAR:
        if text.lower() == k.lower():
            return scalar(k)
    if text in types:
        return types[text]
    m = re.fullmatch(r'array\s*\[\s*(-?\d+)\s*\.\.\s*(-?\d+)\s*\]\s*of\s*(\w+)', text, re.I)
    if m:
        e = resolve(m[3], types)
        if e is not None and e.kind == 'scalar':
            return array(e, int(m[2]) - int(m[1]) + 1, int(m[1]))
    return None


def procedural(entry):
    """True when the companion variable's declared type is a procedure/function type of its unit."""
    unit, ident, src, exp = entry
    body = re.sub(r'\{[^}]*\}|//[^\n]*', '', (REC / src).read_text(encoding='latin1'))
    m = re.search(r'(?:^|[;\s])((?:\w+\s*,\s*)*' + ident + r'\b(?:\s*,\s*\w+)*)\s*:\s*([^;=]+?)\s*;', body)
    if not m:
        return False
    typ = m[2].strip()
    if re.match(r'(procedure|function)\b', typ, re.I):
        return True
    if re.search(r'\b' + re.escape(typ) + r'\s*=\s*(procedure|function)\b', body, re.I):
        return True
    return typ.split('.')[-1].lower() in stock_procedural_types()


def companion_type(entry):
    unit, ident, src, exp = entry
    text = (REC / src).read_text(encoding='latin1')
    body = re.sub(r'\{[^}]*\}|//[^\n]*', '', text)
    m = re.search(r'(?:^|[;\s])((?:\w+\s*,\s*)*' + ident + r'\b(?:\s*,\s*\w+)*)\s*:\s*([^;=]+?)\s*;', body)
    if not m:
        return None, None
    typ = m[2].strip()
    t = resolve(typ, parse_unit_types(text))
    return t, typ


# ---------------------------------------------------------------- instruction evidence
def reader_type(o):
    """(element Ty, indexed?, evidence list, problem)"""
    seen, indexed, evid, setcc = set(), False, [], False
    copies = collections.defaultdict(set)
    for r in o['readers']:
        if 'form' not in r:
            evid.append(dict(body='%08X' % r['body'], undecoded=True))
            continue
        evid.append(dict(body='%08X' % r['body'], symbol=r['name'], ins='%08X' % r['va'], text=r['text'],
                         evidence=r['evidence']))
        if r['form'] != 'mem':
            continue
        if r['base'] or r['index']:
            indexed = True
        t = r['type']
        if t is None:
            continue
        mnem = r['text'].split()[0]
        if t == 'Boolean':
            setcc = True
            t = 'Byte'
        if mnem in COPY and t in ('Integer', 'Int64', 'Word', 'Byte'):
            copies[SCALAR[t][0]].add(t)
            continue
        seen.add(t)
    weak = not seen  # only plain copies (mov/push): the width is fixed, the integer/float class is not
    for width, ts in copies.items():
        if not any(SCALAR[s][0] == width for s in seen):
            seen |= ts
    if not seen:
        return None, indexed, evid, 'no_typed_reader', False
    if seen == {'Byte', 'ShortInt'}:
        seen = {'ShortInt'}
    if seen == {'Word', 'SmallInt'}:
        seen = {'SmallInt'}
    if seen == {'Integer', 'CodePointer'}:
        seen = {'CodePointer'}
    if len(seen) != 1:
        return None, indexed, evid, 'readers_disagree:' + '/'.join(sorted(seen)), False
    t = seen.pop()
    if t == 'Byte' and setcc:
        t = 'Boolean'
    return scalar(t), indexed, evid, None, weak


# ---------------------------------------------------------------- selection
# dcc32 starts every typed constant / initialized variable of DATA on a 4-byte boundary and fills the
# gap after it with the x86 no-op of that length (compiler oracle, README): 90 / 8B C0 / 8D 40 00.
FILL = {1: bytes.fromhex('90'), 2: bytes.fromhex('8bc0'), 3: bytes.fromhex('8d4000')}


def fill_of(size):
    return FILL.get(-size % 4, b'')


def fits(ty, o):
    """Extent check: exactly SizeOf, or SizeOf plus the compiler's fill up to the next 4-byte boundary."""
    if o['va'] % 4:
        return 0 if ty.size == o['size'] else None
    f = fill_of(ty.size)
    if ty.size + len(f) == o['size'] and o['raw'][ty.size:] == f:
        return len(f)
    return None


def array_count(elem, o):
    """Element count of an indexed array: the extent minus a compiler fill tail."""
    for k in (3, 2, 1):
        n, r = divmod(o['size'] - k, elem.size)
        if not r and n > 0 and o['va'] % 4 == 0 and o['raw'][o['size'] - k:] == FILL[k] and (elem.size * n) % 4 == 4 - k:
            return n
    n, r = divmod(o['size'], elem.size)
    return n if not r else None


def values(ty, raw, at, cellmap, names):
    """Pascal initializer for raw bytes of `ty` at VA `at`; None if not expressible."""
    if ty.kind == 'scalar':
        if ty.text in ('Pointer', 'CodePointer'):
            if at in cellmap:
                return names.get(cellmap[at])
            return 'nil' if raw == bytes(4) else None
        if any(a in cellmap for a in range(at - 3, at + ty.size)):
            return None
        return literal(ty.text, raw)
    if ty.kind == 'classref':  # batch 34: only the nil reference is expressible
        if any(a in cellmap for a in range(at - 3, at + 4)):
            return None
        return 'nil' if raw == bytes(4) else None
    if ty.kind == 'array':
        out = []
        for i in range(ty.count):
            v = values(ty.elem, raw[i * ty.elem.size:(i + 1) * ty.elem.size], at + i * ty.elem.size, cellmap, names)
            if v is None:
                return None
            out.append(v)
        return '(' + ', '.join(out) + ')'
    out, off = [], 0
    for n, t in ty.fields:
        v = values(t, raw[off:off + t.size], at + off, cellmap, names)
        if v is None:
            return None
        out.append(f'{n}: {v}')
        off += t.size
    return '(' + '; '.join(out) + ')'


CLASS = {'Integer': 'i4', 'LongInt': 'i4', 'Cardinal': 'i4', 'LongWord': 'i4', 'DWORD': 'i4', 'Pointer': 'i4',
         'CodePointer': 'i4', 'Byte': 'i1', 'ShortInt': 'i1', 'Boolean': 'i1', 'Word': 'i2', 'SmallInt': 'i2',
         'Single': 'f4', 'Double': 'f8', 'Extended': 'f10', 'Int64': 'i8', 'AnsiString': 's4'}


def compatible(a, b):
    """Same layout of scalar classes (integer widths, float kinds): one declaration may refine the other."""
    return [CLASS[x] for x in a.scalars()] == [CLASS[x] for x in b.scalars()]


def decide(o, comp, slot=None, pointee=None):
    """-> (Ty, type source, reader evidence, companion entry, reason when untyped). Shared with verify.py.
    slot (batch 31): slots.slot_type's result for this object, or None. pointee (batch 34): pointee_of's result."""
    ty = tsrc = decl = None
    reason, evid, weak = None, [], False
    if o['owner'] == 'accepted_reader':
        elem, indexed, evid, problem, weak = reader_type(o)
        if elem is not None:
            if o['cells'] and elem.text in ('Integer', 'CodePointer'):
                elem = scalar('Pointer')
            if indexed:
                n = array_count(elem, o)
                ty = (array(elem, n) if n > 1 else elem) if n else None
                if ty is None or fits(ty, o) is None:
                    ty, reason = None, 'array_extent_not_multiple'
            else:
                ty = elem
            tsrc = 'instruction' if ty is not None else None
        else:
            reason = problem
    fitting = []
    for entry in comp.get(o['va'], ()):
        ct, ctext = companion_type(entry)
        if ct is not None and fits(ct, o) is not None:
            fitting.append((entry, ct))
        # otherwise untyped here, or a larger/smaller view of the address: no evidence for this object
    if ty is not None and not weak and any(compatible(ty, ct) for _, ct in fitting):
        # a typed machine read decides between accepted declarations that disagree with each other
        fitting = [(e, ct) for e, ct in fitting if compatible(ty, ct)]
    if any(not compatible(fitting[0][1], ct) for _, ct in fitting[1:]):
        # accepted declarations of the same address disagree (e.g. four Integers vs four Singles)
        return None, None, evid, fitting[0][0], 'declarations_disagree:' + '/'.join(sorted({ct.text for _, ct in fitting}))
    for entry, ct in fitting[:1]:
        if ty is None:
            if reason in (None, 'no_typed_reader', 'array_extent_not_multiple') or o['owner'] != 'accepted_reader':
                ty, tsrc, decl, reason = ct, 'companion', entry, None
        elif compatible(ty, ct) and fits(ct, o) is not None:
            # the accepted declaration refines the instruction class (Cardinal, Boolean, a named record)
            if not (o['cells'] and ty.text == 'Pointer'):
                ty, tsrc = ct, 'companion+instruction'
            decl = entry
        elif weak and ty.kind == 'scalar' and ct.size == ty.size and fits(ct, o) is not None and not o['cells']:
            # the readers only copy the dword/word: the accepted declaration fixes the class
            ty, tsrc, decl = ct, 'companion', entry
        elif fits(ty, o) is None and fits(ct, o) is not None:
            ty, tsrc, decl = ct, 'companion', entry
        else:
            ty, tsrc, decl, reason = None, None, entry, 'instruction_companion_disagree:%s/%s' % (ty.text, ct.text)
        break
    if ty is None and reason in (None, 'no_typed_reader') and not fitting and relocated_only(o):
        # every dword is a relocated address cell: the relocation table fixes the layout
        n = o['size'] // 4
        ty, tsrc, reason = (array(scalar('Pointer'), n) if n > 1 else scalar('Pointer')), 'relocation', None
    if ty is None and reason is None and slot is not None and o['owner'] != 'accepted_reader' and not fitting             and not o['cells']:
        # batch 31 (COORDINATOR 2026-12-08): no direct reader, no companion: the readers of its pointer cells
        t, sevid, problem = slot
        if t is not None:
            ty, tsrc, evid = scalar(t), 'slot', sevid
        elif problem != 'slot_no_pointer_cell':
            reason = problem
    if ty is None and pointee is not None and o['owner'] != 'accepted_reader' and not fitting and not o['cells'] \
            and (reason is None or reason.startswith('slot_')):
        # batch 34: no direct reader, no companion, no accepted slot reader: the accepted declaration of the pointer
        # cell that holds the object's address names the pointee type
        t, pevid, problem = pointee
        if t is not None and fits(scalar(t), o) is not None:
            ty, tsrc, evid, reason = scalar(t), 'pointee', pevid, None
        elif t is not None:
            reason = 'pointee_extent_differs:' + t
        elif problem != 'pointee_no_typed_cell':
            reason = reason or problem
    if ty is None and reason is None:
        reason = 'no_accepted_reader' if o['owner'] != 'accepted_reader' else 'untyped'
    return ty, tsrc, evid, decl, reason


# batch 34: stock Delphi 7 System/Windows pointer aliases of scalar types
POINTER_ALIAS = {'PByte': 'Byte', 'PShortInt': 'ShortInt', 'PWord': 'Word', 'PSmallInt': 'SmallInt',
                 'PInteger': 'Integer', 'PLongInt': 'LongInt', 'PCardinal': 'Cardinal', 'PLongWord': 'LongWord',
                 'PSingle': 'Single', 'PDouble': 'Double', 'PInt64': 'Int64', 'PExtended': 'Extended'}


def cell_pointee_type(entry):
    """Scalar T when the companion `entry` is declared `P<T>` or `array[0..0] of P<T>` with a stock alias that its
    unit does not redeclare; else None."""
    unit, ident, src, exp = entry
    text = (REC / src).read_text(encoding='latin1')
    body = re.sub(r'\{[^}]*\}|//[^\n]*', '', text)
    m = re.search(r'(?:^|[;\s])(?:\w+\s*,\s*)*' + ident + r'\b(?:\s*,\s*\w+)*\s*:\s*([^;=]+?)\s*[;=]', body)
    if not m:
        return None
    typ = ' '.join(m[1].split())
    a = re.fullmatch(r'(?i)array\s*\[\s*0\s*\.\.\s*0\s*\]\s*of\s*(\w+)', typ)
    name = a[1] if a else typ
    alias = next((k for k in POINTER_ALIAS if k.lower() == name.lower()), None)
    if alias is None or re.search(r'(?i)\b' + alias + r'\s*=', body):
        return None
    return POINTER_ALIAS[alias]


def pointee_of(o, img, refs, comp):
    """batch 34: (T, evidence, None) or (None, evidence, problem). Every relocated reference to the object is a 4-aligned
    DATA cell whose relocated value is exactly the object start, and every accepted declaration bound to such a cell
    (companions) names the same scalar pointee T through `P<T>` / `array[0..0] of P<T>`; at least one does."""
    sites = refs.get(o['va'], [])
    if not sites:
        return None, [], 'pointee_no_typed_cell'
    data = img.section('DATA')
    found, evid = set(), []
    for c in sorted(sites):
        if c % 4 or not data['va'] <= c < data['va'] + data['rsize'] or c not in img.relocs or img.u32(c) != o['va']:
            return None, [], 'pointee_reference_not_a_cell'
        for entry in comp.get(c, ()):
            t = cell_pointee_type(entry)
            found.add(t)
            evid.append(dict(cell='%08X' % c, companion='%s.%s' % entry[:2], source=entry[2], experiment=entry[3], pointee=t))
    if not evid:
        return None, [], 'pointee_no_typed_cell'
    if len(found) != 1 or None in found:
        return None, evid, 'pointee_declarations_disagree'
    return found.pop(), evid, None


def slot_inputs(manifest, ledger, img):
    """(refs, readers, code entries, body sizes, source reader) for slots.slot_type (batch 31)."""
    data = img.section('DATA')
    refs, readers = census.references(img, manifest, ledger, data['va'], data['va'] + data['rsize'])
    bodies = {f['va']: f['size'] for layer in [manifest['pascal'], *manifest['pascal_layers']] for f in layer['functions']}
    return refs, readers, code_entries(manifest, ledger), bodies, lambda src: (REC / src).read_text(encoding='latin1')


def slot_of(o, img, inputs):
    if o['owner'] == 'accepted_reader' or o['cells']:
        return None
    return slots.slot_type(o, img, *inputs)


def relocated_only(o):
    """The object is a whole number of dwords, 4-byte aligned, and every dword is a relocated cell."""
    return (o['va'] % 4 == 0 and o['size'] % 4 == 0 and o['size'] > 0 and
            [c['at'] for c in o['cells']] == list(range(o['va'], o['va'] + o['size'], 4)))


def initialized_declaration(entry):
    """`ident: Type = expression;` of a bound dep_<VA> variable in an accepted unit (paren-aware), or None."""
    unit, ident, src, exp = entry
    text = re.sub(r'\{[^}]*\}|//[^\n]*', '', (REC / src).read_text(encoding='latin1'))
    m = re.search(r'(?:^|[;\s])' + ident + r'\s*:\s*([\w\.]+)\s*=\s*', text)
    impl = re.search(r'(?im)^\s*implementation\b', text)
    if not m or (impl and m.start() > impl.start()):
        return None  # not declared, or private to the unit's implementation section
    depth, i = 0, m.end()
    while i < len(text):
        ch = text[i]
        if ch == '(':
            depth += 1
        elif ch == ')':
            depth -= 1
        elif ch == ';' and depth == 0:
            break
        i += 1
    return dict(unit=unit, identifier=ident, source=src, experiment=exp, type=m[1],
                expression=' '.join(text[m.end():i].split()))


def select(inventory, reservations=()):
    manifest, ledger = census.load_inputs()
    objs, img, runs = census.objects(inventory, reservations, manifest=manifest, ledger=ledger)
    bss = img.section('BSS')
    assert (img.section('DATA')['va'], bss['va'] + bss['vsize']) == VARIABLES, 'Different DATA/BSS layout'
    comp = companions(manifest, ledger)
    b1, b1_support = batch1(manifest, ledger)
    code = code_entries(manifest, ledger)
    bound = bound_symbols(manifest, ledger)
    rows, remaining = [], []
    by_va = {o['va']: o for o in objs}
    cand = {}
    sin = slot_inputs(manifest, ledger, img)
    for o in objs:
        ty, tsrc, evid, decl, reason = decide(o, comp, slot_of(o, img, sin), pointee_of(o, img, sin[0], comp))
        if ty is None:
            remaining.append(dict(va=o['va'], size=o['size'], owner=o['owner'], reason=reason))
            continue
        if fits(ty, o) is None:
            remaining.append(dict(va=o['va'], size=o['size'], owner=o['owner'], reason='extent_differs_from_type',
                                  type=ty.text, type_source=tsrc))
            continue
        cand[o['va']] = (o, ty, tsrc, evid, decl)
    # pointer targets: objects of this unit or companion variables
    uses = {}
    names = {}
    for va in cand:
        names[va] = 'G%08X' % va
    cellmap = {}
    support = {}  # every unit file the compile needs: unit name -> one source path

    def adopt(unit, src):
        """Use `unit` (and the units it uses from its own layer) unless a name already means another file."""
        closure = b1_support if unit == BATCH1_UNIT and src == BATCH1_SOURCE else unit_closure(src, manifest)
        if any(support.get(u, p) != p for u, p in closure.items()):
            return False
        support.update(closure)
        uses[unit] = src
        return True
    # companion units that name record types of selected objects come first (one source per unit name)
    for va, (o, ty, tsrc, evid, decl) in sorted(cand.items()):
        if tsrc.startswith('companion') and named(ty.text):
            adopt(decl[0], decl[2])
    for va, (o, ty, tsrc, evid, decl) in sorted(cand.items()):
        for c in o['cells']:
            cellmap[c['at']] = c['target']
            t = c['target']
            if t in names:
                continue
            for unit, ident, src, exp in comp.get(t, ()):
                if uses.get(unit) == src or (unit not in uses and adopt(unit, src)):
                    # the address of a procedural variable is written @@ (oracle: dcc32 rejects @ here)
                    op = '@@' if procedural((unit, ident, src, exp)) else '@'
                    names[t] = f'{op}{unit}.{ident}'
                    break
            else:
                # an object of the installed batch-1 unit (bound to its VA by batch 1's frozen proof)
                if t in b1 and (uses.get(BATCH1_UNIT) == BATCH1_SOURCE or
                                (BATCH1_UNIT not in uses and adopt(BATCH1_UNIT, BATCH1_SOURCE))):
                    names[t] = f'@{BATCH1_UNIT}.{b1[t]}'
                # the entry of an accepted installed routine, bound by its layer's function row
                elif t in code and (uses.get(code[t][0]) == code[t][2] or
                                    (code[t][0] not in uses and adopt(code[t][0], code[t][2]))):
                    names[t] = f'@{code[t][0]}.{code[t][1]}'
                # a variable bound by name in an accepted installed layer's bindings.json
                elif t in bound and (uses.get(bound[t][0]) == bound[t][2] or
                                     (bound[t][0] not in uses and adopt(bound[t][0], bound[t][2]))):
                    op = '@@' if procedural(bound[t]) else '@'
                    names[t] = f'{op}{bound[t][0]}.{bound[t][1]}'
    for t in list(names):
        if not names[t].startswith('@'):
            names[t] = '@' + names[t]
    for va, (o, ty, tsrc, evid, decl) in sorted(cand.items()):
        init = values(ty, o['raw'][:ty.size], va, cellmap, names)
        if init is None:
            why = 'pointer_target_undeclared' if o['cells'] else 'no_exact_literal'
            if o['cells']:
                states = sorted({c['state'] for c in o['cells'] if c['target'] not in names})
                why += ':' + ','.join(states)
            remaining.append(dict(va=va, size=o['size'], owner=o['owner'], reason=why, type=ty.text, type_source=tsrc))
            continue
        layout = ty.scalars()
        if sum(SCALAR[x][0] for x in layout) != ty.size:
            remaining.append(dict(va=va, size=o['size'], owner=o['owner'], reason='record_padding_not_modelled',
                                  type=ty.text, type_source=tsrc))
            continue
        rows.append(dict(va=va, size=o['size'], name='G%08X' % va, type=ty.text, kind=ty.kind, layout=layout,
                         type_size=ty.size, fill=o['size'] - ty.size, value=init, type_source=tsrc,
                         companion=(dict(unit=decl[0], identifier=decl[1], source=decl[2], experiment=decl[3])
                                    if decl else None),
                         cells=[dict(at=c['at'], target=c['target'], ref=names[c['target']],
                                     symbol=names[c['target']].lstrip('@')) for c in o['cells']],
                         owner=o['owner'], readers=evid[:8], native_hex=o['raw'].hex()))
    # a pointer to a G object that was not selected after all is unresolved: drop dependants iteratively
    while True:
        chosen = {r['va'] for r in rows}
        bad = [r for r in rows if any(re.fullmatch(r'G[0-9A-F]{8}', c['symbol']) and int(c['symbol'][1:], 16) not in chosen
                                      for c in r['cells'])]
        if not bad:
            break
        for r in bad:
            rows.remove(r)
            remaining.append(dict(va=r['va'], size=r['size'], owner=r['owner'], reason='pointer_target_not_selected',
                                  type=r['type'], type_source=r['type_source']))
    used = {c['symbol'].split('.')[0] for r in rows for c in r['cells'] if '.' in c['symbol']}
    used |= {r['companion']['unit'] for r in rows if r['type_source'].startswith('companion') and named(r['type'])}
    uses = {u: s for u, s in uses.items() if u in used}
    need = {}
    for u, src in uses.items():
        need.update(b1_support if u == BATCH1_UNIT else unit_closure(src, manifest))
    # cross-check only: an accepted unit that already declares the object WITH an initial value
    for r in rows:
        for entry in comp.get(r['va'], ()):
            init = initialized_declaration(entry)
            if init is None:
                continue
            closure = unit_closure(entry[2], manifest)
            if all(need.get(u, p) == p for u, p in closure.items()):
                need.update(closure)
                r['accepted_initializer'] = init
            break
    remaining.sort(key=lambda r: r['va'])
    return rows, remaining, dict(uses=uses, support=dict(sorted(need.items()))), objs, img


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--inventory', required=True, type=Path)
    ap.add_argument('--reservations', type=Path)
    ap.add_argument('--out', type=Path, default=HERE)
    a = ap.parse_args()
    res = []
    if a.reservations:
        res = [tuple(r) for r in json.loads(a.reservations.read_bytes())]
    rows, remaining, uses, objs, img = select(a.inventory, res)
    by = collections.Counter()
    for r in rows:
        by[r['type_source'] + ':' + (r['type'] if r['kind'] == 'scalar' else r['kind'])] += r['size']
    rem = collections.Counter()
    for r in remaining:
        rem[r['owner'] + '|' + r['reason'].split(':')[0]] += r['size']
    summary = dict(objects=len(objs), bytes=sum(o['size'] for o in objs), selected=len(rows),
                   selected_bytes=sum(r['size'] for r in rows), by_type=dict(sorted(by.items())),
                   uses=uses['uses'], support_units=len(uses['support']),
                   remaining_bytes=sum(r['size'] for r in remaining),
                   remaining_by_reason=dict(sorted(rem.items(), key=lambda kv: -kv[1])))
    (a.out / 'selection.json').write_bytes((json.dumps(dict(rows=rows, **uses), indent=1) + '\n').encode('ascii'))  # LF on every platform
    (a.out / 'remaining.json').write_bytes((json.dumps(remaining, indent=0) + '\n').encode('ascii'))  # LF on every platform
    spans = []
    for r in sorted(rows, key=lambda r: r['va']):
        if spans and spans[-1][1] == r['va']:
            spans[-1][1] = r['va'] + r['size']
        else:
            spans.append([r['va'], r['va'] + r['size']])
    targets = dict(targets=[dict(va=spans[0][0], ranges=spans)]) if spans else dict(targets=[])
    (a.out / 'recovery-targets.json').write_bytes((json.dumps(targets, separators=(',', ':')) + '\n').encode('ascii'))  # LF on every platform
    (a.out / 'summary.json').write_bytes((json.dumps(summary, indent=1) + '\n').encode('ascii'))  # LF on every platform
    print(json.dumps(summary, indent=1))


if __name__ == '__main__':
    main()
