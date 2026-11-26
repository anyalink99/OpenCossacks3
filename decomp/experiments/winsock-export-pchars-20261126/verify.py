"""Reassemble affected chunks after inverting every new export-name byte."""
import argparse
from collections import Counter
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import struct

import producer as p
from physical import owners

sys.path.insert(0,str(p.ROOT/"tools"))
from project_manifest import pack, encode


def main(install):
    p.pins(p.read)
    native = p.read("decomp/game/cossacks.exe")
    current = json.loads(p.read(p.REC+"project.json"))
    p.require(p.digest(native) == current["original_sha256"], "Wrong baseline")
    pe = struct.unpack_from('<I', native, 0x3c)[0]
    optional_header_size = struct.unpack_from('<H', native, pe + 20)[0]
    section = pe + 24 + optional_header_size
    p.require(native[section:section + 8].rstrip(b'\0') == b'CODE', 'Changed first section')
    p.require(struct.unpack_from('<I', native, section + 12)[0] == 0x1000 and
              struct.unpack_from('<I', native, section + 20)[0] == 0x400 and
              struct.unpack_from('<I', native, pe + 24 + 28)[0] == 0x400000,
              'Changed CODE file or memory mapping')
    installed = any(c["source"].startswith(p.PREFIX) for c in current["chunks"])
    prior = p.prior_manifest(p.read,current) if installed else current
    p.verify_table(p.read, native)
    entries = p.fields(p.read)
    changes = p.compose(prior, entries, p.read)
    damaged = bytearray(native)
    groups = Counter()
    for off,symbol,role,data,asm in entries:
        p.require(native[off:off+len(data)] == data, "Native export name differs")
        damaged[off:off+len(data)] = bytes(x ^ 255 for x in data)
        groups[role] += len(data)
    with tempfile.TemporaryDirectory(prefix="winsock26-") as tmp:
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
    report = dict(native_sha256=p.digest(native), physical_bytes=sum(groups.values()), groups=dict(groups),
                  fields=len(entries), chunks=[r[2] for r in changes])
    if install:
        p.require(not installed, "WinSock export names already installed")
        for old,row,pair,source in changes:
            path=p.ROOT/p.REC/row["source"]
            path.parent.mkdir(exist_ok=True)
            path.write_bytes(source)
        (p.HERE/"proof.json").write_bytes(encode(report))
        new={r[0]["source"]:r[1] for r in changes}
        current=dict(prior,chunks=[new.get(row["source"],row) for row in prior["chunks"]])
        (p.ROOT/p.REC/"project.json").write_bytes(encode(current))
        pack(p.ROOT/p.REC)
    p.require(json.loads(p.read(p.EXP+"proof.json")) == report, "Different export-name proof")
    inventory = list(owners(p.read,current,native))
    p.require(sum(r["size"] for r in inventory)==report["physical_bytes"], "Physical inventory total differs")
    print(json.dumps(dict(fields=report["fields"],groups=report["groups"],chunks=len(changes))))


if __name__ == "__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--install",action="store_true")
    main(parser.parse_args().install)
