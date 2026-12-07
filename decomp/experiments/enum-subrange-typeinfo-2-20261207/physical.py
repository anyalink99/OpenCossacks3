"""Physical inventory adapter: the accepted type emitter fed by the declared enumeration subranges (declare.py).

Builds on the SHA-pinned editor-type-declarations-20261126 producer and adapter. `prior_manifest` peels this
batch's chunk rewrites (`enum_subrange_typeinfo_2_33/chunk_*`; version 2); `owners` recomputes every field from the
declarations and replays the chunk plan.
"""
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PREVIOUS = HERE.parent / 'editor-type-declarations-20261126'
EXP = HERE.relative_to(ROOT).as_posix() + '/'
PREFIX = 'enum_subrange_typeinfo_2_33/chunk_'


def load(name, directory=PREVIOUS):
    spec = spec_from_file_location('subrange2_33_' + name, directory / (name + '.py'))
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


declare = load('declare', HERE)
producer = load('producer')
producer.ROOT = ROOT
producer.HERE = HERE
producer.EXP = EXP
producer.PREFIX = PREFIX


def fields(reader):
    return declare.fields(reader, EXP, json.loads(reader(EXP + 'selection.json')))


producer.fields = fields
adapter = load('physical')
adapter.producer = producer
prior_manifest = producer.prior_manifest
adapter.prior_manifest = prior_manifest
owners = adapter.owners
