"""Literal-pool tail fill: witness, rule, native and inventory checks, then the accepted chunk replay.

python verify.py [--install]      fixture witness + rule + poisoned replay of every affected chunk
python verify.py --inventory DIR  declared neighbours against a physical inventory of the installed tree

1. witness.py compiles the pinned DCC32 fixture: zero tails of 1, 2 and 3 bytes after literal pools,
   code fill after code.
2. rule.py re-derives each gap from the manifest (shape, following installed routine, reader routine
   immediately before, pool binding at the round-DLL distance); the emitted bytes are bytes(size).
3. The accepted editor-type-declarations verifier inverts every selected byte in opaque.bin,
   reassembles each affected chunk with the pinned NASM and requires the native chunk; --install writes
   the chunks under decomp/recovered/literal_pool_fill_4_31/, the manifest rows, proof.json and packs.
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
        prev = owners[int(ranges[i - 1]['owner_id'])]
        nxt = ranges[i + 1]
        ok = (int(ranges[i]['file_start'], 16) == s['file_offset'] and int(ranges[i]['file_end'], 16) == s['file_offset'] + s['size']
              and 'literal-pool tail fill' in (own.get('symbol') or '')
              and prev.get('kind') == 'source_owned_data' and prev.get('va') == s['prev'] and prev['va'] + prev['size'] == s['va']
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
