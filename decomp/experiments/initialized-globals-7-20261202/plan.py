"""Pair unowned native DATA objects with the compiled objects of installed layers and derive their fields.

initialized-globals-7-20261202 = initialized-globals-5-20261202's plan.py with two changes (see `layers`,
`compile_layer` and `resolve_address` below): the reader layers are the installed System source layers
(d7-system-unit-source-v1), compiled by their own accepted producer d7_system_compile.py; and no pointer cell is
bound through another family's owner (`object` / `class` are not used, so no owner record is kept).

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
patches = tails.patches
Placements = tails.Placements
# Batch 7: the reader layers are the installed System source layers only (profile d7-system-unit-source-v1, the
# accepted editable System unit). compile_workspace of recovery_carriers does not take this profile; the layer's own
# accepted producer decomp/toolchain/c3/d7_system_compile.py compiles it (System.pas, SysInit.pas, getmem.inc and
# D7SystemProbe.dpr with the shipped RTL makefile flags, detailed MAP), exactly as the build route does.
SYSTEM_PROFILE = 'd7-system-unit-source-v1'


def layers(manifest):
    """{key: (settings, [installed functions])} for the installed System source layers (one key: equal settings)."""
    out = {}
    for layer in manifest['pascal_layers']:
        if layer.get('origin') != 'recovered_pascal' or layer.get('compiler_profile') != SYSTEM_PROFILE:
            continue
        settings = {k: v for k, v in layer.items() if k not in tails.EXCLUDED}
        key = tails.layer_key(settings)
        out.setdefault(key, (settings, []))[1].extend(layer['functions'])
    return out


def compile_layer(settings, scratch):
    """Fresh compile of one System source layer by d7_system_compile.compile_pascal in a new workspace (pinned
    sources copied and hash-checked; compiler, support files and DCUs pinned in place); returns (image bytes,
    detailed MAP text); the workspace is removed."""
    from copy import deepcopy
    tails.carriers()  # puts tools/ and decomp/toolchain/c3 on sys.path (address_link, fixed_image)
    spec = importlib.util.spec_from_file_location('_d7_system_compile', ROOT / 'decomp/toolchain/c3/d7_system_compile.py')
    producer = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(producer)
    if settings.get('compiler_profile') != producer.COMPILER_PROFILE:
        raise ValueError('Not a System source layer: ' + str(settings.get('source_directory')))
    rec = ROOT / 'decomp/recovered'
    home = Path(tempfile.mkdtemp(prefix='d', dir=scratch))
    try:
        work = home / 'w'
        build = deepcopy(settings)
        for item in build['sources']:
            target = work / item['path']
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(rec / item['path'], target)
        for key in ('compiler', 'library_directory'):
            build[key] = str((rec / build[key]).resolve())
        for key in ('libraries', 'compiler_support'):
            build[key] = [dict(q, path=str((rec / q['path']).resolve())) for q in build.get(key, [])]
        producer.compile_pascal(work, build)
        out = work / settings['source_directory'] / 'build'
        image = (out / settings['output_image']).read_bytes()
        text = (out / Path(settings['output_image']).with_suffix('.map').name).read_text(encoding='latin-1')
    finally:
        shutil.rmtree(home, ignore_errors=True)
    return image, text


WINDOW = 0x1000
OWN_PROOF = 'decomp/experiments/initialized-globals-7-20261202/proof.json'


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


def recorded_owners(placements):
    """The owner records kept in placements.json (verify.py without --inventory)."""
    return Owners([tuple(v['via'][2]) for v in placements.values() if v['via'][0] in ('object', 'class')])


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
        # Batch 7 records no owner of another family's cells: the `object` / `class` bindings (owned_object,
        # class_reference) are not used; such a cell stays native (the object is cut around it).
        return None
    out = {}
    for ct, (nt, fname, how) in sorted(addresses.items()):
        if how != 'patch':
            continue
        if nt not in targets or not start <= ct < start + size:
            continue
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
