"""Physical inventory adapter for source fields emitted in per-chunk pieces (typed-constant-string-objects-1-20261205)."""
from bisect import bisect_right
import importlib.util
import json
from pathlib import Path

path = Path(__file__).parent/"producer.py"
spec = importlib.util.spec_from_file_location("_tcstr01_emitter", path)
producer = importlib.util.module_from_spec(spec)
spec.loader.exec_module(producer)
prior_manifest = producer.prior_manifest


def owners(reader, current, native):
    p = producer
    p.pins(reader)
    proof = json.loads(reader(p.EXP+"proof.json"))
    p.require(p.digest(native) == proof["native_sha256"], "Wrong typed constant string proof image")
    prior = prior_manifest(reader, current)
    selected = p.fields(reader, prior)
    p.require([[e[0], len(e[3]), e[1]] for e in selected] == proof["pieces"], "Changed typed constant string pieces")
    generated = p.compose(prior, selected, reader)
    p.require([r[2] for r in generated] == proof["chunks"], "Changed typed constant string assembly plan")
    chunks = sorted((r[1] for r in generated), key=lambda r: r["file_offset"])
    starts = [r["file_offset"] for r in chunks]
    for _, row, _, source in generated:
        p.require(reader(p.REC+row["source"]) == source, "Changed typed constant string assembly")
    for off, symbol, role, data, asm in selected:
        chunk = chunks[bisect_right(starts, off)-1]
        p.require(chunk["file_offset"] <= off and off+len(data) <= chunk["file_offset"]+chunk["size"],
                  "Piece outside its chunk")
        p.require(native[off:off+len(data)] == data, "Different split field piece")
        yield dict(kind="source_owned_data", file_offset=off, size=len(data),
                   va=chunk["va"]+off-chunk["file_offset"], symbol=symbol,
                   source=p.REC+chunk["source"], route="mixed build", evidence=p.EXP+"proof.json")
