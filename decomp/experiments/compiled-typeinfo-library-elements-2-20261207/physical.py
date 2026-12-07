"""Physical inventory adapter of the library-DCU module version 2 (version 1's adapter with the prefix compiled_typeinfo_library_elements_2/).

The accepted type emitter fed by compiled TypeInfo field models (selection.json).

Version 2 of compiled-typeinfo-tails-20261130/physical.py with its own chunk prefix (`compiled_typeinfo_tails_31/`).
Builds on the SHA-pinned editor-type-declarations-20261126 producer and adapter. `prior_manifest` peels this
batch's chunk rewrites; `owners` recomputes every field from the frozen models and placements (describe.encode of
version 1, unchanged) and replays the chunk plan. verify.py proves the models against a fresh compile of each
installed layer.
"""
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PREVIOUS = HERE.parent / 'editor-type-declarations-20261126'
V1 = HERE.parent / 'compiled-typeinfo-tails-20261130'
EXP = HERE.relative_to(ROOT).as_posix() + '/'
PREFIX = 'compiled_typeinfo_library_elements_2/chunk_'


def load(name, directory=PREVIOUS):
    spec = spec_from_file_location('compiled_libelem2_' + name, directory / (name + '.py'))
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


describe = load('describe', V1)
producer = load('producer')
producer.ROOT = ROOT
producer.HERE = HERE
producer.EXP = EXP
producer.PREFIX = PREFIX


def fields(reader):
    place = {k: v['cell'] for k, v in json.loads(reader(EXP + 'placements.json')).items()}
    out = []
    for off, symbol, role, width, model, layer in json.loads(reader(EXP + 'selection.json')):
        data, asm = describe.encode(model, place, width)
        out.append((off, symbol, role, data, asm))
    return out


producer.fields = fields
adapter = load('physical')
adapter.producer = producer
prior_manifest = producer.prior_manifest
adapter.prior_manifest = prior_manifest
owners = adapter.owners
