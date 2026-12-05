"""Select DATA alignment gaps (data-alignment-fill-2-20261204, owner decision Q-DATA9-2).

Usage: python generate.py INVENTORY_DIR   (guarded inventory of the tree)
A candidate is an unowned 1-3 byte DATA row that ends on a four-byte boundary, whose previous and next rows are
source-owned (kind source_owned_data or installed_pascal), outside every excluded reservation, and whose native bytes
equal the DCC32 code fill of its length (the witness in verify.py). Gaps with other bytes (zero padding of linked C
objects, partial objects) stay native. Writes selection.json and recovery-targets.json.
"""
import csv
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))
import physical  # noqa: E402

OWNED = ('source_owned_data', 'installed_pascal')


def owner_record(owner):
    return dict(kind=owner.get('kind'), symbol=owner.get('symbol') or owner.get('name') or '',
                evidence=owner.get('evidence') or (owner.get('proof_sources') or [''])[0])


def main(directory):
    directory = Path(directory)
    ranges = list(csv.DictReader(open(directory / 'physical-ranges.csv', encoding='utf-8-sig')))
    owners = json.loads((directory / 'owners.json').read_bytes())
    exe = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    reserved = [tuple(r) for r in json.loads((HERE / 'excluded-reservations.json').read_bytes())]
    picked, skipped = [], 0
    for i in range(1, len(ranges) - 1):
        r = ranges[i]
        if r['section'] != 'DATA' or r['source_availability'] != 'no_accepted_pascal':
            continue
        a, b = int(r['file_start'], 16), int(r['file_end'], 16)
        va = int(r['va_start'], 16)
        if not 1 <= b - a <= 3 or (va + b - a) % 4:
            continue
        if any(x < va + b - a and va < y for x, y in reserved):
            continue
        p, n = owners[int(ranges[i - 1]['owner_id'])], owners[int(ranges[i + 1]['owner_id'])]
        if p.get('kind') not in OWNED or n.get('kind') not in OWNED:
            continue
        if ranges[i - 1]['section'] != 'DATA' or ranges[i + 1]['section'] != 'DATA':
            continue
        if exe[a:b] != physical.fill(b - a):
            skipped += b - a
            continue
        picked.append(dict(file_offset=a, va=va, size=b - a, prev=owner_record(p), next=owner_record(n)))
    (HERE / 'selection.json').write_bytes((json.dumps(picked, indent=1) + '\n').encode())
    spans = [[g['va'], g['va'] + g['size']] for g in picked]
    (HERE / 'recovery-targets.json').write_bytes((json.dumps(dict(targets=[dict(va=spans[0][0], ranges=spans)] if spans else []),
                                                             separators=(',', ':')) + '\n').encode())
    print(json.dumps(dict(gaps=len(picked), bytes=sum(g['size'] for g in picked), skipped_bytes=skipped)))


if __name__ == '__main__':
    main(sys.argv[1])
