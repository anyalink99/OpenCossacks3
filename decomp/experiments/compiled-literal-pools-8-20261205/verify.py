"""Compiled literal pools: fresh reader-layer compiles, native values, accepted replay.

python verify.py [--install] [--workers N]
1. Pins (inputs-sha256.json): this family's inputs, compiled-typeinfo-tails-20261130's plan.py and describe.py,
   compiled-typeinfo-tails-v2-20261201's layout.py, the accepted producer/adapter/verifier, the carrier compilers,
   DCC32, every library DCU, NASM. Layers are compiled in their pinned layout (layout.compile_layer: the first of
   at most five compiles in which every installed body reproduces its link-proof compiled_va / compiled_sha256;
   DCC32 emits two layouts for the SynEdit carrier).
2. Fresh compile witness: every layer of layers.json must be installed with identical settings. Each row must
   be anchored by a pinned width-less link_proof patch (compiled target, native target, function) of that layer
   whose native target lies in the piece or at its end, at the same distance in both images
   (native target - piece start == compiled target - compiled piece start). CLP-8 tails (COORDINATOR Q-LIT-1):
   alternatively a pinned patch of that layer and function, with or without an access width, whose native target
   lies at most 16 bytes in FRONT of the piece at the same distance; the fresh compile must then reproduce the
   native bytes from that target to the piece end (the owned literal in front and the piece). Each layer is
   compiled afresh, and the compiled bytes of the piece must be the row's value.
3. Every value equals the native bytes.
4. The accepted editor-type-declarations verifier inverts every selected byte, reassembles each affected chunk
   with NASM and requires the native chunk; --install writes decomp/recovered/compiled_literal_pools_8_31/,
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
    installed = plan.layers(manifest)
    native = dsc.Image(read('decomp/game/cossacks.exe'))
    for key, settings in layers.items():
        p.require(key in installed and installed[key][0] == settings, 'Layer is not installed with these settings: ' + key)
    starts = discover.entries(manifest)
    bound = {key: discover.address_reads(native, installed[key][1], starts) for key in layers}
    tail_bound = {key: discover.tail_reads(native, installed[key][1], starts) for key in layers}
    tails = []  # (row, native target, compiled target): pieces anchored by a read in front of them (CLP-8)
    for row in selection:
        off, symbol, role, width, model, layer, function, compiled = row
        nt = native.sections[0][0] + off - native.sections[0][2]
        if any(f == function and nt <= t <= nt + width and t - nt == ct - compiled for ct, t, f in bound[layer]):
            continue
        front = sorted((t, ct) for ct, t, f in tail_bound[layer]
                       if f == function and nt - discover.TAIL_MAX <= t < nt and t - nt == ct - compiled)
        p.require(len(front) > 0, 'Piece not anchored by an installed patch: ' + symbol)
        tails.append((row, front[-1][0], front[-1][1]))
    scratch = Path(tempfile.mkdtemp(prefix='v', dir='C:/Temp' if Path('C:/Temp').is_dir() else None))
    order = sorted(layers)
    with ThreadPoolExecutor(workers) as pool:
        images = dict(zip(order, pool.map(lambda k: layout.compile_layer(plan, layers[k], installed[k][1], scratch),
                                          order)))
    scratch.rmdir()
    for off, symbol, role, width, model, layer, function, compiled in selection:
        value = dsc.Image(images[layer]).bytes(compiled, width)
        p.require(value.hex() == model[1], 'Literal not reproduced by the fresh compile: ' + symbol)
    for (off, symbol, role, width, model, layer, function, compiled), t, ct in tails:
        front = dsc.Image(images[layer]).bytes(ct, compiled - ct)
        p.require(front == native.bytes(t, compiled - ct), 'Owned literal in front of a tail not reproduced: ' + symbol)
    return dict(layers=len(layers), literals=len(selection), tails=len(tails))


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
