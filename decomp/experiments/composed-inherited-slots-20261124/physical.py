"""Physical source ownership of generated Delphi VMT slot over the predecessor mixed project."""
import importlib.util
import json
from pathlib import Path

HERE=Path(__file__).resolve().parent
s=importlib.util.spec_from_file_location("_delphi_rtti_source_model",HERE/"producer.py")
m=importlib.util.module_from_spec(s);s.loader.exec_module(m)
prior_manifest=m.prior_manifest


def owners(read,manifest,blob):
    base=m.E+HERE.name+"/"
    for file in ("verify.py","producer.py","physical.py"):
        read(base+file)
    report=json.loads(read(base+"proof.json"))
    m.require(m.digest(blob)==report["native_sha256"],"Wrong VMT slot verification image")
    fields,defs=m.model()
    prior=prior_manifest(read,manifest)
    regenerated=m.compose(prior,fields,defs,read)
    m.require([r[2] for r in regenerated]==report["chunks"],"Different VMT slot composition")
    from bisect import bisect_right
    chunks=sorted((r[1] for r in regenerated),key=lambda row:row["file_offset"])
    starts=[r["file_offset"] for r in chunks]
    for _,chunk,_,asm in regenerated:
        m.require(read(m.REC+chunk["source"])==asm,"Changed mixed VMT slot input")
    total=0
    for field in fields:
        offset=field.offset
        payload=field.payload
        m.require(blob[offset:offset+len(payload)]==payload,"Different VMT slot value")
        while payload:
            chunk=chunks[bisect_right(starts,offset)-1]
            width=min(len(payload),chunk["file_offset"]+chunk["size"]-offset)
            m.require(width>0,"VMT slot outside registered chunk")
            yield dict(kind="source_owned_data",file_offset=offset,size=width,va=chunk["va"]+offset-chunk["file_offset"],
                       symbol=field.symbol,evidence=m.E+field.group+"/proof.json",source=m.REC+chunk["source"],route="mixed build")
            offset+=width;total+=width;payload=payload[width:]
    m.require(total==report["physical_bytes"],"Incorrect VMT slot total")
