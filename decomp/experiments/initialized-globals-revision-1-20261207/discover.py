"""Data revision (initialized-globals-revision-1-20261207): IG26's discover.py (IG25 code) with the superseded rows
(superseded.json) removed from the manifest view and their owners' bytes counted as free.

Select unowned DATA bytes whose value a fresh compile of an installed reader layer reproduces (IG25).

initialized-globals-revision-1-20261207: initialized-globals-9-20261203's discover.py (versioned copy, own prefix), which is
compiled-data-values-20261130's discover.py (versioned copy). Differences: the
compiled public must not be a `dep_<VA>` stand-in (plan.derive); pointer cells may also bind through owned objects
(`object`, `class`: plan.py), whose owners come from the guarded inventory INVENTORY_DIR/owners.json; targets
that the first layer cover leaves without a (non-`dep_`) object are covered again by the remaining layers until
no layer adds one; refused cells are reported (--report).

Usage: python discover.py INVENTORY_DIR [--check] [--cache DIR] [--workers N] [--report FILE]
A target is a native DATA address bound by a pinned patch of an installed layer whose object (plan.derive) has
unowned bytes. Layers covering most targets are compiled first; each object keeps the layer whose compile
reproduces most of its unowned bytes. A field is selected when its bytes are unowned in the inventory, in the
file-backed DATA section, outside every installed chunk row, every build-route producer (physical.route_producers)
and every excluded reservation, and equal to the
compiled value. Writes selection.json, placements.json, pairings.json, layers.json, recovery-targets.json.
"""
import argparse
from bisect import bisect_right
from concurrent.futures import ThreadPoolExecutor
import csv
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))
import data as dt  # noqa: E402
import physical  # noqa: E402
import plan  # noqa: E402
dsc = plan.dsc

PREFIX = 'initialized_globals_rev_01/'


def read(path):
    return (ROOT / path).read_bytes()


def dumps(value):
    return (json.dumps(value, indent=1, sort_keys=True) + '\n').encode()


def manifest_view():
    manifest = json.loads(read('decomp/recovered/project.json'))
    if any(c['source'].startswith(PREFIX) for c in manifest['chunks']):
        from importlib.util import module_from_spec, spec_from_file_location
        spec = spec_from_file_location('_initialized_globals_rev1_physical', HERE / 'physical.py')
        installed = module_from_spec(spec)
        spec.loader.exec_module(installed)
        manifest = installed.prior_manifest(read, manifest)
    return physical.without_superseded(read, manifest)[0]  # data revision: superseded rows leave the view


def checker(manifest, free, native):
    """usable(file offset, size): unowned, file-backed DATA, outside chunk rows and reservations."""
    start, size, raw, _ = dt.data_section(native)
    taken = sorted((c['file_offset'], c['file_offset'] + c['size']) for c in manifest['chunks'])
    tstarts = [a for a, _ in taken]
    reserved = sorted([tuple(r) for r in json.loads((HERE / 'excluded-reservations.json').read_bytes())] +
                      [(va, va + n) for va, n, _ in physical.route_producers(read, manifest)])
    vstarts = [a for a, _ in reserved]
    delta = start - raw

    def usable(off, n):
        if not (raw <= off and off + n <= raw + size) or not all(free[off:off + n]):
            return False
        i = bisect_right(tstarts, off + n) - 1
        if i >= 0 and any(a < off + n and off < b for a, b in taken[max(0, i - 2):i + 1]):
            return False
        va = off + delta
        k = bisect_right(vstarts, va + n) - 1
        return not any(x < va + n and va < y for x, y in reserved[max(0, k - 3):k + 1])
    return usable


