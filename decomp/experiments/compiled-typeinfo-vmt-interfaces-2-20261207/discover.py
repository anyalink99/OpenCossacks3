"""Select unowned VMT interface data (thunk padding, IMT, IntfTable) of scoped classes from a fresh layer compile.

Usage: python discover.py INVENTORY_DIR [--check] [--cache DIR] [--workers N] [--report FILE]

Version 1 rule (compiled-typeinfo-tails-20261130/discover.py, plan.py and describe.py imported unchanged from that
directory), scoped by scope.json (coordinator decision 2026-12-07 05:10: the TFormDWSDebugger interface block by the
v1 rule, paired by the class VMT). Differences from version 1's discover.py:
* the targets are only the native VMTs of the classes named in scope.json (one native VMT per name); TypeInfo
  records are not targets here;
* the layers compiled are only those that pair a scoped VMT by version 1's rule (a pinned link_proof patch of an
  installed body, or the unique declared name in the layer's Pascal sources and in the compiled image);
* as in the later batches, the build-route producers (routes.py) and the deferred ranges are reserved too.
A field is selected when its bytes are unowned in the inventory, inside one opaque read and outside every reserved
range, and its encoded model equals the image. Writes selection.json, placements.json, pairings.json, layers.json,
recovery-targets.json.
"""
import argparse
from bisect import bisect_right
import csv
import json
from pathlib import Path
import re
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
V1 = HERE.parent / 'compiled-typeinfo-tails-20261130'
sys.path.insert(0, str(V1))
sys.path.insert(0, str(HERE))
import describe as dsc  # noqa: E402
import plan  # noqa: E402
from routes import route_producers  # noqa: E402

PREFIX = 'compiled_typeinfo_vmt_interfaces_2_31/'
OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$', re.M)


def read(path):
    return (ROOT / path).read_bytes()


def dumps(value):
    return (json.dumps(value, indent=1, sort_keys=True) + '\n').encode()


def manifest_view():
    manifest = json.loads(read('decomp/recovered/project.json'))
    if any(c['source'].startswith(PREFIX) for c in manifest['chunks']):
        import physical
        manifest = physical.prior_manifest(read, manifest)
    return manifest


def scoped_targets(native, nnamed):
    """{native VMT: ('VMT', class name)} of the classes of scope.json; each name must have exactly one native VMT."""
    out = {}
    for name in json.loads((HERE / 'scope.json').read_bytes())['vmts']:
        cells = nnamed.get(('VMT', name.casefold()), set())
        dsc.require(len(cells) == 1, 'Scoped class without a unique native VMT: ' + name)
        cell = next(iter(cells))
        dsc.vmt_layout(native, cell)
        out[cell] = ('VMT', dsc.vmt_head(native, cell))
    return out


def pairing_layers(installed, targets):
    """Installed layers that can pair a scoped VMT by version 1's rule (patch to the VMT or its vmtSelfPtr cell,
    or the class name declared in a Pascal source of the layer)."""
    chosen = []
    for key, (settings, functions) in sorted(installed.items()):
        hit = any(nt in targets or nt + 76 in targets for ct, nt, f in plan.patches(functions))
        if hit or any(n.casefold() in plan.declared(settings) for k, n in targets.values()):
            chosen.append(key)
    return chosen


