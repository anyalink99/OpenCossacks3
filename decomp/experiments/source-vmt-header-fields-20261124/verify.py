"""Reconstruct Delphi 7 class header fields using class layout, named methods and optional tables."""
from collections import Counter,defaultdict
from hashlib import sha256
import argparse
import importlib.util
import json
from pathlib import Path
import re
import struct
import sys

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
sys.path.insert(0,str(ROOT/"tools"))
from recovery_opaque_audit import dependencies
spec=importlib.util.spec_from_file_location("vmt_header_abi",HERE.parent/"vmt-header-relocations-20261124"/"headers.py")
abi_module=importlib.util.module_from_spec(spec)
spec.loader.exec_module(abi_module)
get=abi_module.get
encoded=abi_module.encoded
require=abi_module.require
IDR="derived/cossacks_idr.map"
OPTIONAL={"vmtIntfTable","vmtAutoTable","vmtInitTable","vmtTypeInfo","vmtFieldTable","vmtMethodTable","vmtDynamicTable"}
DESCRIPTORS={"vmtInitTable":"managed_fields","vmtFieldTable":"fields","vmtMethodTable":"methods","vmtDynamicTable":"dynamic_methods","vmtTypeInfo":"rtti"}

def symbols(root):
    by_name=defaultdict(set)
    for off,label,va in re.findall(r"^\s*0001:([0-9a-f]+)\s+(\S+)_([0-9a-f]{8})\s*$",
                                   (root/IDR).read_text(encoding="latin1"),re.I|re.M):
        addr=int(va,16)
        if 0x401000+int(off,16)==addr:
            by_name[label].add(addr)
    return {k:next(iter(v)) for k,v in by_name.items() if len(v)==1}

def abi(root):
    return abi_module.declared_offsets(root)

def layout(root):
    meta=get(root/abi_module.META)
    return {c["vmt"]:c for c in meta["classes"]}

def physical(section, va):
    return section["raw_offset"] + va - section["va"]

def materialize(rows, defs, classes, native_symbols):
    values={}
    for table,field,mode,operand in rows:
        key=(table,field)
        require(key not in values and table in classes and field in defs,"Invalid or duplicate VMT field")
        values[key]=(mode,operand)
    resolved={}
    def value(key, path):
        if key in resolved:return resolved[key]
        require(key not in path, "Cyclic class inheritance")
        table,field=key
        c=classes[table]; mode,operand=values[key]
        vslots=len(c["virtual_methods"])
        field_table=table+4*vslots
        if mode=="self": result=table
        elif mode=="parent": result=c["parent"]+defs["vmtSelfPtr"]
        elif mode=="nil": result=0
        elif mode=="root-size": result=4
        elif mode=="after-virtuals": result=field_table
        elif mode=="after-managed": result=field_table+10+8*len(c["managed_fields"])
        elif mode=="runtime-method": result=native_symbols[operand]
        elif mode=="inherited": result=value((c["parent"],field),path|{key})
        else:raise ValueError("Unknown class header expression")
        resolved[key]=result
        return result
    for key in values:value(key,set())
    return resolved

def reloc_sites(manifest,native):
    sec=next(s for s in manifest["sections"] if s["name"]==".reloc")
    sites=set();p=sec["raw_offset"];end=p+sec["virtual_size"]
    while p<end:
        page,size=struct.unpack_from("<II",native,p)
        require(page%4096==0 and size>=8 and size%4==0 and p+size<=end,"Invalid PE relocation page")
        for (word,) in struct.iter_unpack("<H",native[p+8:p+size]):
            if word:
                site=manifest["image_base"]+page+(word&4095)
                require(word>>12==3 and site not in sites,"Invalid relocation word");sites.add(site)
        p+=size
    return sites

