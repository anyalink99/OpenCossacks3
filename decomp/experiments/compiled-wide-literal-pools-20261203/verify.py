"""Compiled WideString literal pool + init table of TntDialogs.ButtonNames: fresh compile, native values, replay.

python verify.py [--install]
1. Pins (inputs-sha256.json): this family's inputs, the revision's build.py and layer sources, the accepted
   producer/adapter/verifier, the carrier compiler, DCC32, every library DCU, NASM.
2. Fresh compile witness: the TntDialogs lifecycle revision (tnt-dialogs-lifecycle-20261203) must be installed; derive.py
   recompiles its layer and re-derives every piece (structure, literal identity, table mapping through the installed
   finalizer's pinned array operand); the values must equal selection.json.
3. Every value equals the native bytes.
4. The accepted editor-type-declarations verifier inverts every selected byte, reassembles each affected chunk with
   NASM and requires the native chunk; --install writes decomp/recovered/compiled_wide_literal_pools_31/, the manifest
   rows and proof.json.
"""
import argparse
import json
import sys
from unittest.mock import patch

import physical
import discover


def witness(read):
    manifest = discover.manifest_view()
    rows, _ = discover.selection_rows(manifest)
    selection = json.loads(read(physical.EXP + 'selection.json'))
    expected = {r[0]: r for r in rows}
    for row in selection:
        physical.producer.require(expected.get(row[0]) == row, 'Piece not reproduced by the fresh compile: ' + row[1])
    return dict(pieces=len(selection), derived=len(rows))


def main(install):
    p = physical.producer
    p.pins(p.read)
    fixture = witness(p.read)
    image = p.read('decomp/game/cossacks.exe')
    manifest = json.loads(p.read('decomp/recovered/project.json'))
    p.require(p.digest(image) == manifest['original_sha256'], 'Wrong game image')
    total = 0
    for off, symbol, role, data, asm in physical.fields(p.read):
        p.require(image[off:off + len(data)] == data, 'Compiled piece differs from native: ' + symbol)
        total += len(data)
    with patch.dict(sys.modules, {'producer': p, 'physical': physical}):
        verifier = physical.load('verify')
    verifier.main(install)
    print(json.dumps(dict(bytes=total, witness=fixture)))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    a = parser.parse_args()
    main(a.install)
