"""Check each affected assembled chunk after damaging all 17,812 inherited virtual slot bytes."""
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import argparse
import json
import subprocess
import sys
import tempfile

from producer import E,HERE,PREFIX,REC,ROOT,SLOTS,compose,digest,model,prior_manifest,read,require
sys.path.insert(0,str(ROOT/"tools"))
from project_manifest import encode,pack


def challenge(native, generated, fields):
    damaged=bytearray(native)
    for r in fields:
        a=r.offset
        damaged[a:a+len(r.payload)]=bytes(x^255 for x in damaged[a:a+len(r.payload)])
    with tempfile.TemporaryDirectory(prefix="rd24-") as work:
        directory=Path(work);asm_dir=directory/"asm";asm_dir.mkdir()
        (directory/"opaque.bin").write_bytes(damaged)
        def assemble(item):
            previous,row,pair,assembly=item
            path=directory/row["source"]
            path.write_bytes(assembly)
            output=directory/(path.stem+".bin")
            proc=subprocess.run([str(ROOT/REC/"tools/nasm.exe"),"-O0","-f","bin",path.name,"-o",str(output)],
                                cwd=asm_dir,capture_output=True)
            require(proc.returncode==0,proc.stderr.decode(errors="replace")[-1800:])
            a=row["file_offset"];size=row["size"]
            require(output.read_bytes()==native[a:a+size],"Damaged chunk replay failed "+row["source"])
        with ThreadPoolExecutor(max_workers=4) as pool:
            list(pool.map(assemble,generated))


def verify_reservations(ids):
    from recovery_coordination import Repository
    repo=Repository(ROOT)
    for pack,identity in zip((SLOTS,),ids,strict=True):
        base,parent=repo.fetch()
        row=next(r for r in repo.state(parent)["claims"] if r["id"]==identity)
        require(row["actor"]=="Niotid","Unexpected source contributor")
        repo.check_run_base(row,base)
        expected=json.loads(read(E+pack+"/recovery-targets.json"))["targets"]
        def bytes_owned(targets):
            return {n for target in targets for a,b in target["ranges"] for n in range(a,b)}
        require(row["status"]=="active" and row["hold_until_main"] and
                bytes_owned(row["targets"])==bytes_owned(expected),"Source reservation differs for "+pack)


def main(claims):
    install=bool(claims)
    if install:
        verify_reservations(claims)
    manifest=json.loads(read(REC+"project.json"))
    native=read("decomp/game/cossacks.exe")
    require(digest(native)==manifest["original_sha256"],"Unpinned image")
    prior=(prior_manifest(read,manifest) if any(c["source"].startswith(PREFIX) for c in manifest["chunks"]) else manifest)
    fields,defs=model()
    generated=compose(prior,fields,defs)
    challenge(native,generated,fields)
    report=dict(native_sha256=digest(native),physical_bytes=sum(len(r.payload) for r in fields),receipt="scoped_nasm_poison",
                field_counts=dict(Counter(r.group for r in fields)),chunks=[i[2] for i in generated])
    if install:
        changes={prev["source"]:row for prev,row,_,_ in generated}
        for _,row,_,asm in generated:
            (ROOT/REC/row["source"]).write_bytes(asm)
        (HERE/"proof.json").write_bytes(encode(report))
        prior["chunks"]=[changes.get(c["source"],c) for c in prior["chunks"]]
        (ROOT/REC/"project.json").write_bytes(encode(prior))
        pack(ROOT/REC)
    else:
        require(report==json.loads(read(E+HERE.name+"/proof.json")),"Changed aggregate RTTI proof")
        for _,row,_,asm in generated:
            require(row in manifest["chunks"] and read(REC+row["source"])==asm,"Changed installed RTTI source")
    print(json.dumps(dict(physical_bytes=report["physical_bytes"],fields=report["field_counts"],chunks=len(generated))))


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--compose",nargs=1,metavar="SLOT_CLAIM")
    main(parser.parse_args().compose)
