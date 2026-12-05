"""Select the initialized DATA objects whose Pascal type is fixed by accepted evidence (batch 16).

Batch 16 (initialized-globals-16-20261205) is batch 6's code (initialized-globals-6-20261202, copied and versioned; wave 13 rerun after linked-resource-descriptors-2 owned the resourcestring descriptors).
Batch 6 was batch 4's code (initialized-globals-4-20261201, copied and versioned)
with one more source of resourcestring names (owner decision 2026-12-02, second round, V6), used only for the
descriptor cells batch 4 refused:

* LAYER-SOURCE RESOURCESTRINGS: an interface resourcestring of a unit that a recovered layer compiles from its own
  source (layer origin recovered_pascal, the source file pinned by its sha256 in the layer's sources), bound when
  that layer's fresh compile links the unit (its detailed MAP has code publics `Unit.*` of the unit's segment; Delphi
  7 MAPs list no resourcestring publics, measured on the Indy layer fast-script-98ab: IdResourceStrings.IdResourceStrings
  and .Finalization only) and the text equals the native descriptor's resource text; the witness compile then reads the
  unit from that layer source (its closure) and re-checks the text of the compiled descriptor (compile.py);
* NAME CHOICE FOR DUPLICATE TEXTS (stock or layer declarations): Delphi emits a unit's resourcestring descriptors
  in declaration order (unreferenced ones are dropped). For each declaration (Unit, Ident) of the target's text,
  take the nearest native descriptors before and after the target (inside its contiguous run of descriptors, at
  most 8 steps away) whose texts are declared exactly once in Unit; the declaration must lie between the two anchor
  declarations in Unit's order and be the only declaration of the target's text between them. Exactly one
  declaration over all candidate units must satisfy this; otherwise the cell stays refused.

Batch 4 notes follow.

Batch 4 (initialized-globals-4-20261201) is batch 3's code (initialized-globals-3-20261201, copied and versioned)
plus one binding, and it keeps only the objects that need that binding (`batch3_rules` in remaining.json are left
to batch 3): a pointer cell whose target is an owned Delphi TResStringRec descriptor in CODE (relocated module
pointer into DATA/BSS, identifier of a native string resource; every descriptor byte owned in the guarded
inventory, e.g. by linked-resource-descriptors-20261128) is written `@Unit.SName` when the text of that string
resource is unique in the native string table and is declared exactly once as an interface resourcestring of a
pinned Delphi 7 unit (decomp/reference/delphi7/Source, Win32 conditional text) that is linked into the game
(named in a uses clause of a recovered layer source), has a pinned DCU and is not compiled from a layer source.
The witness compile then proves the content binding (compile.py): the compiled cell holds @Unit.SName and the
compiled descriptor names a DLL string resource with the same text; the emitted dword is the native descriptor.

The text below is batch 3's description of the rules it shares.

Batch 3 of initialized-globals-20261130 (same rules, same code; see that family's README). The pool is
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
  * cell         - a relocated dword read as a dword is a Pointer; its value must name a declared symbol:
                   an object of this unit, or a companion variable bound to the target VA.
Extent: SizeOf(type) equals the census extent, or the extent is SizeOf rounded up to 4 with zero fill
(dcc32 starts every typed constant of DATA on a 4-byte boundary, see the compiler oracle in README).
Everything else stays in remaining.json with its reason.
"""
import argparse
import collections
import hashlib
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

ROOT = census.ROOT
REC = census.REC
SCALAR = {'Integer': (4, '<i'), 'LongInt': (4, '<i'), 'Cardinal': (4, '<I'), 'LongWord': (4, '<I'),
          'DWORD': (4, '<I'), 'Single': (4, '<f'), 'Double': (8, '<d'), 'Byte': (1, '<B'),
          'ShortInt': (1, '<b'), 'Word': (2, '<H'), 'SmallInt': (2, '<h'), 'Boolean': (1, 'bool'),
          'Int64': (8, '<q'), 'Extended': (10, 'ext'), 'Pointer': (4, 'ptr'), 'CodePointer': (4, 'ptr'),
          'AnsiString': (4, 'str')}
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
    for va in found:  # companion units (declarations only) before body units
        found[va].sort(key=lambda e: (not e[0].startswith('GC'), e[2]))
    return found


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
    for m in re.finditer(r'\b(\w+)\s*=\s*(array\s*\[[^\]]+\]\s*of\s*\w+)\s*;', body, re.I):
        t = resolve(m[2], types)
        if t is not None:
            types[m[1]] = Ty(t.kind, m[1], t.size, t.elem, t.count, t.low)
    return types


