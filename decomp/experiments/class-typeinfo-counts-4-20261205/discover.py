"""Version 4 (class-typeinfo-counts-4-20261205, wave 13 PROP): select the unowned PropInfo NameIndex words of every
declared, placed class whose chain reaches a declared root (version 3 declaration list read in place). Placement and
value come from the declarations (declare.name_index_offsets / declare.name_indices); the native bytes are only
compared afterwards, and any difference is reported (expected: none).

Usage: python discover.py INVENTORY_DIR [--check]
A word is selected only when its bytes are unowned in the inventory, lie inside one opaque read of the current mixed
assembly and outside every reservation of excluded-reservations.json.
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
import declare  # noqa: E402

OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$', re.M)


def read(path):
    return (ROOT / path).read_bytes()


def main(directory, check):
    directory = Path(directory)
    ranges = list(csv.DictReader(open(directory / 'physical-ranges.csv', encoding='utf-8-sig')))
    rstart = [int(r['file_start'], 16) for r in ranges]
    exe = read('decomp/game/cossacks.exe')
    manifest = json.loads(read('decomp/recovered/project.json'))
    if any(c['source'].startswith('class_typeinfo_counts_33/') for c in manifest['chunks']):  # version 4 peels itself only
        import physical
        manifest = physical.prior_manifest(read, manifest)
    types, place, kinds = declare.load(read, EXP)
    code = [s for s in manifest['sections'] if s.get('name') == 'CODE'][0]
    delta = code['va'] - code['raw_offset'] if 'raw_offset' in code else None
    reads = []
    for chunk in manifest['chunks']:
        text = read('decomp/recovered/' + chunk['source'])
        reads.extend((int(m.group(2), 16), int(m.group(2), 16) + int(m.group(3), 16)) for m in OPAQUE.finditer(text))
    reads.sort()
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
        if j < 0 or not reads[j][0] <= off and off + size <= reads[j][1]:
            return False
        va = off + delta
        k = bisect_right(vstarts, va + size) - 1
        return not any(x < va + size and va < y for x, y in reserved[max(0, k - 2):k + 1])

    candidates, excluded = [], {}
    for key, t in sorted(types.items()):
        if t.get('kind') != 'tkClass' or key not in place or not declare.names(t):
            continue
        if declare.chain(types, key) is None:
            excluded['undeclared_root'] = excluded.get('undeclared_root', 0) + 1
            continue
        for prop, off in declare.name_index_offsets(types, place, key, delta).items():
            if free(off, 2):
                candidates.append([off, key, 'name_index', prop])
    candidates.sort()
    computed = declare.fields(read, EXP, candidates, delta)
    selection, mismatch = [], []
    for (off, key, role, prop), (o2, symbol, r2, data, asm) in zip(candidates, computed):
        assert off == o2 and role == r2
        if exe[off:off + len(data)] == data:
            selection.append([off, key, role, prop])
        else:
            mismatch.append([off, key, role, prop, data.hex(), exe[off:off + len(data)].hex()])
    spans = []
    for off, key, role, prop in selection:
        size = len(next(f[3] for f in computed if f[0] == off))
        a = off + delta
        if spans and spans[-1][1] == a:
            spans[-1][1] = a + size
        else:
            spans.append([a, a + size])
    outputs = {HERE / 'selection.json': (json.dumps(selection, indent=1) + '\n').encode(),
               HERE / 'recovery-targets.json': (json.dumps(dict(targets=[dict(va=spans[0][0], ranges=spans)]), separators=(',', ':')) + '\n').encode()}
    for path, data in outputs.items():
        if check:
            if path.read_bytes() != data:
                raise SystemExit('Different ' + path.name)
        else:
            path.write_bytes(data)
    roles = {}
    for off, key, role, prop in selection:
        size = len(next(f[3] for f in computed if f[0] == off))
        roles[role] = roles.get(role, 0) + size
    print(json.dumps(dict(fields=len(selection), bytes=sum(roles.values()), roles=roles, excluded_classes=excluded,
                          mismatch=mismatch[:10], mismatches=len(mismatch))))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('inventory')
    ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    main(a.inventory, a.check)
