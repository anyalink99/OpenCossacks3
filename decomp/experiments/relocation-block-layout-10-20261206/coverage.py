"""Recount both relocation batches against the frozen, pre-install physical inventory."""
import bisect
import csv
import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
WORDS = HERE.parent / 'owned-field-relocations-19-20261206'


def read(path):
    return json.loads(path.read_bytes())


def recount(csv_path):
    base = read(HERE.parent / 'stock-tables-20261206/inventory-check.json')
    if hashlib.sha256(csv_path.read_bytes()).hexdigest() != base['physical_ranges_sha256']:
        raise ValueError('Different base inventory')
    sections = read(ROOT / 'decomp/recovered/project-manifest/base.json')['sections']
    reloc, = [s for s in sections if s['name'] == '.reloc']
    offsets = []
    for batch in (WORDS, HERE):
        target, = read(batch / 'recovery-targets.json')['targets']
        positions = [reloc['raw_offset'] + va - reloc['va']
                     for lo, hi in target['ranges'] for va in range(lo, hi)]
        if len(positions) != read(batch / 'proof.json')['physical_bytes']:
            raise ValueError('Proof size differs in ' + batch.name)
        offsets.extend(positions)
    if len(set(offsets)) != len(offsets):
        raise ValueError('Overlapping bytes')
    offsets.sort()
    limit = base['file_size']
    previous = located = 0
    with csv_path.open(encoding='utf-8', newline='') as stream:
        for r in csv.DictReader(stream):
            lo, hi = (int(r[k], 16) for k in ('file_start', 'file_end'))
            new = bisect.bisect_left(offsets, hi) - bisect.bisect_left(offsets, lo)
            owned = r['source_availability'] in ('installed_pascal', 'source_owned_data')
            if new and (owned or r['section'] != '.reloc' or hi > limit):
                raise ValueError('Invalid ownership gain')
            located += new
            if owned:
                previous += max(0, min(limit, hi) - lo)
    if previous != base['source_bytes_in_primary'] or located != len(offsets):
        raise ValueError('Inventory totals differ')
    return dict(base_revision=base['revision'], prior_primary_bytes=previous,
                unique_new_primary_bytes=located, source_bytes_in_primary=previous + located,
                primary_size=limit, bytes_to_99_95_percent=(9995 * limit + 9999) // 10000 - previous - located)


if __name__ == '__main__':
    result = recount(Path(sys.argv[1]))
    if result != read(HERE / 'coverage.json'):
        raise ValueError('Frozen coverage differs')
    print(json.dumps(result))
