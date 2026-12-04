"""Physical inventory adapter: the accepted type emitter fed by the interface thunk witness 2 rows.

Versioned copy of interface-thunk-witness-20261204/physical.py (describe.encode is loaded from
compiled-typeinfo-tails-20261130). Builds on the SHA-pinned editor-type-declarations-20261126 producer and adapter.
`prior_manifest` peels this batch's chunk rewrites (`interface_thunk_witness_2_32/chunk_*`); `owners` recomputes every
field from the frozen models and placements (describe.encode) and replays the chunk plan. verify.py proves the models
against a fresh compile of the witness library and the layout witnesses.
"""
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PREVIOUS = HERE.parent / 'editor-type-declarations-20261126'
EXP = HERE.relative_to(ROOT).as_posix() + '/'
PREFIX = 'interface_thunk_witness_2_32/chunk_'


def load(name, directory=PREVIOUS):
    spec = spec_from_file_location('intf_thunk_witness2_32_' + name, directory / (name + '.py'))
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


describe = load('describe', HERE.parent / 'compiled-typeinfo-tails-20261130')
producer = load('producer')
producer.ROOT = ROOT
producer.HERE = HERE
producer.EXP = EXP
producer.PREFIX = PREFIX


def fields(reader):
    place = {k: v['cell'] for k, v in json.loads(reader(EXP + 'placements.json')).items()}
    out = []
    for off, symbol, role, width, model, unit in json.loads(reader(EXP + 'selection.json')):
        data, asm = describe.encode(model, place, width)
        out.append((off, symbol, role, data, asm))
    return out


producer.fields = fields
adapter = load('physical')
adapter.producer = producer
prior_manifest = producer.prior_manifest
adapter.prior_manifest = prior_manifest
owners = adapter.owners
