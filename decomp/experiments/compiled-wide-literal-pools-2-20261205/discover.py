"""Select the WideString literals and init tables of the two WordDelimiters variables (derive.py) where unowned.

Usage: python discover.py INVENTORY_DIR [--check]
Each piece must lie in the run of unowned bytes (physical-ranges.csv: no_accepted_pascal) inside one opaque read of
its chunk, outside excluded-reservations.json, and its compiled value must equal the native bytes. Writes
selection.json (rows: file offset, symbol, role, width, ['raw', hex], layer, function, compiled address) and
recovery-targets.json.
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
import derive  # noqa: E402

OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$', re.M)
PREFIX = 'compiled_wide_literal_pools_2_31/'


def read(path):
    return (ROOT / path).read_bytes()


def manifest_view():
    manifest = json.loads(read('decomp/recovered/project.json'))
    if any(c['source'].startswith(PREFIX) for c in manifest['chunks']):
        sys.path.insert(0, str(HERE))
        import physical
        manifest = physical.prior_manifest(read, manifest)
    return manifest


def selection_rows(manifest, free=None):
    exe = read('decomp/game/cossacks.exe')
    code = [s for s in manifest['sections'] if s['name'] == 'CODE'][0]
    delta = code['va'] - code['raw_offset']
    rows, info = derive.pieces(manifest)
    out = []
    for va, symbol, role, compiled, value in rows:
        off = va - delta
        if exe[off:off + len(value)] != value:
            raise SystemExit('Compiled piece differs from native: ' + symbol)
        out.append([off, symbol, role, len(value), ['raw', value.hex()], info['layer'], symbol, compiled])
    return out, delta


def main(directory, check):
    manifest = manifest_view()
    rows, delta = selection_rows(manifest)
    free = {}
    ranges = list(csv.DictReader(open(Path(directory) / 'physical-ranges.csv', encoding='utf-8-sig')))
    free = [(int(r['file_start'], 16), int(r['file_end'], 16)) for r in ranges if r['source_availability'] == 'no_accepted_pascal']
    fstarts = [a for a, _ in free]
    reads = sorted((int(m.group(2), 16), int(m.group(2), 16) + int(m.group(3), 16))
                   for c in manifest['chunks'] for m in OPAQUE.finditer(read('decomp/recovered/' + c['source'])))
    ostarts = [a for a, _ in reads]
    reserved = json.loads((HERE / 'excluded-reservations.json').read_bytes())
    selection = []
    for row in rows:
        a, b = row[0], row[0] + row[3]
        k = bisect_right(fstarts, a) - 1
        unowned = k >= 0 and free[k][0] <= a and b <= free[k][1]
        j = bisect_right(ostarts, a) - 1
        inside = j >= 0 and reads[j][0] <= a and b <= reads[j][1]
        clear = not any(x < b + delta and a + delta < y for x, y in reserved)
        print(row[1], hex(a + delta), row[3], 'unowned' if unowned else 'OWNED', 'opaque' if inside else 'NOT-OPAQUE', flush=True)
        if unowned and inside and clear:
            selection.append(row)
    spans = []
    for row in sorted(selection):
        a = row[0] + delta
        if spans and spans[-1][1] == a:
            spans[-1][1] = a + row[3]
        else:
            spans.append([a, a + row[3]])
    outputs = {HERE / 'selection.json': (json.dumps(sorted(selection), indent=0) + '\n').encode(),
               HERE / 'recovery-targets.json': (json.dumps(dict(targets=[dict(va=s[0], ranges=[s]) for s in spans]),
                                                           separators=(',', ':')) + '\n').encode()}
    for path, value in outputs.items():
        if check:
            if path.read_bytes() != value:
                raise SystemExit('Different ' + path.name)
        else:
            path.write_bytes(value)
    print(json.dumps(dict(pieces=len(selection), bytes=sum(r[3] for r in selection))))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('inventory')
    ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    main(a.inventory, a.check)
