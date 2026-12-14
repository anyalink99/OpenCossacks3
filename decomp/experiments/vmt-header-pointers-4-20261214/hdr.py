"""VMT header pointers to source-owned class metadata items (batch 4, 2026-12-14).

Versioned copy of vmt-header-pointers-2-20261204/hdr.py (module, symbol and chunk prefixes C3Hdr33_,
vmt_header_pointers_32/ instead of C3Hdr31_, vmt_header_pointers_31/) with one extension decided by the coordinator
under the standing owner rule of 2026-12-04 17:00 (logged in .local/wave13/BRIEF.md 17:36): the field list also holds
vmtIntfTable (System.pas vmtIntfTable = -72). Every check is unchanged and applies to it in the same way: the cell sits
at that VMT offset of a checked class, carries a PE HIGHLOW record and points exactly at the start of an item that the
guarded inventory taken before installation shows owned by an installed source. The batch-2 docstring follows.

VMT header pointers to source-owned class metadata items (batch 2, 2026-12-04).

Versioned copy of vmt-header-pointers-20261128/hdr.py; only the module, symbol and chunk prefixes differ
(C3Hdr31_, vmt_header_pointers_31/ instead of C3Hdr28_, vmt_header_pointers_28/). The batch-1 docstring follows.

A Delphi 7 class VMT holds, at fixed negative offsets (System.pas vmt* constants), pointers to the class's TypeInfo,
class name, dynamic method table, published method table and field table. When the item such a cell points to is
already owned by an installed source declaration (type descriptors, class reflection tables, editor type declarations)
the cell is the address of that declared item. Each selected cell:
  - belongs to a class of delphi_metadata.json whose VMT self cell, class name and parent indirection check,
  - sits at the vmt offset of one of those five fields and carries a PE HIGHLOW record,
  - points exactly at the start of an item that the physical inventory (taken before installation) shows owned by an
    installed source, recorded with that item's symbol and evidence in selection.json.
The emitter writes `dd C3Hdr33_<hash>` with an equ to the declared item's address, through the accepted field producer
of installed-inherited-slots-20261126; its replay poisons every selected byte.

Usage: python hdr.py --discover INVENTORY_DIR | python hdr.py INVENTORY_DIR (re-check targets against an inventory)
"""
import hashlib
import importlib.util
import json
from pathlib import Path
import re
import struct
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.relative_to(ROOT).as_posix() + "/"
SIBLING = HERE.parent / "installed-inherited-slots-20261126/inheritance.py"
_spec = importlib.util.spec_from_file_location("_hdr33_base", SIBLING)
base = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(base)
require = base.require
FIELDS = ("vmtTypeInfo", "vmtClassName", "vmtDynamicTable", "vmtMethodTable", "vmtFieldTable", "vmtIntfTable")  # batch 3: + vmtIntfTable


def abi(reader):
    table = {k: int(v) for k, v in re.findall(r"^\s*(vmt\w+)\s*=\s*(-\d+)", reader(base.SYS).decode("latin1"), re.M)}
    require(len({table[k] for k in ("vmtSelfPtr", "vmtParent", "vmtClassName")}) == 3, "VMT ABI")
    return table


def layout(reader):
    native = (ROOT / "decomp/game/cossacks.exe").read_bytes()  # untracked closed input (hash-pinned by the inventory): not readable through a git reader
    project = json.loads(reader("decomp/recovered/project-manifest/base.json"))
    code, = (s for s in project["sections"] if s["name"] == "CODE")
    rsec, = (s for s in project["sections"] if s["name"] == ".reloc")
    spec = importlib.util.spec_from_file_location("_hdr33_ops", HERE.parent / "pascal-operand-relocations-20261124/operands.py")
    ops = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(ops)
    rel = ops.catalog(native, rsec, project["image_base"])
    require(hashlib.sha256(native).hexdigest() == project["original_sha256"], "Wrong game image")
    return native, code, rel


