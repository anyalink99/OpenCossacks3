"""Compiled literal pools, batch 10 (chunk-crossing AnsiString literals): fresh reader-layer compiles, native values, accepted replay.

python verify.py [--install] [--workers N]
1. Pins (inputs-sha256.json): this family's inputs, compiled-typeinfo-tails-20261130's plan.py and describe.py,
   compiled-typeinfo-tails-v2-20261201's layout.py, the accepted producer/adapter/verifier, the carrier compilers,
   DCC32, every library DCU, NASM. Layers are compiled in their pinned layout (layout.compile_layer: the first of
   at most five compiles in which every installed body reproduces its link-proof compiled_va / compiled_sha256;
   DCC32 emits two layouts for the SynEdit carrier).
2. Fresh compile witness: every layer of layers.json must be installed with identical settings. Each row must
   be anchored by a pinned width-less link_proof patch (compiled target ct, native target t, function) of that layer
   at the same distance in both images (t - piece start == ct - compiled piece start) whose target opens a native
   AnsiString object; the piece lies inside that object's extent [t - 8, t + L + 1 + dword fill), does not hold t,
   and touches the chunk row boundary the extent crosses (CLP-10). Each layer is compiled afresh; ct must open the
   same AnsiString object (refcount -1, length L, NUL) and the compiled bytes of the piece must be the row's value.
3. Every value equals the native bytes.
4. The accepted editor-type-declarations verifier inverts every selected byte, reassembles each affected chunk
   with NASM and requires the native chunk; --install writes decomp/recovered/compiled_literal_pools_10_31/,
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
    rows = sorted((c['file_offset'], c['file_offset'] + c['size']) for c in manifest['chunks'])
    row_starts, row_ends = {a for a, _ in rows}, {b for _, b in rows}
    anchors = {}
    for off, symbol, role, width, model, layer, function, compiled in selection:
        # CLP-10 anchor: a read of the row's function whose target t opens a native AnsiString object whose extent
        # [t - 8, t + L + 1 + dword fill) holds the piece, does not start the piece's extent inside the piece's row
        # alone (the piece touches a chunk row boundary and the extent crosses it), and t - piece == ct - compiled.
        va = native.sections[0][0] + off - native.sections[0][2]
        hit = None
        for ct, t, f in bound[layer]:
            if f != function or t - va != ct - compiled or va <= t < va + width:
                continue
            if native.u(t - 8) != 0xFFFFFFFF:
                continue
            n = native.u(t - 4)
            end = t + n + 1
            end += (-end) % 4
            if t - 8 <= va and va + width <= end and ((off in row_starts and t - 8 < va) or
                                                       (off + width in row_ends and va + width < end)):
                hit = (ct, t, n)
                break
        p.require(hit is not None, 'Piece not anchored by a chunk-crossing literal read: ' + symbol)
        anchors[symbol] = hit
    scratch = Path(tempfile.mkdtemp(prefix='v', dir='C:/Temp' if Path('C:/Temp').is_dir() else None))
    order = sorted(layers)
    with ThreadPoolExecutor(workers) as pool:
        images = dict(zip(order, pool.map(lambda k: layout.compile_layer(plan, layers[k], installed[k][1], scratch),
                                          order)))
    scratch.rmdir()
    for off, symbol, role, width, model, layer, function, compiled in selection:
        image = dsc.Image(images[layer])
        ct, t, n = anchors[symbol]
        p.require(image.u(ct - 8) == 0xFFFFFFFF and image.u(ct - 4) == n and image.bytes(ct + n, 1) == bytes(1)
                  and 0 not in image.bytes(ct, n), 'Compiled target is not the same AnsiString literal: ' + symbol)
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
