"""class-reflection-tables-2-20261205: select the class-table pointer and class-table count words of every class whose
published-field table class-reflection-tables-20261124 owns completely (declare.tables). Values and placements come from
the accepted rows and the catalogue; the native bytes are only compared afterwards (expected: no mismatch).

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
sys.path.insert(0, str(HERE))
import declare  # noqa: E402

OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$', re.M)
PREFIX = 'class_reflection_tables_2/'


def read(path):
    return (ROOT / path).read_bytes()


def main(directory, check):
    directory = Path(directory)
    ranges = list(csv.DictReader(open(directory / 'physical-ranges.csv', encoding='utf-8-sig')))
    rstart = [int(r['file_start'], 16) for r in ranges]
    exe = read('decomp/game/cossacks.exe')
    manifest = json.loads(read('decomp/recovered/project.json'))
    if any(c['source'].startswith(PREFIX) for c in manifest['chunks']):  # peels itself only
        import physical
        manifest = physical.prior_manifest(read, manifest)
    code = [s for s in manifest['sections'] if s.get('name') == 'CODE'][0]
    delta = code['va'] - code['raw_offset']
    reads = []
    for chunk in manifest['chunks']:
        text = read('decomp/recovered/' + chunk['source'])
        reads.extend((int(m.group(2), 16), int(m.group(2), 16) + int(m.group(3), 16)) for m in OPAQUE.finditer(text))
    reads.sort()
    ostarts = [a for a, _ in reads]
    reserved = sorted(tuple(r) for r in json.loads((HERE / 'excluded-reservations.json').read_bytes()))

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
        return not any(x < va + size and va < y for x, y in reserved)

    candidates = []
    for vmt, t in sorted(declare.tables(read, delta).items()):
        for role, off, size in (('class-table-pointer', t['field_table'] + 2 - delta, 4),
                                ('class-table-count', t['class_table'] - delta, 2)):
            if free(off, size):
                candidates.append([off, vmt, role])
    candidates.sort()
    computed = declare.fields(read, candidates, delta)
    selection, mismatch = [], []
    for row, (o2, symbol, r2, data, asm) in zip(candidates, computed):
        if exe[row[0]:row[0] + len(data)] == data:
            selection.append(row)
        else:
            mismatch.append(row + [data.hex(), exe[row[0]:row[0] + len(data)].hex()])
    sizes = {o: len(d) for o, _, _, d, _ in computed}
    spans, roles = [], {}
    for off, vmt, role in selection:
        a = off + delta
        roles[role] = roles.get(role, 0) + sizes[off]
        if spans and spans[-1][1] == a:
            spans[-1][1] = a + sizes[off]
        else:
            spans.append([a, a + sizes[off]])
    outputs = {HERE / 'selection.json': (json.dumps(selection, indent=1) + '\n').encode(),
               HERE / 'recovery-targets.json': (json.dumps(dict(targets=[dict(va=spans[0][0], ranges=spans)]), separators=(',', ':')) + '\n').encode()}
    for path, data in outputs.items():
        if check:
            if path.read_bytes() != data:
                raise SystemExit('Different ' + path.name)
        else:
            path.write_bytes(data)
    print(json.dumps(dict(fields=len(selection), bytes=sum(roles.values()), roles=roles, mismatches=len(mismatch), mismatch=mismatch[:10])))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('inventory')
    ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    main(a.inventory, a.check)
