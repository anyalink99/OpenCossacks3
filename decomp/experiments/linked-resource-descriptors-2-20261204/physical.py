"""Install the module cell and identifier of Delphi resource descriptors bound by unit declaration order
(linked-resource-descriptors-2-20261204); built on version 1's producer (reachable-operand-relocations) and resource
declarations (installed string tables)."""
import importlib.util
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.relative_to(ROOT).as_posix() + "/"
OLD = HERE.parent / "reachable-operand-relocations-20261126"
V1 = HERE.parent / "linked-resource-descriptors-20261128"


def load(path):
    spec = importlib.util.spec_from_file_location("resource_records32_" + path.stem, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


producer = load(OLD / "producer.py")
producer.HERE = HERE
producer.EXP = EXP
producer.PREFIX = "resource_string_records_32/chunk_"
read = producer.read
require = producer.require
_v1 = load(V1 / "physical.py")
declarations = _v1.declarations


def fields(reader):
    config = json.loads(reader(EXP + "selection.json"))
    texts = declarations(reader)
    native = json.loads(reader("decomp/recovered/project.json"))
    code = [s for s in native["sections"] if s["name"] == "CODE"][0]
    delta = code["va"] - code["raw_offset"]
    result = []
    for r in config["records"]:
        ident = r["identifier"]
        require(texts.get(ident) == r["text"], "Resource declaration differs: %d" % ident)
        off = r["site"] - delta
        label = "Resource %d %s.%s" % (ident, r["unit"], r["name"])
        result.append((off, label + " module", "module", config["module"].to_bytes(4, "little"), "dd %#x" % config["module"]))
        result.append((off + 4, label + " identifier", "identifier", ident.to_bytes(4, "little"), "dd %#x" % ident))
    return sorted(result)


def prior_manifest(reader, current):
    return producer.prior_manifest(reader, current)


def plan(reader, before):
    return producer.compose(before, fields(reader), reader)


def owners(reader, current, native):
    producer.pins(reader)
    report = json.loads(reader(EXP + "proof.json"))
    require(producer.digest(native) == report["native_sha256"], "Changed reference image")
    before = prior_manifest(reader, current)
    replaced = plan(reader, before)
    require([pair for _, _, pair, _ in replaced] == report["chunks"], "Resource record placement changed")
    chunks = sorted(((row, src) for _, row, _, src in replaced), key=lambda x: x[0]["file_offset"])
    from bisect import bisect_right
    starts = [row["file_offset"] for row, _ in chunks]
    for row, src in chunks:
        require(reader(producer.REC + row["source"]) == src, "Resource record source changed")
    for off, name, role, data, asm in fields(reader):
        row = chunks[bisect_right(starts, off) - 1][0]
        require(row["file_offset"] <= off and off + len(data) <= row["file_offset"] + row["size"]
                and native[off:off + len(data)] == data, "Resource record bytes differ")
        yield dict(kind="source_owned_data", file_offset=off, va=row["va"] + off - row["file_offset"], size=len(data),
                   symbol=name, source=producer.REC + row["source"], route="mixed build", evidence=EXP + "proof.json")
