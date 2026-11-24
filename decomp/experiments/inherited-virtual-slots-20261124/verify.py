"""Emit extra class-table entries from inherited slots or an unambiguous declaring-class method."""
from collections import Counter,defaultdict
from pathlib import Path
from hashlib import sha256
import argparse
import importlib.util
import json
import re
import struct
import sys

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
EX=HERE.parent
sys.path.insert(0,str(ROOT/"tools"))
from recovery_opaque_audit import dependencies

def library(name,path):
    spec=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
header=library("old_header_model",EX/"source-vmt-header-fields-20261124"/"verify.py")
prior=library("old_slot_model",EX/"source-vmt-slots-20261124"/"verify.py")
storage=library("old_storage_model",EX/"composed-vmt-storage-20261124"/"storage.py")
read=header.get
encoded=header.encoded
require=header.require
OLD=EX/"source-vmt-slots-20261124"/"selection.json"

def inputs(root):
    manifest=read(root/"decomp/recovered/project.json")
    ledger=read(root/"recovery/accepted.json")
    classes=header.layout(root)
    by_name=header.symbols(root)
    code=next(s for s in manifest["sections"] if s["name"]=="CODE")
    old={}
    implementations=prior.symbols(manifest,ledger)
    for off,name,v,slot,symbol,_ in read(OLD):
        resolved,=implementations[symbol]
        require(classes[v]["name"]==name and off==header.physical(code,v+4*slot),"Wrong inherited seed")
        old[v,slot]=(symbol,resolved)
    return manifest,classes,by_name,code,old

def native_selection(root,native,loaded,discovery):
    manifest,classes,by_name,code,anchors=loaded
    require(sha256(native).hexdigest()==header.abi_module.NATIVE,"Wrong native image")
    rel=header.reloc_sites(manifest,native)
    abi=header.abi(root)
    known_roots={int(x) for x in read(root/"decomp/reference/native_ranges.json")["ranges"]}
    known_roots.update(x["address"] for x in read(root/"decomp/reference/delphi_metadata.json")["entrypoints"])
    names=defaultdict(list);spelling=defaultdict(set)
    for name,va in by_name.items():
        names[va].append(name);spelling[name.casefold()].add(va)
    unique_classes=Counter(c["name"].casefold() for c in classes.values())
    found={};models={};seen=set();active=set()
    mask=dependencies(manifest,native,2,False)[0] if discovery else None
    def dword(site):return struct.unpack_from("<I",native,header.physical(code,site))[0]
    def add(v):
        if v in seen:return
        require(v not in active,"Cycle in class hierarchy");active.add(v)
        c=classes[v];parent=c["parent"]
        if parent is not None:add(parent)
        require(dword(v+abi["vmtSelfPtr"])==v and v+abi["vmtSelfPtr"] in rel,"Wrong class self-reference")
        short=dword(v+abi["vmtClassName"]);off=header.physical(code,short)
        fullname=c["name"].encode("ascii")
        require(native[off:off+1+len(fullname)]==bytes([len(fullname)])+fullname,"Wrong VMT name")
        if parent is not None:
            p=dword(v+abi["vmtParent"]);require(p==parent+abi["vmtSelfPtr"] and dword(p)==parent,"Wrong parent expression")
        for entry in c["virtual_methods"]:
            s=entry["slot"];target=entry["address"];site=v+4*s;off=header.physical(code,site)
            require(entry["offset"]==4*s and dword(site)==target,"Wrong virtual method field")
            if (v,s) in anchors:
                require(anchors[v,s][1]==target,"Named Pascal anchor differs")
                found[v,s]=target;continue
            if site not in rel or target not in known_roots:continue
            if mask is not None and not all(mask[off:off+4]):continue
            if parent is not None and found.get((parent,s))==target:
                models[v,s]=("inherit","")
            else:
                matches=[]
                for label in names[target]:
                    parts=label.split(".")
                    if len(parts)<3 or parts[-2].casefold()!=c["name"].casefold():continue
                    if not re.fullmatch(r"[A-Za-z_][\w]*",parts[-1]) or re.match(r"(?:sub|unknown|loc)_",parts[-1],re.I):continue
                    if c["unit"]:
                        if parts[-3].casefold()!=c["unit"].casefold():continue
                    elif unique_classes[c["name"].casefold()]!=1:continue
                    if len(spelling[label.casefold()])==1:matches.append(label)
                if len(matches)!=1:continue
                models[v,s]=("native-method",matches[0])
            found[v,s]=target
        active.remove(v);seen.add(v)
    for v in classes:add(v)
    return [[v,s,*expr] for (v,s),expr in sorted(models.items())]