def main(directory, check, cache, workers, report=None):
    directory = Path(directory)
    exe = read('decomp/game/cossacks.exe')
    manifest = manifest_view()
    code = [s for s in manifest['sections'] if s['name'] == 'CODE'][0]
    delta = code['va'] - code['raw_offset']
    free = bytearray(len(exe))
    for r in csv.DictReader(open(directory / 'physical-ranges.csv', encoding='utf-8-sig')):
        if r['source_availability'] == 'no_accepted_pascal':
            a, b = int(r['file_start'], 16), int(r['file_end'], 16)
            free[a:b] = b'\1' * (b - a)
    reads = sorted((int(m.group(2), 16), int(m.group(2), 16) + int(m.group(3), 16))
                   for c in manifest['chunks'] for m in OPAQUE.finditer(read('decomp/recovered/' + c['source'])))
    ostarts = [a for a, _ in reads]
    reserved = sorted(tuple(r) for r in json.loads((HERE / 'excluded-reservations.json').read_bytes()))
    reserved += sorted((va, va + n) for va, n, _ in route_producers(manifest))
    reserved += [(a, b) for a, b, family in json.loads((HERE / 'deferred-ranges.json').read_bytes())]
    reserved.sort()
    vstarts = [a for a, _ in reserved]

    def usable(off, size):
        if not all(free[off:off + size]):
            return False
        j = bisect_right(ostarts, off) - 1
        if j < 0 or not (reads[j][0] <= off and off + size <= reads[j][1]):
            return False
        va = off + delta
        k = bisect_right(vstarts, va + size) - 1
        return not any(x < va + size and va < y for x, y in reserved[max(0, k - 8):k + 1])

    native = dsc.Image(exe)
    lo, hi = dsc.code_range(native)
    nnamed = dsc.named_cells(native, lo, hi)
    targets = scoped_targets(native, nnamed)
    installed = plan.layers(manifest)
    chosen = pairing_layers(installed, targets)
    scratch = Path(tempfile.mkdtemp(prefix='cvi', dir='C:/Temp' if Path('C:/Temp').is_dir() else None))
    images = {}
    for key in chosen:
        path = Path(cache) / (key.replace('/', '_').replace('#', '_') + '.dll') if cache else None
        if path and path.exists():
            images[key] = path.read_bytes()
            continue
        try:
            images[key] = plan.compile_layer(installed[key][0], scratch)
        except Exception as error:  # report and continue
            print('compile failed', key, repr(error)[:200], flush=True)
            continue
        if path:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(images[key])
    first_place = plan.Placements(native, nnamed)
    candidates = {}
    for key in chosen:
        if key not in images:
            continue
        settings, functions = installed[key]
        for c, got in plan.derive(native, nnamed, first_place, key, settings, functions, images[key], targets).items():
            candidates.setdefault(c, []).append(got)

    def score(got):
        total = 0
        for role, va, width, m in got[2]:
            off = native.off(va, width)
            try:
                data = dsc.encode(m, first_place.cells, width)[0]
            except KeyError:
                continue
            if usable(off, width) and exe[off:off + width] == data:
                total += width
        return total
    records = {c: max(got, key=lambda g: (score(g), g[4]['layer'] == min(x[4]['layer'] for x in got)))
               for c, got in candidates.items()}

    def select(records, cells):
        selection, mismatch = [], []
        for cell in sorted(records):
            kind, name, rows, why, pairing = records[cell]
            for role, va, width, m in rows:
                off = native.off(va, width)
                if not usable(off, width):
                    continue
                data, asm = dsc.encode(m, cells, width)
                row = [off, '%s.%s@%08x.%s' % (kind, name, cell, role), role, width, m, pairing['layer']]
                (selection if exe[off:off + width] == data else mismatch).append(row)
        return sorted(selection), mismatch
    first, _ = select(records, first_place.cells)
    kept = {int(r[1].split('@')[1][:8], 16) for r in first}
    pairings = {'%08x' % c: records[c][4] for c in sorted(kept)}
    records, place = plan.replay(native, nnamed, installed, pairings, images)
    pairings = {'%08x' % c: records[c][4] for c in sorted(records)}
    selection, mismatch = select(records, place.cells)
    used_keys = {r[4][1] for r in selection if r[4][0] in ('self', 'ref', 'addr', 'rel', 'branch')} | {r[4][2] for r in selection if r[4][0] == 'branch'}
    placements = {k: dict(cell=place.cells[k], via=place.via[k]) for k in sorted(used_keys)}
    used_layers = sorted({q['layer'] for q in pairings.values()})
    settings = {k: installed[k][0] for k in used_layers}
    spans = []
    for off, symbol, role, width, m, lk in selection:
        a = off + delta
        if spans and spans[-1][1] == a:
            spans[-1][1] = a + width
        else:
            spans.append([a, a + width])
    outputs = {HERE / 'selection.json': (json.dumps(selection, indent=0) + '\n').encode(),
               HERE / 'placements.json': dumps(placements),
               HERE / 'pairings.json': dumps(pairings),
               HERE / 'layers.json': dumps(settings),
               HERE / 'recovery-targets.json': (json.dumps(dict(targets=[dict(va=spans[0][0], ranges=spans)]),
                                                           separators=(',', ':')) + '\n').encode()}
    for path, data in outputs.items():
        if check:
            if path.read_bytes() != data:
                raise SystemExit('Different ' + path.name)
        else:
            path.write_bytes(data)
    refused = {'%s:%s@%08x' % (v[0], v[1], c): v[3] for c, v in records.items() if v[3]}
    if report:
        unpaired = sorted('%s:%s@%08x' % (k, n, c) for c, (k, n) in targets.items() if c not in records)
        Path(report).write_text(json.dumps(dict(layers=chosen, unpaired=unpaired, refused=refused,
                                                mismatches=[r[1] for r in mismatch]), indent=0))
    by = {}
    for row in selection:
        part = row[2].split('_')[0]
        by[part] = by.get(part, 0) + row[3]
    print(json.dumps(dict(targets=len(targets), layers_compiled=len(chosen), paired=len(records),
                          fields=len(selection), bytes=sum(r[3] for r in selection), parts=by,
                          ranges=[[hex(a), hex(b)] for a, b in spans], layers=used_layers,
                          mismatches=[r[1] for r in mismatch][:50], mismatch_count=len(mismatch))))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('inventory')
    ap.add_argument('--check', action='store_true')
    ap.add_argument('--cache')
    ap.add_argument('--workers', type=int, default=1)
    ap.add_argument('--report', help='write unpaired targets, refused fields and mismatches (review aid)')
    a = ap.parse_args()
    main(a.inventory, a.check, a.cache, a.workers, a.report)
