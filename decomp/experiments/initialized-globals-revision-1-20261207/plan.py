"""Pair unowned native DATA objects with the compiled objects of installed layers and derive their fields.

initialized-globals-26-20261205 = initialized-globals-23-20261205's plan.py plus one rule (COORDINATOR question Q-MAP2-1,
extension of DATA7 Q1 (a)/(b), see the IG25 branch of the indirection-cell block in `derive`): an indirection cell C
that is wholly unowned and whose pointee T = [C] is the start of an object that a proved family already owns whole is
owned by this batch as the cell only (`owned` pairing), when the compiled cell C' (pinned patch C' <-> C, relocated,
not a public) holds the start of a public non-`dep_` DATA object `Ident` of the reader layer's detailed MAP and the
owner record's symbol names the same identifier (`Ident`, `Unit.Ident` or `data.Ident@<T>+0`). The owner record
(va, size, symbol, evidence) is kept in the pairing, its evidence proof is pinned (physical.pins) and re-checked
against the guarded inventory at install (verify.py), as for Q1 (a)'s cell owners; the object itself is not
modelled or claimed, and the cell (dd T, relocated) is compared with the native bytes.
initialized-globals-23-20261205 = initialized-globals-22-20261205's plan.py unchanged except names (IG22 = IG15 + one
rule (COORDINATOR question Q-DATA12-1, see `low_bound_pairs` and the IG22 block in `derive`): an array with a non-zero
low bound, which its reader addresses below its start, is paired through the reader's pinned patch by the same
distance below the declared start);
initialized-globals-15-20261204 = initialized-globals-9-20261203's plan.py plus one
rule (owner question Q-DATA10-1, see the IG15 block at the end of `derive`): import cells whose pointee is a public
BSS variable of the layer's compile, with a per-module constant-delta layout witness;
initialized-globals-9-20261203 = initialized-globals-5-20261202's plan.py with two changes:
* as in initialized-globals-7-20261202 (see `resolve_address` below): no pointer cell inside an object is bound
  through another family's owner (`object` / `class` are not used);
* objects reached through the linker's DATA indirection cells (`cell`, owner question DATA7 Q1): an installed body
  reads the native DATA cell C (relocated natively) through a pinned link_proof patch whose compiled target C' is an
  unnamed relocated dword of the compiled DATA section (the indirection cell the linker emits for a variable of
  another unit); the compiled value of C' is the start of a public DATA object `Ident` of the layer's detailed MAP
  (never a `dep_<VA>` stand-in). The native object is the one C points to, T = [C]. CELL_MODE 'owned' (Q1 a): C must
  be owned by a proved family (its owner record (va, size 4, symbol, evidence proof) is kept in the pairing and
  re-checked against the guarded inventory at install); its proved value is T. CELL_MODE 'both' adds Q1 (b): a C
  that is wholly unowned is accepted too, and this batch also owns C as the indirection cell of `Ident` (value: the native object's address).
  The object's value is the compiled one (data.model); fields are selected only when equal to the native bytes.
The reader layers are IG5's (tails.layers), compiled on the current base.

initialized-globals-5-20261202: compiled-data-values-20261130's plan.py (versioned copy) with
* no `dep_<VA>` stand-in: a compiled public whose name starts with `dep_` never names an object;
* two more pointer bindings, both through objects that a proved family already owns (guarded inventory; the
  owner record (va, size, symbol, evidence proof) is kept in the placement):
  object  the compiled target C lies inside the compiled copy of an owned native object O = [Ts, Ts+n): an anchor
          of the same layer (pinned patch or installed entry, compiled A -> native Ta) with Ts <= Ta <= Ts+n
          places it at Cs = A - (Ta - Ts); the compiled bytes [Cs, Cs+n) have the relocation layout of O and equal
          it outside the relocated cells; every anchor within 4 KiB that reaches an owned object this way gives
          the same native target T = Ts + (C - Cs);
  class   C is a class reference (compiled VMT, relocated vmtSelfPtr = C) of class `Unit.Name`: vmtClassName, and
          the unit of the detailed MAP's CODE module holding C, which must equal the tkClass TypeInfo's UnitName
          when the class has TypeInfo (its ClassType = C); the only owner `Unit.Name.instance_size` (a
          class-metadata-witness proof) lies at T - 40; natively [T - 76] = T (relocated), the class name, the
          instance size and the presence of TypeInfo are the compiled ones (and the native TypeInfo's unit).
Reuses the layer list, patch list and carrier compiler of compiled-typeinfo-tails-20261130 (SHA-pinned), and
adds the layer's detailed MAP, which fixes each compiled object's extent (data.symbols).
"""
from bisect import bisect_left, bisect_right
import importlib.util
import json
from pathlib import Path
import re
import shutil
import sys
import tempfile

