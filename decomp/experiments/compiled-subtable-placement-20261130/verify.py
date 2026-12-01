"""VMT sub-tables placed by the native header pointer (placement rule v1): fresh compiles, native values, replay.

Versioned copy of compiled-typeinfo-tails-20261130/verify.py; plan.py and describe.py come from that directory
(pinned) and describe.model is replaced by placement.model, so the fresh compile re-derives exactly the moved
sub-table rows. Every row must belong to a rule sub-table with a non-nil native header pointer.

python verify.py [--install] [--workers N]
1. Pins (inputs-sha256.json): this family's inputs, the accepted producer/adapter/verifier, the carrier compilers
   (tools/recovery_carriers.py, fixed_image.py, save-replay-38/carrier_compile.py), DCC32, every library DCU, NASM.
2. Every layer of layers.json is an installed layer of the current manifest view (same settings, sources pinned by
   the manifest hashes). Each is compiled afresh (no cache) with its own profile; plan.derive pairs and models the
   records again. Every selected row, every placement (cell and provenance) and every pairing must be reproduced.
3. Every field encodes to the native bytes.
4. The accepted editor-type-declarations verifier inverts every selected byte, reassembles each affected chunk with
   NASM and requires the native chunk; --install writes decomp/recovered/compiled_subtable_placement_30/, the manifest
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

sys.path.insert(1, str(Path(__file__).resolve().parent.parent / 'compiled-typeinfo-tails-20261130'))
import physical  # noqa: E402
import describe as dsc  # noqa: E402
import plan  # noqa: E402
import placement  # noqa: E402
dsc.model = placement.model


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
    native = dsc.Image(read('decomp/game/cossacks.exe'))
    lo, hi = dsc.code_range(native)
    nnamed = dsc.named_cells(native, lo, hi)
    scratch = Path(tempfile.mkdtemp(prefix='v', dir='C:/Temp')) if Path('C:/Temp').is_dir() else Path(tempfile.mkdtemp())
    order = sorted(layers)
    with ThreadPoolExecutor(workers) as pool:
        images = dict(zip(order, pool.map(lambda k: plan.compile_layer(layers[k], scratch), order)))
    scratch.rmdir()
    records, place = plan.replay(native, nnamed, installed, pairings, images)
    for c, q in pairings.items():
        p.require(int(c, 16) in records and records[int(c, 16)][4] == q, 'Pairing not reproduced: ' + c)
    for key, entry in placements.items():
        p.require(place.cells.get(key) == entry['cell'] and place.via.get(key) == entry['via'], 'Placement not reproduced: ' + key)
    fresh = {}
    for c, (kind, name, rows, why, pairing) in records.items():
        for role, va, width, m in rows:
            fresh[native.off(va, width)] = (role, width, m, pairing['layer'])
    for off, symbol, role, width, m, layer in selection:
        p.require(fresh.get(off) == (role, width, m, layer), 'Model not reproduced by the fresh compile: ' + symbol)
        vmt = int(symbol.split('@')[1][:8], 16)
        p.require(placement.slot(role) is not None and native.u(vmt + placement.slot(role)) != 0,
                  'Row outside the rule (ClassName/InitTable/DynamicTable with a native header pointer): ' + symbol)
    return dict(layers=len(layers), records=len(pairings), placements=len(placements))


def native_checks(read):
    p = physical.producer
    image = read('decomp/game/cossacks.exe')
    manifest = json.loads(read('decomp/recovered/project.json'))
    p.require(p.digest(image) == manifest['original_sha256'], 'Wrong game image')
    counts = Counter()
    for off, symbol, role, data, asm in physical.fields(read):
        p.require(image[off:off + len(data)] == data, 'Compiled value differs from native: ' + symbol)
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
