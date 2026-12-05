"""Physical inventory adapter: the accepted type-declaration emitter fed by the accepted declared-kind alignment rule in chunks without a source_strings route (Q-EXECD-5).

Builds on the SHA-pinned editor-type-declarations-20261126 producer and adapter (as
class-metadata-witness-20261130 does): `prior_manifest` peels this batch's chunk rewrites
(`alignment_fill_declared_emitted_2_31/chunk_*`), `owners` recomputes every field from rule.py, replays the chunk
plan and yields one source-owned interval per gap.
"""
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PREVIOUS = HERE.parent / 'editor-type-declarations-20261126'
EXP = HERE.relative_to(ROOT).as_posix() + '/'
PREFIX = 'alignment_fill_declared_emitted_2_31/chunk_'


def load(name, directory=PREVIOUS):
    spec = spec_from_file_location('declared_emitted_31_' + name, directory / (name + '.py'))
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


rule = load('rule', HERE)
producer = load('producer')
producer.ROOT = ROOT
producer.HERE = HERE
producer.EXP = EXP
producer.PREFIX = PREFIX
producer.fields = rule.fields
adapter = load('physical')
adapter.producer = producer
prior_manifest = producer.prior_manifest
adapter.prior_manifest = prior_manifest
owners = adapter.owners
