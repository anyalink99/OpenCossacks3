"""Compile the published Pascal declarations and bind their fields to the native image."""
import argparse
from collections import Counter, defaultdict
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import re
import struct
import sys
import tempfile

from producer import model

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / "tools"))


def module(name, file):
    spec = importlib.util.spec_from_file_location(name, HERE.parent / name / file)
    loaded = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(loaded)
    return loaded


props = module("source-rtti-property-fields-20261124", "verify.py")
relocs = module("pascal-operand-relocations-20261124", "operands.py")
slots = props.slots
require = slots.require
read = slots.read
encode = slots.encode
ROLES = {"type_cell": (0, 4), "getter": (4, 4), "setter": (8, 4), "stored_test": (12, 4),
         "ordinal": (24, 2), "property_name": (26, None)}


def type_cells(blob, sites, code):
    result = defaultdict(set)
    for va in sites:
        if not code["va"] <= va < code["va"] + code["virtual_size"] - 6:
            continue
        off = code["raw_offset"] + va - code["va"]
        if int.from_bytes(blob[off:off+4], "little") != va + 4 or blob[off+4] > 21:
            continue
        name = blob[off+6:off+6+blob[off+5]]
        if re.fullmatch(rb"[A-Za-z_]\w*", name, re.ASCII):
            result[blob[off+4], name.decode("ascii").casefold()].add(va)
    return {key: cells.pop() for key, cells in result.items() if len(cells) == 1}


def dependency_mask(manifest, native):
    mask = slots.dependencies(manifest, native, 1, False)[0]
    for chunk in manifest["chunks"]:
        for key in ("source_alignment_fill", "source_literal_constants", "source_enum_typeinfo"):
            for item in chunk.get(key, ()):
                off = chunk["file_offset"] + item["offset"]
                mask[off:off+item["size"]] = bytes(item["size"])
    return mask


