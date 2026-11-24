"""Regenerate Delphi RTTI from stock Pascal types, compiler descriptors and named bindings."""
from collections import defaultdict
import argparse
import importlib.util
import json
from pathlib import Path
import re
import struct
import tempfile

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
def load(name, path):
    spec=importlib.util.spec_from_file_location(name,path)
    module=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module
props=load("typed_properties", HERE.parent/"source-rtti-property-fields-20261124/verify.py")
slots=props.slots
from address_link import image_bytes, relocation_types
read,require,encode=slots.read,slots.require,slots.encode
KINDS="unknown integer char enumeration float short_string set class method wide_char ansi_string wide_string variant array record interface int64 dynamic_array".split()
ORDINALS="signed_byte unsigned_byte signed_word unsigned_word signed_long unsigned_long".split()
FLOATS="single double extended comp currency".split()
METHODS="procedure function constructor destructor class_procedure class_function safe_procedure safe_function".split()
FLAGS="var const array address reference out".split()
BASELINE=slots.BASELINE
SEL=HERE/"selection.json"


def string(pe, at):
    return props.short(pe,at)


def number(pe, at, width, signed=False):
    return int.from_bytes(image_bytes(pe,at,width),"little",signed=signed)


def bindings(pe):
    rel=relocation_types(pe)
    by_name=defaultdict(set)
    by_start={}
    for cell in rel:
        if rel[cell]!=3 or slots.longword(pe,cell)!=cell+4:
            continue
        info=cell+4
        kind=number(pe,info,1)
        if not 0<kind<len(KINDS):
            continue
        label=string(pe,info+1)
        if not re.fullmatch(r"[A-Za-z_][A-Za-z0-9_.]*",label):
            continue
        key=(KINDS[kind],label.casefold())
        by_name[key].add(info)
        by_start[info]=key
    return by_name,by_start


def descriptions(pe, info, by_start):
    """Emit semantic fields of one packed TTypeInfo/TTypeData, never padding."""
    kind,label=by_start[info]
    rel=relocation_types(pe)
    result={}
    at=info-4
    def put(role,encoding,value,width):
        nonlocal at
        result[role]=(at,encoding,value,width)
        at+=width
    def text(role):
        value=string(pe,at)
        # D7 type, parameter and enumerator identifiers are ASCII.
        if not value.isascii() and value:
            raise ValueError("non-ASCII RTTI identifier")
        put(role,"shortstring",value,1+len(value))
        return value
    def field(role,width,signed=False):
        value=number(pe,at,width,signed)
        put(role,"signed" if signed else "unsigned",value,width)
        return value
    def enum(role,names):
        value=number(pe,at,1)
        if value>=len(names):
            raise ValueError("invalid Delphi ordinal")
        put(role,role,names[value],1)
        return value
    def pointer(role):
        addr=slots.longword(pe,at)
        if addr==0:
            if at in rel:
                raise ValueError("relocated nil")
            put(role,"nil",None,4)
            return
        if rel.get(at)!=3 or addr+4 not in by_start:
            raise ValueError("unidentified type reference cell")
        put(role,"type_ref",list(by_start[addr+4]),4)
    put("typeinfo_self","type_addr",[kind,label],4)
    enum("type_kind",KINDS)
    text("name")
    if kind in ("integer","char","wide_char","enumeration","set"):
        enum("ordinal_storage",ORDINALS)
        if kind=="set":
            pointer("set_element")
        else:
            low=field("minimum",4,True)
            high=field("maximum",4,True)
            if kind=="enumeration":
                pointer("enum_base")
                if result["enum_base"][2]==[kind,label] and 0<=low<=high<4096:
                    for i in range(low,high+1):
                        item=text("enum_name_"+str(i))
                        if not re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*",item):
                            raise ValueError("invalid enumerator")
                    text("enum_unit")
    elif kind=="float":
        enum("float_format",FLOATS)
    elif kind=="short_string":
        field("maximum_length",1)
    elif kind=="int64":
        field("minimum",8,True);field("maximum",8,True)
    elif kind=="method":
        method=enum("method_kind",METHODS)
        count=field("parameter_count",1)
        if count>64:
            raise ValueError("invalid method count")
        for i in range(count):
            bits=number(pe,at,1)
            if bits >= 1<<len(FLAGS):
                raise ValueError("invalid parameter flag")
            put("flags_"+str(i),"parameter_flags",[f for b,f in enumerate(FLAGS) if bits & (1<<b)],1)
            text("param_"+str(i));text("type_"+str(i))
        if method in (1,5,7):
            text("result_type")
    elif kind=="class":
        vmt=slots.longword(pe,at)
        if rel.get(at)!=3 or slots.longword(pe,vmt-60)!=info:
            raise ValueError("invalid class back reference")
        put("class_vmt","class_addr",label,4)
        pointer("parent_typeinfo")
        field("total_props",2)
        text("declaring_unit")
        field("local_props",2)
    return result