def main(directory, check, cache, workers, report):
    exe = read('decomp/game/cossacks.exe')
    native = dsc.Image(exe)
    manifest = manifest_view()
    free = bytearray(len(exe))
    for r in csv.DictReader(open(Path(directory) / 'physical-ranges.csv', encoding='utf-8-sig')):
        if r['source_availability'] == 'no_accepted_pascal':
            a, b = int(r['file_start'], 16), int(r['file_end'], 16)
            free[a:b] = b'\1' * (b - a)
    delta0 = dt.data_section(native)[0] - dt.data_section(native)[2]
    for o in physical.superseded(read)['owners']:  # data revision: the superseded owners' bytes are free again
        free[o['va'] - delta0:o['va'] - delta0 + o['size']] = b'\1' * o['size']
    usable = checker(manifest, free, native)
    start, size, raw, _ = dt.data_section(native)
    installed = plan.layers(manifest)
    cover = {}
    nrel_all = dt.relocations(native)

    def near_usable(nt):
        return start <= nt < start + size and any(usable(native.off(x), 1) for x in range(nt, min(nt + 64, start + size)))
    for key, (settings, functions) in installed.items():
        hit = {nt for ct, nt, f in plan.patches(functions) if near_usable(nt)}
        # IG9/IG11/IG13/IG15: objects that an indirection cell read by the layer points to (plan.derive, CELL_MODE)
        hit |= {t for t in (int.from_bytes(native.bytes(nt, 4), 'little') for ct, nt, f in plan.patches(functions)
                            if start <= nt < start + size and nt in nrel_all) if near_usable(t)}
        if hit:
            cover[key] = hit
    targets = set().union(*cover.values()) if cover else set()
    owners = plan.inventory_owners(directory)
    nrel = dt.relocations(native)
    scratch = Path('C:/Temp/w14-POOL17-lab/igrev1/scratch')
    scratch.mkdir(parents=True, exist_ok=True)

    def image(key):
        if cache:
            base = Path(cache) / key.replace('/', '_').replace('#', '_')
            if base.with_suffix('.dll').exists() and base.with_suffix('.map').exists():
                return base.with_suffix('.dll').read_bytes(), base.with_suffix('.map').read_text(encoding='latin-1')
        try:
            got = plan.compile_layer(installed[key][0], scratch)
        except Exception as error:  # report and continue
            print('compile failed', key, repr(error)[:200], flush=True)
            return None
        if cache:
            base.with_suffix('.dll').write_bytes(got[0])
            base.with_suffix('.map').write_text(got[1], encoding='latin-1')
        return got
    if cache:
        Path(cache).mkdir(parents=True, exist_ok=True)
    place = plan.Placements(native, {})
    candidates, images, chosen, resolved, stand_ins = {}, {}, [], set(), set()
    while True:
        # greedy cover: first all targets, then only the targets that a compiled layer named by a `dep_<VA>`
        # stand-in and that no compiled layer has resolved to an object yet
        # IG15 (search only, as IG14): every target still without an object is covered again
        todo, batch = set(targets) - resolved, []
        open_ = {k: v & todo for k, v in cover.items() if k not in images}
        covered = set()
        while True:
            best = max(open_, key=lambda k: (len(open_[k] - covered), k), default=None)
            if best is None or not open_[best] - covered:
                break
            batch.append(best)
            covered |= open_[best]
        if not batch:
            break
        with ThreadPoolExecutor(workers) as pool:
            got = dict(zip(batch, pool.map(image, batch)))
        images.update(got)
        chosen += batch
        for key in batch:
            if images[key] is None:
                continue
            for nt, g in plan.derive(native, place, key, installed[key][1], *images[key], targets, owners, nrel,
                                     stand_ins).items():
                candidates.setdefault(nt, []).append(g)
                resolved.add(nt)
        for key in batch:
            cover[key] = cover[key] - (cover[key] & todo)  # never compile a layer twice

    def score(nt, got):
        return sum(r[3] for r in plan.fields(native, {nt: got}, place, usable, exe)[0])
    # each object from the layer whose compile reproduces most of its unowned bytes (first chosen layer on ties)
    records = {nt: max(gs, key=lambda g, nt=nt: score(nt, g)) for nt, gs in candidates.items()}
    first, _ = plan.fields(native, records, place, usable, exe)
    keep = {int(r[1].split('@')[1].split('+')[0], 16) for r in first}
    pairings = {'%08x' % nt: records[nt][4] for nt in sorted(keep)}
    records, place = plan.replay(native, installed, pairings, {k: images[k] for k in {q['layer'] for q in pairings.values()}},
                                 owners, nrel)
    pairings = {'%08x' % nt: records[nt][4] for nt in sorted(records)}
    selection, mismatch = plan.fields(native, records, place, usable, exe)
    used_keys = {r[4][1] for r in selection if r[4][0] in ('addr', 'rel')}
    placements = {k: dict(cell=place.cells[k], via=place.via[k]) for k in sorted(used_keys)}
    used_layers = sorted({r[5] for r in selection})
    delta = start - raw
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
               HERE / 'layers.json': dumps({k: installed[k][0] for k in used_layers}),
               HERE / 'recovery-targets.json': (json.dumps(dict(targets=[dict(va=spans[0][0], ranges=spans)]),
                                                           separators=(',', ':')) + '\n').encode()}
    for path, value in outputs.items():
        if check:
            if path.read_bytes() != value:
                raise SystemExit('Different ' + path.name)
        else:
            path.write_bytes(value)
    if report:
        refused = {'%08x' % nt: [r[0], r[3]] for nt, r in records.items() if r[3]}
        Path(report).write_text(json.dumps(dict(mismatches=mismatch, refused=refused, targets=len(targets)), indent=0))
    rules = {}
    for r in selection:
        if r[2] == 'pointer':
            rule = placements[r[4][1]]['via'][0] if r[4][0] == 'addr' else 'self'
            rules[rule] = rules.get(rule, 0) + r[3]
    print(json.dumps(dict(targets=len(targets), layers_compiled=len(chosen), pointer_bytes_by_rule=rules, objects=len(records), fields=len(selection),
                          bytes=sum(r[3] for r in selection), pointers=sum(r[3] for r in selection if r[2] == 'pointer'),
                          layers=len(used_layers), mismatch_bytes=sum(r[3] for r in mismatch))))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('inventory')
    ap.add_argument('--check', action='store_true')
    ap.add_argument('--cache')
    ap.add_argument('--workers', type=int, default=2)
    ap.add_argument('--report')
    a = ap.parse_args()
    main(a.inventory, a.check, a.cache, a.workers, a.report)
