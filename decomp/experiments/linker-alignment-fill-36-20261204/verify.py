"""Check the declared neighbours of the thirty-sixth batch against a physical inventory.

Usage: python verify.py INVENTORY_DIR  (inventory.py --output INVENTORY_DIR on the installed tree)
Each fill must be owned by this batch, and the ranges right before and after it must be owned
by source routes of the declared kinds: `code` = installed Pascal, `struct` = assembly
producers, `string` = other source data producers.
"""
import bisect
import csv
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent

# batch 36 (wave 13 FILLS3, 2026-12-05): the InitWideStrings table that DCC32 emits in CODE after a unit's last routine
# (`<unit>.<name>.init_table`, compiled-wide-literal-pools-2) is a compiler structure aligned like a procedure: the
# producer's own DCC32 derive reproduces `8B C0` before the _Unit354 table at 0x848566 (CWLP-2, WSTR). Such an owner is
# `struct` (code fill), like the /asm/ class structures.
TABLE_EVIDENCE = ('decomp/experiments/compiled-wide-literal-pools-2-20261205/proof.json',)


def init_table(owner):
    return (owner.get('kind') == 'source_owned_data' and owner.get('evidence') in TABLE_EVIDENCE
            and (owner.get('symbol') or '').endswith('.init_table'))


def kind(owner):
    if init_table(owner):
        return 'struct'
    if owner.get('kind') == 'installed_pascal':
        return 'code'
    if owner.get('kind') != 'source_owned_data':
        return None
    source = owner.get('source') or ''
    return 'struct' if '/asm/' in source or source.startswith('asm/') else 'string'


def main(directory):
    directory = Path(directory)
    ranges = list(csv.DictReader(open(directory / 'physical-ranges.csv', encoding='utf-8-sig')))
    owners = json.loads((directory / 'owners.json').read_bytes())
    starts = [int(r['file_start'], 16) for r in ranges]
    additions = json.loads((HERE / 'additions.json').read_bytes())
    bad = total = 0
    for entry in additions['chunks']:
        for fill in entry['fills']:
            total += 1
            at = entry['file_offset'] + fill['offset']
            i = bisect.bisect_right(starts, at) - 1
            own = owners[int(ranges[i]['owner_id'])]
            ok = (int(ranges[i]['file_start'], 16) == at and int(ranges[i]['file_end'], 16) == at + fill['size']
                  and 'alignment fill' in (own.get('symbol') or ''))
            ok = ok and kind(owners[int(ranges[i - 1]['owner_id'])]) == fill['prev']
            ok = ok and kind(owners[int(ranges[i + 1]['owner_id'])]) == fill['next']
            bad += not ok
    print(json.dumps(dict(fills=total, failing=bad)))
    if bad:
        raise SystemExit(1)


if __name__ == '__main__':
    main(sys.argv[1])
