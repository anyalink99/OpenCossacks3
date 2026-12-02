"""compiled-legacy-body-trailers-20261202: compiled-body-trailers-2-20261201's verify.py; the layer and its fresh
compile come from legacy.py (base Pascal layer, pinned-layout identity check).

Compiled body trailers: fresh layer compiles, native values, accepted replay.

python verify.py [--install] [--workers N]
1. Pins (inputs-sha256.json): this family's inputs, compiled-typeinfo-tails-20261130's plan.py and describe.py,
   compiled-typeinfo-tails-v2-20261201's layout.py, the accepted producer/adapter/verifier, the carrier compilers,
   DCC32, every library DCU, NASM.
2. Fresh compile witness: every layer of layers.json must be installed with identical settings. Each row must
   start at the native end of an installed body of its layer whose compiled end (link-proof compiled_va + size)
   is the row's compiled address. Each layer is compiled afresh in its pinned layout (layout.compile_layer: the
   first of at most five compiles in which every installed body reproduces its link-proof compiled_va /
   compiled_sha256; DCC32 emits two layouts for the SynEdit carrier), and the compiled bytes of the piece must be
   the row's value.
3. Every value equals the native bytes.
4. The accepted editor-type-declarations verifier inverts every selected byte, reassembles each affected chunk
   with NASM and requires the native chunk; --install writes decomp/recovered/compiled_legacy_body_trailers_31/,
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
    installed = discover.legacy.layers(plan, manifest)
    native = dsc.Image(read('decomp/game/cossacks.exe'))
    for key, settings in layers.items():
        p.require(key in installed and installed[key][0] == settings, 'Layer is not installed with these settings: ' + key)
    bound = {key: set(discover.anchors(installed[key][1])) for key in layers}
    for off, symbol, role, width, model, layer, function, compiled in selection:
        nt = native.sections[0][0] + off - native.sections[0][2]
        p.require((compiled, nt, function) in bound[layer], 'Piece not anchored at an installed body end: ' + symbol)
    scratch = Path(tempfile.mkdtemp(prefix='v', dir='C:/Temp' if Path('C:/Temp').is_dir() else None))
    order = sorted(layers)
    with ThreadPoolExecutor(workers) as pool:
        images = dict(zip(order, pool.map(lambda k: discover.legacy.compile_layer(plan, layers[k], installed[k][1], scratch),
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
