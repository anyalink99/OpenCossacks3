"""Check the declared neighbours of the thirty-third batch against a physical inventory.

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

# batch 33 (wave 13 FILLS3, coordinator Q-FILLS3-1 2026-12-05): an interface thunk (`VMT.<class>@<va>.thunk_lead`, emitted
# by the interface-thunk-witness producers) is executable code placed by the linker like a procedure, so the gap before it
# carries the Delphi code fill: such an owner is `code`.
THUNK_EVIDENCE = (
    'decomp/experiments/interface-thunk-witness-20261204/proof.json',
    'decomp/experiments/interface-thunk-witness-2-20261204/proof.json',
    'decomp/experiments/interface-thunk-witness-3-20261204/proof.json',
)


def thunk(owner):
    return (owner.get('kind') == 'source_owned_data' and owner.get('evidence') in THUNK_EVIDENCE
            and (owner.get('symbol') or '').endswith('.thunk_lead'))


def kind(owner):
    if thunk(owner):
        return 'code'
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
