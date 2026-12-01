"""Interface TypeInfo from declaration units: pins, fresh compile, native values, accepted replay.

python verify.py [--install]
1. Pins (inputs-sha256.json): this family's inputs (declarations, spec, witness DPR, selection, placements), the
   upstream units, describe.py/plan.py of compiled-typeinfo-tails-20261130, the accepted producer/adapter/verifier,
   DCC32, every Delphi 7 library file and NASM.
2. Fresh compile (no cache) of the group after re-checking every unit's provenance; interfaces.derive pairs and
   models the records again; every selected row and every placement (cell and provenance) must be reproduced.
3. Every field encodes to the native bytes.
4. The accepted editor-type-declarations verifier inverts every selected byte, reassembles each affected chunk with
   NASM and requires the native chunk; --install writes decomp/recovered/compiled_interface_declarations_30/, the
   manifest rows and proof.json.
"""
import argparse
from collections import Counter
import json
import sys
from unittest.mock import patch

import physical
import interfaces as I


def fresh_models(read):
    p = physical.producer
    spec = json.loads(read(I.EXP + 'spec.json'))
    selection = json.loads(read(I.EXP + 'selection.json'))
    placements = json.loads(read(I.EXP + 'placements.json'))
    image = I.compile_group(read, spec)
    exe = read('decomp/game/cossacks.exe')
    records, place = I.derive(exe, image, spec, read)
    native = I.dsc.Image(exe)
    fresh = {}
    for ncell, (name, ccell, rows, why) in records.items():
        for role, va, width, m in rows:
            fresh[native.off(va, width)] = (role, width, m)
    for off, symbol, role, width, m, group in selection:
        p.require(fresh.get(off) == (role, width, m), 'Model not reproduced by the fresh compile: ' + symbol)
    for key, entry in placements.items():
        p.require(place.cells.get(key) == entry['cell'] and place.via.get(key) == entry['via'], 'Placement not reproduced: ' + key)
    return dict(interfaces=len(records), placements=len(placements))


def native_checks(read):
    p = physical.producer
    image = read('decomp/game/cossacks.exe')
    manifest = json.loads(read('decomp/recovered/project.json'))
    p.require(p.digest(image) == manifest['original_sha256'], 'Wrong game image')
    counts = Counter()
    for off, symbol, role, data, asm in physical.fields(read):
        p.require(image[off:off + len(data)] == data, 'Compiled value differs from native: ' + symbol)
        counts[role] += len(data)
    return counts


def main(install):
    p = physical.producer
    p.pins(p.read)
    witness = fresh_models(p.read)
    counts = native_checks(p.read)
    with patch.dict(sys.modules, {'producer': p, 'physical': physical}):
        verifier = physical.load('verify')
    verifier.main(install)
    print(json.dumps(dict(bytes=sum(counts.values()), roles=dict(counts), witness=witness)))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    main(parser.parse_args().install)