import data as dt

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
TAILS = HERE.parent / 'compiled-typeinfo-tails-20261130'


sys.path.insert(0, str(TAILS))
import describe as dsc  # noqa: E402
_spec = importlib.util.spec_from_file_location('_compiled_typeinfo_tails_plan', TAILS / 'plan.py')
tails = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(tails)
layers = tails.layers
patches = tails.patches
Placements = tails.Placements


def compile_layer(settings, scratch):
    """Fresh compile of one layer; returns (image bytes, detailed MAP text); the workspace is removed."""
    rc = tails.carriers()
    home = Path(tempfile.mkdtemp(prefix='d', dir=scratch))
    try:
        work = home / 'w'
        compiled, mp = rc.compile_workspace(work, settings)
        image = (work / settings['source_directory'] / 'build' / settings['output_image']).read_bytes()
        text = Path(mp).read_text(encoding='latin-1')
    finally:
        shutil.rmtree(home, ignore_errors=True)
    return image, text


WINDOW = 0x1000
# DATA7 Q1 switch, pinned file cell-mode.json: "owned" = Q1 (a) only; "both" = Q1 (a) and (b).
CELL_MODE = json.loads((HERE / 'cell-mode.json').read_bytes())
dt.require(CELL_MODE in ('owned', 'both'), 'cell-mode.json must be "owned" or "both"')
OWN_PROOF = 'decomp/experiments/initialized-globals-26-20261205/proof.json'


class Owners:
    """Source-owned objects with an evidence proof: rows (va, size, symbol, evidence)."""

    def __init__(self, rows):
        self.rows = sorted({tuple(r) for r in rows if r[3] != OWN_PROOF})
        self.starts = [r[0] for r in self.rows]
        self.symbols = {}
        for r in self.rows:
            self.symbols.setdefault(r[2], []).append(r)

    def at(self, va):
        j = bisect_right(self.starts, va) - 1
        while j >= 0 and self.rows[j][0] > va - 0x10000:
            if self.rows[j][0] <= va < self.rows[j][0] + self.rows[j][1]:
                return self.rows[j]
            j -= 1
        return None

    def named(self, symbol):
        return self.symbols.get(symbol, [])


def inventory_owners(directory):
    rows = []
    for o in json.loads((Path(directory) / 'owners.json').read_bytes()):
        if o.get('kind') == 'source_owned_data' and o.get('symbol') and o.get('evidence') \
                and o.get('va') is not None and o.get('size'):
            rows.append((o['va'], o['size'], o['symbol'], o['evidence']))
    return Owners(rows)


def recorded_owners(placements, pairings=None):
    """The owner records kept in placements.json and, for `cell` pairings, in pairings.json (verify.py without
    --inventory)."""
    rows = [tuple(v['via'][2]) for v in placements.values() if v['via'][0] in ('object', 'class')]
    rows += [tuple(v['via'][5]) for v in list(placements.values()) + list((pairings or {}).values())
             if v['via'][0] in ('cell', 'owned') and v['via'][5]]
    return Owners(rows)


