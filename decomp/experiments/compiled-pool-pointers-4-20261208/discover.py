"""Literal-pool pointer tables from a fresh compile of the installed reader layer, translated by proved bindings.

Batch 4 (compiled-pool-pointers-4-20261208, wave 14 POOL17, COORDINATOR 2026-12-08) is batch 3's code (copied and
versioned: chunk prefix compiled_pool_pointers_4_34/, own adapter, pins and tests) with one addition to batch 2's
repeated-text pairing (Q-MAP-2), nothing relaxed: a native descriptor T counts as named `Unit` when it is owned by
linked-resource-descriptors-2-20261204 as `Resource N Unit.Name module` (batch 2), or when it is owned by
linked-resource-descriptors-20261128 (version 1) as `Resource N module` and the pinned names.json of
linked-resource-descriptors-3-20261208 names the same site with identifier N in `Unit` (`named`). Every other
condition of the pairing (the compiled descriptor in the MAP module `Unit`, every native descriptor of the text
named, equal counts and equal rank) is batch 2's.

Batch 3 (compiled-pool-pointers-3-20261207, wave 14 POOL17) is batch 2's code (compiled-pool-pointers-2-20261205,
copied and versioned: chunk prefix compiled_pool_pointers_4_34/, own adapter and pins) with one addition
(extension of batch 1's piece rule; every check of batches 1 and 2 is unchanged):
* JOINED READS: the manifest stores the image in storage chunks (about 64 KiB each), so one native object can be
  written as two opaque reads that touch (the first ends exactly where the second starts). Batches 1 and 2 formed
  a piece inside one opaque read; a table that crosses a storage-chunk boundary was cut there and its cell across
  the boundary refused ('cell crosses the piece'). Batch 3 first joins byte-contiguous opaque reads (end == start;
  overlapping or separated reads stay apart) and forms runs on the joined reads. A batch-1 piece whose end is such
  a join point is re-formed across it: its unowned bytes continue into the next read while they are unowned (the
  same run rule as batch 1, on the joined read). The recorded piece is batch 1's piece so extended; the anchor read,
  the distance, the relocated-cell equality, every binding rule and the compiled-equals-native comparison stay as in
  batch 2 (verify.py unchanged apart from the module names).

Batch 2's additions, kept unchanged:
* PIECES OF BATCH 1: the unowned bytes left inside a piece of batch 1 (cells batch 1 could not bind) are candidate
  pieces anchored by batch 1's recorded piece and anchor read (bindings.json `piece`/`anchor`, layer and function of
  its selection); verify.py checks the anchor read and distance exactly as for batch 1's rows.
* REPEATED-TEXT DESCRIPTORS: a compiled descriptor C and a native descriptor T of the same text that is not unique
  are paired when T is owned by linked-resource-descriptors-2-20261204 as `Resource N Unit.Name module`, C lies in
  the compiled MAP module segment `Unit`, every native descriptor of that text named in `Unit` is owned so, the
  two images hold the same number of descriptors of that text in `Unit`, and C and T have the same rank (address
  order) among them (DCC32 links a unit's referenced resourcestrings in declaration order, the fact
  linked-resource-descriptors-2 proved for the native blocks). Import cells of such pairs (owned as
  `InitializedGlobals16.G<VA>`, initialized-globals-16-20261205) bind as `resstring_cell` as before.

Usage: python discover.py INVENTORY_DIR [--check] [--cache DIR] [--workers N] [--report FILE]

compiled-literal-pools-20261201 (and -2-) own the literal-pool pieces that a fresh compile of the reading layer
reproduces byte for byte. The pieces they leave out are pointer tables: the `_InitResStrings` tables of the
RTL/VCL `Initialization` bodies (count dword + pairs of a variable address inside an initialized typed constant
and the address of a resourcestring import cell) and similar tables. The fresh compile reproduces every
non-pointer byte; the pointer cells name the compiled image's own layout. This family takes such a piece when
every differing byte lies in a pointer cell (a relocated dword in both images at the same offset) and owns:

* every non-pointer byte, with its value from the compile (it must equal the native byte), and
* every pointer cell whose compiled target C maps to a native target T by an already proved correspondence:
  P  `patch`: (C, T) is a pinned link_proof patch or an installed body entry of the reading layer
     (plan.address_map of compiled-typeinfo-tails-20261130: an address bound to two native addresses is dropped);
  N  `object`: T lies inside an owned native DATA object whose accepted owner names it `Unit.Name` (a typed
     constant), the fresh compile's MAP has the public `Name` in module `Unit` at Cs, the object fits before the
     next compiled public, the two objects have the same relocation layout and the same bytes outside it, and
     C - Cs == T - Ts < size. The owner (symbol, va, size, evidence proof) is taken from the guarded inventory
     and recorded; verify.py requires the evidence proof to be pinned and to hold the same va, size and symbol.
  The emitted cell value is T (the compiled value C translated through the binding); nothing is read from the
  native image except for comparison.
* Cells without such a binding (targets of unowned DATA, resourcestring import cells, descriptors, VMT cells)
  stay native; the piece is cut around them.

Pieces whose compile differs outside pointer cells, pieces that open with `push ebp; mov ebp, esp`, and pieces
the compile reproduces exactly (the compiled-literal-pools families' scope) are not taken.
Writes selection.json (literal-pool row format), bindings.json, layers.json and recovery-targets.json.
"""
import argparse
from bisect import bisect_right
from concurrent.futures import ThreadPoolExecutor
import csv
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path
import re
import shutil
import struct
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
_spec = spec_from_file_location('_compiled_pool_pointers4_clp', HERE.parent / 'compiled-literal-pools-20261201' / 'discover.py')
clp = module_from_spec(_spec)
_spec.loader.exec_module(clp)
dsc, plan, layout = clp.dsc, clp.plan, clp.layout

