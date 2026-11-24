"""Generate Delphi published-property descriptors from freshly compiled source classes."""
from collections import defaultdict
from hashlib import sha256
import argparse
import importlib.util
import json
from pathlib import Path
import re
import struct
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
BASE = HERE.parent / "source-vmt-slots-20261124/verify.py"
spec = importlib.util.spec_from_file_location("accepted_slot_source", BASE)
slots = importlib.util.module_from_spec(spec)
spec.loader.exec_module(slots)
from address_link import image_bytes, relocation_types

FIELDS = {"get":(4,4), "set":(8,4), "stored":(12,4), "index":(16,4), "default":(20,4), "ordinal":(24,2)}
SELECTION = HERE/"selection.json"
TYPINFO = ROOT/"decomp/reference/delphi7/Source/Rtl/Common/TypInfo.pas"
read, encode, require = slots.read, slots.encode, slots.require


def short(pe, va):
    length = image_bytes(pe,va,1)[0]
    return image_bytes(pe,va+1,length).decode("latin1") if length else ""


def records(pe, vmt, name, unit):
    rtti = slots.longword(pe,vmt-60)
    if not rtti or image_bytes(pe,rtti,1) != b"\x07" or short(pe,rtti+1).casefold() != name:
        return {}
    data = rtti+2+len(name)
    if slots.longword(pe,data) != vmt or short(pe,data+10).casefold() != unit:
        return {}
    count_at = data+11+len(unit)
    count, = struct.unpack("<H",image_bytes(pe,count_at,2))
    require(count<=4096,"Unbounded TPropData")
    current = count_at+2
    props = {}
    for _ in range(count):
        pname = short(pe,current+26)
        require(pname and pname.casefold() not in props,"Duplicate or empty published property")
        props[pname.casefold()] = current
        current += 27+len(pname)
    return props


def typestr(pe, prop):
    info_ref = slots.longword(pe,prop)
    info = slots.longword(pe,info_ref)
    return image_bytes(pe,info,1)[0],short(pe,info+1).casefold()


def declared_properties(path):
    # Preserve quoted contents while removing Pascal comments.
    s = re.sub(rb"(?s)'(?:[^']|'')*'|\(\*.*?\*\)|\{.*?\}|//[^\r\n]*",
               lambda m:m[0] if m[0].startswith(b"'") else b" ",path.read_bytes())
    result = {}
    for m in re.finditer(rb"(?im)^\s*(\w+)\s*=\s*class(?:\s*\([^)]*\))?\s*(?:\r?\n|$)",s):
        end = re.search(rb"(?im)^\s*end\s*;",s[m.end():])
        if end:
            members = re.findall(rb"(?im)^\s*property\s+(\w+)\b",s[m.end():m.end()+end.start()])
            result[m[1].decode("latin1").casefold()] = {p.decode("latin1").casefold() for p in members}
    return result


def collect(manifest, discovery):
    image = slots.base.engine.load_image()
    meta = read(slots.META)
    require(meta["input_sha256"]==slots.BASELINE,"Wrong RTTI input")
    source = TYPINFO.read_text(encoding="latin1")
    require("  TPropInfo = packed record" in source and "    NameIndex: SmallInt;" in source,"Delphi layout changed")
    mask = slots.dependencies(manifest,image.__data__,1,False)[0] if discovery else None
    native_reloc = relocation_types(image)
    result = {}
    for slug in slots.SEEDS:
        seed, = [l for l in manifest["pascal_layers"] if l.get("module")==slug]
        with tempfile.TemporaryDirectory(dir=ROOT/".local",prefix="rtti24-") as tmp:
            work = Path(tmp)/"c"
            compiled,_ = slots.base.shared.compile_owned(slots.base.helper,work,seed)
            crel = relocation_types(compiled)
            vmts = slots.classes(compiled)
            declarations = {Path(r["path"]).stem.casefold():declared_properties(work/r["path"])
                            for r in seed["sources"] if r["path"].lower().endswith(".pas")}
            for cls in meta["classes"]:
                name = cls["name"].casefold()
                unit = (cls.get("unit") or "").casefold()
                if not cls["properties"] or name not in declarations.get(unit,{}) or len(vmts[name])!=1:
                    continue
                cv, = vmts[name]
                nv = cls["vmt"]
                if slots.longword(compiled,cv-40)!=cls["size"] or slots.longword(image,nv-40)!=cls["size"]:
                    continue
                cp = records(compiled,cv,name,unit)
                np = records(image,nv,name,unit)
                for prop in cls["properties"]:
                    pn = prop["name"].casefold()
                    if pn not in declarations[unit][name] or pn not in cp or np.get(pn)!=prop["address"]:
                        continue
                    ca,va = cp[pn],np[pn]
                    if typestr(compiled,ca)!=typestr(image,va):
                        continue
                    for role,(delta,width) in FIELDS.items():
                        address = va+delta
                        if address in native_reloc or ca+delta in crel:
                            continue
                        raw = image_bytes(compiled,ca+delta,width)
                        value = int.from_bytes(raw,"little")
                        if raw != image_bytes(image,address,width):
                            continue
                        if role in ("get","set","stored") and not (value in (0,1) or value>>24 in (0xfe,0xff)):
                            continue
                        kind,argument = describe(role,value,width)
                        offset = image.get_offset_from_rva(address-manifest["image_base"])
                        if mask is not None and not all(mask[offset:offset+width]):
                            continue
                        result.setdefault(offset,[offset,cls["name"],unit,pn,role,kind,argument,slug])
    return sorted(result.values())


