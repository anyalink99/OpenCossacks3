"""Check and install the source key rows through the unchanged mixed-build emitter."""
import argparse
import json
import sys

import physical as p
sys.path.insert(0,str(p.ROOT/"tools"))
sys.path.insert(0,str(p.ROOT/"decomp/toolchain/c3"))
sys.path.insert(0,str(p.HERE.parent/"fixed-map-bindings-127"))
from mixed_data_image import emit_source_strings,opaque_reads
from project_manifest import pack,encode


def main(install):
    p.pins(p.read)
    native=p.read("decomp/game/cossacks.exe")
    current=json.loads(p.read(p.REC+"project.json"))
    installed=any(r.get(p.TAG)==p.HERE.name for r in current["chunks"])
    prior=p.prior_manifest(p.read,current) if installed else current
    latest,changes=p.compose(p.read,prior)
    groups=p.select(p.read,latest)
    fields=total=0
    for row in latest["chunks"]:
        start=row["file_offset"]
        if start not in groups:continue
        source=p.ROOT/p.REC/row["source"]
        p.require(p.sha256(source.read_bytes()).hexdigest()==row["source_sha256"],"Changed predecessor assembly")
        extent=native[start:start+row["size"]]
        damaged=bytearray(extent)
        for f,data,symbol in groups[start]:
            off=f["offset"]
            p.require(extent[off:off+len(data)]==data,"Source key differs from game")
            damaged[off:off+len(data)]=bytes(i^255 for i in data)
            fields+=1
            total+=len(data)
        replay=emit_source_strings(row,damaged,opaque_reads(source,row))
        p.require(replay==extent,"Damaged source-key replay differs")
    report=dict(native_sha256=p.sha256(native).hexdigest(),fields=fields,physical_bytes=total,chunks=changes)
    if install:
        p.require(not installed,"Source keys already installed")
        (p.HERE/"proof.json").write_bytes(encode(report))
        (p.ROOT/p.REC/"project.json").write_bytes(encode(latest))
        pack(p.ROOT/p.REC)
        current=latest
    p.require(json.loads(p.read(p.EXP+"proof.json"))==report and current["chunks"]==latest["chunks"],
              "Stored schema producer differs")
    got=list(p.owners(p.read,current,native))
    p.require(sum(r["size"] for r in got)==total,"Physical inventory accounting differs")
    print(json.dumps(dict(fields=fields,physical_bytes=total,chunks=len(changes))))


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--install",action="store_true")
    main(parser.parse_args().install)