def owned_name(symbol, name, t):
    """IG25: an owner symbol names the compiled public `name` (`name`, `Unit.name` or `data.name@<t>+0`)."""
    return symbol in (name, 'data.%s@%08x+0' % (name, t)) or symbol.endswith('.' + name) and '@' not in symbol


def cell_owner(owners, cell):
    """The owner record of a native 4-byte cell owned whole by one proved object, or None."""
    row = owners.at(cell)
    return row if row is not None and row[0] == cell and row[1] == 4 else None


def same_object(compiled, crel, native, nrel, cs, ts, size):
    """(crel, nrel: sorted relocation lists) None when [cs, cs+size) of the compile and the native object [ts, ts+size) have the same relocation layout
    and the same bytes outside it; otherwise the reason."""
    try:
        cb, nb = compiled.bytes(cs, size), native.bytes(ts, size)
    except Exception:
        return 'object outside image'
    cr = {a - cs for a in crel[bisect_left(crel, cs - 3):bisect_left(crel, cs + size)]}
    nr = {a - ts for a in nrel[bisect_left(nrel, ts - 3):bisect_left(nrel, ts + size)]}
    if cr != nr or any(a < 0 or a + 4 > size for a in cr):
        return 'relocation layout differs'
    skip = {a + i for a in cr for i in range(4)}
    if any(cb[i] != nb[i] for i in range(size) if i not in skip):
        return 'object bytes differ'
    return None


def shortstring(img, va):
    n = img.bytes(va, 1)[0]
    return img.bytes(va + 1, n).decode('latin-1')


CODE_SEGMENT = re.compile(r'^ 0001:([0-9A-F]{8}) ([0-9A-F]{8})H? C=CODE\s+S=\S+\s+G=\S+\s+M=(\S+)', re.M)


def code_modules(img, map_text):
    """module(va) -> name of the detailed MAP's CODE segment (0001) module holding va, or None."""
    base = img.sections[0][0]
    rows = sorted((base + int(m.group(1), 16), base + int(m.group(1), 16) + int(m.group(2), 16), m.group(3))
                  for m in CODE_SEGMENT.finditer(map_text))
    starts = [r[0] for r in rows]

    def module(va):
        j = bisect_right(starts, va) - 1
        return rows[j][2] if j >= 0 and va < rows[j][1] else None
    return module


def class_name(img, rel, vmt, module=None):
    """(unit, class name, instance size) of a VMT of the image, or None. The VMT has a relocated self pointer;
    its unit is the tkClass TypeInfo's UnitName (whose ClassType is the VMT and whose name is the class name) and,
    when `module` (the compile's MAP) is given, the MAP module of the VMT, which must agree with the TypeInfo; a
    class without TypeInfo (vmtTypeInfo nil) is named by the MAP module alone (unit None without a MAP)."""
    try:
        if img.u(vmt - 76) != vmt or vmt - 76 not in rel:
            return None
        name = shortstring(img, img.u(vmt - 44))
        unit = module(vmt) if module else None
        ti = img.u(vmt - 60)
        if ti:
            if img.bytes(ti, 1)[0] != 7 or shortstring(img, ti + 1) != name:
                return None
            p = ti + 2 + len(name)
            if img.u(p) != vmt:
                return None
            tunit = shortstring(img, p + 10)
            if unit is not None and unit.casefold() != tunit.casefold():
                return None
            unit = tunit
        elif module and unit is None:
            return None
        return unit, name, img.u(vmt - 40), bool(ti)
    except Exception:
        return None


LOW_BOUND_PROFILE = 'd7-array-low-bound-v1'


