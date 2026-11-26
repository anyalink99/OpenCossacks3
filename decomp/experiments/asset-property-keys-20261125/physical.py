"""Compose asset field spellings into the existing Delphi AnsiString emitter."""
from bisect import bisect_right
from collections import defaultdict
from hashlib import sha256
import json
from pathlib import Path
import re
import struct

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
REC="decomp/recovered/"
EXP="decomp/experiments/"+HERE.name+"/"
TAG="asset_property_keys_proof"
KEY="source_strings"


def read(path):
    return (ROOT/path).read_bytes()


def require(ok,message):
    if not ok:
        raise ValueError(message)


def row_hash(row):
    return sha256(json.dumps(row,sort_keys=True,separators=(",",":")).encode()).hexdigest()


def pins(reader):
    for path,expected in json.loads(reader(EXP+"inputs-sha256.json")).items():
        content = reader(path)
        if path == "decompiled/_scratch/FUN_0040be30.c":
            content = content.replace(b"\r\n", b"\n")
        require(sha256(content).hexdigest()==expected,"Different pinned schema input: "+path)


def select(reader, manifest):
    rows=sorted(manifest["chunks"],key=lambda row:row["file_offset"])
    starts=[r["file_offset"] for r in rows]
    files=json.loads(reader(EXP+"assets.json"))
    groups=defaultdict(list)
    for entry in json.loads(reader(EXP+"selection.json")):
        off,key,owner,site,call,method,witness,peers=entry
        file,line,name=witness
        require(file in files and line>0 and (name==key or key in re.findall("[A-Za-z_][A-Za-z_0-9]*",name)),
                "Key not present in the source property path")
        raw=key.encode("ascii")
        data=struct.pack("<iI",-1,len(raw))+raw+b"\0"
        row=rows[bisect_right(starts,off)-1]
        relative=off-row["file_offset"]
        require(0<=relative and relative+len(data)<=row["size"],"String crosses chunk boundary")
        field=dict(offset=relative,type="AnsiString",text=key,size=len(data))
        groups[row["file_offset"]].append((field,data,f"{file}:{line} {name} @ {call:#x}"))
    return groups


def compose(reader, prior):
    groups=select(reader,prior)
    rows=[]
    changes=[]
    for row in prior["chunks"]:
        start=row["file_offset"]
        if start not in groups:
            rows.append(row)
            continue
        require(TAG not in row,"Source keys already installed")
        original=row.get(KEY,[])
        added=[f for f,_,_ in groups[start]]
        combined=sorted(original+added,key=lambda f:f["offset"])
        require(all(a["offset"]+a["size"]<=b["offset"] for a,b in zip(combined,combined[1:])),
                "Overlapping source string")
        latest=dict(row,**{KEY:combined,TAG:HERE.name})
        changes.append(dict(start=start,before=row_hash(row),after=row_hash(latest),had_key=KEY in row))
        rows.append(latest)
    return dict(prior,chunks=rows),changes


def prior_manifest(reader,current):
    groups=select(reader,current)
    proofs={c["start"]:c for c in json.loads(reader(EXP+"proof.json"))["chunks"]}
    prior=[]
    seen=set()
    for row in current["chunks"]:
        if row.get(TAG)==HERE.name:
            start=row["file_offset"]
            proof=proofs[start]
            require(row_hash(row)==proof["after"],"Different composed source key row")
            added={f["offset"]:f for f,_,_ in groups[start]}
            restored=dict(row)
            del restored[TAG]
            remaining=[]
            for f in row[KEY]:
                if f["offset"] in added:
                    require(f==added.pop(f["offset"]),"Different installed source key")
                else:remaining.append(f)
            require(not added,"Missing installed source keys")
            if proof["had_key"]:restored[KEY]=remaining
            else:
                require(not remaining,"Unexpected strings in previously absent field")
                del restored[KEY]
            require(row_hash(restored)==proof["before"],"Changed original chunk row")
            row=restored
            seen.add(start)
        prior.append(row)
    require(set(proofs)==seen,"Incomplete source-key overlay")
    return dict(current,chunks=prior)


def owners(reader,current,native):
    pins(reader)
    proof=json.loads(reader(EXP+"proof.json"))
    require(sha256(native).hexdigest()==proof["native_sha256"],"Wrong reference image")
    prior=prior_manifest(reader,current)
    replay,changes=compose(reader,prior)
    require(replay["chunks"]==current["chunks"] and changes==proof["chunks"],"Source-key composition changed")
    groups=select(reader,current)
    fields=total=0
    for row in current["chunks"]:
        start=row["file_offset"]
        for field,data,symbol in groups.get(start,()):
            off=start+field["offset"]
            require(field in row[KEY] and native[off:off+len(data)]==data,"Different source key object")
            yield dict(kind="source_owned_data",file_offset=off,size=len(data),va=row["va"]+field["offset"],
                       symbol=symbol,source=EXP+"selection.json",route="mixed build",evidence=EXP+"proof.json")
            fields+=1
            total+=len(data)
    require(fields==proof["fields"] and total==proof["physical_bytes"],"Incorrect source-key total")
