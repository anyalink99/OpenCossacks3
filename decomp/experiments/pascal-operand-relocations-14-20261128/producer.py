"""PE HIGHLOW words for the pointer members of independently accepted Delphi type declarations."""
from pathlib import Path
import importlib.util
import json
import struct

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
EXP=HERE.relative_to(ROOT).as_posix()+"/"
REC="decomp/recovered/"
PREFIX="pascal_operand_relocations_28f/chunk_"


def load(path):
    spec=importlib.util.spec_from_file_location("_rtti_reloc_"+path.parent.name,path)
    module=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


common=load(HERE.parent/"reachable-operand-relocations-20261126/producer.py")
common.PREFIX=PREFIX
common.EXP=EXP
require,read,digest=common.require,common.read,common.digest
compose,prior_manifest,pins=common.compose,common.prior_manifest,common.pins
OPS = HERE.parent/"pascal-operand-relocations-20261124/operands.py"


def fields(reader):
    rows=json.loads(reader(EXP+"selection.json"))
    return [(out,f"Pascal {owner:#x}+{delta:#x}","operand",struct.pack("<H",0x3000|((owner+delta)&4095)),
             f"dw (3 << 12) | (({owner:#x}+{delta}) & 0xfff)") for out,owner,delta in rows]


def verify_sites(reader,project,native):
    rows=json.loads(reader(EXP+"selection.json"))
    ops=load(OPS)
    ledger=json.loads(reader("recovery/accepted.json"))
    require(ops.source_fields(project,ledger,rows)==json.loads(reader(EXP+"sources.json")),"Changed Pascal operand proofs")
    manifest=project
    section,=(s for s in manifest["sections"] if s["name"]==".reloc")
    table=load(OPS).catalog(native,section,manifest["image_base"])
    require(all(table[owner+delta]==offset for offset,owner,delta in rows),"Different original HIGHLOW site")
