"""Compiled literal pools: fresh reader-layer compiles, native values, accepted replay.

compiled-system-literal-pools-20261202: compiled-literal-pools-2-20261201's verify.py; the layers and their fresh
compile come from system.py (System source layers, d7_system_compile.py, pinned-layout identity check).

python verify.py [--install] [--workers N]
1. Pins (inputs-sha256.json): this family's inputs, compiled-typeinfo-tails-20261130's plan.py and describe.py,
   compiled-typeinfo-tails-v2-20261201's layout.py, the accepted producer/adapter/verifier, the carrier compilers,
   DCC32, every library DCU, NASM. Layers are compiled in their pinned layout (layout.compile_layer: the first of
   at most five compiles in which every installed body reproduces its link-proof compiled_va / compiled_sha256;
   DCC32 emits two layouts for the SynEdit carrier).
2. Fresh compile witness: every layer of layers.json must be installed with identical settings. Each row must
   be anchored by a pinned width-less link_proof patch (compiled target, native target, function) of that layer
   whose native target lies in the piece or at its end, at the same distance in both images
   (native target - piece start == compiled target - compiled piece start). Each layer is compiled afresh, and
   the compiled bytes of the piece must be the row's value.
3. Every value equals the native bytes.
4. The accepted editor-type-declarations verifier inverts every selected byte, reassembles each affected chunk
   with NASM and requires the native chunk; --install writes decomp/recovered/compiled_system_literal_pools_31/,
   the manifest rows and proof.json.
"""
import argparse
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import sys
import tempfile
from unittest.mock import patch

import physical
import discover

dsc, plan, layout = discover.dsc, discover.plan, discover.layout


def witness(read, workers):
    p = physical.producer
    manifest = json.loads(read('decomp/recovered/project.json'))
    if any(c['source'].startswith(physical.PREFIX) for c in manifest['chunks']):
        manifest = physical.prior_manifest(read, manifest)
    layers = json.loads(read(physical.EXP + 'layers.json'))
    selection = json.loads(read(physical.EXP + 'selection.json'))
    installed = discover.system.layers(plan, manifest)
    native = dsc.Image(read('decomp/game/cossacks.exe'))
    for key, settings in layers.items():
        p.require(key in installed and installed[key][0] == settings, 'Layer is not installed with these settings: ' + key)
    starts = discover.entries(manifest)
    bound = {key: discover.address_reads(native, installed[key][1], starts) for key in layers}
    for off, symbol, role, width, model, layer, function, compiled in selection:
        nt = native.sections[0][0] + off - native.sections[0][2]
        p.require(any(f == function and nt <= t <= nt + width and t - nt == ct - compiled
                      for ct, t, f in bound[layer]), 'Piece not anchored by an installed patch: ' + symbol)
    scratch = Path(tempfile.mkdtemp(prefix='v', dir='C:/Temp' if Path('C:/Temp').is_dir() else None))
    order = sorted(layers)
    with ThreadPoolExecutor(workers) as pool:
        images = dict(zip(order, pool.map(lambda k: discover.system.compile_layer(plan, layers[k], installed[k][1], scratch),
                                          order)))
    scratch.rmdir()
    for off, symbol, role, width, model, layer, function, compiled in selection:
        value = dsc.Image(images[layer]).bytes(compiled, width)
        p.require(value.hex() == model[1], 'Literal not reproduced by the fresh compile: ' + symbol)
    return dict(layers=len(layers), literals=len(selection))


def main(install, workers):
    p = physical.producer
    p.pins(p.read)
    fixture = witness(p.read, workers)
    image = p.read('decomp/game/cossacks.exe')
    manifest = json.loads(p.read('decomp/recovered/project.json'))
    p.require(p.digest(image) == manifest['original_sha256'], 'Wrong game image')
    total = 0
    for off, symbol, role, data, asm in physical.fields(p.read):
        p.require(image[off:off + len(data)] == data, 'Compiled literal differs from native: ' + symbol)
        total += len(data)
    with patch.dict(sys.modules, {'producer': p, 'physical': physical}):
        verifier = physical.load('verify')
    verifier.main(install)
    print(json.dumps(dict(bytes=total, witness=fixture)))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--workers', type=int, default=2)
    a = parser.parse_args()
    main(a.install, a.workers)
