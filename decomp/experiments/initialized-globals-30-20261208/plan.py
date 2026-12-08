"""Pair unowned native DATA objects with the compiled objects of installed layers and derive their fields.

initialized-globals-30-20261208 = initialized-globals-20-20261205's plan.py (IG14 code) plus one pointer binding,
`pchar` (COORDINATOR Q-LIT14-1, extension of DATA7 Q2; see `pchar` in `derive`): a PChar field of a typed constant
whose literal the declaring unit's compile emits in CODE, compared up to and including #0, native cell relocated,
target outside every owned item. Batch 20/14 text follows.

initialized-globals-30-20261208 = batch 27's plan.py plus one pointer binding, `thunk` (see thunk_match): a
procedure-pointer field whose compiled value is the compile's import thunk `jmp [slot]` of an external routine binds
to the native import thunk of the same (DLL, function) when that thunk is exactly one installed Pascal body
(6 B) of the guarded inventory; the body's owner record is kept in the placement.

initialized-globals-20-20261205 = initialized-globals-9-20261203's plan.py (cell-mode.json "off": no indirection-cell
binding; that is batch 9) with one more pointer binding, the AnsiString typed constant (`literal`, owner decision
DATA7 Q2, 2026-12-03): a typed constant `X: string = 'text'` (or an array/record of such) is a DATA object whose
relocated dword points to the AnsiString literal the compiler emits in the declaring unit's code. When a relocated
dword at offset k of a paired object (read by an installed body through a pinned patch) has the compiled value v
outside the compiled DATA section and the compiled bytes at v - 8 are an AnsiString literal (refcount -1, length
L > 0, L bytes of text without NUL, NUL), the native object's own relocated dword at nt + k gives the native literal
T, and the native bytes [T - 8, T + L + 1) must equal the compiled literal (compared only). The pointer is then
bound to T (`literal` placement, via [literal, layer, compiled cell, v, L]); this holds also when the literal has
native duplicates or another family owns it (wdays, 'txt'). This batch owns only the DATA cell; the literal bytes
in CODE are owned by compiled-literal-pools-4-20261203, whose pieces are anchored by these placements.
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
# DATA7 Q1 switch, pinned file cell-mode.json: "owned" = Q1 (a) only; "both" = Q1 (a) and (b); "off" = none (batch 10).
CELL_MODE = json.loads((HERE / 'cell-mode.json').read_bytes())
dt.require(CELL_MODE in ('owned', 'both', 'off'), 'cell-mode.json must be "owned", "both" or "off"')
OWN_PROOF = 'decomp/experiments/initialized-globals-30-20261208/proof.json'


class Owners:
    """Source-owned objects with an evidence proof: rows (va, size, symbol, evidence)."""

    def __init__(self, rows, code=()):
        self.rows = sorted({tuple(r) for r in rows if r[3] != OWN_PROOF})
        # batch 30: installed Pascal bodies (va, size, name, module) of the guarded inventory, for `thunk` only
        self.code = {r[0]: tuple(r) for r in sorted({tuple(r) for r in code})}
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
    rows, code = [], []
    for o in json.loads((Path(directory) / 'owners.json').read_bytes()):
        if o.get('kind') == 'source_owned_data' and o.get('symbol') and o.get('evidence') \
                and o.get('va') is not None and o.get('size'):
            rows.append((o['va'], o['size'], o['symbol'], o['evidence']))
        if o.get('kind') == 'installed_pascal' and o.get('va') is not None and o.get('size') == THUNK_SIZE \
                and o.get('name') and o.get('module'):
            code.append((o['va'], o['size'], o['name'], o['module']))
    return Owners(rows, code)


def recorded_owners(placements, pairings=None):
    """The owner records kept in placements.json and, for `cell` pairings, in pairings.json (verify.py without
    --inventory)."""
    rows = [tuple(v['via'][2]) for v in placements.values() if v['via'][0] in ('object', 'class')]
    rows += [tuple(v['via'][5]) for v in list(placements.values()) + list((pairings or {}).values())
             if v['via'][0] == 'cell' and v['via'][5]]
    code = [tuple(v['via'][2]) for v in placements.values() if v['via'][0] == 'thunk']
    return Owners(rows, code)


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


def inside(img, va, n):
    """True when [va, va + n) lies in one file-backed section of the image."""
    try:
        img.off(va, n)
    except ValueError:
        return False
    return True


def pchar_match(compiled, native, owners, v, t, start, size):
    """Batch 27 (Q-LIT14-1): length L of the PChar literal at compiled v and native t, or None. v lies outside the
    compiled DATA section [start, start + size) in an executable section, L > 0 bytes without #0 then #0; the native
    t lies in an executable section with the same L + 1 bytes (compared up to and including #0) and no byte of
    [t, t + L + 1) lies in an owned item (owners.at)."""
    if start <= v < start + size or not executable(compiled, v) or not executable(native, t):
        return None
    n = 0
    while n < 0x1000 and inside(compiled, v + n, 1) and compiled.bytes(v + n, 1) != bytes(1):
        n += 1
    if n == 0 or n >= 0x1000 or not inside(compiled, v + n, 1):
        return None
    text = compiled.bytes(v, n + 1)
    if not inside(native, t, n + 1) or native.bytes(t, n + 1) != text:
        return None
    if any(owners.at(x) is not None for x in range(t, t + n + 1)):
        return None
    return n


THUNK_SIZE = 6


def imports(img):
    """Batch 30: IAT slot VA -> (DLL name casefolded, function name or '#ordinal') from the PE import directory."""
    import struct
    data = img.data
    pe = struct.unpack_from('<I', data, 0x3c)[0]
    rva = struct.unpack_from('<I', data, pe + 24 + 104)[0]

    def cstr(va):
        out = b''
        while img.bytes(va + len(out), 1) != bytes(1):
            out += img.bytes(va + len(out), 1)
            dt.require(len(out) < 512, 'Import name too long')
        return out.decode('latin-1')
    out = {}
    if not rva:
        return out
    at = img.base + rva
    while True:
        lookup, _, _, name, first = struct.unpack('<5I', img.bytes(at, 20))
        if not name:
            break
        dll = cstr(img.base + name).casefold()
        k = 0
        while True:
            entry = img.u(img.base + (lookup or first) + 4 * k)
            if not entry:
                break
            out[img.base + first + 4 * k] = (dll, '#%d' % (entry & 0xffff) if entry & 0x80000000
                                             else cstr(img.base + entry + 2))
            k += 1
        at += 20
    return out


def thunk_match(compiled, native, owners, v, t, start, size, cimports, nimports):
    """Batch 30 (COORDINATOR 2026-12-08, DATA14W blocked cells, extension of the `object` binding): the import
    (DLL, function) when the compiled value v is an import thunk `jmp dword ptr [slot]` (FF 25 slot) outside the
    compiled DATA section in an executable section, the native target t is an import thunk of the same import in an
    executable section, and [t, t + 6) is exactly one installed Pascal body of the guarded inventory (va t, size 6);
    otherwise None."""
    if start <= v < start + size or not executable(compiled, v) or not executable(native, t):
        return None
    if not inside(compiled, v, THUNK_SIZE) or not inside(native, t, THUNK_SIZE):
        return None
    if compiled.bytes(v, 2) != b'\xff\x25' or native.bytes(t, 2) != b'\xff\x25':
        return None
    got = cimports.get(compiled.u(v + 2))
    if got is None or nimports.get(native.u(t + 2)) != got:
        return None
    body = owners.code.get(t)
    if body is None or body[1] != THUNK_SIZE:
        return None
    return got


def lost_pchar(key, via, target, placements, recorded, full):
    """Batch 30 (COORDINATOR 2026-12-08): True only when the binding `key`, present in the replay with the recorded
    owners and absent in the replay with the full guarded inventory, is a `pchar` binding [pchar, layer, compiled
    cell, v, L] that no selected row uses (not in placements.json), no recorded owner covers its literal
    [target, target + L + 1), and a named owner (non-empty symbol and evidence) of the full inventory covers a byte
    of that literal: its precondition failed for exactly that reason."""
    if via[0] != 'pchar' or len(via) != 5 or key in placements or not isinstance(via[4], int) or via[4] <= 0:
        return False
    span = range(target, target + via[4] + 1)
    if any(recorded.at(x) is not None for x in span):
        return False
    return any((o := full.at(x)) is not None and o[2] and o[3] for x in span)


def executable(img, va):
    """Batch 27: True when va lies in a file-backed section with IMAGE_SCN_MEM_EXECUTE (PE section header)."""
    import struct
    data = img.data
    pe = struct.unpack_from('<I', data, 0x3c)[0]
    count = struct.unpack_from('<H', data, pe + 6)[0]
    opt = struct.unpack_from('<H', data, pe + 20)[0]
    for i in range(count):
        _, vsize, rva, rsize, _, _, _, _, _, flags = struct.unpack_from('<8sIIIIIIHHI', data, pe + 24 + opt + 40 * i)
        if img.base + rva <= va < img.base + rva + min(vsize or rsize, rsize):
            return bool(flags & 0x20000000)
    return False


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
        # Batch 10 (as batches 7 and 9) records no owner of another family's cells: the `object` / `class` bindings
        # (owned_object, class_reference) are not used; such a cell stays native (the object is cut around it).
        return None
    nrels = set(nrel)

    def model(cv, extent, name, key, nt):
        """data.model of the compiled object at cv, its refused relocated dwords bound as AnsiString literals."""
        rows, refused = dt.model(compiled, cv, extent, name, relocs, resolve_address, key)
        left = []
        for k, why in refused:
            got = literal(cv + k, nt + k, name, k)
            if got is None:
                got = pchar(cv + k, nt + k, name, k)  # batch 27: PChar typed-constant fields (Q-LIT14-1)
            if got is None:
                got = thunk(cv + k, nt + k, name, k)  # batch 30: import-thunk procedure pointers
            if got is None:
                left.append((k, why))
            else:
                rows.append((k, 4, ['addr', got]))
        return sorted(rows), left

    def literal(cref, nref, name, k):
        v = int.from_bytes(compiled.bytes(cref, 4), 'little')
        if nref not in nrels or not inside(compiled, v - 8, 8) or start <= v < start + size:
            return None
        head = compiled.bytes(v - 8, 8)
        n = int.from_bytes(head[4:], 'little')
        if head[:4] != bytes(4 * [255]) or not 0 < n < 0x10000 or not inside(compiled, v, n + 1):
            return None
        text = compiled.bytes(v - 8, 8 + n + 1)
        if text[-1] != 0 or 0 in text[8:-1]:
            return None
        t = int.from_bytes(native.bytes(nref, 4), 'little')
        if not inside(native, t - 8, 8 + n + 1) or native.bytes(t - 8, 8 + n + 1) != text:
            return None
        return place.add('lit:%s+%d@%08x' % (name, k, t), t, ['literal', lkey, cref, v, n])

    def pchar(cref, nref, name, k):
        """Batch 27 (COORDINATOR Q-LIT14-1, extension of DATA7 Q2): a PChar field `lpszX: PChar = 'text'` of a typed
        constant/initialized variable. The native cell nref must be relocated; the compiled value v lies outside the
        compiled DATA section in an executable section and holds L > 0 non-NUL bytes and #0; the native target
        T = [nref] holds the same L + 1 bytes (compared up to and including #0) in an executable section, and no byte
        of [T, T + L + 1) lies in an owned item of the guarded inventory. Placement `pchar` via
        [pchar, layer, compiled cell, v, L]; the literal bytes are owned by compiled-literal-pools-11-20261207."""
        if nref not in nrels:
            return None
        v = int.from_bytes(compiled.bytes(cref, 4), 'little')
        t = int.from_bytes(native.bytes(nref, 4), 'little')
        n = pchar_match(compiled, native, owners, v, t, start, size)
        if n is None:
            return None
        return place.add('pchar:%s+%d@%08x' % (name, k, t), t, ['pchar', lkey, cref, v, n])

    cimports, nimports = imports(compiled), imports(native)

    def thunk(cref, nref, name, k):
        """Batch 30: a procedure-pointer field `lpfnX: TFNWndProc = @DefWindowProc` whose compiled value is the
        compile's import thunk of an external routine. The native cell nref must be relocated; thunk_match decides.
        Placement `thunk` via [thunk, layer, owner record of the native thunk body, compiled cell, v, DLL, function]
        (the owner record is re-checked against the guarded inventory by verify.py --inventory)."""
        if nref not in nrels:
            return None
        v = int.from_bytes(compiled.bytes(cref, 4), 'little')
        t = int.from_bytes(native.bytes(nref, 4), 'little')
        got = thunk_match(compiled, native, owners, v, t, start, size, cimports, nimports)
        if got is None:
            return None
        return place.add('thunk:%s+%d@%08x' % (name, k, t), t, ['thunk', lkey, list(owners.code[t]), cref, v, *got])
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
            rows, refused = model(ct, extent, name, key, nt)
        except ValueError:
            continue
        out[nt] = (name, extent, rows, refused, dict(layer=lkey, compiled=ct, symbol=name, via=place.via[key]))
    # Objects reached through the linker's indirection cells (CELL_MODE, see the module docstring).
    for ct, (nc, fname, how) in sorted(addresses.items()):
        if CELL_MODE == 'off':
            break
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
            continue
        row = cell_owner(owners, nc)
        if row is None and (CELL_MODE != 'both' or owners.at(nc) is not None or nc not in targets or nc in out):
            continue
        key = place.add('data:%s@%08x' % (name, t), t, ['cell', lkey, fname, ct, nc, list(row) if row else None])
        if t not in out:
            try:
                rows, refused = model(value, extent, name, key, t)
            except ValueError:
                continue
            out[t] = (name, extent, rows, refused, dict(layer=lkey, compiled=value, symbol=name, via=place.via[key]))
        elif out[t][4]['compiled'] != value or out[t][0] != name:
            continue
        if row is None:
            ckey = place.add('cell:%s@%08x' % (name, nc), nc, ['self', lkey, fname, ct])
            out[nc] = ('import_' + name, 4, [(0, 4, ['addr', key])], [],
                       dict(layer=lkey, compiled=ct, symbol='import_' + name, via=place.via[ckey]))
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
