"""Build named NASM expressions for Delphi class metadata and compiled virtual slots."""
from collections import defaultdict
import hashlib
import importlib.util
import json
from pathlib import Path
import re

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
E="decomp/experiments/"
REC="decomp/recovered/"
HEADER="source-vmt-header-fields-20261124"
SLOTS="source-vmt-slots-20261124"
ABI="vmt-header-relocations-20261124"
COPY=re.compile(r"opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)")
PREFIX="asm/class_storage_"

def module(package,file):
    path=HERE.parent/package/file
    spec=importlib.util.spec_from_file_location(package.replace("-","_")+"_"+path.stem,path)
    obj=importlib.util.module_from_spec(spec);spec.loader.exec_module(obj)
    return obj

def require(test,msg):
    if not test:raise ValueError(msg)

def digest(raw):return hashlib.sha256(raw).hexdigest()

def row_hash(row):
    return digest(json.dumps(row,sort_keys=True,separators=(",",":")).encode())

def token(label):
    # IDR and Delphi MAP spellings are preserved; escape every punctuation byte, including underscores.
    return "".join(c if c.isascii() and c.isalnum() else "_"+format(ord(c),"02x")+"_" for c in label)

def source_model(root, class_description=None):
    header=module(HEADER,"verify.py")
    slot=module(SLOTS,"verify.py")
    hrows=header.get(class_description or root/E/HEADER/"class-headers.json")
    classes=header.layout(root);abi=header.abi(root)
    native=header.symbols(root)
    vals=header.materialize(hrows,abi,classes,native)
    base=header.get(root/REC/"project-manifest/base.json")
    section=next(s for s in base["sections"] if s["name"]=="CODE")
    defs={};rows=[]
    def add(label,expr,uses=()):
        previous=defs.setdefault(label,(expr,tuple(uses)))
        require(previous==(expr,tuple(uses)),"Duplicate assembler identity: "+label)
        return label
    def class_name(v):return "C3_class_"+token(classes[v]["name"])+"_"+format(v,"x")
    def field_name(v,field):return class_name(v)+"_"+field
    for v,c in classes.items():add(class_name(v),hex(v))
    for name,off in abi.items():add("D7_"+name,str(off))
    add("D7_pointer_bytes","4")
    add("D7_no_table","0")
    add("D7_init_header_bytes","10")
    add("D7_managed_field_bytes","8")
    for table,field,mode,arg in hrows:
        c=classes[table];name=field_name(table,field)
        if mode=="self":
            expr=class_name(table);uses=[expr]
        elif mode=="parent":
            parent=class_name(c["parent"]);expr=parent+" + D7_vmtSelfPtr";uses=[parent,"D7_vmtSelfPtr"]
        elif mode=="nil":expr="D7_no_table";uses=[expr]
        elif mode=="root-size":expr="D7_pointer_bytes";uses=[expr]
        elif mode in ("after-virtuals","after-managed"):
            original=class_name(table);expr=f"{original} + {len(c['virtual_methods'])} * D7_pointer_bytes"
            uses=[original,"D7_pointer_bytes"]
            if mode=="after-managed":
                expr+=f" + D7_init_header_bytes + {len(c['managed_fields'])} * D7_managed_field_bytes"
                uses+=["D7_init_header_bytes","D7_managed_field_bytes"]
        elif mode=="runtime-method":
            expr=add("C3_native_"+token(arg),hex(native[arg]));uses=[expr]
        elif mode=="inherited":
            expr=field_name(c["parent"],field);uses=[expr]
        else:raise ValueError(mode)
        add(name,expr,uses)
        off=header.physical(section,table+abi[field])
        rows.append((off,4,name,vals[table,field],HEADER))
    srows=header.get(root/E/SLOTS/"selection.json")
    for selected,emitted in zip(srows,slot.code_entries(root),strict=True):
        off,_,_,_,method,_=selected
        at,_,value=emitted
        require(at==off,"Compiled slot placement differs")
        label=add("C3_pascal_"+token(method),hex(value))
        rows.append((off,4,label,value,SLOTS))
    rows.sort()
    require(all(a[0]+a[1]<=b[0] for a,b in zip(rows,rows[1:])),"Field owners overlap")
    return rows,defs

def source_definitions(names,defs):
    result=[];seen=set()
    def add(name,path):
        if name in seen:return
        require(name not in path,"Circular equate")
        expr,uses=defs[name]
        for dep in uses:add(dep,path|{name})
        result.append(f"{name} equ {expr}")
        seen.add(name)
    for name in sorted(names):add(name,set())
    return result

def render(prior,chunk,rows,defs):
    from bisect import bisect_left
    starts=[r[0] for r in rows]
    used=set();lines=[];count=0
    base=chunk["file_offset"]
    for line in prior.decode("ascii").splitlines():
        match=COPY.fullmatch(line)
        if not match:
            lines.append(line);continue
        relative,lo,n=(int(k,16) for k in match.groups());end=lo+n
        require(base+relative==lo,"Opaque read moved")
        cur=lo
        def retain(a,b):
            if a<b:lines.append(f"opaque {a-base:#x}, {a:#x}, {b-a:#x}")
        i=max(0,bisect_left(starts,lo)-1)
        touched=False
        while i<len(rows) and rows[i][0]<end:
            off,width,expr,_,_=rows[i];i+=1
            a=max(off,lo);b=min(off+width,end)
            if a>=b:continue
            require(a>=cur,"Overlapping fields")
            retain(cur,a)
            used.add(expr)
            if a==off and b==off+width:
                lines.append("    "+{2:"dw",4:"dd"}[width]+" "+expr)
            else:
                parts=[f"(({expr} >> {8*(j-off)}) & 255)" for j in range(a,b)]
                lines.append("    db "+", ".join(parts))
            count+=b-a;cur=b;touched=True
        if touched:retain(cur,end)
        else:lines.append(line)
    declarations=source_definitions(used,defs)
    require(count>0 and declarations,"Empty data producer")
    assembly="\n".join(["; Delphi class ABI and separately linked native/Pascal method addresses.",*declarations,*lines,""]).encode("ascii")
    return assembly,count

def prior_manifest(read,manifest):
    proof=json.loads(read(E+HERE.name+"/proof.json"))
    by_new={c["new_source"]:c for c in proof["chunks"]}
    rows=[];seen=set()
    for c in manifest["chunks"]:
        expected=by_new.get(c["source"])
        if expected is None:
            rows.append(c);continue
        require(row_hash(c)==expected["new_row"] and c["source"] not in seen,"Modified composed VMT storage row")
        old=dict(c,source=expected["old_source"],source_sha256=expected["old_sha256"])
        require(row_hash(old)==expected["old_row"] and digest(read(REC+old["source"]))==old["source_sha256"] and
                digest(read(REC+c["source"]))==c["source_sha256"],"Different original or composed storage")
        seen.add(c["source"]);rows.append(old)
    require(seen==set(by_new),"Missing composed chunk")
    return dict(manifest,chunks=rows)
