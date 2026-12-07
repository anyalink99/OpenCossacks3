"""Compiled literal pools, batch 11 (AnsiString and PChar literals of typed constants; batch 4 code + `pchar`, Q-LIT14-1): fresh compiles, native values, replay.

python verify.py [--install] [--workers N]
1. Pins (inputs-sha256.json): this family's inputs, compiled-typeinfo-tails-20261130's plan.py and describe.py,
   compiled-typeinfo-tails-v2-20261201's layout.py, the accepted producer/adapter/verifier, the carrier compilers,
   DCC32, every library DCU, NASM. Layers are compiled in their pinned layout (layout.compile_layer: the first of
   at most five compiles in which every installed body reproduces its link-proof compiled_va / compiled_sha256;
   DCC32 emits two layouts for the SynEdit carrier).
2. Fresh compile witness: every layer of layers.json must be installed with identical settings, and
   initialized-globals-27-20261207 must be installed (its chunk rows in the manifest view; its placements.json is
   pinned here). Each row must be anchored by a `literal` placement of that batch (key = the row's function) of
   the same layer whose cell T lies at piece start + 8, with compiled target v = compiled piece start + 8 and
   length L: the piece is [T - 8, T + L + 1) plus at most the dword fill behind it. Each layer is compiled
   afresh; the compiled typed-constant cell (the placement's compiled cell) must hold v, the compiled bytes
   [v - 8, v + L + 1) must be an AnsiString literal (refcount -1, length L, NUL), and the compiled bytes of the
   piece must be the row's value.
3. Every value equals the native bytes.
4. The accepted editor-type-declarations verifier inverts every selected byte, reassembles each affected chunk
   with NASM and requires the native chunk; --install writes decomp/recovered/compiled_literal_pools_11_31/,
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
    p.require(any(c['source'].startswith(discover.IG10_PREFIX) for c in manifest['chunks']),
              'initialized-globals-27-20261207 is not installed')
    ig10 = json.loads(read(discover.IG10 + 'placements.json'))
    for off, symbol, role, width, model, layer, function, compiled in selection:
        nt = native.sections[0][0] + off - native.sections[0][2]
        anchor = ig10.get(function)
        h = discover.HEADS.get(anchor['via'][0]) if anchor is not None else None
        p.require(anchor is not None and h is not None and role == anchor['via'][0] and anchor['via'][1] == layer
                  and anchor['cell'] == nt + h and anchor['via'][3] == compiled + h
                  and h + 1 + anchor['via'][4] <= width <= h + 1 + anchor['via'][4] + 3
                  and (nt + width) % 4 in (0, (nt + h + 1 + anchor['via'][4]) % 4),
                  'Piece not anchored by an installed literal placement: ' + symbol)
    scratch = Path(tempfile.mkdtemp(prefix='v', dir='C:/Temp' if Path('C:/Temp').is_dir() else None))
    order = sorted(layers)
    with ThreadPoolExecutor(workers) as pool:
        images = dict(zip(order, pool.map(lambda k: layout.compile_layer(plan, layers[k], installed[k][1], scratch),
                                          order)))
    scratch.rmdir()
    for off, symbol, role, width, model, layer, function, compiled in selection:
        image = dsc.Image(images[layer])
        cref, v, n = ig10[function]['via'][2:5]
        h = discover.HEADS[ig10[function]['via'][0]]
        p.require(image.u(cref) == v == compiled + h, 'Typed constant does not hold the literal: ' + symbol)
        if h:
            p.require(image.u(compiled) == 0xFFFFFFFF and image.u(compiled + 4) == n, 'Not an AnsiString literal: ' + symbol)
        # batch 11 (Q-LIT14-1): a PChar literal is its text and #0, compared up to and including #0
        p.require(image.bytes(v + n, 1) == bytes(1) and 0 not in image.bytes(v, n), 'Not a NUL-terminated literal: ' + symbol)
        value = image.bytes(compiled, width)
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