def low_bound_pairs(lkey):
    """IG22 (Q-DATA12-1): {compiled patch target ct: (native target nt, qualified targets)} of the layer's frozen
    d7-array-low-bound-v1 bindings. Only a source-revision experiment whose recovered directory is the layer's
    (`pascal-<experiment>`) and whose proof.json names that module is read; the binder (re-derived by the experiment's
    verify) bound ct to nt because exactly one declared global X of targets.json starts above ct by d, 0 < d <= its
    extent, and nt = targets[X] - d. Returns the records with the experiment's targets.json."""
    directory = lkey.split('#', 1)[0]
    if not directory.startswith('pascal-'):
        return {}, {}
    exp = HERE.parent / directory[len('pascal-'):]
    if not (exp / 'proof.json').is_file() or not (exp / 'targets.json').is_file():
        return {}, {}
    proof = json.loads((exp / 'proof.json').read_bytes())
    if proof.get('module') != exp.name:
        return {}, {}
    found = {}
    for r in proof.get('rules2_bindings', ()):
        if r.get('binding_profile') == LOW_BOUND_PROFILE and r.get('kind') == 'array_low_bound':
            found.setdefault(r['compiled_va'], set()).add(r['native_va'])
    pairs = {ct: next(iter(nts)) for ct, nts in found.items() if len(nts) == 1}
    declared = json.loads((exp / 'targets.json').read_bytes())
    if not pairs or not isinstance(declared, dict) or not isinstance(declared.get('targets'), dict):
        return {}, {}
    return pairs, declared['targets']


ELEMENT_SIZE = {'byte': 1, 'shortint': 1, 'boolean': 1, 'char': 1, 'ansichar': 1, 'word': 2, 'smallint': 2,
                'widechar': 2, 'integer': 4, 'longint': 4, 'cardinal': 4, 'longword': 4, 'dword': 4, 'pointer': 4,
                'single': 4, 'double': 8, 'int64': 8}


def negative_low_bound(lkey, qualified):
    """Data revision 1 (extension of IG22, POOL17 2026-12-08): (low, element size) of `Unit.Ident` when the layer's
    source revision declares it once as `Ident: array[L..H] of T` with L < 0 and a scalar T; else None. Only a
    source-revision experiment whose recovered directory is the layer's and whose proof.json names that module."""
    import re
    directory = lkey.split('#', 1)[0]
    if not directory.startswith('pascal-') or '.' not in qualified:
        return None
    exp = HERE.parent / directory[len('pascal-'):]
    if not (exp / 'proof.json').is_file() or json.loads((exp / 'proof.json').read_bytes()).get('module') != exp.name:
        return None
    unit, ident = qualified.split('.', 1)
    src = ROOT / 'decomp/recovered' / directory / (unit + '.pas')
    if not src.is_file() or '.' in ident:
        return None
    text = re.sub(r'\{[^}]*\}|//[^\n]*', '', src.read_text(encoding='latin1'))
    hits = re.findall(r'(?i)(?:^|[;\s])' + re.escape(ident) + r'\s*:\s*array\s*\[\s*(-\d+)\s*\.\.\s*(-?\d+)\s*\]\s*of\s*(\w+)', text)
    if len(hits) != 1:
        return None
    low, high, elem = int(hits[0][0]), int(hits[0][1]), hits[0][2].lower()
    if elem not in ELEMENT_SIZE or high < 0:
        return None
    return low, ELEMENT_SIZE[elem]


def revision_targets(lkey):
    """targets.json names of the layer's source-revision experiment (same checks as low_bound_pairs), or {}."""
    directory = lkey.split('#', 1)[0]
    if not directory.startswith('pascal-'):
        return {}
    exp = HERE.parent / directory[len('pascal-'):]
    if not (exp / 'proof.json').is_file() or not (exp / 'targets.json').is_file():
        return {}
    if json.loads((exp / 'proof.json').read_bytes()).get('module') != exp.name:
        return {}
    declared = json.loads((exp / 'targets.json').read_bytes())
    return declared['targets'] if isinstance(declared, dict) and isinstance(declared.get('targets'), dict) else {}


