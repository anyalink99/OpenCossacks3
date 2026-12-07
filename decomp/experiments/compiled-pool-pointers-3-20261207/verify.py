"""Compiled pool pointer tables, batch 3 (joined opaque reads): fresh reader-layer compiles with MAP, re-derived bindings, accepted replay.

python verify.py [--install] [--inventory DIR] [--workers N]
1. Pins (inputs-sha256.json): this family's inputs, compiled-literal-pools-20261201's discover.py (machinery),
   compiled-typeinfo-tails-20261130's plan.py and describe.py, compiled-typeinfo-tails-v2-20261201's layout.py,
   the accepted producer/adapter/verifier, the carrier compilers, DCC32, every library DCU, NASM, and the proof of
   every owning family named in bindings.json (`evidence`). No row overlaps a mixed-build route producer
   (discover.route_producers: EPSILON2, ComCtrls.DownMessage).
2. Ownership: the owner of every native address the bindings consult is replayed from bindings.json (`owners`).
   With --inventory (required with --install) every recorded owner must equal the owner in that fresh guarded
   inventory (source_owned_data row: symbol, va, size, evidence).
3. Fresh compile witness: every layer of layers.json must be installed with identical settings. Every row is
   anchored by a pinned width-less link_proof read of its layer (compiled target, native target, function) at the
   same distance in both images, inside the row's piece. Each layer is compiled afresh in its pinned layout and
   with its detailed MAP. In every row the relocated cells of the two images coincide; every cell is bound, and
   discover.bind re-derives each binding (rule and evidence) from the fresh compile, its MAP, the descriptors of
   both images and the recorded owners. The row value is the compiled bytes with each cell replaced by its native
   binding target; it must equal selection.json.
4. Every value equals the native bytes. The accepted editor-type-declarations verifier inverts every selected
   byte, reassembles each affected chunk with NASM and requires the native chunk; --install writes
   decomp/recovered/compiled_pool_pointers_3_33/, the manifest rows and proof.json.
"""
import argparse
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import shutil
import sys
import tempfile
from unittest.mock import patch

import physical
import discover

dsc, plan, clp = discover.dsc, discover.plan, discover.clp


