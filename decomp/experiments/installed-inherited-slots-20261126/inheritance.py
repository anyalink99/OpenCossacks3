"""Describe inherited virtual slots using the accepted Pascal binding of their parent."""
import argparse
from collections import defaultdict
import csv
import hashlib
import json
from pathlib import Path
import re
import struct

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.relative_to(ROOT).as_posix() + "/"
META = "decomp/reference/delphi_metadata.json"
SYS = "decomp/reference/delphi7/Source/Rtl/Sys/System.pas"


def require(ok, message):
    if not ok:
        raise ValueError(message)


def dump(name, value):
    (HERE/name).write_bytes((json.dumps(value, separators=(",", ":")) + "\n").encode())


def installed(reader):
    ledger = {f["va"] for f in json.loads(reader("recovery/accepted.json"))["functions"]}
    prefix = "decomp/recovered/"
    bundle = json.loads(reader(prefix + "project-manifest.json"))
    require(bundle["format"] == "cossacks-project-manifest-v1", "Wrong project manifest format")

    def part(ref):
        path = ref["path"]
        require(re.fullmatch(r"project-manifest/(?:layers/[A-Za-z0-9_.-]+|base)\.json", path),
                "Invalid declaration path")
        raw = reader(prefix + path)
        require(hashlib.sha256(raw).hexdigest() == ref["sha256"], "Changed declaration shard: " + path)
        return json.loads(raw)

    project = part(bundle["base"])
    symbols = defaultdict(set)
    for ref in bundle["pascal_layers"]:
        layer = part(ref)
        if layer.get("origin") != "recovered_pascal":
            continue
        for f in layer["functions"]:
            if f["va"] in ledger:
                name = f.get("map_symbol") or f["unit"] + "." + f["name"]
                symbols[name].add(f["va"])
    return project, {key: next(iter(values)) for key, values in symbols.items() if len(values) == 1}


def classes(reader):
    return {x["vmt"]:x for x in json.loads(reader(META))["classes"]}


def emit(reader):
    project, symbols = installed(reader)
    catalog = classes(reader)
    selection = json.loads(reader(EXP+"inheritance.json"))
    anchors = {(parent, slot):name for parent, slot, name in selection["bindings"]}
    derived = {tuple(pos) for pos in selection["slots"]}
    require(len(derived) == len(selection["slots"]), "Duplicate derived slot")
    code, = (s for s in project["sections"] if s["name"] == "CODE")
    entries = []
    used = set()
    for child, slot in derived:
        base = catalog[child]["parent"]
        path = {child}
        while (base, slot) in derived:
            require(base not in path, "Cyclic VMT inheritance")
            path.add(base)
            base = catalog[base]["parent"]
        key = (base, slot)
        used.add(key)
        name = anchors[key]
        addr = symbols[name]
        off = child + 4*slot - code["va"] + code["raw_offset"]
        label = f"{catalog[child]['name']}.slot{slot} inherits {catalog[base]['name']}.slot{slot} ({name})"
        token = re.sub(r"[^A-Za-z0-9_]", "_", name)
        method = "C3Method_" + token + "_" + hashlib.sha256(name.encode()).hexdigest()[:8]
        entries.append((off, label, "inherited_method", struct.pack("<I", addr), f"dd {method}"))
    require(used == set(anchors), "Unused or missing anchor binding")
    return sorted(entries)


def verify(reader, inventory=None):
    native = reader("decomp/game/cossacks.exe")
    project, symbols = installed(reader)
    by_address = defaultdict(list)
    for name, addr in symbols.items():
        by_address[addr].append(name)
    catalog = classes(reader)
    code, = (s for s in project["sections"] if s["name"] == "CODE")
    delta = code["va"] - code["raw_offset"]
    rsec, = (s for s in project["sections"] if s["name"] == ".reloc")
    import importlib.util
    path = HERE.parent/"pascal-operand-relocations-20261124/operands.py"
    spec = importlib.util.spec_from_file_location("_vmt_highlow",path)
    lib = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(lib)
    rel = lib.catalog(native,rsec,project["image_base"])
    abi = {k:int(v) for k,v in re.findall(r"^\s*(vmt\w+)\s*=\s*(-\d+)",reader(SYS).decode("latin1"),re.M)}
    require(len({abi[k] for k in ("vmtSelfPtr","vmtParent","vmtClassName")}) == 3,"VMT ABI")
    require(hashlib.sha256(native).hexdigest() == project["original_sha256"], "Wrong game image")
    def pointer(site):
        require(site in rel, "Pointer lacks HIGHLOW")
        return struct.unpack_from("<I",native,site-delta)[0]
    slots = {}
    for vmt, cls in catalog.items():
        require(pointer(vmt+abi["vmtSelfPtr"])==vmt,"VMT self cell")
        name_at = pointer(vmt+abi["vmtClassName"])-delta
        raw = cls["name"].encode("ascii")
        require(native[name_at:name_at+len(raw)+1] == bytes([len(raw)])+raw,"Class name")
        if cls["parent"] is not None:
            parent_cell=pointer(vmt+abi["vmtParent"])
            require(parent_cell==cls["parent"]+abi["vmtSelfPtr"] and pointer(parent_cell)==cls["parent"],"Class parent")
        for row in cls["virtual_methods"]:
            slot = row["slot"]
            require(row["offset"]==4*slot,"Invalid virtual method index")
            if vmt+4*slot in rel:
                target=pointer(vmt+4*slot)
                require(target == row["address"],"Native VMT method")
                slots[vmt,slot]=target
    candidates={}
    for (vmt,slot),target in slots.items():
        parent=catalog[vmt]["parent"]
        if target in by_address and slots.get((parent,slot)) == target:
            candidates[vmt,slot]=target
    if inventory:
        mask=bytearray(len(native))
        with open(Path(inventory)/"physical-ranges.csv",encoding="utf-8-sig") as source:
            for r in csv.DictReader(source):
                if r["source_availability"]=="no_accepted_pascal":
                    a,b=int(r["file_start"],16),int(r["file_end"],16)
                    mask[a:b]=b"\1"*(b-a)
        picked=sorted((v,s) for v,s in candidates if all(mask[v+4*s-delta:v+4*s-delta+4]))
        chosen=set(picked)
        anchors={}
        for child,slot in picked:
            parent=catalog[child]["parent"]
            if (parent,slot) not in chosen:
                anchors[parent,slot]=sorted(by_address[candidates[child,slot]])[0]
        dump("inheritance.json",dict(slots=picked,bindings=[[v,s,name] for (v,s),name in sorted(anchors.items())]))
        ranges=[]
        for site in sorted(v+4*s for v,s in picked):
            if ranges and ranges[-1][1]==site:ranges[-1][1]+=4
            else:ranges.append([site,site+4])
        dump("recovery-targets.json",dict(targets=[dict(va=ranges[0][0],ranges=ranges)]))
    selection=json.loads(reader(EXP+"inheritance.json"))
    for v,s in selection["slots"]:
        require((v,s) in candidates,"Child and parent slot differ or target is not installed")
    for v,s,name in selection["bindings"]:
        require(slots[v,s]==symbols[name],"Parent slot differs from Pascal symbol")
    entries=emit(reader)
    for off,label,kind,data,asm in entries:
        require(native[off:off+len(data)]==data,"Source-derived pointer differs")
    print(json.dumps(dict(fields=len(entries),bindings=len(selection["bindings"]),bytes=sum(len(e[3]) for e in entries))))


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--discover",metavar="PREDECESSOR_INVENTORY")
    verify(lambda path:(ROOT/path).read_bytes(),parser.parse_args().discover)
