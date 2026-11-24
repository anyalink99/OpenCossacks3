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
PREFIX="asm/inherited_slots_"
SLOTS="inherited-virtual-slots-20261124"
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
    slots=load(SLOTS,"verify.py")
    fields,defs=slots.source_model(ROOT)
    return [Field(off,value.to_bytes(width,"little"),symbol,symbol,None,owner)
            for off,width,symbol,value,owner in fields],defs


def render(source,chunk,fields,defs):
    rows=[(f.offset,len(f.payload),f.symbol,int.from_bytes(f.payload,"little"),f.group) for f in fields]
    return old.render(source,chunk,rows,defs)


def prior_manifest(reader,manifest):
    report=json.loads(reader(E+HERE.name+"/proof.json"));pairs={r["new_source"]:r for r in report["chunks"]}
    rows=[];seen=set()
    for row in manifest["chunks"]:
        key=row["source"];p=pairs.get(key)
        if p is None:
            rows.append(row);continue
        previous=dict(row,source=p["old_source"],source_sha256=p["old_sha256"])
        require(key not in seen and old.row_hash(row)==p["new_row"] and old.row_hash(previous)==p["old_row"],
                "Changed predecessor VMT slot chunk record")
        require(digest(reader(REC+key))==row["source_sha256"] and digest(reader(REC+p["old_source"]))==p["old_sha256"],
                "Changed compiler-derived VMT slot assembler inputs")
        seen.add(key);rows.append(previous)
    require(seen==set(pairs),"Missing installed VMT slot producers")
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
        require(count==required,"Earlier generation already owns VMT slot fields")
        path=PREFIX+format(previous["va"],"08x")+".asm"
        row=dict(previous,source=path,source_sha256=digest(asm))
        pair=dict(old_source=previous["source"],new_source=path,old_row=old.row_hash(previous),
                  new_row=old.row_hash(row),old_sha256=previous["source_sha256"])
        result.append((previous,row,pair,asm));total+=count
    require(total==sum(len(r.payload) for r in fields),"Some VMT slot fields have no assembler chunk")
    return result
