"""Project the class-metadata owners and preserve every earlier chunk's ownership model."""
from pathlib import Path
import importlib.util
import json
from bisect import bisect_left

HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location("_class_storage_model",HERE/"storage.py")
model=importlib.util.module_from_spec(spec);spec.loader.exec_module(model)
prior_manifest=model.prior_manifest


def owners(read,manifest,blob):
    base=model.E+HERE.name+"/"
    for name in ("storage.py","physical.py","verify.py"):read(base+name)
    proof=json.loads(read(base+"proof.json"))
    model.require(model.digest(blob)==proof["native_sha256"],"Wrong reference")
    previous=prior_manifest(read,manifest)
    fields,defs=model.source_model(model.ROOT)
    starts=[r[0] for r in fields]
    prev={c["source"]:c for c in previous["chunks"]}
    current={c["source"]:c for c in manifest["chunks"]}
    assigned=0
    for pair in proof["chunks"]:
        old=prev[pair["old_source"]];new=current[pair["new_source"]]
        a=old["file_offset"];b=a+old["size"]
        i=max(0,bisect_left(starts,a)-1);j=bisect_left(starts,b)
        group=[r for r in fields[i:j] if r[0]+r[1]>a]
        asm,count=model.render(read(model.REC+old["source"]),old,group,defs)
        model.require(asm==read(model.REC+new["source"]),"Recomputed method/header assembly differs")
        assigned+=count
    for off,n,name,value,package in fields:
        model.require(blob[off:off+n]==value.to_bytes(n,"little"),"Wrong class value")
        chunk=next(c for c in current.values() if c["file_offset"]<=off<c["file_offset"]+c["size"])
        yield dict(kind="source_owned_data",file_offset=off,size=n,va=chunk["va"]+off-chunk["file_offset"],
                   source=model.REC+chunk["source"],evidence=model.E+package+"/proof.json",route="mixed build",symbol=name)
    model.require(assigned==proof["physical_bytes"]==sum(r[1] for r in fields),"Wrong class storage total")
