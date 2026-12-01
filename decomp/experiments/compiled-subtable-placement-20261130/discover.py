"""Select VMT sub-table fields placed by placement rule v1 (placement.py) from a fresh layer compile.

Versioned copy of compiled-typeinfo-tails-20261130/discover.py (its plan.py and describe.py are imported from that
directory and pinned). Changes: describe.model is replaced by placement.model (only the ClassName, InitTable and
DynamicTable rows that the accepted family refuses for layout), and a row is selected only when the native header
pointer cell of its sub-table (VMT-44/-64/-48) is owned in the inventory.


Usage: python discover.py INVENTORY_DIR [--check] [--cache DIR] [--workers N]
A native record is a target when its layout has unowned bytes. Each target is paired in one installed layer
(plan.py; the layers covering most targets are chosen first). A field is selected when its bytes are unowned in
the inventory, inside one opaque read and outside every excluded reservation, and its encoded model equals the
image (differences are reported). Writes selection.json, placements.json, layers.json, recovery-targets.json.
--cache keeps compiled images between discovery runs (verify.py always compiles afresh).
"""
import argparse
from bisect import bisect_right
from concurrent.futures import ThreadPoolExecutor
import csv
import json
from pathlib import Path
import re
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
BASE = HERE.parent / 'compiled-typeinfo-tails-20261130'
sys.path.insert(0, str(BASE))
sys.path.insert(0, str(HERE))
import describe as dsc  # noqa: E402
import plan  # noqa: E402
import placement  # noqa: E402
dsc.model = placement.model  # plan.derive pairs as before and models with the rule

PREFIX = 'compiled_subtable_placement_30/'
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


