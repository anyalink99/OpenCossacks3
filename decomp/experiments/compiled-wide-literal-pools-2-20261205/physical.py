"""Physical inventory adapter: the accepted type emitter fed by compiled WideString literal-pool and init-table pieces (selection.json).

Builds on the SHA-pinned editor-type-declarations-20261126 producer and adapter, like
compiled-literal-pools-4-20261203 and compiled-wide-literal-pools-20261203 (numbered copy). `prior_manifest` peels this batch's chunk rewrites
(`compiled_wide_literal_pools_2_31/chunk_*`); `owners` re-encodes every piece from selection.json (the compiled
bytes) and replays the chunk plan. verify.py proves the values against a fresh compile of the declaring layer (derive.py).
"""
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PREVIOUS = HERE.parent / 'editor-type-declarations-20261126'
EXP = HERE.relative_to(ROOT).as_posix() + '/'
PREFIX = 'compiled_wide_literal_pools_2_31/chunk_'


def load(name, directory=PREVIOUS):
    spec = spec_from_file_location('compiled_wide_literal_2_31_' + name, directory / (name + '.py'))
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


producer = load('producer')
producer.ROOT = ROOT
producer.HERE = HERE
producer.EXP = EXP
producer.PREFIX = PREFIX


def fields(reader):
    out = []
    for off, symbol, role, width, model, layer, function, compiled in json.loads(reader(EXP + 'selection.json')):
        producer.require(model[0] == 'raw' and len(model[1]) == 2 * width, 'Literal model ' + symbol)
        data = bytes.fromhex(model[1])
        out.append((off, symbol, role, data, 'db ' + ', '.join('%#x' % b for b in data)))
    return out


producer.fields = fields
adapter = load('physical')
adapter.producer = producer
prior_manifest = producer.prior_manifest
adapter.prior_manifest = prior_manifest
owners = adapter.owners
