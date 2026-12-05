"""Bind the accepted VMT slot emitter to the published-property accessor (TPropInfo GetProc/SetProc/StoredProc) selection."""
import importlib.util
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PREVIOUS = HERE.parent / "installed-inherited-slots-20261126"
EXP = HERE.relative_to(ROOT).as_posix() + "/"


def load(name, directory=PREVIOUS):
    path = directory / (name + ".py")
    spec = importlib.util.spec_from_file_location("accessors30b_" + name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


declared = load("accessors", HERE)
producer = load("producer")
producer.HERE = HERE
producer.EXP = EXP
producer.PREFIX = "property_accessors_30b/chunk_"
producer.fields = declared.emit
adapter = load("physical")
adapter.producer = producer
prior_manifest = producer.prior_manifest
adapter.prior_manifest = prior_manifest
owners = adapter.owners
