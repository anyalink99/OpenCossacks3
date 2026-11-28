"""Generate PE32 fixups for direct methods in compiled Delphi property declarations."""
import importlib.util
import json
import struct
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.relative_to(ROOT).as_posix() + "/"
OLD = HERE.parent / "reachable-operand-relocations-20261126"
OFFSETS = {"read": 4, "write": 8, "stored": 12}


def load(path):
    spec = importlib.util.spec_from_file_location("property_fixup_" + path.stem, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


producer = load(OLD / "producer.py")
producer.HERE = HERE
producer.EXP = EXP
producer.PREFIX = "direct_accessor_fixups_28/chunk_"
read = producer.read
require = producer.require


def fields(reader):
    entries = []
    for unit, cls, prop, role, record, output in json.loads(reader(EXP + "selection.json")):
        offset = OFFSETS[role]
        word = (3 << 12) | ((record + offset) & 4095)
        entries.append((output, ".".join((unit, cls, prop, role)), role, struct.pack("<H", word),
                        f"dw (3 << 12) | (({record:#x} + {offset}) & 0xfff)"))
    return sorted(entries)


producer.fields = fields
adapter = load(OLD / "physical.py")
adapter.producer = producer
prior_manifest = producer.prior_manifest
adapter.prior_manifest = prior_manifest
owners = adapter.owners
