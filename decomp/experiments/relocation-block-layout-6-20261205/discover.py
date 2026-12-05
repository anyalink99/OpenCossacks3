"""Select the relocation blocks whose header or padding the declared entries of the installed chunk determine.

python discover.py [--check]

Runs on the integration base (after the latest owned-field relocation batch). Writes selection.json and
recovery-targets.json (with --check: compares instead). A block is selected when derive() yields at least one field
and none of its derived fields touches excluded-reservations.json (active claims, [lo, hi) VA pairs). Also prints
what the remaining opaque bytes of the section wait for.
"""
from collections import Counter
import json
import sys

import producer as p


def main(check):
    native = p.read("decomp/game/cossacks.exe")
    manifest = json.loads(p.read(p.REC + "project.json"))
    installed = any(c["source"].startswith(p.PREFIX) for c in manifest["chunks"])
    prior = p.prior_manifest(p.read, manifest) if installed else manifest
    row = p.reloc_row(prior)
    decl = p.declared(p.read(p.REC + row["source"]))
    base = prior["image_base"]
    claims = sorted(json.loads(p.read(p.EXP + "excluded-reservations.json")))

    def va(off):
        return row["va"] + off - row["file_offset"]

    def claimed(lo, hi):
        return any(a < va(hi) and va(lo) < b for a, b in claims)

    selection, spans, why = [], [], Counter()
    for h, e, pad in p.blocks(native):
        slots = list(range(h + 8, e, 2))
        has_entry = any(p.kind(decl, s) == "highlow" for s in slots)
        derived = p.derive(decl, h, e, pad, base) if has_entry and pad >= 0 else []
        if derived and any(claimed(off, off + len(data)) for off, _, _, data, _ in derived):
            why["claimed block"] += 1
            derived = []
        if derived:
            selection.append([h, e, pad])
            for off, _, _, data, _ in derived:
                decl[off] = ("derived", 0)
                for k in range(1, len(data) // 2):
                    decl[off + 2 * k] = ("derived", 0)
                if spans and spans[-1][1] == va(off):
                    spans[-1][1] += len(data)
                else:
                    spans.append([va(off), va(off) + len(data)])
        # what is still opaque in this block, and why
        opaque_entries = [s for s in slots if p.kind(decl, s) == "opaque" and s not in (h, h + 4)]
        for part, size in ((h, 4), (h + 4, 4)):
            if p.kind(decl, part) == "opaque":
                why["header waits: " + ("no declared entry" if not has_entry else "undeclared entries")] += size
        for s in opaque_entries:
            why["padding waits: undeclared entries" if s == pad else "HIGHLOW entry"] += 2
    outputs = {"selection.json": (json.dumps(selection, indent=0) + "\n").encode(),
               "recovery-targets.json": (json.dumps({"targets": [{"va": spans[0][0], "ranges": spans}]},
                                                    separators=(",", ":")) + "\n").encode()}
    for name, data in outputs.items():
        path = p.HERE / name
        if check:
            p.require(path.read_bytes() == data, "Discovery differs: " + name)
        else:
            path.write_bytes(data)
    print(json.dumps(dict(blocks=len(selection), bytes=sum(b - a for a, b in spans), remaining=dict(why))))


if __name__ == "__main__":
    main("--check" in sys.argv[1:])