PREFIX = 'compiled_pool_pointers_4_34/'
PUBLIC = re.compile(r'^ ([0-9A-F]{4}):([0-9A-F]{8})       (\S+)\s*$')
SEGMENT = re.compile(r'^ ([0-9A-F]{4}):([0-9A-F]{8}) ([0-9A-F]{8}) C=(\w+)\s+S=\S+\s+G=\S+\s+M=(\S+)')


def read(path):
    return (ROOT / path).read_bytes()


def dumps(value):
    return (json.dumps(value, indent=1, sort_keys=True) + '\n').encode()


def relocations(data):
    """Set of HIGHLOW relocation addresses of a PE image."""
    img = dsc.Image(data)
    pe = struct.unpack_from('<I', data, 0x3c)[0]
    rva, size = struct.unpack_from('<II', data, pe + 24 + 96 + 8 * 5)
    out = set()
    if not size:
        return out
    off = img.off(img.base + rva, size)
    end = off + size
    while off < end:
        page, block = struct.unpack_from('<II', data, off)
        if block < 8:
            break
        for i in range((block - 8) // 2):
            e = struct.unpack_from('<H', data, off + 8 + 2 * i)[0]
            if e >> 12 == 3:
                out.add(img.base + page + (e & 0xfff))
        off += block
    return out


class Map:
    """Publics of a Delphi detailed MAP, qualified by the module whose segment holds them."""

    def __init__(self, text, image):
        bases = {1: image.sections[0][0], 2: [s for s in image.sections if s[3] == 'DATA'][0][0]}
        segments, publics, part = [], [], None
        for line in text.decode('latin-1').splitlines():
            if line.startswith('Detailed map of segments'):
                part = 'seg'
            elif 'Publics by Value' in line:
                part = 'val'
            elif 'Publics by Name' in line or line.startswith('Line numbers') or line.startswith('Bound resource'):
                part = None
            elif part == 'seg':
                m = SEGMENT.match(line)
                if m:
                    seg = int(m.group(1), 16)
                    if seg in bases:
                        a = bases[seg] + int(m.group(2), 16)
                        segments.append((a, a + int(m.group(3), 16), m.group(5)))
            elif part == 'val':
                m = PUBLIC.match(line)
                if m and int(m.group(1), 16) in bases:
                    publics.append((bases[int(m.group(1), 16)] + int(m.group(2), 16), m.group(3)))
        self.segments = sorted(segments)
        starts = [s[0] for s in self.segments]
        self.by_name = {}
        self.addresses = sorted({a for a, _ in publics})
        for a, name in publics:
            j = bisect_right(starts, a) - 1
            if j < 0 or not self.segments[j][0] <= a < self.segments[j][1]:
                continue
            q = self.segments[j][2] + '.' + name
            self.by_name.setdefault(q.casefold(), set()).add(a)

    def module(self, va):
        """Module whose MAP segment holds va, or None (linker-generated cells such as resourcestring imports)."""
        j = bisect_right([x[0] for x in self.segments], va) - 1
        return self.segments[j][2] if j >= 0 and self.segments[j][0] <= va < self.segments[j][1] else None

    def address(self, qualified):
        got = self.by_name.get(qualified.casefold(), set())
        return next(iter(got)) if len(got) == 1 else None

    def next_public(self, va):
        j = bisect_right(self.addresses, va)
        return self.addresses[j] if j < len(self.addresses) else None


def compile_with_map(settings, functions, scratch):
    """Fresh compile in the pinned layout (layout.compile_layer's identity) returning (image, MAP bytes)."""
    rows = layout.identity_rows(functions)
    seen = []
    for attempt in range(layout.ATTEMPTS):
        rc = plan.carriers()
        home = Path(tempfile.mkdtemp(prefix='p', dir=scratch))
        try:
            work = home / 'w'
            _, mpath = rc.compile_workspace(work, settings)
            image = (work / settings['source_directory'] / 'build' / settings['output_image']).read_bytes()
            mp = Path(mpath).read_bytes()
        finally:
            shutil.rmtree(home, ignore_errors=True)
        bad = layout.mismatches(dsc, image, rows)
        if not bad:
            return image, mp
        seen.append(len(bad))
    raise ValueError('Fresh Delphi output failed the pinned layout identity: %s %s' % (plan.layer_key(settings), seen))


def same_object(compiled, crel, native, nrel, cs, ts, size):
    """None when the compiled bytes at cs and the native object at ts have the same extent, the same relocation
    layout and the same bytes outside it; otherwise the reason."""
    try:
        cb, nb = compiled.bytes(cs, size), native.bytes(ts, size)
    except ValueError:
        return 'object outside image'
    cr = {a - cs for a in crel if cs - 3 <= a < cs + size}
    nr = {a - ts for a in nrel if ts - 3 <= a < ts + size}
    if cr != nr or any(a < 0 or a + 4 > size for a in cr):
        return 'relocation layout differs'
    skip = {a + i for a in cr for i in range(4)}
    if any(cb[i] != nb[i] for i in range(size) if i not in skip):
        return 'object bytes differ'
    return None


def object_bind(compiled, crel, cmap, native, nrel, c, t, obj, amap):
    """Rule N: (C, T) inside the same typed constant; obj = (symbol, va, size, evidence).

    The compiled object is placed by the MAP public `Unit.Name` (`object`) or, when the owner's symbol is not a
    public, by a patch/entry anchor of the reading layer whose native address lies in the object (`object_patch`).
    Returns (rule, compiled object start) or (None, reason)."""
    symbol, ts, size, _ = obj
    if not ts <= t < ts + size:
        return None, 'outside object'
    cs = cmap.address(symbol)
    rule = 'object'
    if cs is None:
        anchors = {ca - (ta - ts) for ca, (ta, f, how) in amap.items() if ts <= ta < ts + size}
        if len(anchors) != 1:
            return None, 'no unique compiled public or anchor for ' + symbol
        cs, rule = anchors.pop(), 'object_patch'
    else:
        nxt = cmap.next_public(cs)
        if nxt is not None and nxt < cs + size:
            return None, 'compiled object shorter than native extent'
    if c - cs != t - ts:
        return None, 'offset differs'
    why = same_object(compiled, crel, native, nrel, cs, ts, size)
    return (None, why) if why else (rule, cs)


def string_table(image):
    """{resource id: text} of the RT_STRING resources of a PE image (first language of each block)."""
    data = image.data
    pe = struct.unpack_from('<I', data, 0x3c)[0]
    rva, size = struct.unpack_from('<II', data, pe + 24 + 96 + 8 * 2)
    out = {}
    if not size:
        return out
    base = image.off(image.base + rva, size)

    def entries(off):
        named, ids = struct.unpack_from('<HH', data, base + off + 12)
        for i in range(named + ids):
            name, target = struct.unpack_from('<II', data, base + off + 16 + 8 * i)
            yield name, target
    for kind, t1 in entries(0):
        if kind != 6 or not t1 & 0x80000000:
            continue
        for block, t2 in entries(t1 & 0x7fffffff):
            if not t2 & 0x80000000:
                continue
            langs = list(entries(t2 & 0x7fffffff))
            if not langs or langs[0][1] & 0x80000000:
                continue
            drva, dsize = struct.unpack_from('<II', data, base + langs[0][1])
            d = image.bytes(image.base + drva, dsize)
            p = 0
            for i in range(16):
                n = struct.unpack_from('<H', d, p)[0]
                p += 2
                out[(block - 1) * 16 + i] = d[p:p + 2 * n].decode('utf-16-le')
                p += 2 * n
    return out


class Strings:
    """Resourcestring descriptors (TResStringRec: module cell pointer, identifier) of one image.

    A descriptor is an 8-byte record whose first dword is a relocated pointer to the image's module cell and whose
    second dword is an identifier of the image's string table. The module cell is the one every descriptor of the
    image shares (the most frequent relocated value followed by a string identifier)."""

    def __init__(self, image, rel):
        self.image, self.rel = image, rel
        self.table = string_table(image)
        code = image.sections[0]
        counts = {}
        for a in rel:
            if code[0] <= a < code[0] + code[1] - 8:
                if image.u(a + 4) in self.table:
                    counts[image.u(a)] = counts.get(image.u(a), 0) + 1
        self.module = max(counts, key=counts.get) if counts else None
        self.records = {a: image.u(a + 4) for a in rel if code[0] <= a < code[0] + code[1] - 8
                        and image.u(a) == self.module and image.u(a + 4) in self.table}
        self.by_text = {}
        for a, ident in self.records.items():
            self.by_text.setdefault(self.table[ident], set()).add(a)
        self.cells = {}  # descriptor -> relocated DATA cells holding its address
        data = [s for s in image.sections if s[3] == 'DATA'][0]
        for a in rel:
            if data[0] <= a < data[0] + data[1] and image.u(a) in self.records:
                self.cells.setdefault(image.u(a), set()).add(a)

    def text(self, a):
        return self.table[self.records[a]] if a in self.records else None


RESOWNER = re.compile(r'^(?:Resource (\d+) (?:[A-Za-z_]\w*\.[A-Za-z_]\w* )?(module|import_cell)|InitializedGlobals\d*\.G[0-9A-F]{8})$')
LRD2_OWNER = re.compile(r'^Resource (\d+) ([A-Za-z_]\w*)\.([A-Za-z_]\w*) module$')
LRD2_PROOF = 'decomp/experiments/linked-resource-descriptors-2-20261204/proof.json'


LRD1_OWNER = re.compile(r'^Resource (\d+) module$')
LRD1_PROOF = 'decomp/experiments/linked-resource-descriptors-20261128/proof.json'
LRD3_NAMES = 'decomp/experiments/linked-resource-descriptors-3-20261208/names.json'
_LRD3 = {}


def lrd3_names():
    """Batch 4: {site: (identifier, unit, name)} of the pinned names.json of linked-resource-descriptors-3."""
    if not _LRD3:
        data = json.loads(read(LRD3_NAMES))
        _LRD3.update({r['site']: (r['identifier'], r['unit'], r['name']) for r in data['records']})
        _LRD3[None] = None
    return _LRD3


def named(obj, t, ns):
    """Unit naming the native descriptor T (owner obj): batch 2's LRD2 owner, or (batch 4) the version-1 owner
    `Resource N module` plus the linked-resource-descriptors-3 name of the same site and identifier N; else None."""
    if obj is None or obj[1] != t or t not in ns.records:
        return None
    m = LRD2_OWNER.match(obj[0])
    if m is not None and obj[3] == LRD2_PROOF and int(m.group(1)) == ns.records[t]:
        return m.group(2)
    m = LRD1_OWNER.match(obj[0])
    if m is not None and obj[3] == LRD1_PROOF and int(m.group(1)) == ns.records[t]:
        hit = lrd3_names().get(t)
        if hit is not None and hit[0] == ns.records[t]:
            return hit[1]
    return None


def repeated_pair(cs, ns, c, t, owner, cmap, text):
    """Batch 2 (Q-MAP-2): rank pairing of repeated-text descriptors inside one unit (docstring of the module); batch 4:
    a native descriptor is named by `named`."""
    obj = owner(t)
    unit = named(obj, t, ns)
    if unit is None:
        return None, 'repeated text: native descriptor not named by linked-resource-descriptors-2 or -3'
    if cmap is None or cmap.module(c) != unit:
        return None, 'repeated text: compiled descriptor outside module ' + unit
    nat = []
    for a in sorted(ns.by_text[text]):
        ua = named(owner(a), a, ns)
        if ua is None:
            return None, 'repeated text: a native descriptor of the text is not named'
        if ua == unit:
            nat.append(a)
    com = sorted(a for a in cs.by_text[text] if cmap.module(a) == unit)
    if len(nat) != len(com) or nat.index(t) != com.index(c):
        return None, 'repeated text: ranks differ in ' + unit
    return [obj[0], obj[1], obj[2], obj[3], text], None


def descriptor_bind(cs, ns, c, t, owner, cmap=None):
    """B6: compiled descriptor C and native descriptor T with the same text, unique on both sides (batch 2: or
    paired by rank, repeated_pair)."""
    xc, xn = cs.text(c), ns.text(t)
    if xc is None or xn is None:
        return None, 'not a descriptor pair'
    if xc != xn:
        return None, 'descriptor texts differ'
    if cs.by_text.get(xc) != {c} or ns.by_text.get(xn) != {t}:
        return repeated_pair(cs, ns, c, t, owner, cmap, xn)
    obj = owner(t)
    if obj is None or obj[1] != t or obj[0] != 'Resource %d module' % ns.records[t]:
        return None, 'native descriptor not owned as a resource record'
    return [obj[0], obj[1], obj[2], obj[3], xn], None


def typed_constant(obj):
    return obj is not None and NAME.match(obj[0]) is not None and RESOWNER.match(obj[0]) is None


def bind(cell, c, t, amap, compiled, crel, cmap, native, nrel, owner, cs, ns):
    """(rule, evidence) of a pointer cell or (None, reason)."""
    hit = amap.get(c)
    if hit is not None:
        if hit[0] == t:
            return 'patch', [hit[2], hit[1]]
        return None, 'patch binds C elsewhere'
    obj = owner(t)
    if obj is None:
        return None, 'target not owned'
    if NAME.match(obj[0]) and not RESOWNER.match(obj[0]):
        rule, cs = object_bind(compiled, crel, cmap, native, nrel, c, t, obj, amap)
        if rule is None:
            return None, cs
        return rule, [obj[0], obj[1], obj[2], obj[3], cs]
    m = RESOWNER.match(obj[0])
    if not m or obj[1] != t:
        return None, 'target owner is not a typed constant or resource record: ' + obj[0]
    if m.group(2) == 'module':
        ev, why = descriptor_bind(cs, ns, c, t, owner, cmap)
        return ('resstring', ev) if ev else (None, why)
    # import cell: the only DATA cell of each image holding the address of a bound descriptor pair
    cd, nd = compiled.u(c), native.u(t)
    if c not in crel or t not in nrel:
        return None, 'import cell not relocated'
    ev, why = descriptor_bind(cs, ns, cd, nd, owner, cmap)
    if ev is None:
        return None, 'import cell: ' + why
    # import cells are linker-generated: outside every module segment of the compiled MAP, and in the native
    # image outside every owned typed constant (whose array elements may hold the same descriptor address)
    if cmap.module(c) is not None:
        return None, 'compiled cell inside a module segment'
    cc = {x for x in cs.cells.get(cd, ()) if cmap.module(x) is None}
    nc = {x for x in ns.cells.get(nd, ()) if not typed_constant(owner(x))}
    if cc != {c} or nc != {t}:
        return None, 'import cell not unique'
    return 'resstring_cell', [obj[0], obj[1], obj[2], obj[3]] + ev


NAME = re.compile(r'^[A-Za-z_]\w*\.[A-Za-z_]\w*$')
OWNED = re.compile(r'^(?:[A-Za-z_]\w*\.[A-Za-z_]\w*|Resource \d+ (?:[A-Za-z_]\w*\.[A-Za-z_]\w* )?(?:module|import_cell))$')


def route_producers(manifest):
    """Bytes produced by mixed-build routes that are not chunk rows: (va, size, route) (as
    initialized-globals-4-20261201 census.route_producers): EPSILON2 (decomp/recovered/source-data.json) and
    ComCtrls.DownMessage, taken from the vcl-setdown layer DLL (fixed-map-bindings-127/setdown_data.py) whenever
    that layer is installed. No row may overlap them."""
    out = []
    eps = json.loads(read('decomp/recovered/source-data.json'))
    out.append((eps['va'], eps['size'], 'source-data.json'))
    text = read('decomp/experiments/fixed-map-bindings-127/setdown_data.py').decode('latin1')
    module, = re.findall(r"^MODULE = '([^']+)'", text, re.M)
    va, = re.findall(r'^VA = (0x[0-9A-Fa-f]+)', text, re.M)
    size, = re.findall(r'^SIZE = (\d+)', text, re.M)
    if any(layer.get('module') == module for layer in manifest['pascal_layers']):
        out.append((int(va, 16), int(size), 'setdown_data.py ' + module))
    return out


class Recorder:
    """Ownership queries of the bindings (native va -> (symbol, va, size, evidence) or None), as recorded in
    bindings.json; verify.py replays them from the record (and against a fresh inventory with --inventory)."""

    def __init__(self, owner):
        self.owner, self.seen = owner, {}

    def __call__(self, va):
        if va not in self.seen:
            self.seen[va] = self.owner(va)
        return self.seen[va]

    def recorded(self):
        return [[va, list(o) if o else None] for va, o in sorted(self.seen.items())]


def recorded_owner(rows):
    table = {va: (tuple(o) if o else None) for va, o in rows}

    def owner(va):
        if va not in table:
            raise ValueError('Unrecorded ownership query %#x' % va)
        return table[va]
    return owner


def inventory_owner(directory):
    """owner(native va) -> (symbol, va, size, evidence) of the source-owned typed constant holding va, or None."""
    owners = json.loads((Path(directory) / 'owners.json').read_bytes())
    rows = []
    for o in owners:
        if o.get('kind') == 'source_owned_data' and OWNED.match(o.get('symbol') or '') and o.get('evidence') \
                and o.get('va') is not None and o.get('size'):
            rows.append((o['va'], o['size'], o['symbol'], o['evidence']))
    rows.sort()
    starts = [r[0] for r in rows]

    def owner(va):
        j = bisect_right(starts, va) - 1
        if j < 0:
            return None
        a, n, symbol, evidence = rows[j]
        return (symbol, a, n, evidence) if a <= va < a + n else None
    return owner


def join_reads(reads):
    """Batch 3: (joined reads, join points). Sorted opaque reads (start, end) that touch (end == next start) are
    joined into one; overlapping or separated reads stay apart. A join point is the shared end/start."""
    out, points = [], set()
    for a, b in sorted(reads):
        if out and out[-1][1] == a and b > a:
            points.add(a)
            out[-1] = (out[-1][0], b)
        else:
            out.append((a, b))
    return out, points


def b1_runs(free, reads, points, lo0, hi0):
    """Batch 3: the unowned runs inside batch 1's piece [lo0, hi0) (file offsets), as batch 2, except that a run
    reaching hi0 continues across hi0 while the bytes are unowned when hi0 is a join point inside one joined read.
    Yields (start, end) of runs that lie inside one joined read."""
    ostarts = [a for a, _ in reads]
    off = lo0
    while off < hi0:
        if not free[off]:
            off += 1
            continue
        end = off
        while end < hi0 and free[end]:
            end += 1
        j = bisect_right(ostarts, off) - 1
        inside = j >= 0 and reads[j][0] <= off and end <= reads[j][1]
        if inside and end == hi0 and hi0 in points and hi0 < reads[j][1]:
            while end < reads[j][1] and free[end]:
                end += 1
        if inside:
            yield off, end
        off = max(end, off + 1)


def main(directory, check, cache, workers, report):
    exe = read('decomp/game/cossacks.exe')
    native = dsc.Image(exe)
    nrel = relocations(exe)
    manifest = clp.manifest_view()
    if any(c['source'].startswith(PREFIX) for c in manifest['chunks']):
        spec = spec_from_file_location('_compiled_pool_pointers4_physical', HERE / 'physical.py')
        physical = module_from_spec(spec)
        spec.loader.exec_module(physical)
        manifest = physical.prior_manifest(read, manifest)
    code = [s for s in manifest['sections'] if s['name'] == 'CODE'][0]
    delta = code['va'] - code['raw_offset']
    free = bytearray(len(exe))
    for r in csv.DictReader(open(Path(directory) / 'physical-ranges.csv', encoding='utf-8-sig')):
        if r['source_availability'] == 'no_accepted_pascal':
            a, b = int(r['file_start'], 16), int(r['file_end'], 16)
            free[a:b] = b'\1' * (b - a)
    reads, points = join_reads((int(m.group(2), 16), int(m.group(2), 16) + int(m.group(3), 16))
                               for c in manifest['chunks'] for m in clp.OPAQUE.finditer(read('decomp/recovered/' + c['source'])))
    ostarts = [a for a, _ in reads]
    reserved = sorted([tuple(r) for r in json.loads((HERE / 'excluded-reservations.json').read_bytes())]
                      + [(va, va + n) for va, n, _ in route_producers(manifest)])
    vstarts = [a for a, _ in reserved]

    def blocked(va, size):
        k = bisect_right(vstarts, va + size) - 1
        return any(x < va + size and va < y for x, y in reserved[max(0, k - 3):k + 1])

    def run(off):
        if not free[off]:
            return None
        j = bisect_right(ostarts, off) - 1
        if j < 0 or not reads[j][0] <= off < reads[j][1]:
            return None
        a = off
        while a > reads[j][0] and free[a - 1]:
            a -= 1
        b = off
        while b < reads[j][1] and free[b]:
            b += 1
        return a, b

    starts = clp.entries(manifest)
    installed = plan.layers(manifest)
    hits = {}
    for key in sorted(installed):
        for ct, nt, fname in clp.address_reads(native, installed[key][1], starts):
            span = run(native.off(nt))
            if span is not None:
                hits.setdefault(span, {}).setdefault(native.off(nt), []).append((key, ct, fname))
    pieces = []
    for (a, b), targets in sorted(hits.items()):
        cuts = sorted(targets)
        bounds = [a] + cuts[1:] + [b] if cuts[0] != a else cuts + [b]
        for i, lo in enumerate(bounds[:-1]):
            hi = bounds[i + 1]
            t = lo if lo in targets else cuts[0]
            if hi > lo and not blocked(lo + delta, hi - lo) and exe[lo:lo + 3] != b'\x55\x8b\xec':
                pieces.append((lo, hi, t, targets[t]))
    owner = Recorder(inventory_owner(directory))
    nstr = Strings(native, nrel)
    images = {}
    scratch = Path(tempfile.mkdtemp(prefix='ppd', dir='C:/Temp' if Path('C:/Temp').is_dir() else None))

    def image(key):
        name = key.replace('/', '_').replace('#', '_')
        if cache and (Path(cache) / (name + '.map')).exists():
            return (Path(cache) / (name + '.dll')).read_bytes(), (Path(cache) / (name + '.map')).read_bytes()
        got = compile_with_map(installed[key][0], installed[key][1], scratch)
        if cache:
            Path(cache).mkdir(parents=True, exist_ok=True)
            (Path(cache) / (name + '.dll')).write_bytes(got[0])
            (Path(cache) / (name + '.map')).write_bytes(got[1])
        return got
    # batch 2: the unowned bytes left inside batch 1's pieces, anchored by batch 1's recorded anchor read
    B1_PIECE = {}  # run start (file offset) -> batch 1's piece [va, size], recorded as the row's piece
    b1 = HERE.parent / 'compiled-pool-pointers-20261202'
    b1rows = json.loads((b1 / 'bindings.json').read_bytes())['rows']
    b1sel = {r[1]: r for r in json.loads((b1 / 'selection.json').read_bytes())}
    b1pieces = {}
    for symbol, b in b1rows.items():
        (pva, psize), (act, ant) = b['piece'], b['anchor']
        key, fname = b1sel[symbol][5], b1sel[symbol][6]
        if b1pieces.setdefault((pva, psize), (act, ant, key, fname)) != (act, ant, key, fname):
            raise SystemExit('Batch 1 piece with two anchors: %#x' % pva)
    for (pva, psize), (act, ant, key, fname) in sorted(b1pieces.items()):
        lo0, hi0 = native.off(pva), native.off(pva) + psize
        for off, end in b1_runs(free, reads, points, lo0, hi0):
            if not blocked(off + delta, end - off):
                pieces.append((off, end, native.off(ant), [(key, act, fname)]))
                # batch 3: batch 1's piece re-formed across a join point (unchanged when the run stays inside it)
                B1_PIECE[off] = [pva, max(psize, end + delta - pva)]
    # pointer tables: pieces holding a relocated dword of the native image (plain literals are the
    # compiled-literal-pools families' scope)
    rel = sorted(nrel)
    candidates = []
    for lo, hi, t, readers in pieces:
        j = bisect_right(rel, lo + delta - 1)
        if j < len(rel) and rel[j] < hi + delta:
            candidates.append((lo, hi, t, sorted(readers)[0]))
    needed = sorted({r[3][0] for r in candidates})
    with ThreadPoolExecutor(workers) as pool:
        for key, got in zip(needed, pool.map(lambda k: _safe(image, k), needed)):
            if got is not None:
                cimg, crel = dsc.Image(got[0]), relocations(got[0])
                images[key] = (cimg, crel, Map(got[1], cimg), Strings(cimg, crel))
    shutil.rmtree(scratch, ignore_errors=True)
    selection, bindings, refused, exact = [], {}, [], 0
    for lo, hi, t, (key, ct, fname) in candidates:
        if key not in images:
            refused.append(['%08X' % (lo + delta), hi - lo, key, 'no compile'])
            continue
        compiled, crel, cmap, cstr = images[key]
        cstart = ct + (lo - t)
        nva = lo + delta
        try:
            value = compiled.bytes(cstart, hi - lo)
        except ValueError:
            refused.append(['%08X' % nva, hi - lo, key, 'compiled piece outside image'])
            continue
        data = exe[lo:hi]
        if value == data:
            exact += hi - lo
            continue
        ncells = {c - nva for c in nrel if nva - 3 <= c < hi + delta}
        ccells = {c - cstart for c in crel if cstart - 3 <= c < cstart + hi - lo}
        if ncells != ccells:
            refused.append(['%08X' % nva, hi - lo, key, 'pointer cells differ between the images'])
            continue
        inside = {k + i for k in ncells for i in range(4)}
        stray = [i for i in range(hi - lo) if i not in inside and value[i] != data[i]]
        # a differing lead-in (fill in front of the table) stays native; any other difference refuses the piece
        if stray and (stray != list(range(len(stray))) or any(k < len(stray) for k in ncells if k >= 0)):
            refused.append(['%08X' % nva, hi - lo, key, 'compiled bytes differ outside pointer cells'])
            continue
        if stray:
            refused.append(['%08X' % nva, len(stray), key, 'differing lead-in'])
        amap, _ = plan.address_map(installed[key][1])
        out = bytearray(value)
        bound, holes = {}, [(0, len(stray))] if stray else []
        for k in sorted(ncells):
            if k < 0 or k + 4 > hi - lo:  # a cell across the piece boundary stays native
                holes.append((max(k, 0), min(k + 4, hi - lo)))
                refused.append(['%08X' % (nva + max(k, 0)), min(k + 4, hi - lo) - max(k, 0), key, 'cell crosses the piece'])
                continue
            c = int.from_bytes(value[k:k + 4], 'little')
            tv = int.from_bytes(data[k:k + 4], 'little')
            rule, ev = bind(k, c, tv, amap, compiled, crel, cmap, native, nrel, owner, cstr, nstr)
            if rule is None:
                holes.append((k, k + 4))
                refused.append(['%08X' % (nva + k), 4, key, ev])
                continue
            out[k:k + 4] = tv.to_bytes(4, 'little')
            bound[k] = [c, tv, rule, ev]
        cuts = [0] + [x for h in sorted(holes) for x in h] + [hi - lo]
        for a, b in zip(cuts[0::2], cuts[1::2]):
            if b <= a:
                continue
            symbol = 'pool@%08x.%s' % (nva + a, fname)
            cells = [[k - a] + bound[k] for k in sorted(bound) if a <= k < b]
            selection.append([lo + a, symbol, 'literal', b - a, ['raw', bytes(out[a:b]).hex()], key, fname,
                              cstart + a])
            bindings[symbol] = dict(piece=B1_PIECE.get(lo, [nva, hi - lo]), anchor=[ct, t + delta], cells=cells)
    for row in selection:
        if exe[row[0]:row[0] + row[3]].hex() != row[4][1]:
            raise SystemExit('Translated value differs from native: ' + row[1])
    used = sorted({r[5] for r in selection})
    spans = []
    for row in selection:
        a = row[0] + delta
        if spans and spans[-1][1] == a:
            spans[-1][1] = a + row[3]
        else:
            spans.append([a, a + row[3]])
    outputs = {HERE / 'selection.json': (json.dumps(selection, indent=0) + '\n').encode(),
               HERE / 'bindings.json': dumps(dict(rows=bindings, owners=owner.recorded(),
                                                  evidence=sorted({o[3] for o in owner.seen.values() if o}))),
               HERE / 'layers.json': dumps({k: installed[k][0] for k in used}),
               HERE / 'recovery-targets.json': (json.dumps(dict(targets=[dict(va=spans[0][0], ranges=spans)]),
                                                           separators=(',', ':')) + '\n').encode()}
    for path, value in outputs.items():
        if check:
            if path.read_bytes() != value:
                raise SystemExit('Different ' + path.name)
        else:
            path.write_bytes(value)
    if report:
        Path(report).write_text(json.dumps(dict(refused=refused), indent=0))
    rules = {}
    for b in bindings.values():
        for cell in b['cells']:
            rules[cell[3]] = rules.get(cell[3], 0) + 4
    print(json.dumps(dict(layers_compiled=len(images), rows=len(selection), bytes=sum(r[3] for r in selection),
                          layers=len(used), cells_by_rule=rules, refused_bytes=sum(r[1] for r in refused),
                          exact_piece_bytes=exact)))


def _safe(fn, key):
    try:
        return fn(key)
    except Exception as error:  # report and continue
        print('compile failed', key, repr(error)[:200], flush=True)
        return None


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('inventory')
    ap.add_argument('--check', action='store_true')
    ap.add_argument('--cache')
    ap.add_argument('--workers', type=int, default=2)
    ap.add_argument('--report')
    a = ap.parse_args()
    main(a.inventory, a.check, a.cache, a.workers, a.report)
