"""Generate, poison and replay the combined VMT and Pascal-operand relocation producer."""
from pathlib import Path
import argparse
import json
import subprocess
import sys
import tempfile
from composition import ASM, EXPERIMENTS, FIRST, HEADERS, HERE, OPERANDS, REC, ROOT, digest, module, old_row, render, require

sys.path.insert(0, str(ROOT / "tools"))
from project_manifest import encode, pack

def read(name):
    return (ROOT/name).read_bytes()


def mixed_challenge(manifest, row, asm, native, spans):
    poison = bytearray(native)
    for a,b in spans:
        poison[a:b] = bytes(v^255 for v in poison[a:b])
    with tempfile.TemporaryDirectory() as tmp:
        stage = Path(tmp)
        (stage/"asm").mkdir()
        (stage/ASM).write_bytes(asm)
        (stage/"opaque.bin").write_bytes(poison)
        cfg = dict(manifest, pascal=None, pascal_layers=[], chunks=[row], opaque_sha256=digest(poison))
        (stage/"project.json").write_bytes(encode(cfg))
        argv = [sys.executable, str(ROOT/"decomp/decomp.py"), "mixed", "build", "--project", str(stage),
                "--nasm", str(ROOT/REC/"tools/nasm.exe"), "--workers", "1"]
        result = subprocess.run(argv, capture_output=True)
        if result.returncode:
            raise RuntimeError((result.stdout + result.stderr)[-3000:])
        require((stage/"build/cossacks.exe").read_bytes() == native, "Composed mixed image differs after poison")


def execute(write=False):
    manifest = json.loads(read(REC+"project.json"))
    ledger = json.loads(read("recovery/accepted.json"))
    native = read("decomp/game/cossacks.exe")
    first = old_row(read)
    first_asm = read(REC+first["source"])
    require(digest(first_asm)==first["source_sha256"] and digest(native)==manifest["original_sha256"], "Changed first producer or EXE")
    operands = module(OPERANDS, "operands.py")
    verified = operands.derive(manifest, ledger, native)
    pure = list(operands.entries(ROOT))
    require([(a,c) for a,_,c in pure] == [(a, 0x3000|((v+o)&4095)) for a,v,o in verified], "Field proof differs from emitter")
    headers = module(HEADERS,"headers.py")
    header_rows = headers.generate(ROOT, manifest, native)
    require(header_rows == json.loads(read(EXPERIMENTS+HEADERS+"/selection.json")), "Changed VMT header field ownership")
    header_entries = list(headers.entries(ROOT))
    asm = render(first_asm, first, pure + header_entries)
    row = dict(first, source=ASM, source_sha256=digest(asm))
    selected = json.loads(read(EXPERIMENTS+FIRST+"/placement.json"))
    spans = sorted([(o,o+n*2) for o,_,_,n in selected] + [(o,o+2) for o,_,_ in verified] + [(o,o+2) for o,_,_ in header_entries])
    require(all(left[1]<=right[0] for left,right in zip(spans,spans[1:])), "Overlapping relocation owners")
    size = sum(b-a for a,b in spans)
    require(size == 41576+66780+25672, "Unexpected number of owned words")
    for f in manifest["chunks"]:
        if f["source"] in (ASM,first["source"]):
            continue
        require(f["file_offset"] >= row["file_offset"]+row["size"] or f["file_offset"]+f["size"]<=row["file_offset"],
                "Overlapping section producer")
    for layer in [manifest["pascal"], *manifest["pascal_layers"]]:
        require(all(f["file_offset"] >= row["file_offset"] + row["size"] or f["file_offset"] + f["size"] <= row["file_offset"]
                    for f in layer["functions"]), "Installed code overlaps relocation producer")
    mixed_challenge(manifest, row, asm, native, spans)
    files = [EXPERIMENTS+FIRST+"/"+x for x in ("placement.json","proof.json","physical.py","verify.py")]
    files += [EXPERIMENTS+OPERANDS+"/"+x for x in ("operands.py","proof.json","selection.json","recovery-targets.json")]
    files += [EXPERIMENTS+HEADERS+"/"+x for x in ("headers.py","proof.json","selection.json","recovery-targets.json")]
    files += [headers.SYS, REC+first["source"]]
    report = dict(native_sha256=digest(native), previous=first, chunk=row, physical_bytes=size, operands_bytes=2*len(verified), header_bytes=2*len(header_entries),
                  inputs={path:digest(read(path)) for path in files})
    if write:
        original = [i for i,r in enumerate(manifest["chunks"]) if r["source"] in (first["source"], ASM)]
        require(len(original)==1, "Unexpected installed predecessor")
        (ROOT/REC/ASM).write_bytes(asm)
        (HERE/"proof.json").write_bytes(encode(report))
        if manifest["chunks"][original[0]] != row:
            manifest["chunks"][original[0]] = row
            (ROOT/REC/"project.json").write_bytes(encode(manifest))
            pack(ROOT/REC)
    else:
        require(row in manifest["chunks"] and read(REC+ASM)==asm and json.loads((HERE/"proof.json").read_bytes())==report,
                "Installed producer or proof differs")
    print(json.dumps({"passed":True,"physical_bytes":size,"vmt_bytes":41576,"operand_bytes":2*len(verified),"header_bytes":2*len(header_entries)}))


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--compose", action="store_true", help="install the combination of already reserved data producers")
    execute(parser.parse_args().compose)
