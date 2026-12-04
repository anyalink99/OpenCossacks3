"""Physical inventory adapter for relocation words of owned pointer fields."""
from bisect import bisect_right
import importlib.util
import json
from pathlib import Path

path = Path(__file__).parent/"producer.py"
spec = importlib.util.spec_from_file_location("_owned_reloc01i_emitter", path)
producer = importlib.util.module_from_spec(spec)
spec.loader.exec_module(producer)
prior_manifest = producer.prior_manifest


def owners(reader, current, native):
    p = producer
    p.pins(reader)
    proof = json.loads(reader(p.EXP+"proof.json"))
    p.require(p.digest(native) == proof["native_sha256"], "Wrong relocation proof image")
    p.require(p.check_layout(reader,native)==json.loads(reader(p.EXP+"placement.json")), "Independent HIGHLOW catalog differs")
    selected = p.fields(reader)
    generated = p.compose(prior_manifest(reader,current),selected,reader)
    p.require([r[2] for r in generated] == proof["chunks"], "Changed relocation assembly plan")
    chunks=sorted((r[1] for r in generated),key=lambda r:r["file_offset"])
    starts=[r["file_offset"] for r in chunks]
    for _,row,_,source in generated:
        p.require(reader(p.REC+row["source"]) == source, "Changed relocation assembly")
    for off,symbol,role,data,asm in selected:
        chunk = chunks[bisect_right(starts,off)-1]
        p.require(native[off:off+len(data)] == data, "Different relocation field")
        yield dict(kind="source_owned_data", file_offset=off, size=len(data),
                   va=chunk["va"]+off-chunk["file_offset"], symbol=symbol,
                   source=p.REC+chunk["source"], route="mixed build", evidence=p.EXP+"proof.json")