def derive(manifest, discovery):
    native = slots.base.engine.load_image()
    blob = native.__data__
    require(sha256(blob).hexdigest() == slots.BASELINE, "Wrong native image")
    catalog = read(slots.META)
    require(catalog["input_sha256"] == slots.BASELINE, "Different RTTI catalogue")
    classes = catalog["classes"]
    code, = [sec for sec in manifest["sections"] if sec["name"] == "CODE"]
    reloc, = [sec for sec in manifest["sections"] if sec["name"] == ".reloc"]
    lookup = relocs.catalog(blob, reloc, manifest["image_base"])
    named = type_cells(blob, lookup, code)
    native_names = slots.classes(native)
    accepted = slots.symbols(manifest, read(ROOT/"recovery/accepted.json"))
    mask = dependency_mask(manifest, blob) if discovery else None
    wanted = None if discovery else {row[0] for row in read(HERE/"selection.json")}
    rows = {}
    bindings = {}
    for slug in slots.SEEDS:
        print("Compiling", slug, flush=True)
        seed, = [layer for layer in manifest["pascal_layers"] if layer.get("module") == slug]
        with tempfile.TemporaryDirectory(dir=ROOT/".local", prefix="prop25-") as temp:
            work = Path(temp)/"c"
            compiled, map_text = slots.base.shared.compile_owned(slots.base.helper, work, seed)
            cclasses = slots.classes(compiled)
            crel = props.relocation_types(compiled)
            declarations = {Path(s["path"]).stem.casefold(): props.declared_properties(work/s["path"])
                            for s in seed["sources"] if s["path"].lower().endswith(".pas")}
            labels = defaultdict(set)
            compiled_symbols = defaultdict(set)
            for r in slots.base.map_entries(map_text, compiled):
                if r["segment"] == 1 and "." in r["symbol"]:
                    key = r["symbol"].casefold()
                    labels[r["address"]].add(key)
                    compiled_symbols[key].add(r["address"])
            for cl in classes:
                nv = cl["vmt"]
                unit = (cl["unit"] or "").casefold()
                name = cl["name"].casefold()
                if not cl["properties"] or name not in declarations.get(unit, {}):
                    continue
                if len(cclasses[name]) != 1 or native_names[name] != {nv}:
                    continue
                cv, = cclasses[name]
                if any(slots.longword(pe, vmt-40) != cl["size"] for pe,vmt in ((compiled,cv),(native,nv))):
                    continue
                cp = props.records(compiled, cv, name, unit)
                np = props.records(native, nv, name, unit)
                for prop in cl["properties"]:
                    pn = prop["name"].casefold()
                    if pn not in declarations[unit][name] or pn not in cp or np.get(pn) != prop["address"]:
                        continue
                    ca, va = cp[pn], np[pn]
                    kind, type_name = props.typestr(compiled, ca)
                    if (kind,type_name) != props.typestr(native,va):
                        continue

                    def add(off, site, role, argument, data):
                        if wanted is not None and off not in wanted:
                            return
                        if mask is not None and not all(mask[off:off+len(data)]):
                            return
                        if blob[off:off+len(data)] != data:
                            return
                        row = [off, site, slug, unit, cl["name"], prop["name"], role, argument]
                        rows.setdefault(off, row)

                    for role, (delta, width) in ROLES.items():
                        site = va+delta
                        off = code["raw_offset"] + site - code["va"]
                        if role == "property_name":
                            text = props.short(compiled, ca+delta)
                            if text == prop["name"] and re.fullmatch(r"[A-Za-z_]\w*", text, re.ASCII):
                                add(off, site, role, text, bytes([len(text)]) + text.encode("ascii"))
                            continue
                        if role == "ordinal":
                            raw = props.image_bytes(compiled, ca+delta, width)
                            add(off, site, role, int.from_bytes(raw,"little"), raw)
                            continue
                        if crel.get(ca+delta) != 3 or site not in lookup:
                            continue
                        value = slots.longword(compiled, ca+delta)
                        if role == "type_cell":
                            if slots.longword(compiled,value) != value+4 or (kind,type_name) not in named:
                                continue
                            binding = f"type:{kind}:{type_name}"
                            target = named[kind,type_name]
                        else:
                            choices = [label for label in labels[value] if compiled_symbols[label] == {value}
                                       and len(accepted.get(label, ())) == 1]
                            if len(choices) != 1:
                                continue
                            binding = "method:" + choices[0]
                            target, = accepted[choices[0]]
                        if slots.longword(native,site) != target:
                            continue
                        require(bindings.setdefault(binding,target) == target, "Ambiguous binding")
                        add(off, site, role, binding, struct.pack("<I",target))
                        add(lookup[site], site, "highlow_"+role, binding, struct.pack("<H",0x3000|(site&4095)))
    selected = sorted(rows.values())
    used = {r[7] for r in selected if r[6] not in ("property_name","ordinal")}
    return selected, {k: bindings[k] for k in sorted(used)}


def main(discovery):
    manifest = read(ROOT/"decomp/recovered/project.json")
    rows, bindings = derive(manifest, discovery)
    fields = model(rows,bindings)
    targets = []
    groups = Counter()
    last = -1
    for offset,name,role,data,assembly in fields:
        require(offset >= last, "Overlapping property fields")
        last = offset+len(data)
        section, = [s for s in manifest["sections"] if s["raw_offset"] <= offset < s["raw_offset"]+s["raw_size"]]
        va = offset - section["raw_offset"] + section["va"]
        if targets and targets[-1][1] == va:
            targets[-1][1] = va + len(data)
        else:
            targets.append([va,va+len(data)])
        groups[role] += len(data)
    batch = {"targets": [{"va": targets[0][0], "ranges": targets}]}
    results = {"selection.json":rows, "bindings.json":bindings, "recovery-targets.json":batch}
    for file, obj in results.items():
        if discovery:
            (HERE/file).write_bytes(encode(obj))
        else:
            require(read(HERE/file) == obj, "Changed fresh declaration evidence: " + file)
    print(dict(fields=len(rows), physical_bytes=sum(groups.values()), groups=dict(groups)),flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--discover", action="store_true")
    main(parser.parse_args().discover)
