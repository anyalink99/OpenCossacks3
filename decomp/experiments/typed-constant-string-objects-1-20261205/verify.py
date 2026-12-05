"""typed-constant-string-objects-1-20261205: evidence, NASM replay, inventory check, install (verify of chunk-split-fields-1 with this batch's evidence).

python verify.py [--install] [--inventory INV]
1. Pins (inputs-sha256.json): this batch, the split helper, the shared composer, the cell owner's evidence code and
   frozen proof, the stock SysUtils.pas and NASM.
2. Evidence, recomputed every run: delphi-sysutils-pe-initial-state-20261124 `predict()` compiles its carrier layers
   afresh; the typed constant's compiled cell points to a compiled literal equal to the native literal, its native
   value equals the owner's frozen proof, and value - 8 is this field's address.
3. The literal object (refcount -1, length, text, #0) is generated from the declaration `Ident: string = 'text';`;
   every affected chunk is reassembled by NASM over an image whose selected bytes are inverted and must equal the
   native chunk.
4. --inventory INV (required for --install): every field byte lies in rows that are unowned (installed: owned by this
   batch).
5. --install writes decomp/recovered/typed_constant_strings_01/*.asm, the manifest rows and proof.json.
"""
import argparse
import csv
from bisect import bisect_right
from collections import Counter
import json
from pathlib import Path
import subprocess
import sys
import tempfile

import producer as p
from physical import owners

sys.path.insert(0, str(p.ROOT/"tools"))
from project_manifest import pack, encode  # noqa: E402

NO_WINDOW = 0x08000000


SYSUTILS_STATE = p.HERE.parent/"delphi-sysutils-pe-initial-state-20261124"


def sysutils_evidence(prior, fields):
    """Re-run the cell owner's evidence: fresh compile, compiled cell -> compiled literal == native literal."""
    wanted = [f for f in fields if f["kind"] == "typed_string_constant"]
    if not wanted:
        return None
    saved = sys.modules.pop("physical")
    sys.path.insert(0, str(SYSUTILS_STATE))
    try:
        s = p.load(SYSUTILS_STATE/"verify.py", "_tcstr01_sysutils_state")
    finally:
        sys.path.remove(str(SYSUTILS_STATE))
        sys.modules["physical"] = saved
    native = s.shared.load_image()
    ledger = {r["va"]: r for r in s.read(p.ROOT/"recovery/accepted.json")["functions"]}
    cases = s.read(SYSUTILS_STATE/"cases.json")["targets"]
    with tempfile.TemporaryDirectory(prefix="tcstr01-", dir=p.ROOT/".local") as tmp:
        _, tables, _ = s.predict(Path(tmp)/"carrier", prior, cases, native, ledger)
    frozen = json.loads((SYSUTILS_STATE/"proof.json").read_bytes())["tables"]
    out = []
    for field in wanted:
        row, = [t for t in tables if t["symbol"].split(".")[1] == field["identifier"]]
        old, = [t for t in frozen if t["symbol"] == row["symbol"]]
        p.require(row["va"] == field["cell"] and row["values"] == old["values"] and len(row["values"]) == 1,
                  "Typed constant cell differs from its owner's proof")
        p.require(row["values"][0] - 8 == field["va"], "Literal object is not at the cell value - 8")
        out.append(dict(symbol=field["symbol"], cell=row["va"], cell_value=row["values"][0],
                        compiled_cell=row["compiled_va"], compiled_value=row["compiled_values"][0],
                        cell_owner=SYSUTILS_STATE.relative_to(p.ROOT).as_posix() + "/proof.json"))
    return out


def check_inventory(directory, entries, installed):
    rows = list(csv.DictReader(open(Path(directory)/"physical-ranges.csv", encoding="utf-8-sig")))
    owners_ = json.loads((Path(directory)/"owners.json").read_bytes())
    starts = [int(r["file_start"], 16) for r in rows]
    for off, symbol, _, data, _ in entries:
        at = off
        while at < off + len(data):
            r = rows[bisect_right(starts, at)-1]
            if installed:
                p.require(owners_[int(r["owner_id"])].get("evidence") == p.EXP+"proof.json", "Not owned by this batch: "+symbol)
            else:
                p.require(r["source_availability"] == "no_accepted_pascal", "Piece byte already owned: "+symbol)
            at = int(r["file_end"], 16)


def main(install, inventory):
    p.pins(p.read)
    native = p.read("decomp/game/cossacks.exe")
    current = json.loads(p.read(p.REC+"project.json"))
    p.require(p.digest(native) == current["original_sha256"], "Wrong baseline")
    installed = any(c["source"].startswith(p.PREFIX) for c in current["chunks"])
    prior = p.prior_manifest(p.read, current) if installed else current
    p.require(inventory or not install, "--install requires --inventory")
    fields = p.selection(p.read)
    evidence = dict(typed_string_constants=sysutils_evidence(prior, fields))
    entries = p.fields(p.read, prior)
    if inventory:
        check_inventory(inventory, entries, installed)
    changes = p.compose(prior, entries, p.read)
    damaged = bytearray(native)
    groups = Counter()
    for off, symbol, role, data, asm in entries:
        p.require(native[off:off+len(data)] == data, "Native field piece differs: "+symbol)
        damaged[off:off+len(data)] = bytes(x ^ 255 for x in data)
        groups[role] += len(data)
    with tempfile.TemporaryDirectory(prefix="tcstr01-") as tmp:
        stage = Path(tmp)
        (stage/"opaque.bin").write_bytes(damaged)
        for old, row, pair, source in changes:
            path = stage/row["source"]
            path.parent.mkdir(exist_ok=True)
            path.write_bytes(source)
            out = stage/"chunk.bin"
            subprocess.run([str(p.ROOT/p.REC/"tools/nasm.exe"), "-O0", "-f", "bin", path.name, "-o", str(out)],
                           cwd=path.parent, check=True, capture_output=True, creationflags=NO_WINDOW)
            start = row["file_offset"]
            p.require(out.read_bytes() == native[start:start+row["size"]], "Poisoned chunk mismatch "+row["source"])
    report = dict(native_sha256=p.digest(native), physical_bytes=sum(groups.values()), groups=dict(groups),
                  fields=len(fields), pieces=[[e[0], len(e[3]), e[1]] for e in entries],
                  chunks=[r[2] for r in changes], split_helper_version=p.split.VERSION, evidence=evidence)
    if install:
        p.require(not installed, "Typed constant string overlay already installed")
        for old, row, pair, source in changes:
            path = p.ROOT/p.REC/row["source"]
            path.parent.mkdir(exist_ok=True)
            p.require(not path.exists(), "Existing assembly "+row["source"])
            path.write_bytes(source)
        (p.HERE/"proof.json").write_bytes(encode(report))
        new = {r[0]["source"]: r[1] for r in changes}
        current = dict(prior, chunks=[new.get(row["source"], row) for row in prior["chunks"]])
        (p.ROOT/p.REC/"project.json").write_bytes(encode(current))
        pack(p.ROOT/p.REC)
    p.require(json.loads(p.read(p.EXP+"proof.json")) == json.loads(encode(report)), "Different typed constant string proof")
    inventory_rows = list(owners(p.read, current, native))
    p.require(sum(r["size"] for r in inventory_rows) == report["physical_bytes"], "Physical inventory total differs")
    print(json.dumps(dict(bytes=report["physical_bytes"], fields=report["fields"], pieces=len(entries),
                          groups=report["groups"], chunks=len(changes))))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--install", action="store_true")
    parser.add_argument("--inventory")
    a = parser.parse_args()
    main(a.install, a.inventory)
