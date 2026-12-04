"""Version 3 (class-typeinfo-counts-3-20261204, Q-TINFO-2): select the unowned PropCount (total_count) of every declared,
placed class whose chain reaches a declared root, including chains that redeclare an inherited published name (version 2
excluded them) and chains completed by the four VCL ancestors of types-v3.json; the value is the number of distinct
published names of the chain (declare.distinct_count, equal to version 2's sum without a redeclaration).

Version 2: Select TypeInfo PropCount / ParentInfo fields that the v2 declaration list makes derivable.

Usage: python discover.py INVENTORY_DIR [--check]
For every declared, placed class (predecessor lists + types-v2.json): the tkClass record starts at the
self cell + 4: kind, name, ClassType, ParentInfo, PropCount, UnitName, PropData count. Selected roles:
`total_count` (PropCount = own published + ancestor PropCount, needs a declared root and no redeclared
property) and `parent` (ParentInfo = ancestor self cell, needs a placed ancestor), plus every model role
of the newly declared TObject record. A field is selected only when its bytes are unowned in the
inventory, lie inside one opaque read of the current mixed assembly and outside every active claim.
The value is computed by the accepted model (model.py) from the declarations; the native bytes are only
compared afterwards, and any difference is reported (expected: none).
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
    if any(c['source'].startswith('class_typeinfo_counts_32/') for c in manifest['chunks']):  # version 3 peels itself only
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
        if t.get('kind') != 'tkClass' or key not in place:
            continue
        ancestors = declare.chain(types, key)
        if ancestors is None:
            excluded['undeclared_root'] = excluded.get('undeclared_root', 0) + 1
            continue
        r = place[key]['cell'] + 4 - delta
        n, u = len(t['name']), len(t['unit'])
        layout = dict(self=(r - 4, 4), kind=(r, 1), name=(r + 1, 1 + n), vmt=(r + 2 + n, 4), parent=(r + 6 + n, 4),
                      total_count=(r + 10 + n, 2), unit=(r + 12 + n, 1 + u), own_count=(r + 13 + n + u, 2))
        roles = ['total_count']
        for role in roles:
            if role == 'parent' and t.get('ancestor') and t['ancestor'] not in place:
                continue
            off, size = layout[role]
            if free(off, size):
                candidates.append([off, key, role])
    candidates.sort()
    computed = declare.fields(read, EXP, candidates)
    selection, mismatch = [], []
    for (off, key, role), (o2, symbol, r2, data, asm) in zip(candidates, computed):
        assert off == o2 and role == r2
        if exe[off:off + len(data)] == data:
            selection.append([off, key, role])
        else:
            mismatch.append([off, key, role, data.hex(), exe[off:off + len(data)].hex()])
    spans = []
    for off, key, role in selection:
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
    for off, key, role in selection:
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
