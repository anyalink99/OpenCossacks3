"""Select the unowned fields of the System unit's built-in TypeInfo records reproduced by the witness compile.

Usage: python discover.py INVENTORY_DIR [--check]
A field is selected when its bytes are unowned in the inventory, inside one opaque read, outside every excluded
reservation and every build-route producer (routes.py), and its model (witness.py) encodes to the image bytes.
Writes selection.json, placements.json, pairings.json, system-layer.json, recovery-targets.json.
"""
import argparse
from bisect import bisect_right
import csv
import json
from pathlib import Path
import re
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))
import witness  # noqa: E402
from routes import route_producers  # noqa: E402

dsc = witness.dsc
PREFIX = 'system_builtin_typeinfo_31/'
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


def main(directory, check):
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
    reserved += [(va, va + n) for va, n, _ in route_producers(manifest)]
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

    settings = witness.system_layer(manifest)
    native = dsc.Image(exe)
    compiled = dsc.Image(witness.compile_witness(settings))
    rows, placements, pairings, refused = witness.derive(native, compiled)
    selection, mismatch = [], []
    for va, symbol, role, width, m in rows:
        off = native.off(va, width)
        if not usable(off, width):
            continue
        data, asm = dsc.encode(m, {k: v['cell'] for k, v in placements.items()}, width)
        (selection if exe[off:off + width] == data else mismatch).append([off, symbol, role, width, m])
    selection.sort()
    used = {r[4][1] for r in selection if r[4][0] in ('self', 'ref')}
    placements = {k: v for k, v in sorted(placements.items()) if k in used}
    keys = {r[1].rsplit('.', 1)[0] for r in selection}
    spans = []
    for off, symbol, role, width, m in selection:
        a = off + delta
        if spans and spans[-1][1] == a:
            spans[-1][1] = a + width
        else:
            spans.append([a, a + width])
    outputs = {HERE / 'selection.json': (json.dumps(selection, indent=0) + '\n').encode(),
               HERE / 'placements.json': dumps(placements),
               HERE / 'pairings.json': dumps(pairings),
               HERE / 'system-layer.json': dumps(settings),
               HERE / 'recovery-targets.json': (json.dumps(dict(targets=[dict(va=spans[0][0], ranges=spans)]),
                                                           separators=(',', ':')) + '\n').encode()}
    for path, data in outputs.items():
        if check:
            if path.read_bytes() != data:
                raise SystemExit('Different ' + path.name)
        else:
            path.write_bytes(data)
    print(json.dumps(dict(records=len(pairings), fields=len(selection), bytes=sum(r[3] for r in selection),
                          refused=refused, mismatches=[r[1] for r in mismatch])))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('inventory')
    ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    main(a.inventory, a.check)
