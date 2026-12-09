"""Describe virtual method slots by the accepted Pascal method they point to (batch 17, 2026-12-09).

Versioned copy of vmt-method-slots-14-20261204/slots.py; only the module, symbol and chunk prefixes differ
(31d instead of 31c). Batch 16 (vmt-method-slots-14-20261204) was itself a copy of batch 15 with prefix 31c,
batch 15 a copy of batch 14 with prefix 31b.
The batch-14 docstring follows.

Batch 14 (vmt-method-slots-12-20261201): versioned copy of vmt-method-slots-11-20261130/slots.py. One change: an overloaded Pascal name
(several ledger bodies under one MAP/layer name) no longer drops its bodies; each is named by its
ledger row, NAME@VVVVVVVV (the installed entry address of that accepted body). Unique names are
unchanged. Earlier docstring follows.

Two slot kinds that the inherited and declared batches leave open:
- the standard Delphi 7 slots at negative VMT offsets (vmtSafeCallException .. vmtDestroy,
  System.pas), which delphi_metadata.json does not list;
- slots whose method is a ledger body of any installed Pascal layer (also the generated
  primitive layers), not only of a recovered Pascal layer or the base project.
Each slot names exactly one accepted Pascal symbol (unique name, one ledger address). The
emitter writes `dd <symbol>` with the symbol's installed address; the native image only
serves as evidence. A slot is 'declared' when the parent class does not hold the same
pointer at that offset, otherwise 'inherited' (the label names the ancestor).

Usage: python slots.py [--discover INVENTORY_DIR]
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
spec = importlib.util.spec_from_file_location("_slots31d_base", SIBLING)
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
require = base.require
META, SYS = base.META, base.SYS
STANDARD = ("vmtSafeCallException", "vmtAfterConstruction", "vmtBeforeDestruction", "vmtDispatch",
            "vmtDefaultHandler", "vmtNewInstance", "vmtFreeInstance", "vmtDestroy")


def installed(reader):
    """Unique names of ledger bodies of every installed Pascal layer and the base project."""
    project, _ = base.installed(reader)
    ledger = {f["va"] for f in json.loads(reader("recovery/accepted.json"))["functions"]}
    prefix = "decomp/recovered/"
    bundle = json.loads(reader(prefix + "project-manifest.json"))
    symbols = defaultdict(set)
    for ref in [bundle["pascal"], *bundle["pascal_layers"]]:
        require(re.fullmatch(r"project-manifest/layers/[A-Za-z0-9_.-]+\.json", ref["path"]), "Invalid declaration path")
        raw = reader(prefix + ref["path"])
        require(hashlib.sha256(raw).hexdigest() == ref["sha256"], "Changed declaration shard: " + ref["path"])
        for f in json.loads(raw)["functions"]:
            if f["va"] in ledger:
                symbols[f.get("map_symbol") or f["unit"] + "." + f["name"]].add(f["va"])
    unique = {key: next(iter(values)) for key, values in symbols.items() if len(values) == 1}
    # Overloads (one Pascal name, several ledger bodies, e.g. Classes.TStream.Seek): each body is named by its
    # ledger row, NAME@VVVVVVVV, the entry of an installed routine (owner decision 2026-12-01).
    for key, values in symbols.items():
        if len(values) > 1:
            for va in values:
                unique[f"{key}@{va:08X}"] = va
    return project, unique


def abi(reader):
    table = {k: int(v) for k, v in re.findall(r"^\s*(vmt\w+)\s*=\s*(-\d+)", reader(SYS).decode("latin1"), re.M)}
    require(len({table[k] for k in ("vmtSelfPtr", "vmtParent", "vmtClassName")}) == 3, "VMT ABI")
    require([table[k] for k in STANDARD] == list(range(-32, 0, 4)), "Standard virtual method ABI")
    return table


def offsets(cls, table):
    """Byte offsets of the class's method slots: standard negative ones, then the catalogued ones."""
    result = {table[k]: k[3:] for k in STANDARD}
    for row in cls["virtual_methods"]:
        require(row["offset"] == 4*row["slot"], "Invalid virtual method index")
        result[row["offset"]] = f"slot{row['slot']}"
    return result


def dump(name, value):
    (HERE/name).write_bytes((json.dumps(value, separators=(",", ":")) + "\n").encode())


