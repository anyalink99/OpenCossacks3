"""Reassemble affected chunks after inverting every new diagnostic byte."""
import argparse
from collections import Counter
import json
from pathlib import Path
import subprocess
import sys
import tempfile

import diagnostics as p
from witness import validate
from physical import owners

sys.path.insert(0,str(p.ROOT/"tools"))
from project_manifest import pack, encode


def main(install):
    p.pins(p.read)
    native = p.read("decomp/game/cossacks.exe")
    current = json.loads(p.read(p.REC+"project.json"))
    p.require(p.digest(native) == current["original_sha256"], "Wrong baseline")
    installed = any(c["source"].startswith(p.PREFIX) for c in current["chunks"])
    prior = p.prior_manifest(p.read,current) if installed else current
    evidence = validate(json.loads(p.read(p.EXP+"sites.json")))
    entries = p.fields(p.read)
    changes = p.compose(prior, entries, p.read)
    damaged = bytearray(native)
    groups = Counter()
    for off,symbol,role,data,asm in entries:
        p.require(native[off:off+len(data)] == data, "Native diagnostic data differs")
        damaged[off:off+len(data)] = bytes(x ^ 255 for x in data)
        groups[role] += len(data)
    with tempfile.TemporaryDirectory(prefix="ds-diagnostics-") as tmp:
        stage = Path(tmp)
        (stage/"opaque.bin").write_bytes(damaged)
        for old,row,pair,source in changes:
            path = stage/row["source"]
            path.parent.mkdir(exist_ok=True)
            path.write_bytes(source)
            out = stage/"chunk.bin"
            subprocess.run([str(p.ROOT/p.REC/"tools/nasm.exe"),"-O0","-f","bin",path.name,"-o",str(out)],
                           cwd=path.parent,check=True,capture_output=True)
            start = row["file_offset"]
            p.require(out.read_bytes() == native[start:start+row["size"]], "Poisoned chunk mismatch")
    report = dict(witness=evidence, native_sha256=p.digest(native), physical_bytes=sum(groups.values()), groups=dict(groups),
                  fields=len(entries), chunks=[r[2] for r in changes])
    if install:
        p.require(not installed, "Diagnostic overlay already installed")
        for old,row,pair,source in changes:
            path=p.ROOT/p.REC/row["source"]
            path.parent.mkdir(exist_ok=True)
            path.write_bytes(source)
        (p.HERE/"proof.json").write_bytes(encode(report))
        new={r[0]["source"]:r[1] for r in changes}
        current=dict(prior,chunks=[new.get(row["source"],row) for row in prior["chunks"]])
        (p.ROOT/p.REC/"project.json").write_bytes(encode(current))
        pack(p.ROOT/p.REC)
    p.require(json.loads(p.read(p.EXP+"proof.json")) == report, "Different diagnostic proof")
    inventory = list(owners(p.read,current,native))
    p.require(sum(r["size"] for r in inventory)==report["physical_bytes"], "Physical inventory total differs")
    print(json.dumps(dict(fields=report["fields"],groups=report["groups"],chunks=len(changes))))


if __name__ == "__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--install",action="store_true")
    main(parser.parse_args().install)
