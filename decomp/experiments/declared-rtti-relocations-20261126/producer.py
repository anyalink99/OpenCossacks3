"""PE HIGHLOW words for the pointer members of independently accepted Delphi type declarations."""
from pathlib import Path
import importlib.util
import json
import struct

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
EXP=HERE.relative_to(ROOT).as_posix()+"/"
REC="decomp/recovered/"
PREFIX="declared_rtti_relocations/chunk_"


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
sources={"editor-published-schema-20261126":{"type"},"editor-type-declarations-20261126":{"self","parent","vmt"}}


def pointers(reader):
    base=json.loads(reader(REC+"project-manifest/base.json"))
    code,=[s for s in base["sections"] if s["name"]=="CODE"]
    result={}
    for experiment,roles in sources.items():
        src=load(HERE.parent/experiment/"producer.py")
        for at,label,role,data,_ in src.fields(reader):
            if role not in roles or data==bytes(4):continue
            require(len(data)==4,"Invalid source pointer width")
            address=at+code["va"]-code["raw_offset"]
            require(address not in result,"Duplicate declared pointer")
            result[address]=(label,role,data,at)
    return result


def fields(reader):
    ptrs=pointers(reader)
    entries=[]
    for out,site in json.loads(reader(EXP+"placement.json")):
        name,role,_,_=ptrs[site]
        word=(3<<12)|(site&4095)
        entries.append((out,name+" HIGHLOW",role,struct.pack("<H",word),f"dw (3 << 12) | ({site:#x} & 0xfff)"))
    require(len(entries)==len(ptrs) and len({r[0] for r in entries})==len(ptrs),"Incomplete or overlapping relocation placement")
    return entries


def check_layout(reader,native):
    base=json.loads(reader(REC+"project-manifest/base.json"))
    reloc,=[s for s in base["sections"] if s["name"]==".reloc"]
    ops=load(HERE.parent/"pascal-operand-relocations-20261124/operands.py")
    catalog=ops.catalog(native,reloc,base["image_base"])
    observed=[]
    for site,(name,role,data,at) in pointers(reader).items():
        require(native[at:at+4]==data and site in catalog,"Native pointer or linker entry differs")
        observed.append([catalog[site],site])
    return sorted(observed)
