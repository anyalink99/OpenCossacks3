"""Select the unowned anonymous dynamic-array TypeInfo records that a witness layer reproduces (v2).

v2 (anonymous-dynarray-typeinfo-2-20261130): witness layers game-template-bodies-XTerrainDataLite-20261130 and
game-template-bodies-OSWZipFile-20261130 (source revisions with the real unit names), and
element records: when a selected record's native elType names an anonymous dynamic-array record that is unowned
and free and ends right before it, that record is selected with `outer` (witness.py), with the fill between.

python discover.py INVENTORY_DIR [--check]

INVENTORY_DIR holds physical-ranges.csv of a fresh guarded inventory (source-revision-views-20261130/inventory.py).
A record is selected when
* it is a tkDynArray record with an anonymous name `.NN` in CODE (self cell holds the record address);
* a row of one of the witness layers (LAYERS) reads its self cell (link-proof patch); the code fill up to the
  reader is included when the reader starts right after the record;
* every byte of the record and of the code fill to the reader is unowned (no_accepted_pascal), and outside
  excluded-reservations.json (active claims of other actors);
* witness.describe reproduces it from the fresh compile.
The code fill before the record is added when it follows a row of the same layer and is unowned too.
Writes records.json, selection.json and recovery-targets.json (or compares them with --check).
"""
import argparse, bisect, csv, json, re, struct, sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))
import declare, witness

LAYERS = (
    'game-template-bodies-XTerrainDataLite-20261130',  # source revision: TXTerrainDataLite in its real unit
    'game-template-bodies-OSWZipFile-20261130',  # source revision: TZipFile.AddFile in its real unit OSWZipFile
)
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
    layers = [l for l in manifest['pascal_layers'] if l.get('module') in LAYERS]
    declare.require(len(layers) == len(LAYERS), 'witness layer not installed')
    readers = {}
    for layer in sorted(layers, key=lambda l: LAYERS.index(l['module'])):
        for f in layer['functions']:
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
        # the routine right after the record declares it; otherwise the first reader in LAYERS order
        near = [x for x in readers[cell] if 0 <= x[1] - (cell + size) < 4]
        module, reader = (near or readers[cell])[0]
        tail = reader - (cell + size) if near else 0
        if not free(cell, cell + size + tail):
            continue
        rec = dict(cell=cell, layer=module, reader=reader)
        layer = next(l for l in layers if l['module'] == module)
        for f in layer['functions']:
            gap = cell - (f['va'] + f['size'])
            if 0 < gap < 4 and free(f['va'] + f['size'], cell):
                rec.update(previous=f['va'], head=gap)
        wanted.append(rec)
    for rec in list(wanted):  # v2: element records of the selected records
        inner = witness.parse(native, rec['cell'])[0]['eltype']
        if not inner or any(x['cell'] == inner for x in wanted):
            continue
        try:
            fields, size = witness.parse(native, inner)
        except ValueError:
            continue  # a named element record (v1 binding)
        if 0 <= rec['cell'] - (inner + size) < 4 and free(inner, rec['cell']):
            wanted.append(dict(cell=inner, layer=rec['layer'], reader=rec['reader'], outer=rec['cell']))
    wanted.sort(key=lambda x: x['cell'])
    records = witness.describe(manifest, native, wanted)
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
    targets = dict(targets=[dict(va=ranges[0][0], ranges=ranges)])
    out = {'records.json': ENC(records), 'selection.json': ENC(selection), 'recovery-targets.json': ENC(targets)}
    summary = dict(records=len(records), bytes=sum(b - a for a, b in ranges),
                   record_bytes=sum(r['size'] for r in records), fill_bytes=sum(r['head'] + r['tail'] for r in records),
                   units=sorted({r['unit'] for r in records}))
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
