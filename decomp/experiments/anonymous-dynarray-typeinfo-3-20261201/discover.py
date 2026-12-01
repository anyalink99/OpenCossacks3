"""Select the unowned anonymous dynamic-array TypeInfo records read only by rows that a source revision kept.

python discover.py INVENTORY_DIR [--check]

Third version (keep-one rule, owner decision 2026-12-01) of anonymous-dynarray-typeinfo-20261130/discover.py.
INVENTORY_DIR holds physical-ranges.csv of a fresh guarded inventory (source-revision-views-20261130/inventory.py).
A record is selected when
* it is a tkDynArray record with an anonymous name `.NN` in CODE (self cell holds the record address);
* an accepted row of a layer other than the revision layer (REVISION) reads its self cell (link-proof patch), and
  the row's unit is a unit of the revision layer (a row the revision had to keep);
* every byte of the record and of the code fill to that row is unowned (no_accepted_pascal) and outside
  excluded-reservations.json (active claims of other actors);
* witness.describe_kept reproduces it from the fresh revision compile (MAP symbol of the kept row, routine bytes
  equal with relocated operands masked).
The code fill before the record is added when it follows a row of the revision layer and is unowned too.
Writes records.json, selection.json and recovery-targets.json (or compares them with --check).
"""
import argparse, bisect, csv, json, re, struct, sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))
import declare, witness

REVISION = 'game-template-bodies-SteamAPP-20261130'  # source revision: XDScriptSteamAPP in one unit, real class
ENC = lambda v: (json.dumps(v, indent=1, sort_keys=True) + '\n').encode()


def main(inventory, check):
    manifest = json.loads((ROOT / 'decomp/recovered/project.json').read_bytes())
    data = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    declare.require(witness.sha(data) == manifest['original_sha256'], 'wrong game image')
    native = witness.Image(data)
    code = [s for s in manifest['sections'] if s['name'] == 'CODE'][0]
    delta = code['va'] - code['raw_offset']
    rows = list(csv.DictReader(open(Path(inventory) / 'physical-ranges.csv', encoding='utf-8-sig')))
    starts = [int(r['va_start'], 16) if r['va_start'] else -1 for r in rows]
    order = sorted(range(len(rows)), key=lambda i: starts[i])
    vas = [starts[i] for i in order]

    def unowned(lo, hi):
        i = bisect.bisect_right(vas, lo) - 1
        declare.require(i >= 0, 'inventory gap')
        while i < len(order) and vas[i] < hi:
            r = rows[order[i]]
            if vas[i] + int(r['bytes']) > lo and r['source_availability'] != 'no_accepted_pascal':
                return False
            i += 1
        return True
    reserved = [tuple(x) for x in json.loads((HERE / 'excluded-reservations.json').read_bytes())]
    free = lambda lo, hi: unowned(lo, hi) and not any(a < hi and lo < b for a, b in reserved)
    layers = [l for l in manifest['pascal_layers'] if l.get('origin') == 'recovered_pascal']
    revision = [l for l in layers if l.get('module') == REVISION]
    declare.require(len(revision) == 1, 'revision layer not installed')
    revision = revision[0]
    units = {s['path'].rsplit('/', 1)[-1][:-4].lower() for s in revision['sources'] if s['path'].lower().endswith('.pas')}
    readers = {}
    for layer in layers:
        if layer['module'] == REVISION:
            continue
        for f in layer['functions']:
            if f['unit'].lower() not in units:
                continue
            for p in f['link_proof']['patches']:
                if p['kind'] == 'image_memory' and (layer['module'], f['va']) not in readers.get(p['native_target'], []):
                    readers.setdefault(p['native_target'], []).append((layer['module'], f['va']))
    lo, hi = code['raw_offset'], code['raw_offset'] + code['raw_size']
    wanted = []
    for m in re.finditer(rb'\x11([\x02-\x07])\.', data[lo:hi]):
        k = lo + m.start()
        cell = k - 4 + delta
        if struct.unpack_from('<I', data, k - 4)[0] != cell + 4 or cell not in readers:
            continue
        try:
            fields, size = witness.parse(native, cell)
        except ValueError:
            continue
        declare.require(len(readers[cell]) == 1, 'record read by several kept rows: %#x' % cell)
        module, reader = readers[cell][0]
        tail = reader - (cell + size) if 0 <= reader - (cell + size) < 4 else 0
        if not free(cell, cell + size + tail):
            continue
        rec = dict(cell=cell, layer=module, reader=reader, revision=REVISION)
        for f in revision['functions']:
            gap = cell - (f['va'] + f['size'])
            if 0 < gap < 4 and free(f['va'] + f['size'], cell):
                rec.update(previous=f['va'], head=gap)
        wanted.append(rec)
    records = witness.describe_kept(manifest, native, wanted)
    bounds = sorted(c['file_offset'] for c in manifest['chunks'])
    selection = []
    for r in records:
        for va, role, blob, asm in declare.layout(r):
            a, b = va - delta, va - delta + len(blob)
            cuts = [x for x in bounds[bisect.bisect_right(bounds, a):bisect.bisect_left(bounds, b)]]
            selection.append([a, declare.key(r), role])
            selection += [[x, declare.key(r), '%s+%d' % (role, x - a)] for x in cuts]  # a chunk boundary inside the field
    selection.sort()
    ranges = []
    for r in records:
        a, b = r['cell'] - r['head'], r['cell'] + r['size'] + r['tail']
        if ranges and ranges[-1][1] == a:
            ranges[-1][1] = b
        else:
            ranges.append([a, b])
    declare.require(ranges, 'nothing selected')
    targets = dict(targets=[dict(va=ranges[0][0], ranges=ranges)])
    out = {'records.json': ENC(records), 'selection.json': ENC(selection), 'recovery-targets.json': ENC(targets)}
    summary = dict(records=len(records), bytes=sum(b - a for a, b in ranges),
                   record_bytes=sum(r['size'] for r in records), fill_bytes=sum(r['head'] + r['tail'] for r in records),
                   units=sorted({r['unit'] for r in records}), names=[r['name'] for r in records])
    if check:
        for name, blob in out.items():
            declare.require((HERE / name).read_bytes() == blob, 'discovery differs: ' + name)
    else:
        for name, blob in out.items():
            (HERE / name).write_bytes(blob)
    print(json.dumps(summary))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('inventory')
    ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    main(a.inventory, a.check)