def cells(reader):
    """All (site, field, class, target) cells that pass the class identity and HIGHLOW checks."""
    native, code, rel = layout(reader)
    delta = code["va"] - code["raw_offset"]
    table = abi(reader)
    catalog = base.classes(reader)

    def pointer(site):
        require(site in rel, "Pointer lacks HIGHLOW")
        return struct.unpack_from("<I", native, site - delta)[0]
    out = {}
    for vmt, cls in catalog.items():
        require(pointer(vmt + table["vmtSelfPtr"]) == vmt, "VMT self cell")
        name_at = pointer(vmt + table["vmtClassName"]) - delta
        raw = cls["name"].encode("ascii")
        require(native[name_at:name_at + len(raw) + 1] == bytes([len(raw)]) + raw, "Class name")
        for field in FIELDS:
            site = vmt + table[field]
            if site in rel:
                out[site] = (field, cls["name"], pointer(site))
    return out, native, code


def emit(reader):
    found, native, code = cells(reader)
    entries = []
    for site, field, cls, target, symbol, evidence in json.loads(reader(EXP + "selection.json"))["cells"]:
        require(found.get(site) == (field, cls, target), "Not a checked VMT header pointer")
        off = site - code["va"] + code["raw_offset"]
        name = "C3Hdr33_" + hashlib.sha256(f"{cls}.{field}@{site:x}".encode()).hexdigest()[:12]
        entries.append((off, f"{cls}.{field} = {symbol}", "vmt_header_pointer", struct.pack("<I", target), f"dd {name}"))
    return sorted(entries)


def owned_starts(directory):
    owners = json.loads((Path(directory) / "owners.json").read_bytes().decode("utf-8"))
    return {x["va"]: x for x in owners if x.get("va") is not None and x.get("kind") in ("source_owned_data", "installed_pascal")}


def unowned(directory, size):
    import csv
    mask = bytearray(size)
    with open(Path(directory) / "physical-ranges.csv", encoding="utf-8-sig") as source:
        for r in csv.DictReader(source):
            if r["source_availability"] == "no_accepted_pascal":
                a, b = int(r["file_start"], 16), int(r["file_end"], 16)
                mask[a:b] = b"\1" * (b - a)
    return mask


def discover(directory):
    read = lambda p: (ROOT / p).read_bytes()
    found, native, code = cells(read)
    starts, mask = owned_starts(directory), unowned(directory, len(native))
    reserved = [tuple(x) for x in json.loads((HERE / "excluded-reservations.json").read_bytes())]
    picked = []
    for site, (field, cls, target) in sorted(found.items()):
        off = site - code["va"] + code["raw_offset"]
        item = starts.get(target)
        if not all(mask[off:off + 4]) or item is None or any(lo < site + 4 and site < hi for lo, hi in reserved):
            continue
        evidence = str(item.get("evidence") or item.get("module") or "")
        picked.append([site, field, cls, target, str(item.get("symbol") or item.get("name") or "")[:120], evidence[:160]])
    (HERE / "selection.json").write_bytes((json.dumps(dict(cells=picked), indent=0) + "\n").encode())
    spans = []
    for site in sorted(c[0] for c in picked):
        if spans and spans[-1][1] == site:
            spans[-1][1] += 4
        else:
            spans.append([site, site + 4])
    (HERE / "recovery-targets.json").write_bytes(
        (json.dumps(dict(targets=[dict(va=spans[0][0], ranges=spans)]), separators=(",", ":")) + "\n").encode())
    print(json.dumps(dict(cells=len(picked), bytes=4 * len(picked))))


def check(directory):
    starts = owned_starts(directory)
    bad = [c[0] for c in json.loads((HERE / "selection.json").read_bytes())["cells"] if c[3] not in starts]
    print(json.dumps(dict(targets_not_owned=len(bad))))


if __name__ == "__main__":
    if sys.argv[1] == "--discover":
        discover(sys.argv[2])
    else:
        check(sys.argv[1])