def resolve(text, types):
    text = text.strip()
    for k in SCALAR:
        if text.lower() == k.lower() and k != 'AnsiString':  # batch 3: only the literal rule types AnsiString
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
    # batch 3: also `ident: T = value;` (initialized variables) and type aliases `T = U;` of the unit
    m = re.search(r'(?:^|[;\s])((?:\w+\s*,\s*)*' + ident + r'\b(?:\s*,\s*\w+)*)\s*:\s*([^;=]+?)\s*[;=]', body)
    if not m:
        return False
    typ = m[2].strip()
    for _ in range(5):
        if re.match(r'(procedure|function)\b', typ, re.I):
            return True
        if re.search(r'\b' + re.escape(typ) + r'\s*=\s*(procedure|function)\b', body, re.I):
            return True
        alias = re.search(r'\b' + re.escape(typ) + r'\s*=\s*(\w+)\s*;', body, re.I)
        if not alias:
            break
        typ = alias[1]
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
        if ty.text == 'AnsiString':
            # batch 3 content binding: the cell names an owned native AnsiString literal; nil is ''
            if at in cellmap:
                return LITERALS.get(cellmap[at], {}).get('pascal')
            return "''" if raw == bytes(4) else None
        if ty.text in ('Pointer', 'CodePointer'):
            if at in cellmap:
                return names.get(cellmap[at])
            return 'nil' if raw == bytes(4) else None
        if any(a in cellmap for a in range(at - 3, at + ty.size)):
            return None
        return literal(ty.text, raw)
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
         'Single': 'f4', 'Double': 'f8', 'Extended': 'f10', 'Int64': 'i8'}


def compatible(a, b):
    """Same layout of scalar classes (integer widths, float kinds): one declaration may refine the other."""
    return [CLASS[x] for x in a.scalars()] == [CLASS[x] for x in b.scalars()]


def decide(o, comp):
    """-> (Ty, type source, reader evidence, companion entry, reason when untyped). Shared with verify.py."""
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
    if ty is None and reason is None:
        reason = 'no_accepted_reader' if o['owner'] != 'accepted_reader' else 'untyped'
    return ty, tsrc, evid, decl, reason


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


# ---------------------------------------------------------------- batch 3: content binding of AnsiString literals
LITERALS = {}  # native target VA -> literal facts (filled by select(); read by values())
LITERAL_OK = ('source_owned_data', 'accepted_pascal', 'source_owned_code')


def pascal_string(raw):
    """Pascal literal for `raw` (quoted printable ASCII, #NN for every other byte)."""
    out, quoted = [], ''
    for b in raw:
        if 0x20 <= b < 0x7f:
            quoted += "''" if b == 0x27 else chr(b)
        else:
            if quoted:
                out.append("'" + quoted + "'")
                quoted = ''
            out.append('#%d' % b)
    if quoted:
        out.append("'" + quoted + "'")
    return ''.join(out)


def native_literal(img, t):
    """The native AnsiString literal whose characters start at `t`: (header+chars+NUL bytes, length) or None.
    Layout of a dcc32 AnsiString literal: refcount -1, length n, n characters, NUL."""
    if img.secname(t) != 'CODE' or img.foff(t - 8) is None:
        return None
    if img.read(t - 8, 4) != b'\xff\xff\xff\xff':
        return None
    n = img.u32(t - 4)
    if not 0 < n < 0x10000 or img.foff(t + n) is None or img.read(t + n, 1) != b'\0':
        return None
    return img.read(t - 8, n + 9), n


def inventory_owners(inventory):
    """(sorted file starts, spans) of a guarded inventory: every physical range with its availability and
    owner record (owners.json), to name who owns each literal byte."""
    import csv
    rows = list(csv.DictReader(open(Path(inventory) / 'physical-ranges.csv', encoding='utf-8')))
    owners = json.loads((Path(inventory) / 'owners.json').read_bytes().decode('utf-8'))
    spans = sorted((int(r['file_start'], 16), int(r['file_end'], 16), r['source_availability'],
                    owners[int(r['owner_id'])]) for r in rows)
    return [x[0] for x in spans], spans


def literal_owner(img, t, size, inv):
    """Owner records of every byte of [t-8, t-8+size) when all of them are owned source, else None."""
    import bisect
    starts, spans = inv
    a = img.foff(t - 8)
    b = a + size
    found = []
    while a < b:
        i = bisect.bisect_right(starts, a) - 1
        if i < 0 or not spans[i][0] <= a < spans[i][1] or spans[i][2] not in LITERAL_OK:
            return None
        o = spans[i][3]
        rec = dict(availability=spans[i][2], kind=o.get('kind'), symbol=o.get('symbol'), evidence=o.get('evidence'))
        if rec not in found:
            found.append(rec)
        a = spans[i][1]
    return found


def literal_bindings(img, targets, inventory):
    """target VA -> literal facts for CODE cell targets that are owned AnsiString literals (content binding)."""
    inv = inventory_owners(inventory)
    out = {}
    for t in sorted(targets):
        lit = native_literal(img, t)
        if lit is None:
            continue
        raw, n = lit
        owners = literal_owner(img, t, len(raw), inv)
        if owners is None:
            continue
        out[t] = dict(native_hex=raw.hex(), length=n, pascal=pascal_string(raw[8:8 + n]), owners=owners)
    return out