def witness(read, workers, inventory):
    p = physical.producer
    manifest = json.loads(read('decomp/recovered/project.json'))
    if any(c['source'].startswith(physical.PREFIX) for c in manifest['chunks']):
        manifest = physical.prior_manifest(read, manifest)
    layers = json.loads(read(physical.EXP + 'layers.json'))
    selection = json.loads(read(physical.EXP + 'selection.json'))
    record = json.loads(read(physical.EXP + 'bindings.json'))
    pins = json.loads(read(physical.EXP + 'inputs-sha256.json'))
    for path in record['evidence']:
        p.require(path in pins, 'Owner evidence is not pinned: ' + path)
    for va, obj in record['owners']:
        p.require(obj is None or obj[3] in record['evidence'], 'Owner evidence missing from the list: %#x' % va)
    owner = discover.recorded_owner(record['owners'])
    if inventory:
        live = discover.inventory_owner(inventory)
        for va, obj in record['owners']:
            got = live(va)
            p.require((list(got) if got else None) == obj, 'Owner differs in the inventory: %#x' % va)
    installed = plan.layers(manifest)
    exe = read('decomp/game/cossacks.exe')
    native = dsc.Image(exe)
    nrel = discover.relocations(exe)
    nstr = discover.Strings(native, nrel)
    for key, settings in layers.items():
        p.require(key in installed and installed[key][0] == settings, 'Layer is not installed with these settings: ' + key)
    starts = clp.entries(manifest)
    reads = {key: clp.address_reads(native, installed[key][1], starts) for key in layers}
    delta = native.sections[0][0] - native.sections[0][2]
    p.require(set(record['rows']) == {r[1] for r in selection}, 'Bindings and selection rows differ')
    routes = discover.route_producers(manifest)
    for off, symbol, role, width, *_ in selection:
        p.require(not any(a < off + delta + width and off + delta < a + n for a, n, _ in routes),
                  'Row overlaps a mixed-build route producer: ' + symbol)
    for off, symbol, role, width, model, layer, function, compiled in selection:
        b = record['rows'][symbol]
        va, (pva, psize), (act, ant) = off + delta, b['piece'], b['anchor']
        p.require(pva <= va and va + width <= pva + psize and pva <= ant <= pva + psize,
                  'Row outside its piece: ' + symbol)
        p.require((act, ant, function) in reads[layer] and ant - va == act - compiled,
                  'Row not anchored by an installed read: ' + symbol)
    scratch = Path(tempfile.mkdtemp(prefix='v', dir='C:/Temp' if Path('C:/Temp').is_dir() else None))
    order = sorted(layers)
    try:
        with ThreadPoolExecutor(workers) as pool:
            built = dict(zip(order, pool.map(
                lambda k: discover.compile_with_map(layers[k], installed[k][1], scratch), order)))
    finally:
        shutil.rmtree(scratch, ignore_errors=True)
    images = {}
    for key, (image, mp) in built.items():
        cimg, crel = dsc.Image(image), discover.relocations(image)
        images[key] = (cimg, crel, discover.Map(mp, cimg), discover.Strings(cimg, crel),
                       plan.address_map(installed[key][1])[0])
    rules = {}
    for off, symbol, role, width, model, layer, function, compiled in selection:
        cimg, crel, cmap, cstr, amap = images[layer]
        va = off + delta
        value = bytearray(cimg.bytes(compiled, width))
        ncells = {c - va for c in nrel if va - 3 <= c < va + width}
        ccells = {c - compiled for c in crel if compiled - 3 <= c < compiled + width}
        p.require(ncells == ccells and all(0 <= k <= width - 4 for k in ncells),
                  'Relocated cells differ or cross the row: ' + symbol)
        cells = {k: rest for k, *rest in record['rows'][symbol]['cells']}
        p.require(set(cells) == ncells, 'Unbound or extra pointer cells: ' + symbol)
        for k, (c, t, rule, ev) in cells.items():
            p.require(int.from_bytes(value[k:k + 4], 'little') == c, 'Compiled cell value changed: ' + symbol)
            got = discover.bind(k, c, t, amap, cimg, crel, cmap, native, nrel, owner, cstr, nstr)
            p.require(got[0] == rule and json.loads(json.dumps(got[1])) == ev,
                      'Binding not re-derived: %s+%d %r' % (symbol, k, got))
            value[k:k + 4] = t.to_bytes(4, 'little')
            rules[rule] = rules.get(rule, 0) + 4
        p.require(bytes(value).hex() == model[1], 'Row not reproduced by the fresh compile and bindings: ' + symbol)
    return dict(layers=len(layers), rows=len(selection), cells_by_rule=rules)


def main(install, workers, inventory):
    p = physical.producer
    p.require(inventory or not install, '--install requires --inventory (a fresh guarded inventory of the base)')
    p.pins(p.read)
    fixture = witness(p.read, workers, inventory)
    image = p.read('decomp/game/cossacks.exe')
    manifest = json.loads(p.read('decomp/recovered/project.json'))
    p.require(p.digest(image) == manifest['original_sha256'], 'Wrong game image')
    total = 0
    for off, symbol, role, data, asm in physical.fields(p.read):
        p.require(image[off:off + len(data)] == data, 'Translated pool row differs from native: ' + symbol)
        total += len(data)
    with patch.dict(sys.modules, {'producer': p, 'physical': physical}):
        verifier = physical.load('verify')
    verifier.main(install)
    print(json.dumps(dict(bytes=total, witness=fixture)))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--inventory')
    parser.add_argument('--workers', type=int, default=2)
    a = parser.parse_args()
    main(a.install, a.workers, a.inventory)