def literal(model, layout, class_layout, methods=None):
    encoding, value, width=model
    if encoding=="shortstring":
        raw=value.encode("ascii")
        return bytes([len(raw)])+raw
    if encoding=="type_ref" or encoding=="type_addr":
        value=layout[tuple(value)]-(4 if encoding=="type_ref" else 0)
    elif encoding=="method_addr":
        value, = methods[value]
    elif encoding=="class_addr":
        value=class_layout[value]
    elif encoding=="nil":
        value=0
    elif encoding=="parameter_flags":
        value=sum(1<<FLAGS.index(flag) for flag in value)
    elif encoding in ("type_kind","ordinal_storage","float_format","method_kind"):
        value={"type_kind":KINDS,"ordinal_storage":ORDINALS,"float_format":FLOATS,"method_kind":METHODS}[encoding].index(value)
    elif encoding not in ("signed","unsigned"):
        raise ValueError("unknown semantic RTTI field")
    return value.to_bytes(width,"little",signed=encoding=="signed")


def declared(source):
    text=re.sub(rb"(?s)'(?:[^']|'')*'|\(\*.*?\*\)|\{.*?\}|//[^\r\n]*",b" ",source)
    return {s.decode("ascii").casefold() for s in re.findall(rb"(?im)^\s*([A-Za-z_]\w*)\s*=\s*[^=]",text)}


def discovery(manifest, opaque_only):
    image=slots.base.engine.load_image()
    nn,ns=bindings(image)
    meta=read(slots.META)
    nv={r["name"].casefold():r["vmt"] for r in meta["classes"]}
    native_layout={key:next(iter(pos)) for key,pos in nn.items() if len(pos)==1}
    methods=slots.symbols(manifest,read(ROOT/"recovery/accepted.json"))
    native_names=slots.names_and_bounds()[0]
    mask=slots.dependencies(manifest,image.__data__,1,False)[0] if opaque_only else None
    results={}
    ndescs={}
    for slug in slots.SEEDS:
        seed,=[l for l in manifest["pascal_layers"] if l.get("module")==slug]
        with tempfile.TemporaryDirectory(dir=ROOT/".local",prefix="types24-") as tmp:
            work=Path(tmp)/"c"
            c,map_text=slots.base.shared.compile_owned(slots.base.helper,work,seed)
            by_method=defaultdict(set)
            by_address=defaultdict(set)
            for entry in slots.base.map_entries(map_text,c):
                if entry["segment"]==1:
                    label=entry["symbol"].casefold()
                    by_method[label].add(entry["address"]); by_address[entry["address"]].add(label)
            cn,cs=bindings(c)
            source_types=defaultdict(set)
            for src in seed["sources"]:
                path=Path(src["path"])
                if path.suffix.casefold()==".pas":
                    for label in declared((work/path).read_bytes()):
                        source_types[label].add(path.stem.casefold())
            for key,compiled in cn.items():
                kind,name=key
                if len(compiled)!=1 or key not in native_layout or len(source_types[name])!=1:
                    continue
                ca,=compiled;va=native_layout[key]
                try:
                    left=descriptions(c,ca,cs)
                    if va not in ndescs:
                        ndescs[va]=descriptions(image,va,ns)
                    right=ndescs[va]
                except (ValueError,KeyError,IndexError, struct.error):
                    continue
                source_unit,=source_types[name]
                for role,(at,encoding,value,width) in left.items():
                    other=right.get(role)
                    if not other or (encoding,value,width)!=other[1:]:
                        continue
                    addr=other[0]
                    model=[encoding,value,width]
                    try:
                        payload=literal(model,native_layout,nv)
                    except (KeyError,OverflowError):
                        continue
                    if payload!=image_bytes(image,addr,width) or (at-ca)!=(addr-va):
                        continue
                    pos=image.get_offset_from_rva(addr-manifest["image_base"])
                    if mask is not None and not all(mask[pos:pos+width]):
                        continue
                    results.setdefault(pos,[pos,name,kind,role,model,slug,source_unit])
            cvmts=slots.classes(c)
            for cls in meta["classes"]:
                cl=cls["name"].casefold(); unit=(cls.get("unit") or "").casefold()
                if unit not in source_types[cl] or len(cvmts[cl])!=1 or not cls["properties"]:
                    continue
                cv,=cvmts[cl];nvmt=cls["vmt"]
                if slots.longword(c,cv-40)!=cls["size"] or slots.longword(image,nvmt-40)!=cls["size"]:
                    continue
                cp=props.records(c,cv,cl,unit);np=props.records(image,nvmt,cl,unit)
                for prop in cls["properties"]:
                    pn=prop["name"].casefold()
                    if pn not in cp or np.get(pn)!=prop["address"]:
                        continue
                    lp=cp[pn];rp=np[pn]
                    a=slots.longword(c,lp)+4;b=slots.longword(image,rp)+4
                    if a not in cs or b not in ns or cs[a]!=ns[b] or native_layout.get(ns[b])!=b:
                        continue
                    if relocation_types(c).get(lp)!=3 or relocation_types(image).get(rp)!=3:
                        continue
                    pos=image.get_offset_from_rva(rp-manifest["image_base"])
                    if mask is None or all(mask[pos:pos+4]):
                        results.setdefault(pos,[pos,cl,"property",pn+".type",["type_ref",list(cs[a]),4],slug,unit])
                    literal_name=string(c,lp+26)
                    if literal_name==string(image,rp+26) and literal_name.isascii():
                        field_pos=pos+26
                        width=1+len(literal_name)
                        if mask is None or all(mask[field_pos:field_pos+width]):
                            results.setdefault(field_pos,[field_pos,cl,"property",pn+".name",["shortstring",literal_name,width],slug,unit])
                    for role,delta in (("get",4),("set",8),("stored",12)):
                        if relocation_types(c).get(lp+delta)!=3 or relocation_types(image).get(rp+delta)!=3:
                            continue
                        dest=slots.longword(c,lp+delta)
                        labels=[sym for sym in by_address[dest] if by_method[sym]=={dest} and
                                len(methods[sym])==1 and methods[sym]==native_names.get(sym)]
                        if len(labels)!=1 or methods[labels[0]]!={slots.longword(image,rp+delta)}:
                            continue
                        field_pos=pos+delta
                        if mask is None or all(mask[field_pos:field_pos+4]):
                            results.setdefault(field_pos,[field_pos,cl,"property",pn+"."+role,
                                                        ["method_addr",labels[0],4],slug,unit])
    return sorted(results.values()),native_layout,nv