def literal_type(ty, o, lits):
    """Pointer / array of Pointer whose every relocated cell names an owned AnsiString literal and whose other
    dwords are nil -> AnsiString / array of AnsiString (the dcc32 typed-constant layout of the same cells)."""
    if not o['cells'] or ty is None:
        return None
    if not (ty.text == 'Pointer' or ty.kind == 'array' and ty.elem.text == 'Pointer'):
        return None
    if any(c['target'] not in lits for c in o['cells']):
        return None
    cells = {c['at'] for c in o['cells']}
    for k in range(0, ty.size, 4):
        if o['va'] + k not in cells and o['raw'][k:k + 4] != bytes(4):
            return None
    s = scalar('AnsiString')
    return array(s, ty.count, ty.low) if ty.kind == 'array' else s


# ---------------------------------------------------------------- batch 3: MAP symbol at a patch's compiled target
MAPSYM_CACHE = {}  # layer module -> {va: symbol} (unique publics in DATA/BSS)
MAP_PROFILES = (None, 'd7-save-closure-no-carrier-assert-literals-v1')  # the carrier compiler's profiles
EXCLUDED_SETTINGS = ('functions', 'module', 'claim', 'skipped')


def data_publics(map_text, image):
    """{va: 'Unit.Ident'} of the DATA/BSS publics of a Delphi detailed MAP. Segment 0002 holds .data and .bss
    at offsets from the DATA section of the image; the publics carry no unit, so the unit is the module (M=)
    of the detailed segment (C=DATA or C=BSS) that contains the address. One name per address and one address
    per qualified name (duplicates and overloads are not bindable)."""
    import pefile as _pe
    pe = _pe.PE(data=image, fast_load=True)
    base = pe.OPTIONAL_HEADER.ImageBase
    data, = [base + x.VirtualAddress for x in pe.sections if x.Name.rstrip(b'\0') == b'DATA']
    mods = [(int(off, 16), int(off, 16) + int(n, 16), mod) for off, n, mod in
            re.findall(r'(?m)^\s*0002:([0-9A-Fa-f]{8})\s+([0-9A-Fa-f]{8})\s+C=(?:DATA|BSS)\s+S=\S+\s+G=\S+\s+M=(\w+)', map_text)]
    publics = map_text.find('Publics by Value')
    if publics < 0:
        return {}
    end = map_text.find('Publics by Name', publics + 1) if 'Publics by Name' in map_text[publics + 1:] else -1
    end2 = map_text.find('Line numbers', publics)
    end = min(x for x in (end, end2, len(map_text)) if x > 0)
    out = collections.defaultdict(set)
    for off, name in re.findall(r'(?m)^\s*0002:([0-9A-Fa-f]{8})\s+(\S+)\s*$', map_text[publics:end]):
        off = int(off, 16)
        unit = [m for a, b, m in mods if a <= off < b]
        if len(unit) == 1:
            out[data + off].add(unit[0] + '.' + name)
    count = collections.Counter(n for names in out.values() for n in names)
    return {va: next(iter(ns)) for va, ns in out.items() if len(ns) == 1 and count[next(iter(ns))] == 1}


def compile_layer_map(settings):
    """Fresh compile of one manifest layer through the accepted carrier compiler; -> (image, MAP text)."""
    import importlib.util
    import os
    import shutil
    import tempfile
    sys.path.insert(0, str(ROOT / 'tools'))
    sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
    spec = importlib.util.spec_from_file_location('_ig3_carriers', ROOT / 'tools/recovery_carriers.py')
    rc = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(rc)
    scratch = Path(os.environ.get('C3_TMP') or 'C:/Temp')
    home = Path(tempfile.mkdtemp(prefix='g3', dir=scratch))
    try:
        work = home / 'w'
        _, map_path = rc.compile_workspace(work, settings)
        image = (work / settings['source_directory'] / 'build' / settings['output_image']).read_bytes()
        text = Path(map_path).read_text(encoding='latin1')
    finally:
        shutil.rmtree(home, ignore_errors=True)
    return image, text


def patch_sites(manifest, ledger, targets):
    """target VA -> [(layer module, compiled target)] of absolute link_proof patches of accepted installed bodies."""
    acc = {f['va'] for f in ledger['functions']}
    out = collections.defaultdict(list)
    for layer in manifest['pascal_layers']:
        if layer.get('origin') != 'recovered_pascal':
            continue
        for f in layer['functions']:
            if f['va'] not in acc:
                continue
            for p in (f.get('link_proof') or {}).get('patches', ()):
                t, c = p.get('native_target'), p.get('compiled_target')
                if t in targets and c is not None and not p.get('relative'):
                    if (layer['module'], c) not in out[t]:
                        out[t].append((layer['module'], c))
    return out


