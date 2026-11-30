"""Describe dynamic method table entries by the accepted Pascal method they point to.

The VMT cell vmtDynamicTable (System.pas) of a class with `dynamic`/`message` methods points to
its dynamic method table: a word count, the count Smallint indices (message number or negative
dynamic index), then count method addresses, each with a HIGHLOW record. Each selected entry
lies in the table of a validated VMT (self cell, class name, parent) whose relocated table
pointer, count and indices equal the class catalogue. The entry names exactly one accepted
Pascal symbol (unique name, one ledger address). The emitter writes `dd <symbol>` with the
symbol's installed address; the native image only serves as evidence.

Usage: python dynamic.py [--discover INVENTORY_DIR]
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
SIBLING = HERE.parent / "vmt-method-slots-10-20261129/slots.py"
spec = importlib.util.spec_from_file_location("_dynamic30b_slots", SIBLING)
slots = importlib.util.module_from_spec(spec)
spec.loader.exec_module(slots)
base = slots.base
require = base.require


def dump(name, value):
    (HERE/name).write_bytes((json.dumps(value, separators=(",", ":")) + "\n").encode())


def entry(table, count, slot):
    """Address of the method pointer of entry `slot` in a table of `count` entries."""
    require(0 <= slot < count, "Entry outside the dynamic method table")
    return table + 2 + 2*count + 4*slot


def emit(reader):
    project, symbols = slots.installed(reader)
    catalog = base.classes(reader)
    selection = json.loads(reader(EXP+"dynamic.json"))
    require(len({(v, s) for v, _, s, _, _ in selection["entries"]}) == len(selection["entries"]), "Duplicate entry")
    code, = (s for s in project["sections"] if s["name"] == "CODE")
    entries = []
    for vmt, table, slot, index, name in selection["entries"]:
        cls = catalog[vmt]
        rows = cls["dynamic_methods"]
        site = entry(table, len(rows), slot)
        require(rows[slot]["index"] == index, "Dynamic index differs from the class catalogue")
        addr = symbols[name]
        at = site - code["va"] + code["raw_offset"]
        label = f"{cls['name']}.dynamic[{index}] = {name}"
        token = re.sub(r"[^A-Za-z0-9_]", "_", name)
        method = "C3Dyn30b_" + token + "_" + hashlib.sha256(name.encode()).hexdigest()[:8]
        entries.append((at, label, "dynamic_method", struct.pack("<I", addr), f"dd {method}"))
    return sorted(entries)


def verify(reader, inventory=None):
    native = reader("decomp/game/cossacks.exe")
    project, symbols = slots.installed(reader)
    by_address = defaultdict(list)
    for name, addr in symbols.items():
        by_address[addr].append(name)
    catalog = base.classes(reader)
    abi = slots.abi(reader)
    require("vmtDynamicTable" in abi, "VMT ABI")
    code, = (s for s in project["sections"] if s["name"] == "CODE")
    delta = code["va"] - code["raw_offset"]
    rsec, = (s for s in project["sections"] if s["name"] == ".reloc")
    path = HERE.parent/"pascal-operand-relocations-20261124/operands.py"
    spec = importlib.util.spec_from_file_location("_vmt_highlow_dynamic30b", path)
    lib = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(lib)
    rel = lib.catalog(native, rsec, project["image_base"])
    require(hashlib.sha256(native).hexdigest() == project["original_sha256"], "Wrong game image")

    def u32(va):
        require(code["va"] <= va and va+4 <= code["va"]+code["raw_size"], "Metadata outside CODE")
        return struct.unpack_from("<I", native, va-delta)[0]

    def pointer(site):
        require(site in rel, "Pointer lacks HIGHLOW")
        return u32(site)
    tables = {}
    methods = {}
    for vmt, cls in catalog.items():
        require(pointer(vmt+abi["vmtSelfPtr"]) == vmt, "VMT self cell")
        name_at = pointer(vmt+abi["vmtClassName"])-delta
        raw = cls["name"].encode("ascii")
        require(native[name_at:name_at+len(raw)+1] == bytes([len(raw)])+raw, "Class name")
        if cls["parent"] is not None:
            parent_cell = pointer(vmt+abi["vmtParent"])
            require(parent_cell == cls["parent"]+abi["vmtSelfPtr"] and pointer(parent_cell) == cls["parent"], "Class parent")
        rows = cls["dynamic_methods"]
        if not u32(vmt+abi["vmtDynamicTable"]):
            require(not rows, "Catalogued dynamic methods without a table")
            continue
        table = pointer(vmt+abi["vmtDynamicTable"])
        count = struct.unpack_from("<H", native, table-delta)[0]
        indices = struct.unpack_from(f"<{count}h", native, table+2-delta)
        require(count == len(rows) and list(indices) == [r["index"] for r in rows], "Catalogued dynamic table")
        tables[vmt] = table
        for slot, row in enumerate(rows):
            site = entry(table, count, slot)
            if site in rel:
                target = pointer(site)
                require(target == row["address"], "Native dynamic method")
                methods[vmt, slot] = (site, row["index"], target)
    candidates = {}
    for (vmt, slot), (site, index, target) in methods.items():
        names = by_address.get(target, ())
        if len(names) == 1:
            candidates[vmt, slot] = (tables[vmt], index, names[0])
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
        picked = sorted([v, t, s, i, n] for (v, s), (t, i, n) in candidates.items()
                        if all(mask[methods[v, s][0]-delta:methods[v, s][0]-delta+4]) and not foreign(methods[v, s][0]))
        dump("dynamic.json", dict(entries=picked))
        ranges = []
        for site in sorted(methods[v, s][0] for v, _, s, _, _ in picked):
            if ranges and ranges[-1][1] == site:
                ranges[-1][1] += 4
            else:
                ranges.append([site, site+4])
        dump("recovery-targets.json", dict(targets=[dict(va=ranges[0][0], ranges=ranges)]))
    selection = json.loads(reader(EXP+"dynamic.json"))
    for v, t, s, i, n in selection["entries"]:
        require(candidates.get((v, s)) == (t, i, n), "Entry not installed, bound to another symbol or index")
        require(methods[v, s][2] == symbols[n], "Entry differs from the Pascal symbol")
    entries = emit(reader)
    for at, label, kind, data, asm in entries:
        require(native[at:at+len(data)] == data, "Source-derived pointer differs")
    print(json.dumps(dict(fields=len(entries), bytes=sum(len(e[3]) for e in entries),
                          classes=len({v for v, _, _, _, _ in selection["entries"]}),
                          messages=sum(1 for _, _, _, i, _ in selection["entries"] if i >= 0))))


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--discover", metavar="PREDECESSOR_INVENTORY")
    verify(lambda path: (ROOT/path).read_bytes(), parser.parse_args().discover)