def emit(reader):
    project, symbols = installed(reader)
    catalog = base.classes(reader)
    table = abi(reader)
    selection = json.loads(reader(EXP+"slots.json"))
    require(len({(v, o) for v, o, _, _ in selection["slots"]}) == len(selection["slots"]), "Duplicate slot")
    code, = (s for s in project["sections"] if s["name"] == "CODE")
    entries = []
    for vmt, off, name, origin in selection["slots"]:
        cls = catalog[vmt]
        slot = offsets(cls, table).get(off)
        require(slot is not None, "Offset outside the class's method slots")
        addr = symbols[name]
        at = vmt + off - code["va"] + code["raw_offset"]
        how = "declared" if origin == vmt else "inherited from " + catalog[origin]["name"]
        label = f"{cls['name']}.{slot} = {name} ({how})"
        token = re.sub(r"[^A-Za-z0-9_]", "_", name)
        method = "C3Slot31d_" + token + "_" + hashlib.sha256(name.encode()).hexdigest()[:8]
        entries.append((at, label, "method_slot", struct.pack("<I", addr), f"dd {method}"))
    return sorted(entries)


def verify(reader, inventory=None):
    native = reader("decomp/game/cossacks.exe")
    project, symbols = installed(reader)
    by_address = defaultdict(list)
    for name, addr in symbols.items():
        by_address[addr].append(name)
    catalog = base.classes(reader)
    table = abi(reader)
    code, = (s for s in project["sections"] if s["name"] == "CODE")
    delta = code["va"] - code["raw_offset"]
    rsec, = (s for s in project["sections"] if s["name"] == ".reloc")
    path = HERE.parent/"pascal-operand-relocations-20261124/operands.py"
    spec = importlib.util.spec_from_file_location("_vmt_highlow_slots31d", path)
    lib = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(lib)
    rel = lib.catalog(native, rsec, project["image_base"])
    require(hashlib.sha256(native).hexdigest() == project["original_sha256"], "Wrong game image")

    def pointer(site):
        require(site in rel, "Pointer lacks HIGHLOW")
        return struct.unpack_from("<I", native, site-delta)[0]
    slots = {}
    for vmt, cls in catalog.items():
        require(pointer(vmt+table["vmtSelfPtr"]) == vmt, "VMT self cell")
        name_at = pointer(vmt+table["vmtClassName"])-delta
        raw = cls["name"].encode("ascii")
        require(native[name_at:name_at+len(raw)+1] == bytes([len(raw)])+raw, "Class name")
        if cls["parent"] is not None:
            parent_cell = pointer(vmt+table["vmtParent"])
            require(parent_cell == cls["parent"]+table["vmtSelfPtr"] and pointer(parent_cell) == cls["parent"], "Class parent")
        listed = {row["offset"]: row["address"] for row in cls["virtual_methods"]}
        for off in offsets(cls, table):
            if vmt+off in rel:
                target = pointer(vmt+off)
                require(listed.get(off, target) == target, "Native VMT method")
                slots[vmt, off] = target

    def origin(vmt, off):
        """The nearest ancestor (or the class itself) that declares the pointer at this offset."""
        target = slots[vmt, off]
        while catalog[vmt]["parent"] is not None and slots.get((catalog[vmt]["parent"], off)) == target:
            vmt = catalog[vmt]["parent"]
        return vmt
    candidates = {}
    for (vmt, off), target in slots.items():
        names = by_address.get(target, ())
        if len(names) == 1:
            candidates[vmt, off] = (names[0], origin(vmt, off))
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
        picked = sorted([v, o, n, g] for (v, o), (n, g) in candidates.items()
                        if all(mask[v+o-delta:v+o-delta+4]) and not foreign(v+o))
        dump("slots.json", dict(slots=picked))
        ranges = []
        for site in sorted(v+o for v, o, _, _ in picked):
            if ranges and ranges[-1][1] == site:
                ranges[-1][1] += 4
            else:
                ranges.append([site, site+4])
        dump("recovery-targets.json", dict(targets=[dict(va=ranges[0][0], ranges=ranges)]))
    selection = json.loads(reader(EXP+"slots.json"))
    for v, o, name, g in selection["slots"]:
        require(candidates.get((v, o)) == (name, g), "Slot not installed, bound to another symbol or another origin")
        require(slots[v, o] == symbols[name], "Slot differs from the Pascal symbol")
    entries = emit(reader)
    for at, label, kind, data, asm in entries:
        require(native[at:at+len(data)] == data, "Source-derived pointer differs")
    print(json.dumps(dict(fields=len(entries), bytes=sum(len(e[3]) for e in entries),
                          declared=sum(1 for v, o, _, g in selection["slots"] if v == g),
                          standard=sum(1 for _, o, _, _ in selection["slots"] if o < 0))))


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--discover", metavar="PREDECESSOR_INVENTORY")
    verify(lambda path: (ROOT/path).read_bytes(), parser.parse_args().discover)
