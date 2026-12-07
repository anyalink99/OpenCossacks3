"""Library-DCU module version 2 (compiled-typeinfo-library-elements-2-20261207, wave 14 THUNK14; Q-THUNK14-1 option B):
version 1's verify.py with the pairing replayed through libpair.py (name+unit rebinding, then version 2's elements).

Compiled TypeInfo fields, version 2 (named and anonymous records): fresh layer compiles, native values, replay.

python verify.py [--install] [--workers N]
1. Pins (inputs-sha256.json): this family's inputs, version 1's plan.py and describe.py, the accepted
   producer/adapter/verifier, the carrier compilers (tools/recovery_carriers.py, fixed_image.py,
   save-replay-38/carrier_compile.py), DCC32, every library DCU, NASM.
2. Every layer of layers.json is an installed layer of the current manifest view (same settings, sources pinned by
   the manifest hashes). Each is compiled afresh (no cache) with its own profile; elements.replay pairs and models
   the records again, element placements included. Every selected row, every placement (cell and provenance) and
   every pairing must be reproduced.
3. Every field encodes to the native bytes and lies outside the build-route producers (routes.py).
4. The accepted editor-type-declarations verifier inverts every selected byte, reassembles each affected chunk with
   NASM and requires the native chunk; --install writes decomp/recovered/compiled_typeinfo_library_elements_2/, the manifest
   rows and proof.json.
"""
import argparse
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import sys
import tempfile
from unittest.mock import patch

import physical
import libpair
elements = libpair.elements
from routes import route_producers

dsc, plan = elements.dsc, elements.plan


def fresh_models(read, workers):
    p = physical.producer
    manifest = json.loads(read('decomp/recovered/project.json'))
    if any(c['source'].startswith(physical.PREFIX) for c in manifest['chunks']):
        manifest = physical.prior_manifest(read, manifest)
    layers = json.loads(read(physical.EXP + 'layers.json'))
    pairings = json.loads(read(physical.EXP + 'pairings.json'))
    selection = json.loads(read(physical.EXP + 'selection.json'))
    placements = json.loads(read(physical.EXP + 'placements.json'))
    installed = plan.layers(manifest)
    for key, settings in layers.items():
        p.require(key in installed and installed[key][0] == settings, 'Layer is not installed with these settings: ' + key)
    p.require(sorted(layers) == sorted({q['layer'] for q in pairings.values()}), 'Layer list differs from the pairings')
    native = dsc.Image(read('decomp/game/cossacks.exe'))
    lo, hi = dsc.code_range(native)
    nnamed = dsc.named_cells(native, lo, hi)
    scratch = Path(tempfile.mkdtemp(prefix='v', dir='C:/Temp')) if Path('C:/Temp').is_dir() else Path(tempfile.mkdtemp())
    order = sorted(layers)
    with ThreadPoolExecutor(workers) as pool:
        images = dict(zip(order, pool.map(lambda k: plan.compile_layer(layers[k], scratch), order)))
    scratch.rmdir()
    records, place = libpair.replay(native, nnamed, installed, pairings, images)
    for c, q in pairings.items():
        got = records.get(int(c, 16))
        p.require(got is not None and dict(got[4], witness=q['witness']) == q, 'Pairing not reproduced: ' + c)
    bad = elements.unfaithful(native, records, place)
    p.require(not any(int(c, 16) in bad for c in pairings), 'Anonymous record not reproduced whole: ' + str(sorted(bad)))
    for key, entry in placements.items():
        p.require(place.cells.get(key) == entry['cell'] and place.via.get(key) == entry['via'], 'Placement not reproduced: ' + key)
    fresh = {}
    for c, (kind, name, rows, why, pairing) in records.items():
        if '%08x' % c not in pairings or pairings['%08x' % c]['witness']:
            continue
        for role, va, width, m in rows:
            fresh[native.off(va, width)] = (role, width, m, pairing['layer'])
    for off, symbol, role, width, m, layer in selection:
        p.require(fresh.get(off) == (role, width, m, layer), 'Model not reproduced by the fresh compile: ' + symbol)
    return dict(layers=len(layers), records=len(pairings), placements=len(placements),
                element=sum(1 for q in pairings.values() if q['via'][0] == 'element'))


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


def main(install, workers):
    p = physical.producer
    p.pins(p.read)
    witness = fresh_models(p.read, workers)
    counts = native_checks(p.read)
    with patch.dict(sys.modules, {'producer': p, 'physical': physical}):
        verifier = physical.load('verify')
    verifier.main(install)
    print(json.dumps(dict(bytes=sum(counts.values()), kinds=dict(counts), witness=witness)))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--workers', type=int, default=2)
    a = parser.parse_args()
    main(a.install, a.workers)
