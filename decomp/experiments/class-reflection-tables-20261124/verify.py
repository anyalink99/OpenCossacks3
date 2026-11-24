"""Make editable class names and reflection tables from Delphi declarations, names and form types."""
from collections import Counter,defaultdict
from hashlib import sha256
from pathlib import Path
import argparse
import importlib.util
import json
import re
import struct
import subprocess
import sys
import tempfile
import compiler

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
spec=importlib.util.spec_from_file_location("declaration_layout",HERE.parent/"source-vmt-header-fields-20261124"/"verify.py")
header=importlib.util.module_from_spec(spec);spec.loader.exec_module(header)
sys.path.insert(0,str(ROOT/"tools"))
from recovery_opaque_audit import dependencies
get=header.get
encoded=header.encoded
require=header.require

def read_metadata(root):
    data=get(root/header.abi_module.META)
    classes={c["vmt"]:c for c in data["classes"]}
    trees={}
    def walk(node,entries):
        name=node.get("name")
        if name:entries[name.casefold()]=node["class"]
        for kid in node.get("children",[]):walk(kid,entries)
    for form in data["forms"]:
        entries={};walk(form["tree"],entries);trees[form["tree"]["class"].casefold()]=entries
    return classes,trees

def snapshot(root):
    classes,trees=read_metadata(root)
    names=header.symbols(root)
    manifest=get(root/"decomp/recovered/project.json")
    base=next(s for s in manifest["sections"] if s["name"]=="CODE")
    return manifest,base,classes,trees,names

def dtree(c):
    return c["name"]+" class reflection"

def emit(root,inputs,rows,external):
    _,base,classes,forms,names=inputs
    def short(text):
        value=text.encode("ascii");require(len(value)<=255,"Pascal ShortString overflow")
        return bytes([len(value)])+value
    out=[]
    for off,v,family,i,field,key in rows:
        c=classes[v];name=c["name"];trace=f"{name}.{family}[{i}].{field}"
        scope={"init":"managed_fields","dynamic":"dynamic_methods","published-field":"fields","published-method":"methods"}.get(family)
        group=(c[scope] or []) if scope else []
        element=group[i] if i>=0 and group else None
        if family=="class" and field=="name":data=short(name)
        elif field=="count":data=len(group).to_bytes(4 if family=="init" else 2,"little")
        elif family=="init":
            if field=="kind-and-empty-name":data=bytes([14,0])
            elif field=="unused-record-size":data=bytes(4)
            elif field=="field-offset":data=element["offset"].to_bytes(4,"little")
            elif field=="type-cell":data=external["type_cells"][element["type"]].to_bytes(4,"little")
            else:raise ValueError(field)
        elif family=="dynamic" and field=="dispatch-index":data=element["index"].to_bytes(2,"little",signed=True)
        elif family in ("dynamic","published-method") and field=="method":data=names[key].to_bytes(4,"little")
        elif family=="published-field":
            if field=="name":data=short(element["name"])
            elif field=="field-offset":data=element["offset"].to_bytes(4,"little")
            elif field=="type-index":data=int(element["type_ref_debug"][10:-1]).to_bytes(2,"little")
            elif field=="component-class-cell":data=classes[int(key)]["vmt_header"].to_bytes(4,"little")
            else:raise ValueError(field)
        elif family=="published-method" and field=="name":data=short(element["name"])
        elif family=="published-method" and field=="record-size":data=(6+len(short(element["name"]))).to_bytes(2,"little")
        else:raise ValueError((family,field))
        out.append((off,trace,data))
    return out