def layer_publics(layer, cache=None):
    module = layer['module']
    if module not in MAPSYM_CACHE:
        hit = Path(cache) / (module + '.json') if cache else None
        if hit is not None and hit.exists():
            MAPSYM_CACHE[module] = {int(k): v for k, v in json.loads(hit.read_bytes()).items()}
        else:
            settings = {k: v for k, v in layer.items() if k not in EXCLUDED_SETTINGS}
            image, text = compile_layer_map(settings)
            MAPSYM_CACHE[module] = data_publics(text, image)
            if hit is not None:
                hit.parent.mkdir(parents=True, exist_ok=True)
                hit.write_text(json.dumps(MAPSYM_CACHE[module]))
    return MAPSYM_CACHE[module]


def map_bindings(manifest, ledger, targets, cache=None):
    """target VA -> dict(unit, identifier, source, module, sites) for DATA/BSS targets named by the MAP public
    at the compiled target of every accepted absolute patch of a supported layer that reaches them. All such
    patches must name the same Unit.Ident; Unit must be a Pascal source of the chosen layer and Ident a
    variable declared once in its interface. Returns (bindings, refusals)."""
    sites = patch_sites(manifest, ledger, targets)
    layers = {l['module']: l for l in manifest['pascal_layers'] if l.get('origin') == 'recovered_pascal'}
    out, refused = {}, {}
    for t, rows in sorted(sites.items()):
        used = []
        for module, c in rows:
            layer = layers[module]
            if layer.get('compiler_profile') not in MAP_PROFILES:
                continue
            try:
                pub = layer_publics(layer, cache)
            except Exception as e:  # noqa: BLE001 - an uncompilable layer binds nothing
                refused['layer:' + module] = str(e)[:300]
                MAPSYM_CACHE[module] = {}
                pub = {}
            used.append((module, c, pub.get(c)))
        if not used:
            continue
        names = {u[2] for u in used}
        if len(names) != 1 or None in names:
            refused['%08X' % t] = 'symbols differ or missing: %s' % sorted(map(str, names))
            continue
        sym = names.pop()
        m = re.fullmatch(r'(\w+)\.(\w+)', sym)
        if not m:
            refused['%08X' % t] = 'not a unit-level public: ' + sym
            continue
        cands = []
        for module, c, _ in used:
            srcs = {Path(x['path']).stem.lower(): x['path'] for x in layers[module]['sources']
                    if x['path'].lower().endswith('.pas')}
            extra = [x['path'] for x in layers[module]['sources'] if x['path'].lower().endswith('.inc')]
            if m[1].lower() in srcs and not extra:  # the witness compile stages .pas units only (no include files)
                entry = (m[1], m[2], srcs[m[1].lower()], module)
                if interface_variable(entry) and entry not in cands:
                    cands.append(entry)
        if not cands:
            refused['%08X' % t] = 'no interface declaration for ' + sym
            continue
        out[t] = dict(entries=cands, sites=[[mod, c] for mod, c, _ in used], symbol=sym)
    return out, refused


# ---------------------------------------------------------------- batch 4: owned resourcestring descriptors (content)
REFERENCE = 'decomp/reference/delphi7/Source'  # pinned Delphi 7 sources: the declarations of the stock units
STOCK_LIB = 'decomp/recovered/tools/Delphi7/lib'  # the pinned DCUs the witness compiles against
RESSTR = {}  # native descriptor VA -> facts (filled by select())
CACHE = {}  # batch 6: the layer MAP cache directory of select()


def string_table(pe):
    """{identifier: text} of the RT_STRING resources of a PE (16 counted UTF-16 strings per block)."""
    out = {}
    if not hasattr(pe, 'DIRECTORY_ENTRY_RESOURCE'):
        return out
    for t in pe.DIRECTORY_ENTRY_RESOURCE.entries:
        if t.id != 6:
            continue
        for blk in t.directory.entries:
            for lang in blk.directory.entries:
                d = pe.get_data(lang.data.struct.OffsetToData, lang.data.struct.Size)
                p = 0
                for i in range(16):
                    n, = struct.unpack_from('<H', d, p)
                    p += 2
                    ident = (blk.id - 1) * 16 + i
                    if ident in out:
                        raise ValueError('Two string resources %d' % ident)
                    out[ident] = d[p:p + 2 * n].decode('utf-16-le')
                    p += 2 * n
    return out


def pascal_text(expr):
    """Value of a Delphi string constant expression made of 'quoted' parts, #NN characters and '+' (a trailing
    hint directive is ignored); None for anything else (named constants such as sLineBreak are not evaluated)."""
    expr = re.sub(r'(?i)(?:\s*\b(?:deprecated|platform|library)\b)+\s*$', '', expr)
    if re.sub(r"'(?:[^']|'')*'|#\d+|\+|\s", '', expr):
        return None
    out = ''
    for m in re.finditer(r"'((?:[^']|'')*)'|#(\d+)", expr):
        out += m.group(1).replace("''", "'") if m.group(1) is not None else chr(int(m.group(2)))
    return out


def strip_comments(text):
    """Pascal text without comments; string literals (which may contain comment characters) are kept."""
    return re.sub(r"('(?:[^']|'')*')|\{[^}]*\}|\(\*.*?\*\)|//[^\n]*", lambda m: m[1] or ' ', text, flags=re.S)


