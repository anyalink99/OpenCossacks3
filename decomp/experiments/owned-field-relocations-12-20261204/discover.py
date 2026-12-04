"""Select unowned HIGHLOW words whose four-byte field one installed source owns.

python discover.py INVENTORY_DIR [--check]

INVENTORY_DIR is a fresh guarded physical inventory of the integration base. Writes selection.json,
placement.json and recovery-targets.json (with --check: compares instead). A word is selected when
both of its bytes are unowned, its field's four bytes have one owner whose availability is
installed_pascal or source_owned_data, and neither the word nor the field lies in
excluded-reservations.json (active claims, [lo, hi) VA pairs).
"""
from bisect import bisect_right
import csv
import json
import sys

import producer as p

OWNED = ("installed_pascal", "source_owned_data")


def encoded(value):
    return (json.dumps(value, indent=0) + "\n").encode()


def main(inventory, check):
    native = p.read("decomp/game/cossacks.exe")
    base = json.loads(p.read(p.REC + "project-manifest/base.json"))
    reloc, = [s for s in base["sections"] if s["name"] == ".reloc"]
    ops = p.load(p.HERE.parent / "pascal-operand-relocations-20261124/operands.py")
    catalog = ops.catalog(native, reloc, base["image_base"])
    rows = list(csv.DictReader(open(f"{inventory}/physical-ranges.csv", encoding="utf-8", newline="")))
    starts = [int(r["file_start"], 16) for r in rows]
    owners = json.load(open(f"{inventory}/owners.json", encoding="utf-8"))
    claims = sorted(json.loads(p.read(p.EXP + "excluded-reservations.json")))

    def row(off):
        return rows[bisect_right(starts, off) - 1]

    def claimed(lo, hi):
        return any(a < hi and lo < b for a, b in claims)

    sections = base["sections"]

    def file_offset(va):
        for s in sections:
            if s["va"] <= va < s["va"] + s["raw_size"]:
                return s["raw_offset"] + va - s["va"]
        return None

    fields, placement = [], []
    skipped = {"claimed": 0, "mixed_or_unowned_field": 0}
    for site, at in sorted(catalog.items()):
        word = [row(at), row(at + 1)]
        if any(r["source_availability"] in OWNED for r in word):
            continue
        va_at = reloc["va"] + at - reloc["raw_offset"]
        off = file_offset(site)
        cells = [row(off + i) for i in range(4)] if off is not None else []
        ids = {r["owner_id"] for r in cells}
        if len(cells) != 4 or len(ids) != 1 or cells[0]["source_availability"] not in OWNED:
            skipped["mixed_or_unowned_field"] += 2
            continue
        if claimed(va_at, va_at + 2) or claimed(site, site + 4):
            skipped["claimed"] += 2
            continue
        owner = owners[int(cells[0]["owner_id"])]
        name = owner.get("symbol") or owner.get("name") or owner["kind"]
        start = owner.get("va", 0)
        fields.append([site, f"{cells[0]['source_availability']} {name[:60]} @{start:#x}"])
        placement.append([at, site])
    spans = []
    for at, site in sorted(placement):
        va = reloc["va"] + at - reloc["raw_offset"]
        if spans and spans[-1][1] == va:
            spans[-1][1] += 2
        else:
            spans.append([va, va + 2])
    outputs = {"selection.json": encoded({"fields": fields}), "placement.json": encoded(sorted(placement)),
               "recovery-targets.json": (json.dumps({"targets": [{"va": spans[0][0], "ranges": spans}]},
                                                    separators=(",", ":")) + "\n").encode()}
    for name, data in outputs.items():
        path = p.HERE / name
        if check:
            p.require(path.read_bytes() == data, "Discovery differs: " + name)
        else:
            path.write_bytes(data)
    print(json.dumps(dict(fields=len(fields), bytes=2 * len(fields), skipped=skipped)))


if __name__ == "__main__":
    main(sys.argv[1], "--check" in sys.argv[2:])
