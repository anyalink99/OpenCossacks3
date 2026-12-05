"""Physical inventory adapter (class-reflection-tables-2-20261205): the accepted type emitter fed by the
class-table pointer and count words of fully owned published-field tables (declare.fields).

Builds on the SHA-pinned editor-type-declarations-20261126 model, producer and adapter (as class-typeinfo-counts-2..4 do).
`prior_manifest` peels this batch's chunk rewrites (`class_reflection_tables_2/chunk_*`); `owners` recomputes every
field from the accepted class-reflection-tables rows and the class catalogue (declare.py) and replays the chunk plan.
"""
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PREVIOUS = HERE.parent / 'editor-type-declarations-20261126'
EXP = HERE.relative_to(ROOT).as_posix() + '/'
PREFIX = 'class_reflection_tables_2/chunk_'


def load(name, directory=PREVIOUS):
    spec = spec_from_file_location('reflection_tables2_' + name, directory / (name + '.py'))
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


declare = load('declare', HERE)
producer = load('producer')
producer.ROOT = ROOT
producer.HERE = HERE
producer.EXP = EXP
producer.PREFIX = PREFIX


def code_delta(reader):
    manifest = json.loads(reader('decomp/recovered/project.json'))
    code = [s for s in manifest['sections'] if s['name'] == 'CODE'][0]
    return code['va'] - code['raw_offset']


def fields(reader):
    return declare.fields(reader, json.loads(reader(EXP + 'selection.json')), code_delta(reader))


producer.fields = fields
adapter = load('physical')
adapter.producer = producer
prior_manifest = producer.prior_manifest
adapter.prior_manifest = prior_manifest
owners = adapter.owners
