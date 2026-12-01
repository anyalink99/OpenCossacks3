"""Code fill between installed routines (emitted): witness, rule, native and inventory checks, accepted replay.

python verify.py [--install]      fixture witness + rule + poisoned replay of every affected chunk
python verify.py --inventory DIR  both neighbours against a physical inventory of the installed tree

1. witness.py compiles the pinned DCC32 fixture: code fill of 1, 2 and 3 bytes between routines.
2. rule.py re-derives each gap from the manifest (shape, installed routine ending at the gap, installed
   routine starting after it); the emitted bytes are the code fill of that length.
3. The accepted editor-type-declarations verifier inverts every selected byte in opaque.bin,
   reassembles each affected chunk with the pinned NASM and requires the native chunk; --install writes
   the chunks under decomp/recovered/alignment_fill_emitted_31/, the manifest rows, proof.json and packs.
"""
import argparse
import bisect
import csv
import json
import sys
from unittest.mock import patch

import physical
import witness


def inventory_check(directory):
    from pathlib import Path
    directory = Path(directory)
    ranges = list(csv.DictReader(open(directory / 'physical-ranges.csv', encoding='utf-8-sig')))
    owners = json.loads((directory / 'owners.json').read_bytes())
    starts = [int(r['file_start'], 16) for r in ranges]
    selection = json.loads((physical.HERE / 'selection.json').read_bytes())
    bad = []
    for s in selection:
        i = bisect.bisect_right(starts, s['file_offset']) - 1
        own = owners[int(ranges[i]['owner_id'])]
        prev, nxt = ranges[i - 1], ranges[i + 1]
        ok = (int(ranges[i]['file_start'], 16) == s['file_offset']
              and int(ranges[i]['file_end'], 16) == s['file_offset'] + s['size']
              and 'code fill between installed routines' in (own.get('symbol') or '')
              and prev['source_availability'] == 'installed_pascal'
              and int(prev['va_start'], 16) + int(prev['bytes']) == s['va']
              and nxt['source_availability'] == 'installed_pascal' and int(nxt['va_start'], 16) == s['next'])
        if not ok:
            bad.append(s['va'])
    print(json.dumps(dict(gaps=len(selection), failing=len(bad), first=[hex(v) for v in bad[:5]])))
    if bad:
        raise SystemExit(1)


def main(install):
    p = physical.producer
    p.pins(p.read)
    fixture = witness.check(p.ROOT / 'decomp/recovered/tools/Delphi7')
    with patch.dict(sys.modules, {'producer': p, 'physical': physical}):
        verifier = physical.load('verify')
    verifier.main(install)
    print(json.dumps(dict(witness=fixture)))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--inventory')
    args = parser.parse_args()
    if args.inventory:
        inventory_check(args.inventory)
    else:
        main(args.install)
