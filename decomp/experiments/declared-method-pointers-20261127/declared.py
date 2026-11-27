"""Describe declared virtual method slots by the accepted Pascal method they point to.

A declared slot is a virtual method slot of a Delphi class (delphi_metadata.json) whose pointer
is not the parent's pointer at the same slot: the class introduces or overrides the method.
The selection names the installed Pascal symbol; the emitter writes `dd <symbol>` and the
symbol's address comes from the installed MAP/ledger, not from the native image.

Usage: python declared.py [--discover INVENTORY_DIR]
"""
import argparse
from collections import defaultdict
import csv
import hashlib
import importlib.util
import json
from pathlib import Path
import re
import struct

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.relative_to(ROOT).as_posix() + "/"
SIBLING = HERE.parent / "installed-inherited-slots-20261126/inheritance.py"
spec = importlib.util.spec_from_file_location("_declared_base", SIBLING)
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
require = base.require
META, SYS = base.META, base.SYS


def installed(reader):
    """Unique names of ledger bodies: recovered Pascal layers and the base Pascal project."""
    project, _ = base.installed(reader)
    ledger = {f["va"] for f in json.loads(reader("recovery/accepted.json"))["functions"]}
    prefix = "decomp/recovered/"
    bundle = json.loads(reader(prefix + "project-manifest.json"))
    layers = []
    for i, ref in enumerate([bundle["pascal"], *bundle["pascal_layers"]]):
        require(re.fullmatch(r"project-manifest/layers/[A-Za-z0-9_.-]+\.json", ref["path"]), "Invalid declaration path")
        raw = reader(prefix + ref["path"])
        require(hashlib.sha256(raw).hexdigest() == ref["sha256"], "Changed declaration shard: " + ref["path"])
        layer = json.loads(raw)
        if i == 0 or layer.get("origin") == "recovered_pascal":
            layers.append(layer)
    symbols = defaultdict(set)
    for layer in layers:
        for f in layer["functions"]:
            if f["va"] in ledger:
                symbols[f.get("map_symbol") or f["unit"] + "." + f["name"]].add(f["va"])
    return project, {key: next(iter(values)) for key, values in symbols.items() if len(values) == 1}


def dump(name, value):
    (HERE/name).write_bytes((json.dumps(value, separators=(",", ":")) + "\n").encode())


def emit(reader):
    project, symbols = installed(reader)
    catalog = base.classes(reader)
    selection = json.loads(reader(EXP+"declared.json"))
    require(len({(v, s) for v, s, _ in selection["slots"]}) == len(selection["slots"]), "Duplicate declared slot")
    code, = (s for s in project["sections"] if s["name"] == "CODE")
    entries = []
    for vmt, slot, name in selection["slots"]:
        cls = catalog[vmt]
        require(any(r["slot"] == slot for r in cls["virtual_methods"]), "Slot outside the class declaration")
        addr = symbols[name]
        off = vmt + 4*slot - code["va"] + code["raw_offset"]
        label = f"{cls['name']}.slot{slot} = {name}"
        token = re.sub(r"[^A-Za-z0-9_]", "_", name)
        method = "C3Declared27_" + token + "_" + hashlib.sha256(name.encode()).hexdigest()[:8]
        entries.append((off, label, "declared_method", struct.pack("<I", addr), f"dd {method}"))
    return sorted(entries)


def verify(reader, inventory=None):
    native = reader("decomp/game/cossacks.exe")
    project, symbols = installed(reader)
    by_address = defaultdict(list)
    for name, addr in symbols.items():
        by_address[addr].append(name)
    catalog = base.classes(reader)
    code, = (s for s in project["sections"] if s["name"] == "CODE")
    delta = code["va"] - code["raw_offset"]
    rsec, = (s for s in project["sections"] if s["name"] == ".reloc")
    path = HERE.parent/"pascal-operand-relocations-20261124/operands.py"
    spec = importlib.util.spec_from_file_location("_vmt_highlow_declared", path)
    lib = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(lib)
    rel = lib.catalog(native, rsec, project["image_base"])
    abi = {k: int(v) for k, v in re.findall(r"^\s*(vmt\w+)\s*=\s*(-\d+)", reader(SYS).decode("latin1"), re.M)}
    require(len({abi[k] for k in ("vmtSelfPtr", "vmtParent", "vmtClassName")}) == 3, "VMT ABI")
    require(hashlib.sha256(native).hexdigest() == project["original_sha256"], "Wrong game image")

    def pointer(site):
        require(site in rel, "Pointer lacks HIGHLOW")
        return struct.unpack_from("<I", native, site-delta)[0]
    slots = {}
    for vmt, cls in catalog.items():
        require(pointer(vmt+abi["vmtSelfPtr"]) == vmt, "VMT self cell")
        name_at = pointer(vmt+abi["vmtClassName"])-delta
        raw = cls["name"].encode("ascii")
        require(native[name_at:name_at+len(raw)+1] == bytes([len(raw)])+raw, "Class name")
        if cls["parent"] is not None:
            parent_cell = pointer(vmt+abi["vmtParent"])
            require(parent_cell == cls["parent"]+abi["vmtSelfPtr"] and pointer(parent_cell) == cls["parent"], "Class parent")
        for row in cls["virtual_methods"]:
            slot = row["slot"]
            require(row["offset"] == 4*slot, "Invalid virtual method index")
            if vmt+4*slot in rel:
                target = pointer(vmt+4*slot)
                require(target == row["address"], "Native VMT method")
                slots[vmt, slot] = target
    candidates = {}
    for (vmt, slot), target in slots.items():
        parent = catalog[vmt]["parent"]
        names = by_address.get(target, ())
        # declared: the parent has no such slot or points elsewhere; one installed symbol only
        if len(names) == 1 and slots.get((parent, slot)) != target:
            candidates[vmt, slot] = names[0]
    if inventory:
        mask = bytearray(len(native))
        with open(Path(inventory)/"physical-ranges.csv", encoding="utf-8-sig") as source:
            for r in csv.DictReader(source):
                if r["source_availability"] == "no_accepted_pascal":
                    a, b = int(r["file_start"], 16), int(r["file_end"], 16)
                    mask[a:b] = b"\1"*(b-a)
        reserved = [tuple(x) for x in json.loads(reader(EXP+"excluded-reservations.json"))]

        def foreign(va):
            return any(lo < va+4 and va < hi for lo, hi in reserved)
        picked = sorted([v, s, n] for (v, s), n in candidates.items()
                        if all(mask[v+4*s-delta:v+4*s-delta+4]) and not foreign(v+4*s))
        dump("declared.json", dict(slots=picked))
        ranges = []
        for site in sorted(v+4*s for v, s, _ in picked):
            if ranges and ranges[-1][1] == site:
                ranges[-1][1] += 4
            else:
                ranges.append([site, site+4])
        dump("recovery-targets.json", dict(targets=[dict(va=ranges[0][0], ranges=ranges)]))
    selection = json.loads(reader(EXP+"declared.json"))
    for v, s, name in selection["slots"]:
        require(candidates.get((v, s)) == name, "Slot is inherited, not installed, or bound to another symbol")
        require(slots[v, s] == symbols[name], "Slot differs from the Pascal symbol")
    entries = emit(reader)
    for off, label, kind, data, asm in entries:
        require(native[off:off+len(data)] == data, "Source-derived pointer differs")
    print(json.dumps(dict(fields=len(entries), bytes=sum(len(e[3]) for e in entries))))


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--discover", metavar="PREDECESSOR_INVENTORY")
    verify(lambda path: (ROOT/path).read_bytes(), parser.parse_args().discover)
