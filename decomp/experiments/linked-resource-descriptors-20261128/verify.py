"""Compile declarations, invert selected bytes, assemble affected sections and verify each full chunk."""
import argparse
from collections import Counter
import json
from pathlib import Path
import subprocess
import sys
import tempfile

import physical as p
from witness import main as check_declarations

sys.path.insert(0,str(p.ROOT/"tools"))
from project_manifest import pack, encode


def main(install):
    check_declarations(None)
    subprocess.run([sys.executable,str(p.HERE/"array_witness.py")],cwd=p.ROOT,check=True)
    q = p.producer
    q.pins(p.read)
    native=p.read("decomp/game/cossacks.exe")
    current=json.loads(p.read(q.REC+"project.json"))
    p.require(q.digest(native)==current["original_sha256"],"Wrong baseline")
    installed=any(row["source"].startswith(q.PREFIX) for row in current["chunks"])
    before=p.prior_manifest(p.read,current) if installed else current
    replacement, addition=p.plan(p.read,before)
    sources=[(new,src) for old,new,pair,src in replacement]+[(row,src) for row,src,_ in addition]
    all_fields=p.fields(p.read)
    challenge=bytearray(native)
    groups=Counter()
    for off,name,role,data,asm in all_fields:
        p.require(native[off:off+len(data)]==data,"Source field disagrees with the linked reference")
        challenge[off:off+len(data)]=bytes(b^255 for b in data)
        groups[role]+=len(data)
    with tempfile.TemporaryDirectory(prefix="resrecord28-") as tmp:
        work=Path(tmp)
        (work/"opaque.bin").write_bytes(challenge)
        for row,src in sources:
            path=work/row["source"]
            path.parent.mkdir(exist_ok=True)
            path.write_bytes(src)
            output=work/"chunk.bin"
            subprocess.run([str(p.ROOT/q.REC/"tools/nasm.exe"),"-O0","-f","bin",path.name,"-o",str(output)],
                           cwd=path.parent,check=True,capture_output=True)
            off=row["file_offset"]
            p.require(output.read_bytes()==native[off:off+row["size"]],"Poisoned chunk differs: "+row["source"])
    report=dict(native_sha256=q.digest(native),physical_bytes=sum(groups.values()),groups=dict(groups),fields=len(all_fields),
                chunks=[pair for _,_,pair,_ in replacement],added_chunks=[row for row,_,_ in addition])
    if install:
        p.require(not installed,"Resource record layer already installed")
        for row,src in sources:
            path=p.ROOT/q.REC/row["source"]
            path.parent.mkdir(exist_ok=True)
            path.write_bytes(src)
        changes={old["source"]:new for old,new,_,_ in replacement}
        current=dict(before,chunks=[changes.get(r["source"],r) for r in before["chunks"]]+report["added_chunks"])
        (p.HERE/"proof.json").write_bytes(encode(report))
        (p.ROOT/q.REC/"project.json").write_bytes(encode(current))
        pack(p.ROOT/q.REC)
    p.require(json.loads(p.read(p.EXP+"proof.json"))==report,"Different resource record proof")
    p.require(sum(x["size"] for x in p.owners(p.read,current,native))==report["physical_bytes"],"Different physical total")
    print(json.dumps({"counts":dict(groups),"physical_bytes":sum(groups.values()),"chunks":len(sources)}),flush=True)


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--install",action="store_true")
    main(parser.parse_args().install)