def derive(native, place, lkey, functions, image, map_text, targets, owners, nrel, stand_ins=None):
    """{native object start: [(name, extent, rows, refused, pairing)]} for the targets read by this layer.

    targets: set of native DATA addresses that may start an object. rows: (relative offset, width, model).
    stand_ins collects the targets whose compiled public is a `dep_<VA>` stand-in (never an object).
    """
    compiled = dsc.Image(image)
    start, size, raw, _ = dt.data_section(compiled)
    syms = dt.symbols(map_text)
    relocs = dt.relocations(compiled)
    addresses, conflicts = tails.address_map(functions)
    anchors = sorted(addresses)
    crel_sorted, nrel_sorted = sorted(relocs), sorted(nrel)

    def owned_object(value):
        found = {}
        for ca in anchors[bisect_left(anchors, value - WINDOW):bisect_right(anchors, value + WINDOW)]:
            ta, fname, how = addresses[ca]
            t = ta + (value - ca)
            obj = owners.at(t)
            if obj is None:
                continue
            ts, n, symbol, evidence = obj
            if not ts <= ta <= ts + n:
                continue
            cs = ca - (ta - ts)
            if same_object(compiled, crel_sorted, native, nrel_sorted, cs, ts, n) is None:
                found.setdefault(t, (list(obj), cs, how, fname, ca))
        if len(found) != 1:
            return None
        (t, (obj, cs, how, fname, ca)), = found.items()
        return place.add('object@%08x' % t, t, ['object', lkey, obj, cs, [how, fname, ca]])

    module = code_modules(compiled, map_text)

    def class_reference(value):
        got = class_name(compiled, relocs, value, module)
        if got is None:
            return None
        unit, name, instance, typed = got
        hits = owners.named('%s.%s.instance_size' % (unit, name))
        if len(hits) != 1 or hits[0][1] != 4 or not hits[0][3].startswith('decomp/experiments/class-metadata-witness'):
            return None
        t = hits[0][0] + 40
        mine = class_name(native, nrel, t)
        if mine is None or mine[1:] != (name, instance, typed) or (typed and mine[0] != unit):
            return None
        return place.add('class@%08x' % t, t, ['class', lkey, list(hits[0]), value, unit + '.' + name])

    def resolve_address(value):
        if value in addresses:
            nt, fname, how = addresses[value]
            return place.add('addr@%08x' % nt, nt, [how, lkey, fname, value])
        # Batch 9 (as batch 7) records no owner of another family's cells: the `object` / `class` bindings
        # (owned_object, class_reference) are not used; such a cell stays native (the object is cut around it).
        return None
    out = {}
    lows, declared = low_bound_pairs(lkey)
    for ct, (nt, fname, how) in sorted(addresses.items()):
        if how != 'patch':
            continue
        if nt not in targets or not start <= ct < start + size:
            continue
        if ct in lows:
            continue  # IG22: an address below a low-bound array is paired by the IG22 block only
        off = ct - start
        if off not in syms:
            continue
        name, extent = syms[off]
        if name.startswith('dep_'):
            if stand_ins is not None:
                stand_ins.add(nt)
            continue
        if off + extent > size:
            continue
        key = place.add('data:%s@%08x' % (name, nt), nt, ['patch', lkey, fname, ct])
        try:
            rows, refused = dt.model(compiled, ct, extent, name, relocs, resolve_address, key)
        except ValueError:
            continue
        out[nt] = (name, extent, rows, refused, dict(layer=lkey, compiled=ct, symbol=name, via=place.via[key]))
    # IG22 (Q-DATA12-1): arrays with a non-zero low bound. A pinned patch binds ct -> nt, ct is a recorded
    # d7-array-low-bound-v1 binding of this layer (low_bound_pairs) with the same native target; the first public of
    # the compiled DATA above ct is a non-`dep_` object `Ident` at cs with 0 < d = cs - ct <= its extent; exactly one
    # targets.json name of the experiment is `Ident` and binds it to ns = nt + d. The object is paired as cs <-> ns;
    # its value is the compiled one and every field is still compared with the native bytes (fields).
    above = sorted(syms)
    for ct, (nt, fname, how) in sorted(addresses.items()):
        if how != 'patch' or lows.get(ct) != nt or not start <= ct < start + size:
            continue
        i = bisect_right(above, ct - start)
        if i >= len(above):
            continue
        cs = start + above[i]
        name, extent = syms[above[i]]
        d = cs - ct
        if name.startswith('dep_') or '.dep_' in name or not 0 < d <= extent or cs - start + extent > size:
            continue
        hits = [k for k in declared if k == name or k.endswith('.' + name)]
        if len(hits) != 1 or declared[hits[0]] != nt + d:
            continue
        ns = nt + d
        if ns not in targets and nt not in targets:
            continue
        key = place.add('data:%s@%08x' % (name, ns), ns, ['lowbound', lkey, fname, ct, d])
        if ns in out:
            continue
        try:
            rows, refused = dt.model(compiled, cs, extent, name, relocs, resolve_address, key)
        except ValueError:
            continue
        out[ns] = (name, extent, rows, refused, dict(layer=lkey, compiled=cs, symbol=name, via=place.via[key]))
    # Data revision 1 (extension of IG22, POOL17 2026-12-08): arrays with a negative low bound. dcc32 addresses
    # `X[i]` as `[reg + @X[0]]`, inside the array (oracle: SignIndices, array[-2..2] of Byte, read by 0x8312D0 as
    # [reg + 0x8FA722]). A pinned patch binds ct -> nt; the last public of the compiled DATA at or below ct is a
    # non-`dep_` object `Ident` at cs with d = ct - cs > 0 inside its extent; the layer's source revision declares
    # `Ident: array[L..H] of T` once with L < 0, scalar T and d = -L * SizeOf(T); exactly one targets.json name of the
    # experiment is `Ident` and binds it to ns = nt - d. The object is paired as cs <-> ns; every field is still
    # compared with the native bytes (fields).
    rdeclared = revision_targets(lkey)
    for ct, (nt, fname, how) in sorted(addresses.items()):
        if how != 'patch' or not rdeclared or not start <= ct < start + size or ct - start in syms:
            continue
        i = bisect_right(above, ct - start) - 1
        if i < 0:
            continue
        cs = start + above[i]
        name, extent = syms[above[i]]
        d = ct - cs
        if name.startswith('dep_') or '.dep_' in name or not 0 < d < extent or cs - start + extent > size:
            continue
        hits = [k for k in rdeclared if k == name or k.endswith('.' + name)]
        if len(hits) != 1 or rdeclared[hits[0]] != nt - d:
            continue
        bound = negative_low_bound(lkey, hits[0])
        if bound is None or d != -bound[0] * bound[1]:
            continue
        ns = nt - d
        if ns not in targets and nt not in targets:
            continue
        key = place.add('data:%s@%08x' % (name, ns), ns, ['lowbound', lkey, fname, ct, -d])
        if ns in out:
            continue
        try:
            rows, refused = dt.model(compiled, cs, extent, name, relocs, resolve_address, key)
        except ValueError:
            continue
        out[ns] = (name, extent, rows, refused, dict(layer=lkey, compiled=cs, symbol=name, via=place.via[key]))
    # Objects reached through the linker's indirection cells (CELL_MODE, see the module docstring).
    nrels = set(nrel)
    for ct, (nc, fname, how) in sorted(addresses.items()):
        if how != 'patch' or not start <= ct < start + size or ct - start in syms or ct not in relocs:
            continue
        if nc not in nrels:
            continue
        value = int.from_bytes(compiled.bytes(ct, 4), 'little')
        if not start <= value < start + size or value - start not in syms:
            continue
        name, extent = syms[value - start]
        if name.startswith('dep_') or value - start + extent > size:
            continue
        t = int.from_bytes(native.bytes(nc, 4), 'little')
        if t not in targets:
            # IG25 (Q-MAP2-1): the pointee is owned whole by a proved object named `name`; own the unowned cell only
            obj = owners.at(t)
            if CELL_MODE != 'both' or obj is None or obj[0] != t or not owned_name(obj[2], name, t):
                continue
            if owners.at(nc) is not None or nc not in targets or nc in out:
                continue
            key = place.add('owned:%s@%08x' % (name, t), t, ['owned', lkey, fname, ct, nc, list(obj)])
            ckey = place.add('cell:%s@%08x' % (name, nc), nc, ['self', lkey, fname, ct])
            out[nc] = ('import_' + name, 4, [(0, 4, ['addr', key])], [],
                       dict(layer=lkey, compiled=ct, symbol='import_' + name, via=place.via[ckey]))
            continue
        row = cell_owner(owners, nc)
        if row is None and (CELL_MODE != 'both' or owners.at(nc) is not None or nc not in targets or nc in out):
            continue
        key = place.add('data:%s@%08x' % (name, t), t, ['cell', lkey, fname, ct, nc, list(row) if row else None])
        if t not in out:
            try:
                rows, refused = dt.model(compiled, value, extent, name, relocs, resolve_address, key)
            except ValueError:
                continue
            out[t] = (name, extent, rows, refused, dict(layer=lkey, compiled=value, symbol=name, via=place.via[key]))
        elif out[t][4]['compiled'] != value or out[t][0] != name:
            continue
        if row is None:
            ckey = place.add('cell:%s@%08x' % (name, nc), nc, ['self', lkey, fname, ct])
            out[nc] = ('import_' + name, 4, [(0, 4, ['addr', key])], [],
                       dict(layer=lkey, compiled=ct, symbol='import_' + name, via=place.via[ckey]))
    # IG15 (Q-DATA10-1): import cells whose pointee is a non-`dep_` BSS variable of the layer's compile. The pinned
    # patch binds compiled cell <-> native cell; the compiled cell holds the MAP public of the variable, the native
    # cell an address in native BSS. Layout witness: for every declaring module, native pointee - compiled pointee is
    # one constant over at least two such cells (the module's BSS block is laid out by the same compile).
    if CELL_MODE == 'both':
        cb, cn = bss_range(compiled)
        nb, nn = bss_range(native)
        bss = bss_symbols(map_text, start)
        found = {}
        for ct, (nc, fname, how) in sorted(addresses.items()):
            if how != 'patch' or not start <= ct < start + size or ct - start in syms or ct not in relocs:
                continue
            if nc not in nrels or nc not in targets or nc in out or owners.at(nc) is not None:
                continue
            value = int.from_bytes(compiled.bytes(ct, 4), 'little')
            if not cb <= value < cb + cn or value not in bss:
                continue
            name, module = bss[value]
            if name.startswith('dep_'):
                continue
            t = int.from_bytes(native.bytes(nc, 4), 'little')
            if not nb <= t < nb + nn:
                continue
            if found.setdefault(nc, (module, value, t, ct, fname, name)) != (module, value, t, ct, fname, name):
                found[nc] = None  # two different readings of one native cell: refused
        groups = {}
        for nc, got in sorted(found.items()):
            if got is not None:
                groups.setdefault(got[0], []).append((nc,) + got[1:])
        for module, group in sorted(groups.items()):
            if len(group) < 2 or len({t - value for _, value, t, _, _, _ in group}) != 1:
                continue
            for nc, value, t, ct, fname, name in group:
                key = place.add('bss:%s@%08x' % (name, t), t, ['bss', lkey, fname, ct, nc, value, module])
                ckey = place.add('cell:%s@%08x' % (name, nc), nc, ['self', lkey, fname, ct])
                out[nc] = ('import_' + name, 4, [(0, 4, ['addr', key])], [],
                           dict(layer=lkey, compiled=ct, symbol='import_' + name, via=place.via[ckey]))
    return out


