"""Emit typed Delphi descriptor and accessor expressions into original opaque reads."""
from bisect import bisect_left
from collections import namedtuple
import importlib.util
import json
from pathlib import Path

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
E="decomp/experiments/"
REC="decomp/recovered/"
PREFIX="asm/class_reflection_"
SLOTS="class-reflection-tables-20261124"
PREVIOUS="composed-vmt-storage-20261124"
def load(package, filename):
    f=HERE.parent/package/filename
    s=importlib.util.spec_from_file_location(package.replace("-","_")+f.stem,f)
    module=importlib.util.module_from_spec(s)
    s.loader.exec_module(module)
    return module
old=load(PREVIOUS,"storage.py")
require,token,digest=old.require,old.token,old.digest
Field=namedtuple("Field","offset payload symbol expression text group")
def read(path):
    return (ROOT/path).read_bytes()


def model():
    import sys
    sys.path.insert(0,str(HERE.parent/SLOTS))
    try:
        src=load(SLOTS,"verify.py")
    finally:
        sys.path.pop(0)
    inputs=src.snapshot(ROOT)
    _,_,classes,_,_=inputs
    selection=src.get(src.HERE/"selection.json")
    defs={}
    fields=[]
    for row,(offset,trace,payload) in zip(selection,src.source_entries(ROOT),strict=True):
        start,vmt,family,index,role,key=row
        require(start==offset,"Different reflection placement")
        label="D7_reflect_"+token(trace)+"_"+format(vmt,"x")
        text=None
        value=int.from_bytes(payload,"little")
        expression=str(value)
        if role=="name":
            text=payload[1:].decode("ascii")
            require(len(text)==payload[0],"Invalid declaration name")
        elif role=="method":
            expression="D7_reflect_method_"+token(key)
        elif role=="type-cell":
            declaration=classes[vmt]["managed_fields"][index]["type"]
            expression="D7_reflect_cell_"+token(declaration)
        elif role=="component-class-cell":
            expression="D7_component_cell_"+token(classes[int(key)]["name"])+"_"+format(int(key),"x")
        if expression.startswith("D7_"):
            require(defs.setdefault(expression,hex(value))==hex(value),"Ambiguous declaration")
        fields.append(Field(offset,payload,label,expression,text,SLOTS))
    return fields,defs


def text_values(text):
    require(all(0x20<=ord(c)<0x7f and c not in ('"',) for c in text),"Unexpected identifier text")
    return '"'+text+'"' if text else ""


def render(source, chunk, fields, defs):
    starts=[r.offset for r in fields]
    where=chunk["file_offset"]
    used={}
    named={}
    lines=[]
    count=0
    for line in source.decode("ascii").splitlines():
        match=old.COPY.fullmatch(line)
        if not match:
            lines.append(line)
            continue
        relative,a,n=(int(x,16) for x in match.groups());b=a+n
        require(where+relative==a,"Opaque read moved")
        cursor=a
        touched=False
        i=max(0,bisect_left(starts,a)-1)
        while i<len(fields) and fields[i].offset<b:
            r=fields[i];i+=1
            pos=r.offset;width=len(r.payload)
            lo=max(pos,a);hi=min(pos+width,b)
            if lo>=hi:continue
            require(lo>=cursor,"Overlapping RTTI intervals")
            if cursor<lo:lines.append(f"opaque {cursor-where:#x}, {cursor:#x}, {lo-cursor:#x}")
            if r.text is not None:
                parts=[]
                begin=lo-pos
                if begin==0:
                    parts.append(str(len(r.text)));begin=1
                string=r.text[begin-1:hi-pos-1]
                if string:parts.append(text_values(string))
                lines.append("    db "+", ".join(parts)+" ; "+r.symbol)
            else:
                require(named.setdefault(r.symbol,r.expression)==r.expression,"Duplicate RTTI field")
                for word in r.expression.replace("|"," ").split():
                    if word in defs:used[word]=defs[word]
                if lo==pos and hi==pos+width:
                    lines.append("    "+{1:"db",2:"dw",4:"dd",8:"dq"}[width]+" "+r.symbol)
                else:
                    exprs=[f"(({r.symbol} >> {8*(k-pos)}) & 255)" for k in range(lo,hi)]
                    lines.append("    db "+", ".join(exprs))
            cursor=hi;count+=hi-lo;touched=True
        if touched:
            if cursor<b:lines.append(f"opaque {cursor-where:#x}, {cursor:#x}, {b-cursor:#x}")
        else:lines.append(line)
    head=["; Delphi published properties and named type declarations."]
    head.extend(f"{k} equ {v}" for k,v in sorted(used.items()))
    head.extend(f"{k} equ {v}" for k,v in sorted(named.items()))
    return ("\n".join([*head,*lines,""])).encode("ascii"),count


def prior_manifest(reader,manifest):
    report=json.loads(reader(E+HERE.name+"/proof.json"));pairs={r["new_source"]:r for r in report["chunks"]}
    rows=[];seen=set()
    for row in manifest["chunks"]:
        key=row["source"];p=pairs.get(key)
        if p is None:
            rows.append(row);continue
        previous=dict(row,source=p["old_source"],source_sha256=p["old_sha256"])
        require(key not in seen and old.row_hash(row)==p["new_row"] and old.row_hash(previous)==p["old_row"],
                "Changed predecessor RTTI chunk record")
        require(digest(reader(REC+key))==row["source_sha256"] and digest(reader(REC+p["old_source"]))==p["old_sha256"],
                "Changed compiler-derived RTTI assembler inputs")
        seen.add(key);rows.append(previous)
    require(seen==set(pairs),"Missing installed RTTI producers")
    return dict(manifest,chunks=rows)


def compose(manifest,fields,defs,reader=read):
    starts=[r.offset for r in fields]
    result=[];total=0
    for previous in manifest["chunks"]:
        a=previous["file_offset"]; b=a+previous["size"]
        first=max(0,bisect_left(starts,a)-1); end=bisect_left(starts,b)
        group=[r for r in fields[first:end] if r.offset+len(r.payload)>a]
        if not group:continue
        raw=reader(REC+previous["source"])
        require(digest(raw)==previous["source_sha256"],"Different predecessor assembly")
        asm,count=render(raw,previous,group,defs)
        required=sum(min(b,r.offset+len(r.payload))-max(a,r.offset) for r in group)
        require(count==required,"Earlier generation already owns RTTI fields")
        path=PREFIX+format(previous["va"],"08x")+".asm"
        row=dict(previous,source=path,source_sha256=digest(asm))
        pair=dict(old_source=previous["source"],new_source=path,old_row=old.row_hash(previous),
                  new_row=old.row_hash(row),old_sha256=previous["source_sha256"])
        result.append((previous,row,pair,asm));total+=count
    require(total==sum(len(r.payload) for r in fields),"Some RTTI fields have no assembler chunk")
    return result