def discover(root,inputs,native,mask):
    manifest,code,classes,forms,names=inputs
    abi=header.abi(root);rel=header.reloc_sites(manifest,native)
    typecells=defaultdict(set);known_by_target=defaultdict(list);class_labels=Counter()
    for label,addr in names.items():
        if not re.search(r"(?:sub_|unknown_|loc_)[0-9a-f]+$",label,re.I):
            known_by_target[addr].append(label)
            chunks=label.split(".")
            if len(chunks)>=3:class_labels[chunks[-2].casefold()]+=1
    def off(va,size=1):
        require(code["va"]<=va and va+size<=code["va"]+code["raw_size"], "Table outside CODE")
        return header.physical(code,va)
    def dword(va):return struct.unpack_from("<I",native,off(va,4))[0]
    def u16(va):return struct.unpack_from("<H",native,off(va,2))[0]
    def short(va):
        p=off(va);n=native[p]
        return native[p+1:p+1+n].decode("ascii",errors="replace")
    # The type cell points to its own separately named RTTI descriptor. Ignore anonymous and duplicate names.
    for c in classes.values():
        for field in c["managed_fields"] or []:
            typ=field["type"];ref=field["type_ref"]
            if typ and re.fullmatch("[A-Za-z_][A-Za-z_0-9]*",typ) and ref in rel and dword(ref)==ref+4 and short(ref+5)==typ:
                typecells[typ].add(ref)
    external={"type_cells":{t:next(iter(cells)) for t,cells in typecells.items() if len(cells)==1}}
    selected=[];used=set()
    def append(va,v,family,i,field,key,width):
        p=off(va,width)
        if mask is not None and not all(mask[p:p+width]):return
        if any(j in used for j in range(p,p+width)):return
        used.update(range(p,p+width));selected.append([p,v,family,i,field,key])
    def method_label(target,cls,expected=None):
        matches=[]
        for name in known_by_target.get(target,()):
            parts=name.split(".")
            if len(parts)<3 or parts[-2].casefold()!=cls["name"].casefold():continue
            if cls["unit"] and parts[-3].casefold()!=cls["unit"].casefold():continue
            if expected and parts[-1].casefold()!=expected.casefold():continue
            matches.append(name)
        return matches[0] if len(matches)==1 else None
    for v,c in classes.items():
        require(dword(v+abi["vmtSelfPtr"])==v and v+abi["vmtSelfPtr"] in rel,"Class identity differs")
        nameaddr=dword(v+abi["vmtClassName"])
        require(short(nameaddr)==c["name"] and v+abi["vmtClassName"] in rel,"VMT class name mismatch")
        if class_labels[c["name"].casefold()] or c["name"].casefold() in forms:
            append(nameaddr,v,"class",-1,"name","",len(c["name"])+1)
        m=c["managed_fields"] or []
        if m:
            start=dword(v+abi["vmtInitTable"])
            require(start==c["init_table"] and v+abi["vmtInitTable"] in rel and u16(start)==14 and
                    dword(start+2)==0 and dword(start+6)==len(m),"Nonstandard managed-field stream")
            append(start,v,"init",-1,"kind-and-empty-name","",2)
            append(start+2,v,"init",-1,"unused-record-size","",4)
            append(start+6,v,"init",-1,"count","",4)
            for i,field in enumerate(m):
                p=start+10+8*i
                require(dword(p)==field["type_ref"] and p in rel and dword(p+4)==field["offset"] and
                        0<=field["offset"]<c["size"],"Wrong managed-field descriptor")
                if external["type_cells"].get(field["type"])==dword(p):
                    append(p,v,"init",i,"type-cell","",4)
                    append(p+4,v,"init",i,"field-offset","",4)
        dyn=c["dynamic_methods"]
        if dyn:
            start=dword(v+abi["vmtDynamicTable"]);require(v+abi["vmtDynamicTable"] in rel and u16(start)==len(dyn),"Dynamic table count")
            append(start,v,"dynamic",-1,"count","",2)
            for i,method in enumerate(dyn):
                p=start+2+2*i;target=start+2+2*len(dyn)+4*i;label=method_label(method["address"],c)
                require(u16(p)==(method["index"]&65535) and dword(target)==method["address"] and target in rel,"Bad dynamic slot")
                if label:
                    append(p,v,"dynamic",i,"dispatch-index","",2)
                    append(target,v,"dynamic",i,"method",label,4)
        published=c["methods"]
        if published:
            t=dword(v+abi["vmtMethodTable"]);require(u16(t)==len(published) and v+abi["vmtMethodTable"] in rel,"Published method count")
            append(t,v,"published-method",-1,"count","",2)
            p=t+2
            for i,method in enumerate(published):
                size=u16(p);name=method["name"];target=dword(p+2)
                require(size>=7+len(name) and short(p+6)==name and target==method["address"] and p+2 in rel,"Published method descriptor")
                label=method_label(target,c,name)
                if label:
                    if size==7+len(name):append(p,v,"published-method",i,"record-size","",2)
                    append(p+2,v,"published-method",i,"method",label,4);append(p+6,v,"published-method",i,"name","",len(name)+1)
                p+=size
        published_fields=c["fields"];form=forms.get(c["name"].casefold(),{})
        if published_fields and form:
            t=dword(v+abi["vmtFieldTable"]);require(u16(t)==len(published_fields) and v+abi["vmtFieldTable"] in rel,"Published field count")
            ct=dword(t+2);require(t+2 in rel,"No field class table")
            append(t,v,"published-field",-1,"count","",2)
            p=t+6
            for i,field in enumerate(published_fields):
                n=field["name"];component=form.get(n.casefold())
                match=re.fullmatch(r"TypeIndex\((\d+)\)",field["type_ref_debug"]);require(match and short(p+6)==n,"Published field name/type")
                idx=int(match.group(1));require(dword(p)==field["offset"] and u16(p+4)==idx and idx<u16(ct),"Published field offset/type index")
                pc=ct+2+4*idx
                if component and pc in rel and dword(pc) in rel:
                    target=dword(dword(pc));child=classes.get(target)
                    if child and child["name"].casefold()==component.casefold() and dword(pc)==child["vmt_header"]:
                        append(p,v,"published-field",i,"field-offset","",4);append(p+4,v,"published-field",i,"type-index","",2)
                        append(p+6,v,"published-field",i,"name","",len(n)+1)
                        append(pc,v,"published-field",i,"component-class-cell",str(target),4)
                p+=7+len(n)
    return sorted(selected),external

