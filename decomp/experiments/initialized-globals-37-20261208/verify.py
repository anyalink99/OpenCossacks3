"""initialized-globals-37-20261208: fresh reader-layer compiles, native values, ownership, NASM replay, install.

python verify.py [--install] [--inventory INV] [--workers N]
Versioned copy of compiled-data-values-20261130's verify.py. The `object`/`class` placements and the `cell` pairings
(DATA7 Q1) are re-derived with the owner records kept in placements.json and pairings.json; with --inventory (required for --install) every recorded owner must be
a row of that guarded inventory (same va, size, symbol, evidence) and the derivation is repeated with all of its
owners, so a binding that another owned object would make ambiguous is refused.
1. Pins (inputs-sha256.json): this family's inputs, the plan/describe modules of compiled-typeinfo-tails-20261130,
   the carrier compilers, DCC32, every library DCU, NASM.
2. Fresh compile witness: every layer of layers.json must be an installed layer of the current manifest view with
   identical settings; each is compiled afresh with its detailed MAP. plan.replay pairs and models the objects
   again; every pairing and placement must be reproduced, and every selected field must be part of the fresh
   model (the same pointer model, or the same bytes inside a plain byte run) of the same layer.
3. Ownership: every field lies in the file-backed DATA section, outside every chunk row of the manifest view
   and outside every installed Pascal body and every build-route producer (DownMessage, EPSILON2).
4. Every encoded field equals the native bytes; each chunk is assembled by NASM from the generated text
   and must give the native bytes; the inverted image patched with the assembled chunks equals the native image.
5. --install writes decomp/recovered/compiled_data_values_30/*.asm, appends the rows to the manifest, packs it and
   writes proof.json; then the adapter's owners must account for every field.
"""
import argparse
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import subprocess
import sys
import tempfile

import physical
import plan

ROOT = physical.ROOT
REC = ROOT / 'decomp/recovered'


def read(path):
    return (ROOT / path).read_bytes()


def owner_rows(inventory):
    return set(plan.inventory_owners(inventory).rows)


def witness(manifest, workers, inventory=None):
    exp = physical.EXP
    layers = json.loads(read(exp + 'layers.json'))
    pairings = json.loads(read(exp + 'pairings.json'))
    placements = json.loads(read(exp + 'placements.json'))
    selection = json.loads(read(exp + 'selection.json'))
    installed = plan.layers(manifest)
    for key, settings in layers.items():
        physical.require(key in installed and installed[key][0] == settings, 'Layer is not installed with these settings: ' + key)
    native = plan.dsc.Image(read('decomp/game/cossacks.exe'))
    scratch = Path(tempfile.mkdtemp(prefix='v', dir='C:/Temp' if Path('C:/Temp').is_dir() else None))
    order = sorted(layers)
    with ThreadPoolExecutor(workers) as pool:
        images = dict(zip(order, pool.map(lambda k: plan.compile_layer(layers[k], scratch), order)))
    scratch.rmdir()
    nrel = plan.dt.relocations(native)
    # IG36: the name witness consults every installed layer with a pinned patch to the pointee; each is compiled
    # afresh from witness-layers.json, which must hold exactly the installed settings of the layers consulted
    wlayers = json.loads(read(exp + 'witness-layers.json'))
    for key, settings in wlayers.items():
        physical.require(key in installed and installed[key][0] == settings, 'Witness layer is not installed with these settings: ' + key)
    wscratch = Path(tempfile.mkdtemp(prefix='w', dir='C:/Temp' if Path('C:/Temp').is_dir() else None))
    worder = sorted(wlayers)
    with ThreadPoolExecutor(workers) as pool:
        wimages = dict(zip(worder, pool.map(lambda k: plan.compile_layer(wlayers[k], wscratch), worder)))
    wscratch.rmdir()

    def wimage(key):
        physical.require(key in wimages, 'Name witness consults a layer outside witness-layers.json: ' + key)
        return wimages[key]
    names = plan.NameWitness(native, installed, wimage)
    recorded = plan.recorded_owners(placements, pairings)
    records, place = plan.replay(native, installed, pairings, images, recorded, nrel, names=names)
    if inventory:
        full = plan.inventory_owners(inventory)
        physical.require(set(recorded.rows) <= set(full.rows), 'Recorded owner not in the guarded inventory')
        again, place2 = plan.replay(native, installed, pairings, images, full, nrel, names=names)
        physical.require(place2.cells == place.cells and place2.via == place.via
                         and sorted(again) == sorted(records), 'Bindings differ with the full inventory owners')
    physical.require(sorted('%08x' % c for c in records) == sorted(pairings), 'Pairings not reproduced')
    for key, entry in placements.items():
        physical.require(place.cells.get(key) == entry['cell'] and place.via.get(key) == entry['via'],
                         'Placement not reproduced: ' + key)
    fresh = {}
    for nt, (name, extent, rows, refused, pairing) in records.items():
        for rel, width, m in rows:
            off = native.off(nt + rel, width)
            if m[0] == 'bytes':
                for k, b in enumerate(bytes.fromhex(m[1])):
                    fresh[off + k] = ('byte', b, pairing['layer'])
            else:
                fresh[off] = ('pointer', m, pairing['layer'])
    for off, symbol, role, width, m, layer in selection:
        if role == 'pointer':
            physical.require(fresh.get(off) == ('pointer', m, layer), 'Pointer not reproduced: ' + symbol)
        else:
            physical.require([fresh.get(off + k) for k in range(width)] ==
                             [('byte', b, layer) for b in bytes.fromhex(m[1])], 'Bytes not reproduced: ' + symbol)
    physical.require(names.consulted == set(wlayers), 'witness-layers.json differs from the consulted layers')
    return dict(layers=len(layers), objects=len(pairings), placements=len(placements), witness_layers=len(wlayers))


