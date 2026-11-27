"""Bind the accepted inherited-slot emitter to the second 2026-11-27 selection."""
import importlib.util
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PREVIOUS = HERE.parent / "installed-inherited-slots-20261126"
EXP = HERE.relative_to(ROOT).as_posix() + "/"


def load(name):
    path = PREVIOUS / (name + ".py")
    spec = importlib.util.spec_from_file_location("inherited27b_" + name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


inheritance = load("inheritance")
# parent bindings may also name bodies of the base Pascal project (same ledger and unique-name check)
_spec = importlib.util.spec_from_file_location("inherited27b_declared", HERE.parent / "declared-method-pointers-20261127/declared.py")
_declared = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_declared)
inheritance.installed = _declared.installed
inheritance.HERE = HERE
inheritance.EXP = EXP
producer = load("producer")
producer.HERE = HERE
producer.EXP = EXP
producer.PREFIX = "inherited_slots_27b/chunk_"


def fields(reader):
    return [(off, label, role, data, asm.replace("dd C3Method_", "dd C3Inherited27b_"))
            for off, label, role, data, asm in inheritance.emit(reader)]


producer.fields = fields
adapter = load("physical")
adapter.producer = producer
prior_manifest = producer.prior_manifest
adapter.prior_manifest = prior_manifest
owners = adapter.owners