def derive(root,manifest,native):
    require(sha256(native).hexdigest()==abi_module.NATIVE, "Baseline differs")
    classes=layout(root); defs=abi(root);named=symbols(root)
    labels=defaultdict(list)
    for name,target in named.items():labels[target].append(name)
    code=next(s for s in manifest["sections"] if s["name"]=="CODE")
    def dword(addr):
        require(code["va"]<=addr<=code["va"]+code["raw_size"]-4,"Non-CODE class pointer slot")
        return struct.unpack_from("<I",native,physical(code,addr))[0]
    sites=reloc_sites(manifest,native)
    selection={}; visited=set()
    def collect(v):
        if v in visited:return
        c=classes[v];parent=c["parent"]
        if parent is not None:
            require(parent in classes and parent!=v,"Unresolved parent")
            collect(parent)
        visited.add(v)
        require(c["header_slots"]==19 and c["vmt_header"]==v+defs["vmtSelfPtr"] and dword(c["vmt_header"])==v,"Invalid VMT anchor")
        tail=v+4*len(c["virtual_methods"])
        for field,delta in defs.items():
            site=v+delta; target=dword(site); expr=None
            if field=="vmtSelfPtr" and target==v:expr=("self","")
            elif field=="vmtParent":
                if parent is None and target==0:expr=("nil","")
                elif parent and target==classes[parent]["vmt_header"] and dword(target)==parent:expr=("parent","")
            elif field in OPTIONAL and target==0:
                # In this relocatable image an absent HIGHLOW independently excludes an initialized image pointer.
                descriptor=DESCRIPTORS.get(field)
                if site not in sites and (not descriptor or not c[descriptor]):expr=("nil","")
            elif field=="vmtInitTable" and target==tail and c["init_table"]==tail and c["managed_fields"]:
                expr=("after-virtuals","")
            elif field=="vmtClassName":
                name=c["name"].encode("ascii");p=physical(code,target)
                if native[p:p+1+len(name)]==bytes([len(name)])+name:
                    if target==tail:expr=("after-virtuals","")
                    elif c["init_table"]==tail and c["managed_fields"] and target==tail+10+8*len(c["managed_fields"]):
                        expr=("after-managed","")
            elif field=="vmtInstanceSize" and parent is None and c["name"]=="TObject" and target==4:
                expr=("root-size","")
            elif -32<=delta<0:
                if parent and (parent,field) in selection and dword(parent+delta)==target:
                    expr=("inherited","")
                else:
                    names=[s for s in labels[target] if s.rsplit(".",1)[-1].casefold()==field[3:].casefold()
                           and not re.search(r"(?:sub_|unknown_)[0-9a-f]+",s,re.I)]
                    if len(names)==1:expr=("runtime-method",names[0])
            if expr and (field=="vmtInstanceSize" or ((site in sites)==bool(target))):
                selection[v,field]=expr
    for v in classes:collect(v)
    rows=[[t,f,*expr] for (t,f),expr in sorted(selection.items())]
    values=materialize(rows,defs,classes,named)
    for (t,f),value in values.items():require(dword(t+defs[f])==value,"ABI expression differs")
    return rows

def typed_entries(root):
    rows=get(HERE/"class-headers.json")
    project=get(root/"decomp/recovered/project-manifest/base.json")
    code=next(s for s in project["sections"] if s["name"]=="CODE")
    defs=abi(root);classes=layout(root);values=materialize(rows,defs,classes,symbols(root))
    for t,f,mode,arg in rows:
        address=t+defs[f]; value=values[t,f]
        name=classes[t]["name"]
        yield physical(code,address),4,hex(value),value

def main(freeze=False,discover=False):
    m=get(ROOT/"decomp/recovered/project.json");native=(ROOT/"decomp/game/cossacks.exe").read_bytes()
    rows=derive(ROOT,m,native);defs=abi(ROOT);code=next(s for s in m["sections"] if s["name"]=="CODE")
    positions=sorted(t+defs[f] for t,f,_,_ in rows)
    spans=[]
    for va in positions:
        if spans and spans[-1][1]==va:spans[-1][1]=va+4
        else:spans.append([va,va+4])
    targets={"targets":[{"va":spans[0][0],"ranges":spans}]}
    if discover:
        mask,_=dependencies(m,native,2,False)
        require(all(all(mask[physical(code,v):physical(code,v)+4]) for v in positions),"Overlap with existing producer")
        (HERE/"recovery-targets.json").write_bytes(encoded(targets))
        print(len(positions)*4,"unowned class header bytes",dict(Counter(r[2] for r in rows)));return
    require(get(HERE/"recovery-targets.json")==targets,"Different claimed fields")
    if freeze:(HERE/"class-headers.json").write_bytes(encoded(rows))
    require(get(HERE/"class-headers.json")==rows,"Changed class model")
    fields=list(typed_entries(ROOT))
    material=bytearray(native)
    for off,width,_,_ in fields:material[off:off+width]=bytes(v^255 for v in material[off:off+width])
    for off,width,_,v in fields:material[off:off+width]=v.to_bytes(width,"little")
    require(material==native,"Class header replay failed")
    proof=dict(native_sha256=abi_module.NATIVE,physical_bytes=len(rows)*4,classes=len({r[0] for r in rows}),
               fields=dict(Counter(r[1] for r in rows)),modes=dict(Counter(r[2] for r in rows)),
               source_sha256=sha256(encoded(rows)).hexdigest())
    if freeze:(HERE/"proof.json").write_bytes(encoded(proof))
    require(get(HERE/"proof.json")==proof,"Different class header proof")
    print(json.dumps(proof))

if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--discover",action="store_true");p.add_argument("--freeze",action="store_true")
    a=p.parse_args();main(a.freeze,a.discover)
