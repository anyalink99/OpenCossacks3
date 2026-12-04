"""Physical inventory adapter (version 3, class-typeinfo-counts-3-20261204): the accepted type emitter fed by the
version 3 PropCount of redeclaring chains (declare.fields).

Version 2 notes: the accepted type emitter fed by the version 2 declaration list.

Builds on the SHA-pinned editor-type-declarations-20261126 model, producer and adapter (as
detached-class-type-headers-20261128 does). `prior_manifest` peels this batch's chunk rewrites
(`class_typeinfo_counts_30/chunk_*`); `owners` recomputes every field from the declarations
(declare.py) and replays the chunk plan.
"""
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PREVIOUS = HERE.parent / 'editor-type-declarations-20261126'
EXP = HERE.relative_to(ROOT).as_posix() + '/'
PREFIX = 'class_typeinfo_counts_32/chunk_'


def load(name, directory=PREVIOUS):
    spec = spec_from_file_location('typeinfo_counts32_' + name, directory / (name + '.py'))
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