def interface_resourcestrings(text):
    """[(identifier, text)] of the resourcestring sections of a unit's interface part (Win32 conditional text;
    declarations `Ident = constant string expression;` are read one after another from each keyword)."""
    body = strip_comments(windows_text(text))
    m = re.search(r"(?is)\binterface\b((?:'(?:[^']|'')*'|[^'])*?)\bimplementation\b", body)
    if not m:
        return []
    part = m[1]
    out = []
    decl = re.compile(r"\s*(\w+)\s*=\s*((?:'(?:[^']|'')*'|[^';])*);", re.S)  # value evaluated (or skipped) below
    for kw in re.finditer(r"(?i)'(?:[^']|'')*'|\bresourcestring\b", part):
        if kw[0].startswith("'"):
            continue
        at = kw.end()
        while True:
            d = decl.match(part, at)
            if not d:
                break
            v = pascal_text(d[2])
            if v is not None:
                out.append((d[1], v))
            at = d.end()
    return out


WINDOWS_DEFINES = {'MSWINDOWS', 'WIN32', 'VER150', 'CPU386', 'CONDITIONALEXPRESSIONS'}


def windows_text(text):
    """The text a Win32 Delphi 7 compile reads: {$IFDEF}/{$IFNDEF}/{$ELSE}/{$ENDIF} evaluated with the compiler's
    predefined symbols plus the file's own {$DEFINE}s; {$IF}/{$IFOPT} branches are kept whole (both arms)."""
    out, stack, defined = [], [], set(WINDOWS_DEFINES)
    pos = 0
    for m in re.finditer(r'\{\$(IFDEF|IFNDEF|IFOPT|IF|ELSE|ENDIF|IFEND|DEFINE|UNDEF)\b\s*(\w*)[^}]*\}', text, re.I):
        if all(x is not False for x in stack):
            out.append(text[pos:m.start()])
        pos = m.end()
        kw, sym = m[1].upper(), m[2].upper()
        if kw in ('IFDEF', 'IFNDEF'):
            stack.append((sym in defined) == (kw == 'IFDEF'))
        elif kw in ('IF', 'IFOPT'):
            stack.append(None)  # unknown condition: keep both arms
        elif kw == 'ELSE' and stack:
            stack[-1] = None if stack[-1] is None else not stack[-1]
        elif kw in ('ENDIF', 'IFEND') and stack:
            stack.pop()
        elif kw == 'DEFINE' and all(x is not False for x in stack):
            defined.add(sym)
        elif kw == 'UNDEF' and all(x is not False for x in stack):
            defined.discard(sym)
    if all(x is not False for x in stack):
        out.append(text[pos:])
    return ''.join(out)


def linked_units(manifest):
    """Lower-case names in the uses clauses of the Pascal sources of recovered layers (units linked into the game)."""
    names = set()
    for layer in manifest['pascal_layers']:
        if layer.get('origin') != 'recovered_pascal':
            continue
        for x in layer['sources']:
            if not x['path'].lower().endswith(('.pas', '.dpr')):
                continue
            try:
                text = (ROOT / 'decomp/recovered' / x['path']).read_text(encoding='latin1')
            except OSError:
                continue
            body = strip_comments(windows_text(text))
            for u in re.finditer(r'(?is)\buses\b([^;]*);', body):
                names |= {re.sub(r'(?is)\s+in\s+.*', '', w).strip().lower() for w in u[1].split(',') if w.strip()}
    return names


def stock_declarations(manifest):
    """text -> [(Unit, Ident, reference source, DCU path)]: interface resourcestrings of the pinned Delphi 7 units
    that are linked into the game, have a pinned DCU and are not compiled from a recovered layer source."""
    linked = linked_units(manifest)
    own = {Path(x['path']).stem.lower() for l in manifest['pascal_layers'] for x in l['sources']}
    dcus = {p.stem.lower(): p.name for p in (ROOT / STOCK_LIB).iterdir() if p.suffix.lower() == '.dcu'}
    out = collections.defaultdict(list)
    for path in sorted((ROOT / REFERENCE).rglob('*.pas')):
        stem = path.stem.lower()
        if stem not in linked or stem not in dcus or stem in own:
            continue
        text = path.read_text(encoding='latin1')
        unit = re.search(r'(?im)^\s*unit\s+(\w+)\s*;', text)
        if not unit or unit[1].lower() != stem:
            continue
        for ident, value in interface_resourcestrings(text):
            out[value].append((unit[1], ident, path.relative_to(ROOT).as_posix(),
                               STOCK_LIB[len('decomp/recovered/'):] + '/' + dcus[stem]))
    return out


LAYER_MODULES = {}  # unit -> layer module whose MAP was used (filled by layer_declarations)


