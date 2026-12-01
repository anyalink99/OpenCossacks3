"""System built-in TypeInfo from a witness compile of the accepted System.pas: pins, fresh witness, native, replay.

python verify.py [--install]
1. Pins (inputs-sha256.json): this family's inputs (witness DPR included), version 1's describe.py, the accepted
   producer/adapter/verifier, compiled-data-values' route rule, DCC32 and NASM.
2. system-layer.json equals the settings of the installed System source layer (pascal-system-source); the witness is
   compiled afresh from that layer's pinned System.pas, SysInit.pas and getmem.inc (witness.compile_witness) and
   witness.derive must reproduce every selected row, every used placement and the pairings.
3. Every field encodes to the native bytes and lies outside the build-route producers.
4. The accepted editor-type-declarations verifier inverts every selected byte, reassembles each affected chunk with
   NASM and requires the native chunk; --install writes decomp/recovered/system_builtin_typeinfo_31/, the manifest
   rows and proof.json.
"""
import argparse
from collections import Counter
import json
import sys
from unittest.mock import patch

import physical
import witness
from routes import route_producers

dsc = witness.dsc


def fresh_models(read):
    p = physical.producer
    manifest = json.loads(read('decomp/recovered/project.json'))
    if any(c['source'].startswith(physical.PREFIX) for c in manifest['chunks']):
        manifest = physical.prior_manifest(read, manifest)
    settings = witness.system_layer(manifest)
    p.require(json.loads(read(physical.EXP + 'system-layer.json')) == settings, 'Different System source layer')
    native = dsc.Image(read('decomp/game/cossacks.exe'))
    compiled = dsc.Image(witness.compile_witness(settings))
    rows, placements, pairings, refused = witness.derive(native, compiled)
    p.require(json.loads(read(physical.EXP + 'pairings.json')) == json.loads(json.dumps(pairings)), 'Pairings not reproduced')
    for key, entry in json.loads(read(physical.EXP + 'placements.json')).items():
        p.require(placements.get(key) == entry, 'Placement not reproduced: ' + key)
    fresh = {native.off(va, width): (symbol, role, width, m) for va, symbol, role, width, m in rows}
    selection = json.loads(read(physical.EXP + 'selection.json'))
    for off, symbol, role, width, m in selection:
        p.require(fresh.get(off) == (symbol, role, width, m), 'Model not reproduced by the witness compile: ' + symbol)
    return dict(records=len(pairings), fields=len(selection))


def native_checks(read):
    p = physical.producer
    image = read('decomp/game/cossacks.exe')
    manifest = json.loads(read('decomp/recovered/project.json'))
    p.require(p.digest(image) == manifest['original_sha256'], 'Wrong game image')
    code = [s for s in manifest['sections'] if s['name'] == 'CODE'][0]
    routes = route_producers(manifest)
    counts = Counter()
    for off, symbol, role, data, asm in physical.fields(read):
        p.require(image[off:off + len(data)] == data, 'Compiled value differs from native: ' + symbol)
        va = off + code['va'] - code['raw_offset']
        p.require(not any(x < va + len(data) and va < x + n for x, n, _ in routes), 'Field over a build-route producer: ' + symbol)
        counts[symbol.split('.')[0]] += len(data)
    return counts


def main(install):
    p = physical.producer
    p.pins(p.read)
    witnessed = fresh_models(p.read)
    counts = native_checks(p.read)
    with patch.dict(sys.modules, {'producer': p, 'physical': physical}):
        verifier = physical.load('verify')
    verifier.main(install)
    print(json.dumps(dict(bytes=sum(counts.values()), kinds=dict(counts), witness=witnessed)))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    main(parser.parse_args().install)
