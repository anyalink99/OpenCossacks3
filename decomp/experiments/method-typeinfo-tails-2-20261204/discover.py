"""Select the tkMethod tail fields of the declared signatures that are unowned and placeable.

Usage: python discover.py INVENTORY_DIR [--check]
Fields come from declare.resolved (declarations only). A field is selected when its bytes are unowned in the
inventory, inside one opaque read and outside every active claim; the computed value is then compared with the
image and any difference reported (expected: none). Writes selection.json and recovery-targets.json.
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
EXP = HERE.relative_to(ROOT).as_posix() + '/'
sys.path.insert(0, str(HERE))
import declare  # noqa: E402  (version 2)

OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$', re.M)


def read(path):
    return (ROOT / path).read_bytes()


def main(directory, check):
    directory = Path(directory)
    ranges = list(csv.DictReader(open(directory / 'physical-ranges.csv', encoding='utf-8-sig')))
    rstart = [int(r['file_start'], 16) for r in ranges]
    exe = read('decomp/game/cossacks.exe')
    manifest = json.loads(read('decomp/recovered/project.json'))
    if any(c['source'].startswith('method_typeinfo_tails_32/') for c in manifest['chunks']):
        import physical
        manifest = physical.prior_manifest(read, manifest)
    code = [s for s in manifest['sections'] if s['name'] == 'CODE'][0]
    delta = code['va'] - code['raw_offset']
    reads = sorted((int(m.group(2), 16), int(m.group(2), 16) + int(m.group(3), 16))
                   for c in manifest['chunks'] for m in OPAQUE.finditer(read('decomp/recovered/' + c['source'])))
    ostarts = [a for a, _ in reads]
    reserved = sorted(tuple(r) for r in json.loads((HERE / 'excluded-reservations.json').read_bytes()))
    vstarts = [a for a, _ in reserved]

    def free(off, size):
        i = bisect_right(rstart, off) - 1
        while i < len(ranges) and rstart[i] < off + size:
            if ranges[i]['source_availability'] != 'no_accepted_pascal':
                return False
            i += 1
        j = bisect_right(ostarts, off) - 1
        if j < 0 or not (reads[j][0] <= off and off + size <= reads[j][1]):
            return False
        va = off + delta
        k = bisect_right(vstarts, va + size) - 1
        return not any(x < va + size and va < y for x, y in reserved[max(0, k - 2):k + 1])

    rows, unresolved = declare.resolved(read, EXP)
    candidates = sorted([off, key, role] for off, key, role, cell in rows
                        if free(off, 1 if role == 'calling_convention' else 4))
    computed = declare.fields(read, EXP, candidates)
    selection, mismatch = [], []
    for row, (off, symbol, role, data, asm) in zip(candidates, computed):
        (selection if exe[off:off + len(data)] == data else mismatch).append(row)
    sizes = {tuple(r): (1 if r[2] == 'calling_convention' else 4) for r in selection}
    spans = []
    for off, key, role in selection:
        a = off + delta
        if spans and spans[-1][1] == a:
            spans[-1][1] = a + sizes[(off, key, role)]
        else:
            spans.append([a, a + sizes[(off, key, role)]])
    outputs = {HERE / 'selection.json': (json.dumps(selection, indent=1) + '\n').encode(),
               HERE / 'recovery-targets.json': (json.dumps(dict(targets=[dict(va=spans[0][0], ranges=spans)]),
                                                           separators=(',', ':')) + '\n').encode()}
    for path, data in outputs.items():
        if check:
            if path.read_bytes() != data:
                raise SystemExit('Different ' + path.name)
        else:
            path.write_bytes(data)
    print(json.dumps(dict(fields=len(selection), bytes=sum(sizes.values()), methods=len({r[1] for r in selection}),
                          unresolved=unresolved, mismatches=mismatch)))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('inventory')
    ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    main(a.inventory, a.check)
