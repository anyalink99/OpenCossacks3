"""Typed alignment fill through the emitted route: witnesses, rule, native and inventory checks, accepted chunk replay.

python verify.py [--install]      DCC32 witnesses + rule + poisoned replay of every affected chunk (+ install)
python verify.py --inventory DIR  declared neighbours against a physical inventory of the installed tree

1. witness.py (typed-3..7, unchanged) compiles the pinned DCC32 fixture: code fill before type-information records;
   the procedure-padding witness of installed-pascal-alignment-20261124 shows the three code fills.
2. rule.py re-derives each gap from the manifest (shape, declared neighbours, outside installed code); the emitted
   bytes are the code fill.
3. The accepted editor-type-declarations verifier inverts every selected byte in opaque.bin, reassembles each
   affected chunk with the pinned NASM and requires the native chunk; --install writes the chunks under
   decomp/recovered/alignment_fill_typed_emitted_2_31/, the manifest rows, proof.json and packs.
4. --inventory: each gap is owned by this batch, the following item opens a type-information record of a typed
   producer (typed.record_start) and the preceding item has the declared kind (typed.kind).
"""
import argparse
import bisect
import csv
import importlib.util
import json
import sys
from unittest.mock import patch

import physical
import typed
import witness


def compile_fixtures(root):
    old = root / 'decomp/experiments/installed-pascal-alignment-20261124/verify.py'
    spec = importlib.util.spec_from_file_location('procedure_padding_witness', old)
    padding = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(padding)
    padding.fixture(root)
    return witness.check(root / 'decomp/recovered/tools/Delphi7')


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
        ok = (int(ranges[i]['file_start'], 16) == s['file_offset'] and int(ranges[i]['file_end'], 16) == end
              and 'type-information record' in (own.get('symbol') or '')
              and typed.kind(prev) == s['prev'] and typed.record_start(nxt) and typed.kind(nxt) == 'struct'
              and int(ranges[i + 1]['file_start'], 16) == end and nxt.get('symbol') == s['next_symbol'])
        if not ok:
            bad.append(s['va'])
    print(json.dumps(dict(gaps=len(selection), failing=len(bad), first=[hex(v) for v in bad[:5]])))
    if bad:
        raise SystemExit(1)


def main(install):
    p = physical.producer
    p.pins(p.read)
    fixture = compile_fixtures(p.ROOT)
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