def layer_declarations(manifest, needed, cache=None):
    """text -> [(Unit, Ident, layer source path, layer source path)] for the interface resourcestrings of units
    compiled from a recovered layer source and linked by that layer (the fresh compile's MAP has code publics of the
    unit's own segment; Delphi 7 MAPs list no resourcestring publics), for the texts in `needed` only (a layer is compiled only when one of its units declares
    a needed text); plus unit -> ordered [(Ident, text)]."""
    out, order, seen = collections.defaultdict(list), {}, set()
    for layer in manifest['pascal_layers']:
        if layer.get('origin') != 'recovered_pascal' or layer.get('compiler_profile') not in MAP_PROFILES:
            continue
        for x in layer['sources']:
            p = x['path']
            if not p.lower().endswith('.pas') or p in seen:
                continue
            try:
                data = (ROOT / 'decomp/recovered' / p).read_bytes()
            except OSError:
                continue
            if hashlib.sha256(data).hexdigest() != x['sha256'] or b'resourcestring' not in data.lower():
                continue
            text = data.decode('latin1')
            unit = re.search(r'(?im)^\s*unit\s+(\w+)\s*;', text)
            decls = interface_resourcestrings(text)
            if not unit or not decls or unit[1].lower() != Path(p).stem.lower():
                continue
            if not {v for _, v in decls} & set(needed):
                continue
            seen.add(p)
            try:
                publics = layer_code_publics(layer, cache)
            except Exception:  # noqa: BLE001 - an uncompilable layer binds nothing
                continue
            # Delphi 7 MAPs carry no resourcestring publics: the layer links the unit when its MAP has publics of the
            # unit's own code segment (e.g. IdResourceStrings.IdResourceStrings, .Finalization)
            linked = decls if any(x.startswith(unit[1] + '.') for x in publics) else []
            if not linked:
                continue
            if order.setdefault(unit[1], decls) != decls:
                continue  # another layer copy of the unit declares other resourcestrings: only the first is used
            LAYER_MODULES.setdefault(unit[1], layer['module'])
            for ident, value in linked:
                out[value].append((unit[1], ident, 'decomp/recovered/' + p, p))  # (reference, source as uses names it)
    return out, order


CODE_PUBLICS = {}


def code_publics(map_text):
    """Unit-qualified publics of segment 0001 (code) of a Delphi detailed MAP: the publics carry no unit, so the unit
    is the module (M=) of the detailed code segment that contains the address (as data_publics does for DATA)."""
    mods = [(int(off, 16), int(off, 16) + int(n, 16), mod) for off, n, mod in
            re.findall(r'(?m)^\s*0001:([0-9A-Fa-f]{8})\s+([0-9A-Fa-f]{8})\s+C=CODE\s+S=\S+\s+G=\S+\s+M=(\w+)', map_text)]
    start = map_text.find('Publics by Name')
    end = map_text.find('Publics by Value', start + 1)
    out = set()
    for off, name in re.findall(r'(?m)^\s*0001:([0-9A-Fa-f]{8})\s+(\S+)\s*$', map_text[start:end if end > 0 else None]):
        off = int(off, 16)
        unit = [m for a, b, m in mods if a <= off < b]
        if len(unit) == 1:
            out.add(unit[0] + '.' + name)
    return out


def layer_code_publics(layer, cache=None):
    """Unit-qualified code publics (resourcestring descriptors among them) of a layer's fresh compile."""
    module = layer['module']
    if module not in CODE_PUBLICS:
        hit = Path(cache) / (module + '.code2.json') if cache else None
        if hit is not None and hit.exists():
            CODE_PUBLICS[module] = set(json.loads(hit.read_bytes()))
        else:
            settings = {k: v for k, v in layer.items() if k not in EXCLUDED_SETTINGS}
            _, text = compile_layer_map(settings)
            CODE_PUBLICS[module] = code_publics(text)
            if hit is not None:
                hit.parent.mkdir(parents=True, exist_ok=True)
                hit.write_text(json.dumps(sorted(CODE_PUBLICS[module])))
    return CODE_PUBLICS[module]


def stock_order(names):
    """unit -> ordered [(Ident, text)] of the reference sources of stock declarations `names`."""
    out = {}
    for u, i, ref, dcu in names:
        if u not in out and ref.lower().endswith('.pas'):
            out[u] = interface_resourcestrings((ROOT / ref).read_text(encoding='latin1'))
    return out


def anchored_choice(img, t, table, text, names, order):
    """Batch 6 name choice: the declarations (Unit, Ident) of `text` placed by unique-text native neighbours."""
    def desc(a):
        return a in img.relocs and a + 4 not in img.relocs and VARIABLES[0] <= img.u32(a) < VARIABLES[1] \
            and img.u32(a + 4) in table
    ok = []
    for u, i, src, dcu in names:
        decls = order.get(u)
        if not decls:
            continue
        idents = [d[0] for d in decls]
        texts = [d[1] for d in decls]
        unique = {v for v in texts if texts.count(v) == 1}
        p = idents.index(i)

        def anchor(step):
            a = t
            for _ in range(8):
                a += step
                if not desc(a):
                    return None
                v = table[img.u32(a + 4)]
                if v in unique:
                    return texts.index(v)
            return None
        lo, hi = anchor(-8), anchor(8)
        if lo is None or hi is None or not lo < p < hi:
            continue
        if [k for k in range(lo + 1, hi) if texts[k] == text] == [p]:
            ok.append((u, i, src, dcu))
    return ok


