"""Check the data words of the fourth relocation selection against a physical inventory.

Usage: python verify.py INVENTORY_DIR
INVENTORY_DIR holds physical-ranges.csv from
decomp/experiments/native-index-audit-20261116/physical/inventory.py --output INVENTORY_DIR.
Each data word must relocate a four-byte field that lies wholly inside one range built by a
source data route (`source_owned_data`), and the word itself must be owned by this step.
"""
import bisect
import csv
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent


def main(directory):
    rows = list(csv.DictReader(open(Path(directory) / 'physical-ranges.csv', encoding='utf-8-sig')))
    spans = [(int(r['file_start'], 16), int(r['file_end'], 16), r) for r in rows]
    starts = [s for s, _, _ in spans]
    manifest = json.loads((HERE.parents[2] / 'decomp/recovered/project.json').read_bytes())
    sections = [(s['va'], s['va'] + s['virtual_size'], s['raw_offset']) for s in manifest['sections']]
    data = json.loads((HERE / 'data-selection.json').read_bytes())
    bad = 0
    for word, field in data:
        offset = [raw + field - va for va, end, raw in sections if va <= field < end][0]
        lo, hi, row = spans[bisect.bisect_right(starts, offset) - 1]
        wlo, whi, wrow = spans[bisect.bisect_right(starts, word) - 1]
        if not (row['source_availability'] == 'source_owned_data' and lo <= offset and offset + 4 <= hi
                and wrow['source_availability'] == 'source_owned_data'):
            bad += 1
    print(json.dumps(dict(data_words=len(data), failing=bad)))
    if bad:
        raise SystemExit(1)


if __name__ == '__main__':
    main(sys.argv[1])
