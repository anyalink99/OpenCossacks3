"""compiled-typeinfo-tails-20261130 checked with the pinned-layout fresh compile (v2 of its verify.py, no install).

python verify.py [--workers N]

Versioned copy of compiled-typeinfo-tails-20261130/verify.py (v1, SHA-pinned in inputs-sha256.json together with
v1's plan.py, describe.py and physical.py, which this file imports from that directory). The only difference is
the compile step of fresh_models: v1 `plan.compile_layer(layers[k], scratch)` becomes
`layout.compile_layer(plan, layers[k], installed[k][1], scratch)` (layout.py: the first of at most five fresh
compiles in which every installed body of the layer reproduces its pinned link-proof compiled_va/compiled_sha256).
`derived()` proves that difference on the ASTs of both files before anything runs. v1 itself is unchanged and
keeps its install mode; this file only checks (v1 main with install=False):
1. v1 pins (v1 inputs-sha256.json) and this directory's pins.
2. Every layer of v1 layers.json is installed with the same settings, compiled afresh in its pinned layout;
   every selected row, placement and pairing must be reproduced.
3. Every field encodes to the native bytes.
4. The accepted editor-type-declarations verifier inverts every selected byte and reassembles each affected chunk.
"""
import argparse
import ast
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path
import sys
import tempfile
from unittest.mock import patch

HERE = Path(__file__).resolve().parent
V1 = HERE.parent / 'compiled-typeinfo-tails-20261130'
sys.path.insert(1, str(V1))
import physical  # noqa: E402
import describe as dsc  # noqa: E402
import plan  # noqa: E402
_spec = spec_from_file_location('_compiled_typeinfo_tails_v2_layout', HERE / 'layout.py')
layout = module_from_spec(_spec)
_spec.loader.exec_module(layout)

V1_CALL = 'plan.compile_layer(layers[k], scratch)'
V2_CALL = 'layout.compile_layer(plan, layers[k], installed[k][1], scratch)'


def own_pins():
    for path, expected in json.loads((HERE / 'inputs-sha256.json').read_bytes()).items():
        physical.producer.require(sha256((physical.ROOT / path).read_bytes()).hexdigest() == expected,
                                  'Changed pinned input: ' + path)


def derived():
    """v1's fresh_models with V1_CALL replaced by V2_CALL is this file's fresh_models; native_checks and main equal."""
    def functions(path):
        return {n.name: n for n in ast.parse(path.read_text(encoding='utf-8')).body if isinstance(n, ast.FunctionDef)}
    old, new = functions(V1 / 'verify.py'), functions(HERE / 'verify.py')
    before, after = ast.parse(V1_CALL, mode='eval').body, ast.parse(V2_CALL, mode='eval').body

    class Swap(ast.NodeTransformer):
        count = 0

        def visit_Call(self, node):
            self.generic_visit(node)
            if ast.dump(node) == ast.dump(before):
                Swap.count += 1
                return after
            return node
    dump = lambda n: ast.dump(n, include_attributes=False)  # noqa: E731
    swapped = Swap().visit(old['fresh_models'])
    physical.producer.require(Swap.count == 1 and dump(swapped) == dump(new['fresh_models']),
                              'fresh_models is not v1 with the pinned-layout compile')
    for name in ('native_checks', 'main'):
        physical.producer.require(dump(old[name]) == dump(new[name]), name + ' differs from v1')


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
        images = dict(zip(order, pool.map(lambda k: layout.compile_layer(plan, layers[k], installed[k][1], scratch), order)))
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
    parser.add_argument('--workers', type=int, default=2)
    a = parser.parse_args()
    own_pins()
    derived()
    main(False, a.workers)
