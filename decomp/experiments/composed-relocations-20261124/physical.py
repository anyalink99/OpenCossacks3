"""Return individual owners for the two disjoint kinds of relocation words."""
import importlib.util
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("_combined_reloc_model", HERE/"composition.py")
model = importlib.util.module_from_spec(spec)
spec.loader.exec_module(model)


def owners(read, manifest, blob):
    base = model.EXPERIMENTS+HERE.name+"/"
    for name in ("composition.py","physical.py","verify.py"):
        read(base+name)
    proof = json.loads(read(base+"proof.json"))
    model.require(model.digest(blob)==proof["native_sha256"], "Different native image")
    for name, expected in proof["inputs"].items():
        model.require(model.digest(read(name))==expected, "Changed source "+name)
    previous = model.restore_first(read, manifest)
    first = model.module(model.FIRST,"physical.py")
    yield from first.owners(read, previous, blob)
    chunk = proof["chunk"]
    model.require(model.digest(read(model.REC+model.ASM))==chunk["source_sha256"], "Different composed assembly")
    operand_base = model.EXPERIMENTS+model.OPERANDS+"/"
    ledger = json.loads(read("recovery/accepted.json"))
    selection = json.loads(read(operand_base+"selection.json"))
    ops = model.module(model.OPERANDS, "operands.py")
    model.require(ops.source_fields(manifest,ledger,selection)==json.loads(read(operand_base+"proof.json")), "Pascal operand proof differs")
    previous_end = chunk["file_offset"]
    for off, function, delta in selection:
        model.require(previous_end<=off<chunk["file_offset"]+chunk["size"]-1, "Overlapping relocation words")
        value = 0x3000|((function+delta)&4095)
        model.require(blob[off:off+2]==value.to_bytes(2,"little"),"Different HIGHLOW")
        previous_end = off+2
        yield dict(kind="source_owned_data",file_offset=off, size=2, va=chunk["va"]+off-chunk["file_offset"],
                   source=model.REC+model.ASM,evidence=operand_base+"proof.json",route="mixed build",
                   symbol=f"Pascal {function:#x} + {delta} relocation")
    model.require(len(selection)*2==proof["operands_bytes"], "Different operand contribution")

    headers = model.module(model.HEADERS, "headers.py")
    named_fields = headers.declared_offsets(model.ROOT)
    header_base = model.EXPERIMENTS + model.HEADERS + "/"
    header_selection = json.loads(read(header_base+"selection.json"))
    previous_end = chunk["file_offset"]
    for off, table, name in header_selection:
        model.require(previous_end <= off < chunk["file_offset"] + chunk["size"] - 1, "Overlapping header entries")
        word = 0x3000 | ((table + named_fields[name]) & 4095)
        model.require(blob[off:off+2] == word.to_bytes(2,"little"), "Different header HIGHLOW")
        previous_end = off + 2
        yield dict(kind="source_owned_data", file_offset=off, size=2, va=chunk["va"]+off-chunk["file_offset"],
                   source=model.REC+model.ASM, evidence=header_base+"proof.json", route="mixed build",
                   symbol=f"{table:#x}.{name} relocation")
    model.require(len(header_selection)*2 == proof["header_bytes"], "Different header contribution")