def ownership(manifest, generated):
    section = [s for s in manifest['sections'] if s['name'] == 'DATA'][0]
    lo, hi = section['raw_offset'], section['raw_offset'] + min(section['raw_size'], section['virtual_size'])
    taken = [(c['file_offset'], c['file_offset'] + c['size']) for c in manifest['chunks']]
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        taken += [(f['file_offset'], f['file_offset'] + f['size']) for f in layer['functions']]
    delta = [s for s in manifest['sections'] if s['name'] == 'DATA'][0]['va'] - lo
    taken += [(va - delta, va - delta + n) for va, n, _ in physical.route_producers(read, manifest)]
    for row, _, _ in generated:
        a, b = row['file_offset'], row['file_offset'] + row['size']
        physical.require(lo <= a and b <= hi, 'Outside file-backed DATA: ' + row['source'])
        physical.require(not any(x < b and a < y for x, y in taken), 'Already produced: ' + row['source'])


def main(install, workers, inventory=None):
    physical.pins(read)
    current = json.loads(read('decomp/recovered/project.json'))
    native = read('decomp/game/cossacks.exe')
    physical.require(physical.digest(native) == current['original_sha256'], 'Wrong game image')
    installed = any(c['source'].startswith(physical.PREFIX) for c in current['chunks'])
    prior = physical.prior_manifest(read, current) if installed else current
    physical.require(inventory or not install, '--install requires --inventory')
    fixture = witness(prior, workers, inventory)
    generated = physical.chunks(read, prior)
    ownership(prior, generated)
    damaged = bytearray(native)
    with tempfile.TemporaryDirectory(prefix='ig9-') as tmp:
        for row, assembly, fields in generated:
            for off, symbol, payload in fields:
                physical.require(native[off:off + len(payload)] == payload, 'Compiled value differs from native: ' + symbol)
            src = Path(tmp) / 'chunk.asm'
            src.write_bytes(assembly)
            subprocess.run([str(REC / 'tools/nasm.exe'), '-O0', '-f', 'bin', str(src), '-o', str(Path(tmp) / 'chunk.bin')],
                           check=True, capture_output=True)
            out = (Path(tmp) / 'chunk.bin').read_bytes()
            a = row['file_offset']
            damaged[a:a + row['size']] = bytes(x ^ 255 for x in native[a:a + row['size']])
            physical.require(len(out) == row['size'], 'Assembled size differs: ' + row['source'])
            damaged[a:a + row['size']] = out
    physical.require(bytes(damaged) == native, 'Assembled chunks do not restore the native image')
    sel = json.loads(read(physical.EXP + 'selection.json'))
    report = dict(native_sha256=physical.digest(native), physical_bytes=sum(r[3] for r in sel), fields=len(sel),
                  pointer_bytes=sum(r[3] for r in sel if r[2] == 'pointer'), intervals=[r for r, _, _ in generated],
                  witness=fixture)
    proof = ROOT / physical.EXP / 'proof.json'
    sys.path.insert(0, str(ROOT / 'tools'))
    from project_manifest import encode, pack
    if install:
        physical.require(not installed, 'initialized-globals-37 already installed')
        (REC / physical.PREFIX).mkdir(exist_ok=True)
        for row, assembly, _ in generated:
            physical.require(not (REC / row['source']).exists(), 'Existing assembly ' + row['source'])
            (REC / row['source']).write_bytes(assembly)
        current = dict(prior, chunks=prior['chunks'] + [r for r, _, _ in generated])
        (REC / 'project.json').write_bytes(encode(current))
        pack(REC)
        proof.write_bytes(encode(report))
    physical.require(json.loads(proof.read_bytes()) == json.loads(encode(report)), 'Different initialized-globals-37 proof')
    owned = physical.owners(read, json.loads(read('decomp/recovered/project.json')), native)
    physical.require(sum(r['size'] for r in owned) == report['physical_bytes'], 'Physical inventory total differs')
    print(json.dumps(dict(bytes=report['physical_bytes'], fields=report['fields'], pointer_bytes=report['pointer_bytes'],
                          chunks=len(generated), witness=fixture)))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--workers', type=int, default=2)
    parser.add_argument('--inventory')
    a = parser.parse_args()
    main(a.install, a.workers, a.inventory)
