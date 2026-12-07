"""Typed-constant literal zero tail, version 2: witness, rule, native and inventory checks, then the accepted chunk replay.

Version 2 (typed-constant-literal-tail-2-20261208): step 1 runs witness.check_all (version 1's fixture unchanged plus
the version-2 fixture of the record / string / pchar kinds); step 4 checks the preceding and following kinds of
kinds.py version 2 (each preceding kind by kinds.preceding_ok, a VMT follower by kinds.vmt_start). Chunk prefix
typed_constant_literal_tail_2_33/.

Version 1 text:
Typed-constant literal block zero tail: witness, rule, native and inventory checks, then the accepted chunk replay.

python verify.py [--install]      fixture witness + rule + poisoned replay of every affected chunk
python verify.py --inventory DIR  declared neighbours against a physical inventory of the installed tree

1. witness.py compiles the pinned DCC32 fixture of Q-EXECD-2: after the last literal of every unit's typed-constant
   block zero bytes (0-3, all present) up to the unit's next procedure.
2. rule.py re-derives each gap from the manifest (shape, an installed procedure starts at its end, outside installed
   code); the emitted bytes are zero.
3. The accepted editor-type-declarations verifier inverts every selected byte in opaque.bin, reassembles each
   affected chunk with the pinned NASM and requires the native chunk; --install writes the chunks under
   decomp/recovered/typed_constant_literal_tail_31/, the manifest rows, proof.json and packs.
4. --inventory: each gap is owned by this batch, the preceding item is a typed-constant literal terminator
   (kinds.preceding) closing a native AnsiString object at the gap start, the following item is the installed
   procedure starting at the gap end.
"""
import argparse
import bisect
import csv
import json
import sys
from unittest.mock import patch

import kinds
import physical
import witness


def inventory_check(directory):
    from pathlib import Path
    directory = Path(directory)
    with open(directory / 'physical-ranges.csv', encoding='utf-8-sig') as f:
        ranges = list(csv.DictReader(f))
    owners = json.loads((directory / 'owners.json').read_bytes())
    image = (physical.ROOT / 'decomp/game/cossacks.exe').read_bytes()
    sections = kinds.sections(image) if image[:2] == b'MZ' else {'DATA': (0, 0)}
    starts = [int(r['file_start'], 16) for r in ranges]
    selection = json.loads((physical.HERE / 'selection.json').read_bytes())
    bad = []
    for s in selection:
        i = bisect.bisect_right(starts, s['file_offset']) - 1
        own = owners[int(ranges[i]['owner_id'])]
        prev, nxt = owners[int(ranges[i - 1]['owner_id'])], owners[int(ranges[i + 1]['owner_id'])]
        end = s['file_offset'] + s['size']
        delta = int(ranges[i]['va_start'], 16) - s['file_offset']
        pkind, nkind = kinds.preceding(prev), kinds.following(nxt)
        ok = (int(ranges[i]['file_start'], 16) == s['file_offset'] and int(ranges[i]['file_end'], 16) == end
              and 'after the typed-constant literal block' in (own.get('symbol') or '')
              and ranges[i - 1]['source_availability'] == 'source_owned_data' and pkind is not None
              and pkind == s.get('prev_kind') and prev.get('symbol') == s['prev_symbol']
              and int(ranges[i - 1]['file_end'], 16) == s['file_offset']
              and kinds.preceding_ok(pkind, prev, image, int(ranges[i - 1]['file_start'], 16), s['file_offset'],
                                     sections, lambda off: off + delta)
              and nkind is not None and nkind == s.get('next_kind') and int(ranges[i + 1]['file_start'], 16) == end
              and (ranges[i + 1]['source_availability'] == 'installed_pascal' if nkind == 'procedure' else
                   ranges[i + 1]['source_availability'] == 'source_owned_data'
                   and kinds.vmt_start(image, end, end + delta, nxt.get('symbol'))))
        if not ok:
            bad.append(s['va'])
    print(json.dumps(dict(gaps=len(selection), failing=len(bad), first=[hex(v) for v in bad[:5]])))
    if bad:
        raise SystemExit(1)


def main(install):
    p = physical.producer
    p.pins(p.read)
    fixture = witness.check_all(p.ROOT / 'decomp/recovered/tools/Delphi7')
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