def bss_range(img):
    """(VA, virtual size) of the uninitialized data section (D7 linker: BSS) of a PE image."""
    import struct
    data = img.data
    pe = struct.unpack_from('<I', data, 0x3c)[0]
    count = struct.unpack_from('<H', data, pe + 6)[0]
    opt = struct.unpack_from('<H', data, pe + 20)[0]
    base = struct.unpack_from('<I', data, pe + 52)[0]
    got = []
    for i in range(count):
        name, vsize, rva = struct.unpack_from('<8sII', data, pe + 24 + opt + 40 * i)
        if name.rstrip(bytes(1)) in (b'BSS', b'.bss'):
            got.append((base + rva, vsize))
    if len(got) != 1:
        raise ValueError('One BSS section')
    return got[0]


BSS_PUBLIC = re.compile(r'^ 0002:([0-9A-F]{8})\s+(\S+)\s*$', re.M)
BSS_MODULE = re.compile(r'^ 0002:([0-9A-F]{8}) ([0-9A-F]{8}) C=BSS\s+S=\.bss\s+G=\S+\s+M=(\S+)', re.M)


def bss_symbols(map_text, data_va):
    """{compiled VA: (public name, module)} of the unique publics inside the MAP's C=BSS module blocks of segment 0002
    (DATA and BSS share segment 0002; the BSS section follows DATA at the same offsets)."""
    blocks = [(int(m.group(1), 16), int(m.group(2), 16), m.group(3)) for m in BSS_MODULE.finditer(map_text)]
    by_value = map_text.split('Publics by Value', 1)
    if len(by_value) != 2:
        raise ValueError('MAP without publics by value')
    names = {}
    for m in BSS_PUBLIC.finditer(by_value[1].split('Line numbers', 1)[0]):
        names.setdefault(int(m.group(1), 16), set()).add(m.group(2))
    out = {}
    for off, ns in names.items():
        mods = [mod for a, n, mod in blocks if a <= off < a + n]
        if len(ns) == 1 and len(mods) == 1:
            out[data_va + off] = (next(iter(ns)), mods[0])
    return out


