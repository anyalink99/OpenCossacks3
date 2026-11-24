"""Rebuild and poison all typed header fields and compiled method slot storage."""
from bisect import bisect_left
from collections import Counter
from pathlib import Path
import argparse
import json
import shutil
import subprocess
import sys
import tempfile

from storage import E, HEADER, HERE, PREFIX, REC, ROOT, SLOTS, digest, module, prior_manifest, render, require, row_hash, source_model
sys.path.insert(0,str(ROOT/"tools"))
from project_manifest import encode,pack

def read(path):return (ROOT/path).read_bytes()

def artifacts(manifest,rows,defs):
    result=[];extent=0;starts=[r[0] for r in rows]
    for old in manifest["chunks"]:
        a=old["file_offset"];b=a+old["size"]
        i=max(0,bisect_left(starts,a)-1);j=bisect_left(starts,b)
        chosen=[r for r in rows[i:j] if r[0]+r[1]>a]
        if not chosen:continue
        src=read(REC+old["source"])
        require(digest(src)==old["source_sha256"],"Changed assembler source")
        asm,installed=render(src,old,chosen,defs)
        expected=sum(min(b,r[0]+r[1])-max(a,r[0]) for r in chosen)
        require(installed==expected,"A VMT field is not wholly produced by original opaque spans")
        path=PREFIX+format(old["va"],"08x")+".asm"
        new=dict(old,source=path,source_sha256=digest(asm))
        pair=dict(old_source=old["source"],new_source=path,old_row=row_hash(old),new_row=row_hash(new),old_sha256=old["source_sha256"])
        result.append((old,new,pair,asm));extent+=installed
    require(extent==sum(r[1] for r in rows),"Some class fields fall outside the section assembler chunks")
    return result

def launch(stage,manifest,rows,expected,allow=False):
    cli=[sys.executable,str(ROOT/"decomp/decomp.py"),"mixed","build","--project",str(stage),"--nasm",str(ROOT/REC/"tools/nasm.exe"),"--workers","2"]
    cfg=dict(manifest,pascal=None,pascal_layers=[],chunks=rows,opaque_sha256=digest((stage/"opaque.bin").read_bytes()),original_sha256=digest(expected))
    (stage/"project.json").write_bytes(encode(cfg))
    proc=subprocess.run(cli+(["--allow-changes"] if allow else []),capture_output=True)
    if proc.returncode:raise ValueError((proc.stdout+proc.stderr)[-2600:].decode(errors="replace"))
    return (stage/"build/cossacks.exe").read_bytes()

def challenge(native,manifest,generated,fields,defs):
    poison=bytearray(native)
    for at,n,_,_,_ in fields:
        poison[at:at+n]=bytes(v^255 for v in poison[at:at+n])
    with tempfile.TemporaryDirectory() as temp:
        stage=Path(temp)
        (stage/"asm").mkdir()
        (stage/"opaque.bin").write_bytes(poison)
        rows=[]
        for old,new,_,asm in generated:
            (stage/new["source"]).write_bytes(asm)
            rows.append(new)
        rebuilt=launch(stage,manifest,rows,native)
        require(rebuilt==native,"Poisoned header/slot storage reconstruction failed")
        # Edit a single leaf header equate without mutating the user's checkout or any method.
        first=next(r for r in fields if r[4]==HEADER and r[2].endswith("_vmtSelfPtr"))
        at,width,symbol,value,_=first
        chunk=next(r for r in rows if r["file_offset"]<=at and at+width<=r["file_offset"]+r["size"])
        edit=stage/chunk["source"]
        original=edit.read_bytes()
        directive=("    dd "+symbol+"\n").encode()
        require(original.count(directive)==1,"Demo field is not emitted as one named DWORD")
        edit.write_bytes(original.replace(directive,("    dd "+symbol+" + 4\n").encode()))
        expected=bytearray(native)
        expected[at:at+width]=(value+4).to_bytes(width,"little")
        require(launch(stage,manifest,rows,expected,True)==expected,"Named source edit changed another byte")

def main(install=False):
    manifest=json.loads(read(REC+"project.json"))
    native=read("decomp/game/cossacks.exe")
    require(digest(native)==manifest["original_sha256"],"Different native image")
    if any(c["source"].startswith(PREFIX) for c in manifest["chunks"]):
        prior=prior_manifest(read,manifest)
    else:prior=manifest
    fields,defs=source_model(ROOT)
    generated=artifacts(prior,fields,defs)
    challenge(native,prior,generated,fields,defs)
    proof=dict(native_sha256=digest(native),counts=dict(Counter(r[4] for r in fields)),physical_bytes=sum(r[1] for r in fields),
               chunks=[pair for _,_,pair,_ in generated])
    if install:
        lookup={old["source"]:new for old,new,_,_ in generated}
        for _,new,_,asm in generated:(ROOT/REC/new["source"]).write_bytes(asm)
        (HERE/"proof.json").write_bytes(encode(proof))
        prior["chunks"]=[lookup.get(c["source"],c) for c in prior["chunks"]]
        (ROOT/REC/"project.json").write_bytes(encode(prior));pack(ROOT/REC)
    else:
        require(json.loads((HERE/"proof.json").read_bytes())==proof,"Composed class storage proof changed")
        for _,row,_,asm in generated:
            require(row in manifest["chunks"] and read(REC+row["source"])==asm,"Missing or changed installed class producer")
    print(json.dumps({k:v for k,v in proof.items() if k!="chunks"}|{"chunks":len(generated)}))

def emit_edited(description,destination):
    manifest=json.loads(read(REC+"project.json"))
    prior=prior_manifest(read,manifest)
    fields,defs=source_model(ROOT,description)
    generated=artifacts(prior,fields,defs)
    destination.mkdir(parents=True,exist_ok=False)
    for _,new,_,asm in generated:
        (destination/Path(new["source"]).name).write_bytes(asm)
    print("Generated",len(generated),"assembly inputs from",description)


if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--compose",action="store_true")
    p.add_argument("--emit-edited-asm",type=Path)
    p.add_argument("--class-description",type=Path)
    a=p.parse_args()
    if a.emit_edited_asm:
        if not a.class_description or a.compose:p.error("Choose an edited class description and a new output directory")
        emit_edited(a.class_description,a.emit_edited_asm)
    elif a.class_description:p.error("Choose --emit-edited-asm for the edited input")
    else:main(a.compose)