def source_entries(root):
    root=Path(root);inputs=snapshot(root)
    return emit(root,inputs,get(HERE/"selection.json"),get(HERE/"type-cells.json"))

def run(discovery=False,freeze=False):
    native=(ROOT/"decomp/game/cossacks.exe").read_bytes()
    require(sha256(native).hexdigest()==header.abi_module.NATIVE,"Wrong image")
    fresh=compiler.smoke(HERE,ROOT)
    inp=snapshot(ROOT)
    mask=dependencies(inp[0],native,2,False)[0] if discovery else None
    rows,external=discover(ROOT,inp,native,mask)
    if discovery:
        (HERE/"selection.json").write_bytes(encoded(rows));(HERE/"type-cells.json").write_bytes(encoded(external))
    else:
        saved=get(HERE/"selection.json")
        require(set(map(tuple,saved))<=set(map(tuple,rows)) and external==get(HERE/"type-cells.json"),"Different declaration ownership")
        rows=saved
    objects=emit(ROOT,inp,rows,external);spans=[];total=0
    code=inp[1];counts=Counter()
    for (off,trace,data),row in zip(objects,rows):
        require(data==native[off:off+len(data)],"Serialization differs for "+trace)
        va=code["va"]+off-code["raw_offset"];total+=len(data);counts[row[2]]+=len(data)
        if spans and spans[-1][1]==va:spans[-1][1]+=len(data)
        else:spans.append([va,va+len(data)])
    targets={"targets":[{"va":spans[0][0],"ranges":spans}]}
    if discovery:
        (HERE/"recovery-targets.json").write_bytes(encoded(targets));print(total,counts);return
    require(targets==get(HERE/"recovery-targets.json"),"Reservation differs")
    reb=bytearray(native)
    for off,_,data in objects:reb[off:off+len(data)]=bytes(k^255 for k in data)
    for off,_,data in source_entries(ROOT):reb[off:off+len(data)]=data
    require(reb==native,"Failed full-image storage replay")
    proof=dict(native_sha256=header.abi_module.NATIVE,physical_bytes=total,groups=dict(counts),entries=len(rows),compiler_fixture=fresh,
               model_sha256=sha256(encoded(rows)).hexdigest(),type_cells_sha256=sha256(encoded(external)).hexdigest())
    if freeze:(HERE/"proof.json").write_bytes(encoded(proof))
    require(proof==get(HERE/"proof.json"),"Proof changed")
    print(json.dumps(proof))

if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--discover",action="store_true");p.add_argument("--freeze",action="store_true")
    a=p.parse_args();run(a.discover,a.freeze)