def replay(native, installed, pairings, images, owners, nrel):
    """Derive the paired objects again, layer by layer in sorted key order (the order verify.py uses)."""
    place = Placements(native, {})
    records = {}
    for key in sorted({q['layer'] for q in pairings.values()}):
        targets = {int(c, 16) for c, q in pairings.items() if q['layer'] == key}
        image, map_text = images[key]
        got = derive(native, place, key, installed[key][1], image, map_text, targets, owners, nrel)
        for c in targets:
            if c in got and got[c][4] == pairings['%08x' % c]:
                records[c] = got[c]
    return records, place


def fields(native, records, place, usable, exe):
    """Selected fields [file offset, symbol, role, width, model, layer] and mismatches.

    A plain byte run is cut to its maximal sub-runs whose bytes are all usable (unowned, outside reservations,
    not yet selected); a pointer cell is kept whole or not at all. Each kept field must equal the native bytes.
    """
    selected, mismatch, taken = [], [], set()
    for nt in sorted(records):
        name, extent, rows, refused, pairing = records[nt]
        for rel, width, m in rows:
            va = nt + rel
            off = native.off(va, width)
            if m[0] == 'bytes':
                raw = bytes.fromhex(m[1])
                k = 0
                while k < width:
                    if not usable(off + k, 1) or off + k in taken:
                        k += 1
                        continue
                    j = k
                    while j < width and usable(off + j, 1) and off + j not in taken:
                        j += 1
                    piece = ['bytes', raw[k:j].hex()]
                    row = [off + k, 'data.%s@%08x+%d' % (name, nt, rel + k), 'bytes', j - k, piece, pairing['layer']]
                    (selected if exe[off + k:off + j] == raw[k:j] else mismatch).append(row)
                    if exe[off + k:off + j] == raw[k:j]:
                        taken.update(range(off + k, off + j))
                    k = j
            else:
                if not usable(off, width) or any(x in taken for x in range(off, off + width)):
                    continue
                data, _ = dt.encode(m, place.cells, width)
                row = [off, 'data.%s@%08x+%d' % (name, nt, rel), 'pointer', width, m, pairing['layer']]
                (selected if exe[off:off + width] == data else mismatch).append(row)
                if exe[off:off + width] == data:
                    taken.update(range(off, off + width))
    return sorted(selected), mismatch
