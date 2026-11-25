"""Check each affected assembled chunk after damaging the selected compiler layout bytes."""
from collections import Counter
from pathlib import Path
import argparse
import json
import subprocess
import sys
import tempfile

from producer import E,HERE,PREFIX,REC,ROOT,ALIGN,IMPORTS,compose,digest,model,prior_manifest,read,require,verify_pins
sys.path.insert(0,str(ROOT/"tools"))
from project_manifest import encode,pack


def challenge(native, generated, fields):
    damaged=bytearray(native)
    for r in fields:
        a=r.offset
        damaged[a:a+len(r.payload)]=bytes(x^255 for x in damaged[a:a+len(r.payload)])
    with tempfile.TemporaryDirectory(prefix="rd24-") as work:
        directory=Path(work);asm_dir=directory/"compiler_layout";asm_dir.mkdir()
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
        for item in generated:
            assemble(item)


def verify_reservations(ids):
    from recovery_coordination import Repository
    repo=Repository(ROOT)
    for pack,identity in zip((ALIGN,IMPORTS),ids,strict=True):
        base,parent=repo.fetch()
        row=next(r for r in repo.state(parent)["claims"] if r["id"]==identity)
        require(row["actor"]=="Niotid","Unexpected source contributor")
        repo.check_run_base(row,base)
        spans = [*json.loads(read(E+HERE.name+"/selection.json"))["targets"][0]["ranges"]]
        imported = pack == IMPORTS
        selected = {n for a,b in spans if (a >= 0x907000) == imported for n in range(a,b)}
        held = {n for t in row["targets"] for a,b in t["ranges"] for n in range(a,b)}
        require(selected and selected <= held and row["status"] == "active" and row.get("hold_until_main"),
                "Selected intervals outside the active reservation for " + pack)


def check_manifest_fields(manifest, fields):
    occupied = bytearray(manifest["original_size"])
    for chunk in manifest["chunks"]:
        for key in ("source_alignment_fill", "source_literal_constants", "source_enum_typeinfo",
                    "source_strings", "source_operand_fields", "source_typed_fields"):
            for entry in chunk.get(key, ()):
                start = chunk["file_offset"] + entry["offset"]
                size = entry["size"]
                occupied[start:start+size] = bytes([1]) * size
    for field in fields:
        require(not any(occupied[field.offset:field.offset + len(field.payload)]),
                "Prior source field overlaps " + field.symbol)



def main(claims):
    verify_pins(read)
    install=bool(claims)
    if install:
        verify_reservations(claims)
    manifest=json.loads(read(REC+"project.json"))
    native=read("decomp/game/cossacks.exe")
    require(digest(native)==manifest["original_sha256"],"Unpinned image")
    prior=(prior_manifest(read,manifest) if any(c["source"].startswith(PREFIX) for c in manifest["chunks"]) else manifest)
    fields=model()
    check_manifest_fields(prior, fields)
    generated=compose(prior,fields)
    challenge(native,generated,fields)
    report=dict(native_sha256=digest(native),physical_bytes=sum(len(r.payload) for r in fields),receipt="scoped_nasm_poison",
                field_counts=dict(Counter(r.group for r in fields)),chunks=[i[2] for i in generated])
    if install:
        changes={prev["source"]:row for prev,row,_,_ in generated}
        for _,row,_,asm in generated:
            target = ROOT/REC/row["source"]
            target.parent.mkdir(exist_ok=True)
            target.write_bytes(asm)
        (HERE/"proof.json").write_bytes(encode(report))
        prior["chunks"]=[changes.get(c["source"],c) for c in prior["chunks"]]
        (ROOT/REC/"project.json").write_bytes(encode(prior))
        pack(ROOT/REC)
    else:
        require(report==json.loads(read(E+HERE.name+"/proof.json")),"Changed compiler layout proof")
        for _,row,_,asm in generated:
            require(row in manifest["chunks"] and read(REC+row["source"])==asm,"Changed installed compiler layout source")
    print(json.dumps(dict(physical_bytes=report["physical_bytes"],fields=report["field_counts"],chunks=len(generated))))


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--compose",nargs=2,metavar=("ALIGNMENT_CLAIM", "IMPORT_CLAIM"))
    main(parser.parse_args().compose)
