"""Describe published-property accessor cells by the accepted Pascal method they point to.

A TPropInfo record (TypInfo.pas) of a published property holds GetProc, SetProc and
StoredProc. For a static method the linker writes the method address and a HIGHLOW record.
Each selected cell lies in a property record of a class TypeInfo reached from a validated
VMT (self cell, class name, parent): through the VMT TypeInfo slot, or, when that slot is
zero, through a relocated PropType reference of an already reached record whose TypeInfo
names the class and points back to its VMT. The cell names exactly one accepted Pascal
symbol (unique name, one ledger address). The emitter writes `dd <symbol>` with the
symbol's installed address; the native image only serves as evidence.

Usage: python accessors.py [--discover INVENTORY_DIR]
"""
import argparse
from collections import Counter, defaultdict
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
spec = importlib.util.spec_from_file_location("_accessors30b_slots", SIBLING)
slots = importlib.util.module_from_spec(spec)
spec.loader.exec_module(slots)
base = slots.base
require = base.require
TYPINFO = "decomp/reference/delphi7/Source/Rtl/Common/TypInfo.pas"
ROLES = ("GetProc", "SetProc", "StoredProc")
WIDTH = {"PPTypeInfo": 4, "Pointer": 4, "Integer": 4, "Longint": 4, "SmallInt": 2, "TClass": 4}


def layout(reader):
    """tkClass ordinal, TPropInfo and tkClass TTypeData field offsets from the Delphi 7 TypInfo unit."""
    text = re.sub(r"\{[^}]*\}", "", reader(TYPINFO).decode("latin1"))
    kinds = [k.strip() for k in re.search(r"TTypeKind\s*=\s*\(([^)]*)\)", text).group(1).split(",")]

    def fields(body):
        result, at = {}, 0
        for name, kind in re.findall(r"(\w+)\s*:\s*(\w+)\s*;?", body):
            result[name] = at
            at += WIDTH.get(kind, 0)
        return result
    prop = fields(re.search(r"TPropInfo\s*=\s*packed record(.*?)end;", text, re.S).group(1))
    require(list(prop) == ["PropType", *ROLES, "Index", "Default", "NameIndex", "Name"], "TPropInfo ABI")
    data = fields(re.search(r"tkClass:\s*\((.*?)\);", text, re.S).group(1))
    require(list(data) == ["ClassType", "ParentInfo", "PropCount", "UnitName"], "tkClass type data ABI")
    return dict(tkClass=kinds.index("tkClass"), prop=prop, data=data)


def dump(name, value):
    (HERE/name).write_bytes((json.dumps(value, separators=(",", ":")) + "\n").encode())


def emit(reader):
    project, symbols = slots.installed(reader)
    catalog = base.classes(reader)
    shape = layout(reader)
    selection = json.loads(reader(EXP+"accessors.json"))
    require(len({(r, k) for _, r, k, _, _ in selection["accessors"]}) == len(selection["accessors"]),
            "Duplicate accessor")
    code, = (s for s in project["sections"] if s["name"] == "CODE")
    entries = []
    for vmt, record, role, prop, name in selection["accessors"]:
        cls = catalog[vmt]
        require(role in ROLES, "Unknown accessor role")
        listed = {p["address"]: p["name"] for p in cls["properties"]}
        require(not listed or listed.get(record) == prop, "Property outside the class catalogue")
        addr = symbols[name]
        at = record + shape["prop"][role] - code["va"] + code["raw_offset"]
        label = f"{cls['name']}.{prop}.{role} = {name}"
        token = re.sub(r"[^A-Za-z0-9_]", "_", name)
        method = "C3Prop30b_" + token + "_" + hashlib.sha256(name.encode()).hexdigest()[:8]
        entries.append((at, label, "property_accessor", struct.pack("<I", addr), f"dd {method}"))
    return sorted(entries)


