"""Interface thunk witness 3 rows (whole blocks of layout-only classes): fresh compiles, gates, native values, replay.

python verify.py [--install] [--inventory DIR]
1. Pins (inputs-sha256.json): this route's inputs and witness sources (the stock unit copy included; stock.json
   also pins its decomp/reference/delphi7 original), describe.py and plan.py, the accepted emitter
   (editor-type-declarations-20261126 producer/adapter/verifier), the pinned Delphi 7.1 DCC32 and library, the
   Delphi 7 compiler directory of the layer witnesses, tools/recovery_carriers.py and the carrier compiler, NASM.
2. The layout witnesses (the stock unit by the RTL makefile command and the witness DPR; the installed layer
   compiles) are compiled afresh (no cache); the installed layer settings must equal layers.json; witness.derive
   re-runs the complete-block gate for every declared class (every interface role at the same distance and width
   with the native value, int3 before the first thunk in both images). Every selected row must be reproduced exactly.
3. Every field encodes to the native bytes.
4. The accepted editor-type-declarations verifier inverts every selected byte, reassembles each affected chunk with
   NASM and requires the native chunk; --install writes decomp/recovered/interface_thunk_witness_3_32/, the manifest
   rows and proof.json.
--inventory DIR: after an install, every selected byte must be owned by this route in that guarded inventory.
"""
import argparse
from collections import Counter
import csv
import json
from pathlib import Path
import sys
from unittest.mock import patch

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import physical  # noqa: E402
import witness as wt  # noqa: E402


def fresh_models(read):
    p = physical.producer
    selection = json.loads(read(physical.EXP + 'selection.json'))
    placements = json.loads(read(physical.EXP + 'placements.json'))
    records, place, _, refused = wt.derive(read)
    native = wt.dsc.Image(read('decomp/game/cossacks.exe'))
    fresh = {}
    for nvmt, (cls, unit, rows) in records.items():
        for role, va, width, m in rows:
            fresh[native.off(va, width)] = ('VMT.%s@%08x.%s' % (cls, nvmt, role), role, width, m, unit)
    for off, symbol, role, width, m, unit in selection:
        p.require(fresh.get(off) == (symbol, role, width, m, unit), 'Row not reproduced by the fresh witness: ' + symbol)
        p.require(role == 'thunk_lead' and m == ['raw', 'cc'] or role.endswith('_target') and m[0] == 'branch'
                  or wt.IFACE.match(role) and m[0] in ('raw', 'rel', 'u4', 'guid'), 'Row outside the rule: ' + symbol)
    for key, entry in placements.items():
        p.require(place.get(key) == entry, 'Placement not reproduced: ' + key)
    return dict(classes=len(records), rows=len(selection), placements=len(placements))


def native_checks(read):
    p = physical.producer
    image = read('decomp/game/cossacks.exe')
    manifest = json.loads(read('decomp/recovered/project.json'))
    p.require(p.digest(image) == manifest['original_sha256'], 'Wrong game image')
    counts = Counter()
    for off, symbol, role, data, asm in physical.fields(read):
        p.require(image[off:off + len(data)] == data, 'Compiled value differs from native: ' + symbol)
        counts[symbol.split('@')[0][4:]] += len(data)
    return counts


def inventory_check(read, directory):
    rows = [r for r in csv.DictReader(open(Path(directory) / 'physical-ranges.csv', encoding='utf-8-sig'))]
    owners = json.loads((Path(directory) / 'owners.json').read_text(encoding='utf-8'))
    starts = sorted((int(r['file_start'], 16), int(r['file_end'], 16), r) for r in rows)
    from bisect import bisect_right
    keys = [s[0] for s in starts]
    failing = []
    for off, symbol, role, data, asm in physical.fields(read):
        for b in range(off, off + len(data)):
            a, e, r = starts[bisect_right(keys, b) - 1]
            o = owners[int(r['owner_id'])]
            if r['source_availability'] == 'no_accepted_pascal' or o.get('symbol') != symbol:
                failing.append(symbol)
                break
    return dict(rows=len(physical.fields(read)), failing=len(failing), first=failing[:5])


def main(install, inventory):
    p = physical.producer
    if inventory:
        print(json.dumps(inventory_check(p.read, inventory)))
        return
    p.pins(p.read)
    witness = fresh_models(p.read)
    counts = native_checks(p.read)
    with patch.dict(sys.modules, {'producer': p, 'physical': physical}):
        verifier = physical.load('verify')
    verifier.main(install)
    print(json.dumps(dict(bytes=sum(counts.values()), classes=dict(counts), witness=witness)))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--inventory')
    a = parser.parse_args()
    main(a.install, a.inventory)