LRD2_PROOF = 'decomp/experiments/linked-resource-descriptors-2-20261204/proof.json'
LRD2 = {r['site']: r for r in json.loads((ROOT / 'decomp/experiments/linked-resource-descriptors-2-20261204/selection.json')
                                         .read_bytes())['records']}


def resstr_bindings(img, targets, inventory, manifest):
    """target VA -> facts for CODE cell targets that are owned TResStringRec descriptors (relocated module
    pointer into DATA/BSS, identifier of a native string resource) whose text is unique in the native string
    table and is declared exactly once as an interface resourcestring of a linked stock unit.
    Returns (bindings, refusals)."""
    inv = inventory_owners(inventory) if inventory is not None else None  # None: installed view (no ownership)
    table = string_table(img.pe)
    counts = collections.Counter(table.values())
    decl = stock_declarations(manifest)
    needed = set()  # batch 6 (V6): texts of the owned descriptors that the stock rule cannot name uniquely
    for t in sorted(targets):
        if img.secname(t) == 'CODE' and t in img.relocs and t + 4 not in img.relocs                 and VARIABLES[0] <= img.u32(t) < VARIABLES[1] and img.u32(t + 4) in table:
            v = table[img.u32(t + 4)]
            if len({(n[0], n[1]) for n in decl.get(v, ())}) != 1:
                needed.add(v)
    layer_decl, layer_order = layer_declarations(manifest, needed, CACHE.get('dir'))
    out, refused = {}, {}
    for t in sorted(targets):
        if img.secname(t) != 'CODE' or t not in img.relocs or t + 4 in img.relocs:
            continue
        module, ident = img.u32(t), img.u32(t + 4)
        if not VARIABLES[0] <= module < VARIABLES[1] or ident not in table:
            continue
        text = table[ident]
        owners = literal_owner(img, t + 8, 8, inv) if inv is not None else None  # every byte of [t, t+8)
        if inv is not None and owners is None:
            refused['%08X' % t] = 'descriptor not owned'
            continue
        names = sorted(set(decl.get(text, ())) | set(layer_decl.get(text, ())))
        rule = 'unique declaration'
        if counts[text] != 1:
            # batch 16 (COORDINATOR Q-MAP-1, extension of V6 / Q-TINFO-3): a descriptor of a repeated text is named
            # by its accepted binding in linked-resource-descriptors-2 (pinned selection: site, identifier, text,
            # Unit.Name by unit declaration order + compiled witness); the name must be a declaration of the text,
            # and with an inventory every descriptor byte must be owned by that family's proof.
            rec = LRD2.get(t)
            chosen = [n for n in names if rec is not None and (n[0], n[1]) == (rec['unit'], rec['name'])]
            if rec is None or rec['identifier'] != ident or rec['text'] != text or len({(n[0], n[1]) for n in chosen}) != 1                     or owners is not None and any(o.get('evidence') != LRD2_PROOF for o in owners):
                refused['%08X' % t] = 'text %r has %d native string resources' % (text, counts[text])
                continue
            names, rule = chosen[:1], 'accepted descriptor binding (linked-resource-descriptors-2)'
        if len({(n[0], n[1]) for n in names}) > 1:  # batch 6: name choice by native neighbour anchors
            order = dict(stock_order([n for n in names if n[3].lower().endswith('.dcu')]), **layer_order)
            chosen = anchored_choice(img, t, table, text, names, order)
            if len({(n[0], n[1]) for n in chosen}) == 1:  # one declaration (copies of a unit in several layers)
                names, rule = chosen[:1], 'neighbour anchors'
        if len({(n[0], n[1]) for n in names}) != 1:
            refused['%08X' % t] = 'text %r declared by %s' % (text, sorted({n[0] + '.' + n[1] for n in names}))
            continue
        u, i, ref, dcu = names[0]  # sorted: the first layer source path of the unit
        kind = 'layer source' if not dcu.lower().endswith('.dcu') else 'stock DCU'
        out[t] = dict(unit=u, identifier=i, reference=ref, dcu=dcu, resource_id=ident, text=text,
                      module_cell=module, native_hex=img.read(t, 8).hex(), owners=owners, declaration=kind,
                      name_rule=rule, layer=LAYER_MODULES.get(u) if kind == 'layer source' else None)
    return out, refused


def decide3(o, comp, lits):
    """decide() plus the batch-3 literal rule (shared with verify.py)."""
    ty, tsrc, evid, decl, reason = decide(o, comp)
    lt = literal_type(ty, o, lits) if ty is not None and decl is None else None
    if lt is not None:
        ty, tsrc = lt, tsrc + '+literal'
    return ty, tsrc, evid, decl, reason


