"""Declared-kind alignment fill through the emitted route: witness, rule, native and inventory checks, accepted chunk replay.

python verify.py [--install]      DCC32 witness + rule + poisoned replay of every affected chunk (+ install)
python verify.py --inventory DIR  declared neighbours against a physical inventory of the installed tree

1. witness.py compiles two fresh DCC32 fixtures: zero fill between a procedure's code and its first pool constant and
   between pool constants; code fill between a TypeInfo record and a VMT and between the class name and a method.
2. rule.py re-derives each gap from the manifest (shape, declared kinds, an installed procedure starts at the gap end
   exactly when the following kind is code, outside installed code); the bytes are zero before `string`, else code fill.
3. The accepted editor-type-declarations verifier inverts every selected byte in opaque.bin, reassembles each
   affected chunk with the pinned NASM and requires the native chunk; --install writes the chunks under
   decomp/recovered/alignment_fill_declared_emitted_2_31/, the manifest rows, proof.json and packs.
4. --inventory: each gap is owned by this batch, the preceding and following items have the declared kinds
   (typed.kind), the following item starts at the gap end and does not open a type-information record.
"""
import argparse
import bisect
import csv
import json
import sys
from unittest.mock import patch

import physical
import typed
import witness


def inventory_check(directory):
    from pathlib import Path
    directory = Path(directory)
    with open(directory / 'physical-ranges.csv', encoding='utf-8-sig') as f:
        ranges = list(csv.DictReader(f))
    owners = json.loads((directory / 'owners.json').read_bytes())
    starts = [int(r['file_start'], 16) for r in ranges]
    selection = json.loads((physical.HERE / 'selection.json').read_bytes())
    bad = []
    for s in selection:
        i = bisect.bisect_right(starts, s['file_offset']) - 1
        own = owners[int(ranges[i]['owner_id'])]
        prev, nxt = owners[int(ranges[i - 1]['owner_id'])], owners[int(ranges[i + 1]['owner_id'])]
        end = s['file_offset'] + s['size']
        what = 'zero fill before the string item' if s['next'] == 'string' else 'code fill before the %s item' % s['next']
        ok = (int(ranges[i]['file_start'], 16) == s['file_offset'] and int(ranges[i]['file_end'], 16) == end
              and what in (own.get('symbol') or '')
              and typed.kind(prev) == s['prev'] and typed.kind(nxt) == s['next'] and (s['prev'], s['next']) != ('code', 'code')
              and not typed.record_start(nxt) and int(ranges[i + 1]['file_start'], 16) == end
              and (ranges[i + 1]['source_availability'] == 'installed_pascal') == (s['next'] == 'code')
              and (nxt.get('symbol') or nxt.get('name', '')) == s['next_symbol'])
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