def describe(role, value, width):
    if role in ("get","set","stored"):
        if value >> 24 == 0xff:
            return "instance_field_offset", value & 0xffffff
        if value >> 24 == 0xfe:
            offset = (value & 0xffff) - (0x10000 if value & 0x8000 else 0)
            require(0xfe000000 | (offset & 0xffff) == value,"Unexpected virtual accessor padding")
            return "virtual_method_offset", offset
        return ("stored_boolean" if role == "stored" else "absent_accessor"), value
    if role in ("index","default") and value == 0x80000000:
        return ("no_index" if role == "index" else "no_default"), 0
    return {"index":"property_index","default":"default_value","ordinal":"name_index"}[role], int.from_bytes(value.to_bytes(width,"little"),"little",signed=True)


def expression(kind, value, width):
    if kind == "instance_field_offset":
        return f"(0xff << 24) | {value}", 0xff000000 | value
    if kind == "virtual_method_offset":
        return f"(0xfe << 24) | ({value} & 0xffff)", 0xfe000000 | (value & 0xffff)
    if kind in ("no_index","no_default"):
        require(value == 0,"Sentinel has an unexpected argument")
        return "(1 << 31)", 0x80000000
    require(kind in ("property_index","default_value","name_index","stored_boolean","absent_accessor"),"Unknown field role")
    return str(value), value & ((1 << (width*8))-1)


def typed_entries(root):
    rows = read(SELECTION)
    proof = read(HERE/"proof.json")
    require(sha256(encode(rows)).hexdigest()==proof["selection_sha256"],"RTTI description changed")
    for output,name,unit,prop,role,kind,value,slug in rows:
        width=FIELDS[role][1]
        asm,number=expression(kind,value,width)
        yield output,width,asm,number


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--discover",action="store_true")
    parser.add_argument("--freeze",action="store_true")
    args=parser.parse_args()
    m=read(ROOT/"decomp/recovered/project.json")
    candidates=collect(m,args.discover)
    rows=candidates if args.discover or args.freeze else read(SELECTION)
    if not args.discover and not args.freeze:
        live=set(map(tuple,candidates))
        require(all(tuple(r) in live for r in rows),"Fresh Pascal property layout changed")
    section,=[s for s in m["sections"] if s["name"]=="CODE"]
    spans=[]
    for pos,name,unit,prop,role,kind,value,slug in rows:
        va=section["va"]+pos-section["raw_offset"];w=FIELDS[role][1]
        require(not spans or va>=spans[-1][1],"Overlapping published property fields")
        if spans and va==spans[-1][1]:
            spans[-1][1]+=w
        else:
            spans.append([va,va+w])
    batch={"targets":[{"va":spans[0][0],"ranges":spans}]} if spans else {"targets":[]}
    proof={"physical_bytes":sum(b-a for a,b in spans),"fields":len(rows),"properties":len({(r[1],r[3]) for r in rows}),
           "classes":len({r[1] for r in rows}),"selection_sha256":sha256(encode(rows)).hexdigest(),"native_sha256":slots.BASELINE}
    print(proof,flush=True)
    if args.discover:
        (HERE/"recovery-targets.json").write_bytes(encode(batch))
        return
    require(batch==read(HERE/"recovery-targets.json"),"Reservation differs")
    if args.freeze:
        for p,content in [(SELECTION,rows),(HERE/"proof.json",proof)]:
            with p.open("xb") as out:
                out.write(encode(content))
    require(proof==read(HERE/"proof.json"),"Different published property proof")
    raw=(ROOT/"decomp/game/cossacks.exe").read_bytes()
    output=bytearray(raw)
    for o,w,expr,value in typed_entries(ROOT):
        output[o:o+w]=bytes(x^255 for x in output[o:o+w])
    for o,w,expr,value in typed_entries(ROOT):
        output[o:o+w]=value.to_bytes(w,"little")
    require(output==raw,"Typed published property replay differs")


if __name__=="__main__":
    main()