SELECT_FACTS = {}


def cell_row(c, ty, names, lits, mapsym, mapb):
    t = c['target']
    if 'AnsiString' in ty.scalars():
        lit = lits[t]
        return dict(at=c['at'], target=t, ref=lit['pascal'], symbol='literal', binding='literal',
                    literal=dict(native_hex=lit['native_hex'], length=lit['length'], owners=lit['owners']))
    row = dict(at=c['at'], target=t, ref=names[t], symbol=names[t].lstrip('@'))
    if t in RESSTR and names[t] == '@%s.%s' % (RESSTR[t]['unit'], RESSTR[t]['identifier']):
        row.update(binding='resstr', resstr={k: v for k, v in RESSTR[t].items() if k not in ('unit', 'identifier')})
    if t in mapsym:
        e = mapsym[t]
        row.update(binding='map', map=dict(unit=e[0], identifier=e[1], source=e[2], module=e[3],
                                          sites=mapb[t]['sites']))
    return row


def select(inventory, reservations=(), cache=None):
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
    code_t = {c['target'] for o in objs for c in o['cells'] if img.secname(c['target']) == 'CODE'}
    lits = literal_bindings(img, code_t, inventory)
    LITERALS.clear()
    LITERALS.update(lits)
    var_t = {c['target'] for o in objs for c in o['cells'] if VARIABLES[0] <= c['target'] < VARIABLES[1]}
    mapb, map_refused = map_bindings(manifest, ledger, var_t - set(comp) - set(bound), cache)
    CACHE['dir'] = cache
    rs, rs_refused = resstr_bindings(img, code_t, inventory, manifest)
    RESSTR.clear()
    RESSTR.update(rs)
    for o in objs:
        ty, tsrc, evid, decl, reason = decide3(o, comp, lits)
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
    mapsym = {}  # target -> chosen map binding entry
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
                # batch 3: the MAP public at the compiled target of the accepted patches that reach it
                elif t in mapb:
                    for e in mapb[t]['entries']:
                        if uses.get(e[0]) == e[2] or (e[0] not in uses and adopt(e[0], e[2])):
                            op = '@@' if procedural(e) else '@'
                            names[t] = f'{op}{e[0]}.{e[1]}'
                            mapsym[t] = e
                            break
                # batch 4: an owned resourcestring descriptor, named by content (resource text)
                elif t in rs and (uses.get(rs[t]['unit']) == rs[t]['dcu'] or
                                  (rs[t]['unit'] not in uses and rs[t]['unit'] not in support)):
                    support[rs[t]['unit']] = rs[t]['dcu']
                    uses[rs[t]['unit']] = rs[t]['dcu']
                    names[t] = '@%s.%s' % (rs[t]['unit'], rs[t]['identifier'])
    for t in list(names):
        if not names[t].startswith('@'):
            names[t] = '@' + names[t]
    for va, (o, ty, tsrc, evid, decl) in sorted(cand.items()):
        init = values(ty, o['raw'][:ty.size], va, cellmap, names)
        if init is None:
            why = 'pointer_target_undeclared' if o['cells'] else 'no_exact_literal'
            if o['cells']:
                states = sorted({c['state'] for c in o['cells'] if c['target'] not in names
                                 and not (ty.scalars()[0] == 'AnsiString' and c['target'] in lits)})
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
                         cells=[cell_row(c, ty, names, lits, mapsym, mapb) for c in o['cells']],
                         owner=o['owner'], readers=evid[:8], native_hex=o['raw'].hex()))
    # batch 4 keeps only objects with at least one resourcestring cell; batch 3's rules take every other object
    for r in [r for r in rows if not any(c.get('binding') == 'resstr' for c in r['cells'])]:
        rows.remove(r)
        remaining.append(dict(va=r['va'], size=r['size'], owner=r['owner'], reason='batch3_rules',
                              type=r['type'], type_source=r['type_source']))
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
        if src.lower().endswith('.dcu'):
            need[u] = src  # a pinned stock DCU (batch 4)
            continue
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
    SELECT_FACTS.update(map_refused=map_refused, resstr_refused=rs_refused)
    return rows, remaining, dict(uses=uses, support=dict(sorted(need.items()))), objs, img


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--inventory', required=True, type=Path)
    ap.add_argument('--reservations', type=Path)
    ap.add_argument('--out', type=Path, default=HERE)
    ap.add_argument('--cache', type=Path, help='MAP publics of compiled layers (discovery only; verify recompiles)')
    a = ap.parse_args()
    res = []
    if a.reservations:
        res = [tuple(r) for r in json.loads(a.reservations.read_bytes())]
    rows, remaining, uses, objs, img = select(a.inventory, res, a.cache)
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
                   remaining_by_reason=dict(sorted(rem.items(), key=lambda kv: -kv[1])),
                   map_refused=SELECT_FACTS.get('map_refused', {}),
                   resstr_refused=SELECT_FACTS.get('resstr_refused', {}))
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
