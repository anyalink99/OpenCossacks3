"""Reuse the accepted type emitter for the detached Delphi class declarations."""
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PREVIOUS = HERE.parent / 'editor-type-declarations-20261126'
EXP = HERE.relative_to(ROOT).as_posix() + '/'


def load(name):
    spec = spec_from_file_location('detached_types28_' + name, PREVIOUS / (name + '.py'))
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


encoder = load('model')
producer = load('producer')
producer.HERE = HERE
producer.EXP = EXP
producer.PREFIX = 'detached_type_headers_28/chunk_'
adapter = load('physical')


def fields(reader):
    names = ('types.json', 'placements.json', 'kinds.json', 'selection.json')
    return encoder.fields(*(json.loads(reader(EXP + name)) for name in names))


producer.fields = fields
adapter.producer = producer
prior_manifest = producer.prior_manifest
adapter.prior_manifest = prior_manifest
owners = adapter.owners
