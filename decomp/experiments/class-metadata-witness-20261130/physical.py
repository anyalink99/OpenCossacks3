"""Physical inventory adapter: the accepted type-declaration emitter fed by the class witness fields."""
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PREVIOUS = HERE.parent / 'editor-type-declarations-20261126'
EXP = HERE.relative_to(ROOT).as_posix() + '/'


def load(name, directory=PREVIOUS):
    spec = spec_from_file_location('class_witness30_' + name, directory / (name + '.py'))
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


witness = load('witness', HERE)
producer = load('producer')
producer.HERE = HERE
producer.EXP = EXP
producer.PREFIX = 'class_metadata_witness_30/chunk_'
producer.fields = witness.fields
adapter = load('physical')
adapter.producer = producer
prior_manifest = producer.prior_manifest
adapter.prior_manifest = prior_manifest
owners = adapter.owners