def build(manifest, targets, scratch, cache=None, workers=2, only=None):
    """Choose layers, compile, derive. Returns (records, placements, layer settings)."""
    native = dsc.Image(read('decomp/game/cossacks.exe'))
    lo, hi = dsc.code_range(native)
    nnamed = dsc.named_cells(native, lo, hi)
    all_layers = plan.layers(manifest)
    cover = {}
    for key, (settings, functions) in all_layers.items():
        if only is not None and key not in only:
            continue
        hit = {nt for ct, nt, f in plan.patches(functions) if nt in targets}
        hit |= {nt + 76 for ct, nt, f in plan.patches(functions) if targets.get(nt + 76, ('',))[0] == 'VMT'}
        cover[key] = hit
    named_left = {c for c, (k, n) in targets.items() if not n.startswith('.')}
    chosen, done = [], set()
    while True:
        best = max(cover, key=lambda k: (len(cover[k] - done), k), default=None)
        if best is None or not cover[best] - done:
            break
        chosen.append(best)
        done |= cover[best]
    # named targets without a reader: layers that declare the name
    if only is None:
        for c in sorted(named_left - done):
            kind, name = targets[c]
            for key in chosen + sorted(all_layers):
                if name.casefold() in plan.declared(all_layers[key][0]):
                    if key not in chosen:
                        chosen.append(key)
                    break
    else:
        chosen = [k for k in only]

    def image(key):
        settings = all_layers[key][0]
        path = cache / (key.replace('/', '_').replace('#', '_') + '.dll') if cache else None
        if path and path.exists():
            return path.read_bytes()
        try:
            data = plan.compile_layer(settings, scratch)
        except Exception as error:  # report and continue
            print('compile failed', key, repr(error)[:200], flush=True)
            return None
        if path:
            path.write_bytes(data)
        return data
    with ThreadPoolExecutor(workers) as pool:
        images = dict(zip(chosen, pool.map(image, chosen)))
    place = plan.Placements(native, nnamed)
    candidates = {}
    for key in chosen:
        if images[key] is None:
            continue
        settings, functions = all_layers[key]
        for c, got in plan.derive(native, nnamed, place, key, settings, functions, images[key], targets).items():
            candidates.setdefault(c, []).append(got)
    return native, nnamed, all_layers, candidates, place, images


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
    vstarts = [a for a, _ in reserved]

    def usable(off, size):
        if not all(free[off:off + size]):
            return False
        j = bisect_right(ostarts, off) - 1
        if j < 0 or not (reads[j][0] <= off and off + size <= reads[j][1]):
            return False
        va = off + delta
        k = bisect_right(vstarts, va + size) - 1
        return not any(x < va + size and va < y for x, y in reserved[max(0, k - 3):k + 1])

    native = dsc.Image(exe)
    lo, hi = dsc.code_range(native)
    targets = {}
    for (kind, name), cells in dsc.named_cells(native, lo, hi).items():
        if kind != 'VMT' or name.startswith('.'):  # the rule only places VMT sub-tables
            # local anonymous '.NN' types are left to their own family (wave-6 ANON)
            continue
        for cell in cells:
            try:
                k, n, lay = (dsc.vmt_layout if kind == 'VMT' else dsc.layout)(native, cell)
            except (ValueError, IndexError):
                continue
            if any(free[native.off(cell + rel, w):native.off(cell + rel, w) + w] .count(1) for role, rel, _, _, w in lay
                   if placement.slot(role) is not None):
                targets[cell] = (k, n)  # only classes with unowned ClassName/InitTable/DynamicTable bytes
    scratch = Path('C:/Temp/cstp') if Path('C:/Temp').is_dir() else Path(__import__('tempfile').mkdtemp())
    scratch.mkdir(parents=True, exist_ok=True)
    if cache:
        Path(cache).mkdir(parents=True, exist_ok=True)
    native, nnamed, installed, candidates, first_place, images = build(manifest, targets, scratch, Path(cache) if cache else None, workers)

    def score(got):
        total = 0
        for role, va, width, m in got[2]:
            off = native.off(va, width)
            if usable(off, width) and exe[off:off + width] == dsc.encode(m, first_place.cells, width)[0]:
                total += width
        return total
    # each record from the layer whose compile reproduces most of its unowned bytes (first chosen layer on ties)
    records = {c: max(got, key=score) for c, got in candidates.items()}

    def select(records, cells):
        selection, mismatch = [], []
        for cell in sorted(records):
            kind, name, rows, why, pairing = records[cell]
            for role, va, width, m in rows:
                off = native.off(va, width)
                head = native.off(cell + placement.slot(role), 4)
                if not usable(off, width) or any(free[head:head + 4]):
                    continue  # unowned field bytes and an owned native header pointer cell
                data, asm = dsc.encode(m, cells, width)
                row = [off, '%s.%s@%08x.%s' % (kind, name, cell, role), role, width, m, pairing['layer']]
                (selection if exe[off:off + width] == data else mismatch).append(row)
        return sorted(selection), mismatch
    first, _ = select(records, first_place.cells)
    chosen = {int(r[1].split('@')[1][:8], 16) for r in first}
    pairings = {'%08x' % c: records[c][4] for c in sorted(chosen)}
    records, place = plan.replay(native, nnamed, installed, pairings, images)
    pairings = {'%08x' % c: records[c][4] for c in sorted(records)}
    selection, mismatch = select(records, place.cells)
    used_keys = {r[4][1] for r in selection if r[4][0] in ('self', 'ref', 'addr', 'rel', 'branch')} | {r[4][2] for r in selection if r[4][0] == 'branch'}
    placements = {k: dict(cell=place.cells[k], via=place.via[k]) for k in sorted(used_keys)}
    used_layers = sorted({r[5] for r in selection})
    settings = {k: installed[k][0] for k in used_layers}
    refused = {'%s:%s@%08x' % (v[0], v[1], c): v[3] for c, v in records.items() if v[3]}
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
               HERE / 'layers.json': dumps({k: settings[k] for k in used_layers}),
               HERE / 'recovery-targets.json': (json.dumps(dict(targets=[dict(va=spans[0][0], ranges=spans)]),
                                                           separators=(',', ':')) + '\n').encode()}
    for path, data in outputs.items():
        if check:
            if path.read_bytes() != data:
                raise SystemExit('Different ' + path.name)
        else:
            path.write_bytes(data)
    if report:
        unpaired = sorted('%s:%s@%08x' % (k, n, c) for c, (k, n) in targets.items() if c not in records)
        mm = [r[1] for r in mismatch]
        Path(report).write_text(json.dumps(dict(unpaired=unpaired, refused=refused, mismatches=mm), indent=0))
    by = {}
    for row in selection:
        by[row[1].split('.')[0]] = by.get(row[1].split('.')[0], 0) + row[3]
    print(json.dumps(dict(targets=len(targets), paired=len(records), fields=len(selection),
                          bytes=sum(r[3] for r in selection), kinds=by, layers=len(used_layers),
                          mismatches=[r[1] for r in mismatch][:50], mismatch_count=len(mismatch),
                          refused=len(refused))))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('inventory')
    ap.add_argument('--check', action='store_true')
    ap.add_argument('--cache')
    ap.add_argument('--workers', type=int, default=2)
    ap.add_argument('--report', help='write unpaired targets, refused fields and mismatches (review aid)')
    a = ap.parse_args()
    main(a.inventory, a.check, a.cache, a.workers, a.report)
