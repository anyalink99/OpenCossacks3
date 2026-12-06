"""Use the project's typed-field emitter for two compiler-generated InstanceSize fields."""
import importlib.util
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
BASE = HERE.parent / 'editor-type-declarations-20261126'


def load(name, file):
    spec = importlib.util.spec_from_file_location(name, file)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def fields(reader):
    return [(r['offset'], r['symbol'], 'instance_size', r['size'].to_bytes(4, 'little'), 'dd ' + str(r['size']))
            for r in json.loads(reader(producer.EXP + 'selection.json'))]


producer = load('_stock_size_emitter', BASE / 'producer.py')
producer.HERE = HERE
producer.EXP = HERE.relative_to(ROOT).as_posix() + '/'
producer.PREFIX = 'stock_class_sizes_01/chunk_'
producer.fields = fields
adapter = load('_stock_size_inventory', BASE / 'physical.py')
adapter.producer = producer
adapter.prior_manifest = producer.prior_manifest
prior_manifest = producer.prior_manifest
owners = adapter.owners