def verify(reader, inventory=None):
    native = reader("decomp/game/cossacks.exe")
    project, symbols = slots.installed(reader)
    by_address = defaultdict(list)
    for name, addr in symbols.items():
        by_address[addr].append(name)
    catalog = base.classes(reader)
    table = slots.abi(reader)
    shape = layout(reader)
    code, = (s for s in project["sections"] if s["name"] == "CODE")
    delta = code["va"] - code["raw_offset"]
    rsec, = (s for s in project["sections"] if s["name"] == ".reloc")
    path = HERE.parent/"pascal-operand-relocations-20261124/operands.py"
    spec = importlib.util.spec_from_file_location("_vmt_highlow_accessors30b", path)
    lib = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(lib)
    rel = lib.catalog(native, rsec, project["image_base"])
    require(hashlib.sha256(native).hexdigest() == project["original_sha256"], "Wrong game image")

    def incode(va, size=1):
        return code["va"] <= va and va+size <= code["va"]+code["raw_size"]

    def u32(va):
        require(incode(va, 4), "Metadata outside CODE")
        return struct.unpack_from("<I", native, va-delta)[0]

    def u16(va):
        require(incode(va, 2), "Metadata outside CODE")
        return struct.unpack_from("<H", native, va-delta)[0]

    def text(va):
        require(incode(va) and incode(va, 1+native[va-delta]), "Metadata outside CODE")
        return native[va-delta+1:va-delta+1+native[va-delta]]

    def pointer(site):
        require(site in rel, "Pointer lacks HIGHLOW")
        return u32(site)
    for vmt, cls in catalog.items():
        require(pointer(vmt+table["vmtSelfPtr"]) == vmt, "VMT self cell")
        raw = cls["name"].encode("ascii")
        require(text(pointer(vmt+table["vmtClassName"])) == raw, "Class name")
        if cls["parent"] is not None:
            parent_cell = pointer(vmt+table["vmtParent"])
            require(parent_cell == cls["parent"]+table["vmtSelfPtr"] and pointer(parent_cell) == cls["parent"], "Class parent")
    prop, data = shape["prop"], shape["data"]

    def records(ti, vmt):
        """Check that a class TypeInfo names its validated VMT and return its local property records."""
        cls = catalog[vmt]
        raw = cls["name"].encode("ascii")
        require(native[ti-delta] == shape["tkClass"] and text(ti+1) == raw, "Class TypeInfo")
        at = ti + 2 + len(raw)
        require(pointer(at+data["ClassType"]) == vmt, "TypeInfo class reference")
        if u32(at+data["ParentInfo"]):
            require(cls["parent"] is not None, "TypeInfo parent of a root class")
            parent = pointer(pointer(at+data["ParentInfo"]))
            name = catalog[cls["parent"]]["name"].encode("ascii")
            require(native[parent-delta] == shape["tkClass"] and text(parent+1) == name
                    and pointer(parent+2+len(name)+data["ClassType"]) == cls["parent"], "TypeInfo parent")
        p = at + data["UnitName"]
        p += 1 + native[p-delta]
        result = []
        for _ in range(u16(p)):
            result.append(p+2)
            p += prop["Name"] + 1 + native[p+2+prop["Name"]-delta]
        return result
    reached = {}
    for vmt, cls in catalog.items():
        if u32(vmt+table["vmtTypeInfo"]):
            ti = pointer(vmt+table["vmtTypeInfo"])
            require(cls["rtti"] == ti, "Catalogued TypeInfo")
            reached[ti] = (vmt, "vmt")
    frontier = sorted(reached)
    listing = {}
    while frontier:
        ti = frontier.pop()
        vmt = reached[ti][0]
        listing[ti] = records(ti, vmt)
        for record in listing[ti]:
            ref = record + prop["PropType"]
            if ref not in rel or not incode(pointer(ref), 4) or pointer(ref) not in rel:
                continue
            other = pointer(pointer(ref))
            if other in reached or not incode(other, 2) or native[other-delta] != shape["tkClass"]:
                continue
            cell = other + 2 + native[other+1-delta] + data["ClassType"]
            if cell in rel and pointer(cell) in catalog and text(other+1) == catalog[pointer(cell)]["name"].encode():
                target = pointer(cell)
                require(u32(target+table["vmtTypeInfo"]) == 0 and catalog[target]["rtti"] == 0
                        and not catalog[target]["properties"], "Detached TypeInfo of a class with a TypeInfo slot")
                reached[other] = (target, "detached")
                frontier.append(other)
    # Batch 2 (property-accessor-pointers-2-20261205): a class whose VMT TypeInfo slot is zero and that no PropType
    # reference reaches (e.g. a TCollectionItem) is reached through its own TypeInfo: the unique relocated
    # `ClassType` cell holding the VMT that sits at TypeInfo + 2 + len(name) of a tkClass record naming the class.
    # The class must meet the detached route's conditions, and `records` checks the TypeInfo exactly as for the
    # other two routes (kind, name, ClassType, ParentInfo, property records).
    by_value = defaultdict(list)
    for site in rel:
        if incode(site, 4):
            by_value[u32(site)].append(site)
    done = {v for v, _ in reached.values()}
    for vmt, cls in sorted(catalog.items()):
        if vmt in done or u32(vmt+table["vmtTypeInfo"]) or cls["rtti"] or cls["properties"]:
            continue
        raw = cls["name"].encode("ascii")
        found = []
        for site in by_value.get(vmt, ()):
            ti = site - data["ClassType"] - 2 - len(raw)
            if (incode(ti, 2+len(raw)) and native[ti-delta] == shape["tkClass"] and native[ti+1-delta] == len(raw)
                    and text(ti+1) == raw):
                found.append(ti)
        if len(found) == 1 and found[0] not in reached:
            reached[found[0]] = (vmt, "self")
            listing[found[0]] = records(found[0], vmt)
    cells = {}
    for ti, (vmt, how) in reached.items():
        listed = catalog[vmt]["properties"]
        names = [text(r+prop["Name"]).decode("latin1") for r in listing[ti]]
        if how == "vmt":
            require([p["address"] for p in listed] == listing[ti] and [p["name"] for p in listed] == names,
                    "Catalogued property records")
        for n, record in enumerate(listing[ti]):
            for role in ROLES:
                if record+prop[role] in rel:
                    target = pointer(record+prop[role])
                    if how == "vmt":
                        access = listed[n][{"GetProc": "get", "SetProc": "set", "StoredProc": "stored"}[role]]
                        require(access == {"kind": "Static", "value": target}, "Catalogued accessor")
                    cells[record, role] = (vmt, names[n], target, how)
    candidates = {}
    for (record, role), (vmt, name, target, how) in cells.items():
        owners = by_address.get(target, ())
        if len(owners) == 1:
            candidates[record, role] = (vmt, name, owners[0])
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
        picked = sorted(([v, r, k, n, s] for (r, k), (v, n, s) in candidates.items()
                         if all(mask[r+prop[k]-delta:r+prop[k]-delta+4]) and not foreign(r+prop[k])),
                        key=lambda row: row[1]+prop[row[2]])
        dump("accessors.json", dict(accessors=picked))
        ranges = []
        for site in sorted(r+prop[k] for _, r, k, _, _ in picked):
            if ranges and ranges[-1][1] == site:
                ranges[-1][1] += 4
            else:
                ranges.append([site, site+4])
        dump("recovery-targets.json", dict(targets=[dict(va=ranges[0][0], ranges=ranges)]))
    selection = json.loads(reader(EXP+"accessors.json"))
    for v, r, k, n, s in selection["accessors"]:
        require(candidates.get((r, k)) == (v, n, s), "Accessor not installed, bound to another symbol or property")
        require(cells[r, k][2] == symbols[s], "Accessor differs from the Pascal symbol")
    entries = emit(reader)
    for at, label, kind, blob, asm in entries:
        require(native[at:at+len(blob)] == blob, "Source-derived pointer differs")
    print(json.dumps(dict(fields=len(entries), bytes=sum(len(e[3]) for e in entries),
                          roles=dict(Counter(k for _, _, k, _, _ in selection["accessors"])),
                          detached=sum(1 for _, r, k, _, _ in selection["accessors"] if cells[r, k][3] == "detached"),
                          typeinfo=len(reached), self_located=sum(1 for _, r, k, _, _ in selection["accessors"] if cells[r, k][3] == "self"))))


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--discover", metavar="PREDECESSOR_INVENTORY")
    verify(lambda path: (ROOT/path).read_bytes(), parser.parse_args().discover)
