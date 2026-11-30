"""Bind the accepted VMT slot emitter to the dynamic method table entry selection."""
import importlib.util
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PREVIOUS = HERE.parent / "installed-inherited-slots-20261126"
EXP = HERE.relative_to(ROOT).as_posix() + "/"


def load(name, directory=PREVIOUS):
    path = directory / (name + ".py")
    spec = importlib.util.spec_from_file_location("dynamic30b_" + name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


declared = load("dynamic", HERE)
producer = load("producer")
producer.HERE = HERE
producer.EXP = EXP
producer.PREFIX = "dynamic_methods_30b/chunk_"
producer.fields = declared.emit
adapter = load("physical")
adapter.producer = producer
prior_manifest = producer.prior_manifest
adapter.prior_manifest = prior_manifest
owners = adapter.owners
