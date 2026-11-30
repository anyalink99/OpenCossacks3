"""Zero alignment fill before source-owned data items, emitted as named fields of the owning NASM chunk.

The Delphi 7 linker and compiler place typed constants, PChar/AnsiString literals, export name tables and other data
items on 4-byte boundaries and fill the 1-3 bytes before them with zeros. The linker-alignment-fill batches own such
gaps only when the next item is an installed Pascal procedure or a typed string declaration of the alignment rule.
This module owns a gap when, in the physical inventory it was selected from:
  - the gap is 1-3 bytes of zeros in CODE and ends on a 4-byte boundary,
  - the bytes before and after it are already owned by installed sources,
  - the item after it is source-owned data (another producer's declared item) that begins exactly at the gap's end.
The fill is written as `dw`/`db` of the symbol C3AlignZero30 (equ 0) into the opaque reads of the chunk's NASM source
by the accepted field producer of installed-inherited-slots-20261126; its replay poisons every selected byte.

Usage: python align.py --discover INVENTORY_DIR   (writes selection.json and recovery-targets.json)
       python align.py INVENTORY_DIR              (re-checks the selection against an inventory)
"""
import csv
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.relative_to(ROOT).as_posix() + "/"
SYMBOL = "C3AlignZero30"


def require(test, message):
    if not test:
        raise ValueError(message)


def code_section(reader):
    base = json.loads(reader("decomp/recovered/project-manifest/base.json"))
    code, = (s for s in base["sections"] if s["name"] == "CODE")
    return code


def emit(reader):
    native = (ROOT / "decomp/game/cossacks.exe").read_bytes()  # untracked closed input (hash-pinned by the inventory): not readable through a git reader
    code = code_section(reader)
    entries = []
    for off, size, after in json.loads(reader(EXP + "selection.json"))["gaps"]:
        va = off - code["raw_offset"] + code["va"]
        require(1 <= size <= 3 and (va + size) % 4 == 0, "Not a 4-byte alignment gap")
        require(code["raw_offset"] <= off and off + size <= code["raw_offset"] + code["raw_size"], "Gap outside CODE")
        require(native[off:off + size] == bytes(size), "Alignment fill is not zero")
        label = f"zero alignment before {after}"
        if size >= 2:
            entries.append((off, label, "alignment_zero", bytes(2), f"dw {SYMBOL}"))
        if size != 2:
            at = off + (2 if size == 3 else 0)
            entries.append((at, label, "alignment_zero", bytes(1), f"db {SYMBOL}"))
    return sorted(entries)


def inventory_rows(directory):
    with open(Path(directory) / "physical-ranges.csv", encoding="utf-8-sig") as source:
        rows = list(csv.DictReader(source))
    owners = json.loads((Path(directory) / "owners.json").read_bytes().decode("utf-8"))
    return rows, owners


def candidates(directory, native, reserved):
    rows, owners = inventory_rows(directory)
    found = []
    for i in range(1, len(rows) - 1):
        r, p, q = rows[i], rows[i - 1], rows[i + 1]
        if r["source_availability"] != "no_accepted_pascal" or r["section"] != "CODE":
            continue
        a, b = int(r["file_start"], 16), int(r["file_end"], 16)
        va = int(r["va_start"], 16)
        if not 1 <= b - a <= 3 or (va + b - a) % 4 or native[a:b] != bytes(b - a):
            continue
        if p["source_availability"] == "no_accepted_pascal" or q["source_availability"] == "no_accepted_pascal":
            continue
        nxt = owners[int(q["owner_id"])]
        if nxt.get("kind") != "source_owned_data" or nxt.get("file_offset") != b:
            continue
        if any(lo < va + b - a and va < hi for lo, hi in reserved):
            continue
        after = f"{nxt.get('symbol', 'data')} ({str(nxt.get('evidence', '')).split('/')[-2] if '/' in str(nxt.get('evidence', '')) else ''})"
        found.append([a, b - a, after[:160]])
    return found


def check(directory):
    """Re-check every selected gap against an inventory taken before installation."""
    native = (ROOT / "decomp/game/cossacks.exe").read_bytes()
    selected = {g[0]: g for g in json.loads((HERE / "selection.json").read_bytes())["gaps"]}
    current = {g[0]: g for g in candidates(directory, native, [])}
    missing = [hex(k) for k in selected if k not in current]
    print(json.dumps(dict(selected=len(selected), still_candidates=len(selected) - len(missing), missing=missing[:10])))


def discover(directory):
    native = (ROOT / "decomp/game/cossacks.exe").read_bytes()
    reserved = [tuple(x) for x in json.loads((HERE / "excluded-reservations.json").read_bytes())]
    gaps = candidates(directory, native, reserved)
    (HERE / "selection.json").write_bytes((json.dumps(dict(gaps=gaps), indent=0) + "\n").encode())
    code = code_section(lambda p: (ROOT / p).read_bytes())
    spans = []
    for off, size, _ in gaps:
        va = off - code["raw_offset"] + code["va"]
        if spans and spans[-1][1] == va:
            spans[-1][1] = va + size
        else:
            spans.append([va, va + size])
    (HERE / "recovery-targets.json").write_bytes(
        (json.dumps(dict(targets=[dict(va=spans[0][0], ranges=spans)]), separators=(",", ":")) + "\n").encode())
    print(json.dumps(dict(gaps=len(gaps), bytes=sum(g[1] for g in gaps))))


if __name__ == "__main__":
    if sys.argv[1] == "--discover":
        discover(sys.argv[2])
    else:
        check(sys.argv[1])
