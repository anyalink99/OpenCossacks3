"""Physical inventory adapter (third version, keep-one rule): the accepted type emitter fed by compiler-witnessed
anonymous dynamic-array TypeInfo of kept revision rows.

Builds on the SHA-pinned editor-type-declarations-20261126 producer and adapter (as
class-typeinfo-counts-20261130 does). `prior_manifest` peels this family's chunk rewrites
(`anonymous_dynarray_typeinfo_31a/chunk_*`); `owners` recomputes every field from records.json (declare.py)
and replays the chunk plan. records.json itself is re-derived from a fresh compile by verify.py.
"""
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PREVIOUS = HERE.parent / 'editor-type-declarations-20261126'
EXP = HERE.relative_to(ROOT).as_posix() + '/'
PREFIX = 'anonymous_dynarray_typeinfo_31a/chunk_'


def load(name, directory=PREVIOUS):
    spec = spec_from_file_location('anon_dynarray31a_' + name, directory / (name + '.py'))
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


declare = load('declare', HERE)
producer = load('producer')
producer.ROOT = ROOT
producer.HERE = HERE
producer.EXP = EXP
producer.PREFIX = PREFIX


def delta(reader):
    manifest = json.loads(reader('decomp/recovered/project.json'))
    code = [s for s in manifest['sections'] if s['name'] == 'CODE'][0]
    return code['va'] - code['raw_offset']


def fields(reader):
    return declare.fields(reader, EXP, json.loads(reader(EXP + 'selection.json')), delta(reader))


producer.fields = fields
adapter = load('physical')
adapter.producer = producer
prior_manifest = producer.prior_manifest
adapter.prior_manifest = prior_manifest
owners = adapter.owners