def physical_ranges(manifest, rows):
    section,=[s for s in manifest["sections"] if s["name"]=="CODE"]
    spans=[]
    for o,cl,k,role,model,seed,unit in rows:
        a=o+section["va"]-section["raw_offset"]; b=a+model[2]
        require(not spans or spans[-1][1]<=a,"Overlapping RTTI fields")
        if spans and spans[-1][1]==a:
            spans[-1][1]=b
        else:
            spans.append([a,b])
    return {"targets":[{"va":spans[0][0],"ranges":spans}]}


def placements(rows, native_types, native_classes):
    used_types={tuple(r[4][1]) for r in rows if r[4][0] in ("type_addr","type_ref")}
    used_classes={r[4][1] for r in rows if r[4][0]=="class_addr"}
    return {"types":[[k,n,native_types[k,n]] for k,n in sorted(used_types)],
            "classes":{k:native_classes[k] for k in sorted(used_classes)}}


def source_entries(root):
    root=Path(root)
    rows=read(SEL)
    locations=read(HERE/"bindings.json")
    proof=read(HERE/"proof.json")
    require(slots.sha256(encode(rows)).hexdigest()==proof["selection_sha256"] and
            slots.sha256(encode(locations)).hexdigest()==proof["bindings_sha256"],"Semantic RTTI inputs changed")
    types={(k,n):a for k,n,a in locations["types"]}
    methods=slots.symbols(read(root/"decomp/recovered/project.json"),read(root/"recovery/accepted.json"))
    for offset,owner,kind,role,model,seed,unit in rows:
        yield offset, f"{unit}.{owner}.{role}", literal(model,types,locations["classes"],methods)


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--discover",action="store_true")
    parser.add_argument("--freeze",action="store_true")
    args=parser.parse_args()
    manifest=read(ROOT/"decomp/recovered/project.json")
    candidates,tl,cl=discovery(manifest,args.discover or args.freeze)
    rows=candidates if args.discover or args.freeze else read(SEL)
    if not args.discover and not args.freeze:
        live={encode(r) for r in candidates}
        require(all(encode(r) in live for r in rows),"Fresh RTTI descriptors differ")
    batch=physical_ranges(manifest,rows)
    layouts=placements(rows,tl,cl)
    proof={"physical_bytes":sum(r[4][2] for r in rows),"fields":len(rows),"type_or_class_owners":len({(r[2],r[1]) for r in rows}),
           "selection_sha256":slots.sha256(encode(rows)).hexdigest(),"bindings_sha256":slots.sha256(encode(layouts)).hexdigest(),"native_sha256":BASELINE}
    print(proof,flush=True)
    if args.discover:
        (HERE/"recovery-targets.json").write_bytes(encode(batch))
        return
    require(batch==read(HERE/"recovery-targets.json"),"Changed reservation")
    if args.freeze:
        for p,value in ((SEL,rows),(HERE/"bindings.json",layouts),(HERE/"proof.json",proof)):
            with p.open("xb") as out:
                out.write(encode(value))
    require(proof==read(HERE/"proof.json") and layouts==read(HERE/"bindings.json"),"Fresh named type bindings differ")
    native=(ROOT/"decomp/game/cossacks.exe").read_bytes()
    output=bytearray(native)
    for offset,label,payload in source_entries(ROOT):
        output[offset:offset+len(payload)]=bytes(x^255 for x in output[offset:offset+len(payload)])
    for offset,label,payload in source_entries(ROOT):
        output[offset:offset+len(payload)]=payload
    require(output==native,"Typed RTTI producer failed damaged-input challenge")


if __name__=="__main__":
    main()
