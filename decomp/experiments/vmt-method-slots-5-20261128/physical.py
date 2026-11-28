"""Bind the accepted virtual-slot emitter to the third 2026-11-27 VMT slot selection."""
import importlib.util
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PREVIOUS = HERE.parent / "installed-inherited-slots-20261126"
EXP = HERE.relative_to(ROOT).as_posix() + "/"


def load(name, directory=PREVIOUS):
    path = directory / (name + ".py")
    spec = importlib.util.spec_from_file_location("slots28c_" + name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


declared = load("slots", HERE)
producer = load("producer")
producer.HERE = HERE
producer.EXP = EXP
producer.PREFIX = "vmt_method_slots_28c/chunk_"
producer.fields = declared.emit
adapter = load("physical")
adapter.producer = producer
prior_manifest = producer.prior_manifest
adapter.prior_manifest = prior_manifest
owners = adapter.owners
