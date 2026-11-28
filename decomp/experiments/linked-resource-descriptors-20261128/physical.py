"""Install Delphi resource records and indirect links using named string-table declarations."""
import importlib.util
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.relative_to(ROOT).as_posix() + "/"
OLD = HERE.parent / "reachable-operand-relocations-20261126"
SOURCES = "decomp/recovered/source-editor-resources/"


def load(path):
    spec = importlib.util.spec_from_file_location("resource_records_" + path.stem, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


producer = load(OLD / "producer.py")
producer.HERE = HERE
producer.EXP = EXP
producer.PREFIX = "resource_string_records_28/chunk_"
read = producer.read
require = producer.require


def declarations(reader):
    texts = {}
    for row in json.loads(reader(SOURCES + "resources.json")):
        if row["kind"] == 6 and row["language"] == 0:
            for key, value in json.loads(reader(SOURCES + row["file"])).items():
                ident = int(key)
                require(ident // 16 + 1 == int(row["name"]) and ident not in texts, "Duplicate Delphi resource identifier")
                texts[ident] = value
    return texts


def fields(reader):
    config = json.loads(reader(EXP + "selection.json"))
    texts = declarations(reader)
    result = []
    for record in config["records"]:
        ident, descriptor, cell, locations = record
        require(ident in texts, "Missing resource declaration")
        pointer = config["module"]
        values = {"module": (4, pointer), "identifier": (4, ident), "import_cell": (4, descriptor),
                  "module_fixup": (2, 0x3000 | descriptor & 4095), "import_fixup": (2, 0x3000 | cell & 4095)}
        for kind, offset in locations.items():
            width, value = values[kind]
            assembly = f"dd {value:#x}" if width == 4 else f"dw (3 << 12) | ({(descriptor if kind == 'module_fixup' else cell):#x} & 0xfff)"
            result.append((offset, f"Resource {ident} {kind}", kind, value.to_bytes(width, "little"), assembly))
    peer = HERE.parent / "editor-typed-ansistrings-20261128"
    array_declarations = load(peer / "physical.py").source_groups(reader("decomp/experiments/"+peer.name+"/RecoveredAnsiStrings.pas"))
    for row in json.loads(reader(EXP+"array-cells.json")):
        name, index = row["symbol"][:-1].split("[")
        text = array_declarations[name][int(index)]
        require(producer.digest(text)==row["literal_sha256"] and text.decode("latin1")==row["literal_text"],
                "Named Pascal array element differs")
        address = row["target_va"]
        site = row["va"]
        label = row["symbol"]
        result.append((row["file_offset"], label, "array_cell", address.to_bytes(4,"little"), f"dd {address:#x}"))
        word = 0x3000 | (site & 4095)
        result.append((row["linker_file_offset"], label, "array_fixup", word.to_bytes(2,"little"),
                       f"dw (3 << 12) | ({site:#x} & 0xfff)"))
    return sorted(result)


# Functions below use the same rendering plan in the build and physical inventory.
append_chunks = load(HERE / "append_chunks.py")


def parts(reader):
    output = fields(reader)
    return ([row for row in output if row[2] not in ("import_cell","array_cell")],
            [row for row in output if row[2] in ("import_cell","array_cell")])


def prior_manifest(reader, current):
    proof = json.loads(reader(EXP + "proof.json"))
    before = append_chunks.remove(current, proof["added_chunks"])
    return producer.prior_manifest(reader, before)


def plan(reader, before):
    overlay, appended = parts(reader)
    replaced = producer.compose(before, overlay, reader)
    added = append_chunks.plan(before, appended, producer.PREFIX)
    return replaced, added


def owners(reader, current, native):
    producer.pins(reader)
    report = json.loads(reader(EXP + "proof.json"))
    require(producer.digest(native)==report["native_sha256"], "Changed reference image")
    before = prior_manifest(reader, current)
    replaced, added = plan(reader, before)
    require([pair for _,_,pair,_ in replaced]==report["chunks"] and [row for row,_,_ in added]==report["added_chunks"],
            "Resource record placement changed")
    chunks = [(row, src) for _,row,_,src in replaced] + [(row,src) for row,src,_ in added]
    from bisect import bisect_right
    chunks.sort(key=lambda x:x[0]["file_offset"])
    starts=[row["file_offset"] for row,_ in chunks]
    for row, src in chunks:
        require(reader(producer.REC+row["source"])==src, "Resource record source changed")
    for off, name, role, data, asm in fields(reader):
        row=chunks[bisect_right(starts,off)-1][0]
        require(row["file_offset"] <= off and off+len(data)<=row["file_offset"]+row["size"]
                and native[off:off+len(data)]==data, "Resource record bytes differ")
        yield dict(kind="source_owned_data", file_offset=off, va=row["va"]+off-row["file_offset"], size=len(data),
                   symbol=name, source=producer.REC+row["source"], route="mixed build", evidence=EXP+"proof.json")