def symbolic(root,loaded,rows):
    _,classes,native,code,anchors=loaded;defs={};fields=[];expressions={}
    def table_name(v,s):return f"C3v_{storage.token(classes[v]['name'])}_{v:x}_slot{s}"
    def external(prefix,name,value):
        sym=prefix+storage.token(name);defs[sym]=(hex(value),())
        return sym
    for (v,s),(name,target) in anchors.items():
        lhs=table_name(v,s);rhs=external("C3accepted_",name,target)
        defs[lhs]=(rhs,(rhs,));expressions[v,s]=target
    choices={(v,s):(mode,sym) for v,s,mode,sym in rows}
    require(len(choices)==len(rows),"Duplicate source field")
    def resolve(v,s,path):
        if (v,s) in expressions:return expressions[v,s]
        require((v,s) not in path,"Cyclic inheritance")
        mode,name=choices[v,s]
        if mode=="inherit":
            parent=classes[v]["parent"];value=resolve(parent,s,path|{(v,s)});rhs=table_name(parent,s)
        elif mode=="native-method":
            value=native[name];rhs=external("C3native_",name,value)
        else:raise ValueError(mode)
        defs[table_name(v,s)]=(rhs,(rhs,));expressions[v,s]=value
        return value
    for v,s,_,_ in rows:
        value=resolve(v,s,set())
        fields.append((header.physical(code,v+4*s),4,table_name(v,s),value,HERE.name))
    return sorted(fields),defs

def source_model(root):
    return symbolic(root,inputs(root),read(HERE/"class-slots.json"))

def typed_entries(root):
    fields,_=source_model(Path(root))
    for file,width,symbol,value,_ in fields:yield file,width,symbol,value

def run(discover=False,freeze=False):
    native=(ROOT/"decomp/game/cossacks.exe").read_bytes();loaded=inputs(ROOT)
    rows=native_selection(ROOT,native,loaded,discover)
    if not discover and not freeze:
        stored=read(HERE/"class-slots.json")
        require(set(map(tuple,stored))<=set(map(tuple,rows)),"Stored class slots no longer have semantic witnesses")
        rows=stored
    fields,defs=symbolic(ROOT,loaded,rows)
    spans=[];code=loaded[3]
    for off,width,_,value,_ in fields:
        require(native[off:off+width]==value.to_bytes(width,"little"),"Different emitted slot")
        va=code["va"]+off-code["raw_offset"]
        if spans and spans[-1][1]==va:spans[-1][1]=va+width
        else:spans.append([va,va+width])
    targets={"targets":[{"va":spans[0][0],"ranges":spans}]}
    if discover:
        (HERE/"recovery-targets.json").write_bytes(encoded(targets))
        (HERE/"class-slots.json").write_bytes(encoded(rows))
        print(len(fields),"fields,",len(fields)*4,"bytes, modes",dict(Counter(r[2] for r in rows)));return
    if freeze:
        stored=read(HERE/"class-slots.json")
        require(stored==rows,"Different reservation/selection before freeze")
    require(targets==read(HERE/"recovery-targets.json"),"Reservation mismatch")
    report=dict(native_sha256=header.abi_module.NATIVE,physical_bytes=len(fields)*4,classes=len({r[0] for r in rows}),
                modes=dict(Counter(r[2] for r in rows)),model_sha256=sha256(encoded(rows)).hexdigest())
    if freeze:(HERE/"proof.json").write_bytes(encoded(report))
    require(report==read(HERE/"proof.json"),"Different source proof")
    # This data producer is usable independently of the final chunk composer.
    import subprocess,tempfile
    symbols=storage.source_definitions([f[2] for f in fields],defs)
    asm=("\n".join(["bits 32",*symbols,*["dd "+f[2] for f in fields],""])).encode("ascii")
    with tempfile.TemporaryDirectory() as tmp:
        tmp=Path(tmp);src=tmp/"slots.asm";out=tmp/"slots.bin";src.write_bytes(asm)
        subprocess.run([str(ROOT/"decomp/recovered/tools/nasm.exe"),"-f","bin",str(src),"-o",str(out)],check=True)
        sold=out.read_bytes();require(len(sold)==len(fields)*4,"Wrong assembled size")
        image=bytearray(native)
        for off,width,_,_,_ in fields:image[off:off+width]=bytes(v^255 for v in image[off:off+width])
        for i,(off,width,_,_,_) in enumerate(fields):image[off:off+width]=sold[4*i:4*i+width]
        require(image==native,"Poisoned named method replay failed")
    print(json.dumps(report))

if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--discover",action="store_true");p.add_argument("--freeze",action="store_true")
    a=p.parse_args();run(a.discover,a.freeze)
