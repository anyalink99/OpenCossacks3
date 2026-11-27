"""PE HIGHLOW words for four-byte image pointer fields that installed sources already own.

A relocation record belongs to the field it relocates. When the field itself is generated from an installed source
(a VMT header pointer, a method slot, a declared data pointer, an operand of an installed body) its PE32 HIGHLOW word
is determined by the field address alone: type 3 in the top four bits and the field's 12-bit page offset. The emitter
writes `dw (3 << 12) | (FIELD & 0xfff)` from the field address; the original relocation catalog only places the word
(it supplies no word values), and [placement.json] records the catalog position of each selected field.
selection.json lists each field and the owner the inventory before installation showed for it.
"""
from pathlib import Path
import importlib.util
import json
import struct

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.relative_to(ROOT).as_posix() + "/"
REC = "decomp/recovered/"
PREFIX = "owned_field_relocations_28/chunk_"


def load(path):
    spec = importlib.util.spec_from_file_location("_owned_reloc28_" + path.parent.name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


common = load(HERE.parent / "reachable-operand-relocations-20261126/producer.py")
common.PREFIX = PREFIX
common.EXP = EXP
require, read, digest = common.require, common.read, common.digest
compose, prior_manifest, pins = common.compose, common.prior_manifest, common.pins


def selection(reader):
    return json.loads(reader(EXP + "selection.json"))["fields"]


def fields(reader):
    entries = []
    placement = json.loads(reader(EXP + "placement.json"))
    sites = {site: owner for site, owner in selection(reader)}
    require(len(placement) == len(sites) and {s for _, s in placement} == set(sites), "Placement differs from selection")
    for out, site in placement:
        word = (3 << 12) | (site & 4095)
        entries.append((out, f"{sites[site]} HIGHLOW", "owned_field", struct.pack("<H", word),
                        f"dw (3 << 12) | ({site:#x} & 0xfff)"))
    require(len({e[0] for e in entries}) == len(entries), "Overlapping relocation placement")
    return sorted(entries)


def check_layout(reader, native):
    base = json.loads(reader(REC + "project-manifest/base.json"))
    reloc, = [s for s in base["sections"] if s["name"] == ".reloc"]
    ops = load(HERE.parent / "pascal-operand-relocations-20261124/operands.py")
    catalog = ops.catalog(native, reloc, base["image_base"])
    observed = []
    for site, owner in selection(reader):
        require(site in catalog, "Field has no linker relocation entry")
        observed.append([catalog[site], site])
    return sorted(observed)
