"""Select unowned TypeInfo fields (named and anonymous `.NN` records) derivable from a fresh layer compile.

Usage: python discover.py INVENTORY_DIR [--check] [--cache DIR] [--workers N] [--report FILE]

Version 2 of compiled-typeinfo-tails-20261130/discover.py. Differences:
* anonymous `.NN` records are targets too; they are paired by a pinned patch (version 1's rule) or through the
  element witness of elements.py (reached from a paired outer record of the same layer);
* VMT class data is not a target here (class metadata families own it);
* the outer records that witness an anonymous record are listed in pairings.json even when none of their own
  fields is selected (`witness` true), so verify.py can replay the element placement.
Version 3 (InitTable witness, Q-ANONJ-2 / Q-ANONL-1, COORDINATOR extension of the v2 element witness): a native
class VMT whose InitTable entry (`init_<k>_type` of describe.vmt_layout, version 1, unchanged) names an anonymous
target record is a witness candidate too, so the element witness of elements.py (unchanged) can reach an anonymous
static array or dynamic array that only an InitTable names. A VMT is a witness only: none of its own fields is
selected (VMT and InitTable bytes stay with the class metadata families); everything else is version 2's rule.
A field is selected when its bytes are unowned in the inventory, inside one opaque read, outside every excluded
reservation and outside the build-route producers (routes.py), and its encoded
model equals the image. Writes selection.json, placements.json, pairings.json, layers.json, recovery-targets.json.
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
sys.path.insert(0, str(HERE))
import elements  # noqa: E402
from routes import route_producers  # noqa: E402

dsc, plan = elements.dsc, elements.plan
PREFIX = 'compiled_typeinfo_tails_76_31/'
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


def native_records(native, nnamed):
    """{cell: (kind, name, layout rows)} of every parseable TypeInfo record (no VMTs)."""
    out = {}
    for (kind, name), cells in nnamed.items():
        if kind == 'VMT':
            continue
        for cell in cells:
            try:
                k, n, lay = dsc.layout(native, cell)
            except (ValueError, IndexError):
                continue
            out[cell] = (k, n, lay)
    return out


def compile_images(keys, installed, cache, workers):
    scratch = Path('C:/Temp/ctt76/c') if Path('C:/Temp').is_dir() else Path.cwd() / 'ctt76-c'
    scratch.mkdir(parents=True, exist_ok=True)

    def image(key):
        path = cache / (key.replace('/', '_').replace('#', '_') + '.dll') if cache else None
        if path and path.exists():
            return path.read_bytes()
        try:
            data = plan.compile_layer(installed[key][0], scratch)
        except Exception as error:  # report and continue
            print('compile failed', key, repr(error)[:200], flush=True)
            return None
        if path:
            path.write_bytes(data)
        return data
    with ThreadPoolExecutor(workers) as pool:
        return dict(zip(keys, pool.map(image, keys)))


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
    records = native_records(native, nnamed)
    targets, parents = {}, {}
    for cell, (k, n, lay) in records.items():
        if k not in dsc.WANTED:
            continue
        if any(free[native.off(cell + rel, w):native.off(cell + rel, w) + w].count(1) for _, rel, _, _, w in lay):
            targets[cell] = (k, n)
    for cell, (k, n, lay) in records.items():
        for role, rel, enc, value, w in lay:
            if enc == 'ref' and value in targets and value != cell and (targets[value][1].startswith('.')
                                                                     or len(nnamed[targets[value][0], targets[value][1].casefold()]) > 1):
                parents.setdefault(value, set()).add(cell)
    vmts = set()     # v3: class VMTs whose InitTable names an anonymous target
    for (kind, name), cells in nnamed.items():
        if kind != 'VMT':
            continue
        for cell in cells:
            try:
                lay = dsc.vmt_layout(native, cell)[2]
            except (ValueError, IndexError):
                continue
            for role, rel, enc, value, w in lay:
                if (enc == 'ref' and role.startswith('init_') and role.endswith('_type') and value in targets
                        and targets[value][1].startswith('.')):
                    parents.setdefault(value, set()).add(cell)
                    vmts.add(cell)
    witnesses = {p for ps in parents.values() for p in ps}
    installed = plan.layers(manifest)
    wanted = set(targets) | witnesses
    chosen = set()
    for key, (settings, functions) in installed.items():
        if any(nt in wanted for ct, nt, f in plan.patches(functions)):
            chosen.add(key)
    named = {(records[c][1] if c in records else dsc.vmt_head(native, c)).casefold() for c in wanted
             if c in vmts or not records[c][1].startswith('.')}
    for key, (settings, functions) in installed.items():
        if named & plan.declared(settings):
            chosen.add(key)
    chosen = sorted(chosen)
    images = compile_images(chosen, installed, Path(cache) if cache else None, workers)
    place = plan.Placements(native, nnamed)
    candidates = {}
    for key in chosen:
        if images[key] is None:
            continue
        settings, functions = installed[key]
        try:
            got = elements.derive(native, nnamed, place, key, settings, functions, images[key], targets, witnesses)
        except ValueError as error:   # placement conflict between layers: derive this layer alone
            got = elements.derive(native, nnamed, plan.Placements(native, nnamed), key, settings, functions,
                                  images[key], targets, witnesses)
        for c, rec in got.items():
            candidates.setdefault(c, []).append(rec)

    def score(rec):
        total = 0
        for role, va, width, m in rec[2]:
            off = native.off(va, width)
            try:
                data = dsc.encode(m, place.cells, width)[0]
            except KeyError:
                continue
            if usable(off, width) and exe[off:off + width] == data:
                total += width
        return total
    best = {c: max(recs, key=lambda r: (score(r), r[4]['layer'] == min(x[4]['layer'] for x in recs))) for c, recs in candidates.items()}
    # first selection: records with selected bytes, then their element witnesses, replayed in verify.py's order
    keep = {c for c, rec in best.items() if c in targets and score(rec) > 0}
    for c in sorted(keep):
        via = best[c][4]['via']
        while via[0] == 'element':
            outer = place.cells[via[1]]
            if outer not in best:
                keep.discard(c)
                break
            keep.add(outer)
            via = best[outer][4]['via']
    pairings = {'%08x' % c: dict(best[c][4], witness=False) for c in sorted(keep)}

    def selected(records2, place2, pairings):
        bad = elements.unfaithful(native, records2, place2)
        selection, mismatch = [], []
        for cell in sorted(records2):
            if '%08x' % cell not in pairings or cell in bad:
                continue
            kind, name, rows, why, pairing = records2[cell]
            if kind == 'VMT':
                continue    # v3: a VMT is a witness only
            for role, va, width, m in rows:
                if m[0] in ('ref', 'self') and place2.cells[m[1]] in bad:
                    continue
                off = native.off(va, width)
                if not usable(off, width):
                    continue
                data, asm = dsc.encode(m, place2.cells, width)
                row = [off, '%s.%s@%08x.%s' % (kind, name, cell, role), role, width, m, pairing['layer']]
                (selection if exe[off:off + width] == data else mismatch).append(row)
        return sorted(selection), mismatch, bad
    for _ in range(6):   # replay until the pairing set is a fixed point: selected records plus their witnesses
        records2, place2 = elements.replay(native, nnamed, installed, pairings, images)
        selection, mismatch, bad = selected(records2, place2, pairings)
        owners = {int(r[1].split('@')[1][:8], 16) for r in selection}
        need = set()
        for c in owners:
            via = records2[c][4]['via']
            while via[0] == 'element':
                outer = place2.cells[via[1]]
                need.add(outer)
                via = records2[outer][4]['via']
        new = {'%08x' % c: dict(records2[c][4], witness=c not in owners) for c in sorted(owners | need)}
        if new == pairings:
            break
        pairings = new
    else:
        raise SystemExit('Pairings do not converge')
    used_keys = {r[4][1] for r in selection if r[4][0] in ('self', 'ref', 'addr', 'rel', 'branch')} | {r[4][2] for r in selection if r[4][0] == 'branch'}
    for key in list(used_keys):
        via = place2.via[key]
        while via[0] == 'element':
            used_keys.add(via[1])
            via = place2.via[via[1]]
    placements = {k: dict(cell=place2.cells[k], via=place2.via[k]) for k in sorted(used_keys)}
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
    if report:
        unpaired = sorted('%s:%s@%08x' % (k, n, c) for c, (k, n) in targets.items() if c not in best)
        refused = {'%s:%s@%08x' % (v[0], v[1], c): v[3] for c, v in records2.items() if v[3]}
        unfaithful = sorted('%s:%s@%08x' % (records2[c][0], records2[c][1], c) for c in bad)
        Path(report).write_text(json.dumps(dict(unpaired=unpaired, refused=refused, unfaithful=unfaithful,
                                                mismatches=[r[1] for r in mismatch]), indent=0))
    by = {}
    for row in selection:
        k = row[1].split('.')[0] + (' anonymous' if '@' in row[1] and row[1].split('@')[0].split('.', 1)[1].startswith('.') else '')
        by[k] = by.get(k, 0) + row[3]
    print(json.dumps(dict(targets=len(targets), witnesses=len(witnesses), layers_compiled=len(chosen),
                          paired=len(pairings), fields=len(selection), bytes=sum(r[3] for r in selection), kinds=by,
                          layers=len(used_layers), mismatches=[r[1] for r in mismatch][:50],
                          mismatch_count=len(mismatch))))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('inventory')
    ap.add_argument('--check', action='store_true')
    ap.add_argument('--cache')
    ap.add_argument('--workers', type=int, default=2)
    ap.add_argument('--report', help='write unpaired targets, refused fields and mismatches (review aid)')
    a = ap.parse_args()
    main(a.inventory, a.check, a.cache, a.workers, a.report)
