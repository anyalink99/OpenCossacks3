"""Import-name bytes emitted from accepted external Pascal declarations."""
import importlib.util
import json
import re
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.relative_to(ROOT).as_posix() + "/"
REC = "decomp/recovered/"
MODEL = "decomp/reference/pe_inventory.json"
LAYER = REC + "project-manifest/layers/1265-pascal-game-template-bodies-166-20261123.json"
START = 0x4fc200
VA = 0x907000
OLD = HERE.parent / "reachable-operand-relocations-20261126"


def load(path):
    spec = importlib.util.spec_from_file_location("import_names_" + path.stem, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


producer = load(OLD / "producer.py")
producer.HERE = HERE
producer.EXP = EXP
producer.PREFIX = "external_import_names_28/chunk_"
layout = load(HERE.parent / "pe-import-layout-20261124/layout.py")
require = producer.require
read = producer.read


def declarations(reader):
    layer = json.loads(reader(LAYER))
    inventory = json.loads(reader(MODEL))["imports"]
    groups = [(row["dll"], [s["name"] if s["name"] is not None else s["ordinal"] for s in row["symbols"]]) for row in inventory]
    spans = []
    layout.render(groups, VA - 0x400000, spans)
    fields = []
    for row in inventory:
        fields.append((row["dll"], None, {s["address"] for s in row["symbols"]}))
        fields.extend((row["dll"], s["name"], {s["address"]}) for s in row["symbols"] if s["name"] is not None)
    require(len(spans) == len(fields), "Import layout and descriptor count disagree")
    slots = {begin: (end, *field) for (begin, end), field in zip(spans, fields)}
    return layer, slots


def fields(reader):
    selected = json.loads(reader(EXP + "selection.json"))
    layer, slots = declarations(reader)
    bundle = json.loads(reader(REC + "project-manifest.json"))
    require(any(REC + item["path"] == LAYER and item["sha256"] == producer.digest(reader(LAYER))
                for item in bundle["pascal_layers"]), "The import-thunk layer is not installed")
    installed = {f["va"]: f for f in layer["functions"]}
    hashes = {s["path"]: s["sha256"] for s in layer["sources"]}
    entries = []
    for begin, address in selected:
        end, library, symbol, cells = slots[begin]
        func = installed[address]
        witness = func["link_proof"]
        require(witness["cfg_profile"] == "d7-import-thunk-v1" and witness["native_cell"] in cells, "IAT binding changed")
        path = layer["source_directory"] + "/" + func["unit"] + ".pas"
        source = reader(REC + path)
        require(producer.digest(source) == hashes[path], "Changed external declaration " + path)
        matches = re.findall(rb"procedure\s+(\w+);\s*external\s+'([^']+)'\s+name\s+'([^']+)'\s*;", source, re.I)
        require(len(matches) == 1, "Expected one external routine in " + path)
        proc, dll, name = (part.decode("ascii") for part in matches[0])
        require(proc == func["name"] and witness["import_name"] == name and
                witness["import_dll"].lower() == dll.lower() == library.lower(), "Pascal and IAT identities disagree")
        spelling = dll if symbol is None else name
        require(spelling == (library if symbol is None else symbol) and re.fullmatch(r"[A-Za-z0-9_.$@?-]+", spelling),
                "External declaration cannot emit this import spelling")
        data = spelling.encode("ascii") + b"\0"
        require(len(data) == end - begin, "String width differs from linker layout")
        role = "library" if symbol is None else "routine"
        entries.append((START + begin, dll + "." + name, role, data, "db '" + spelling + "', 0"))
    return entries


producer.fields = fields
adapter = load(OLD / "physical.py")
adapter.producer = producer
prior_manifest = producer.prior_manifest
adapter.prior_manifest = prior_manifest
owners = adapter.owners
