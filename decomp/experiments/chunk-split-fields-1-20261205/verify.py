"""chunk-split-fields-1-20261205: evidence, NASM replay of the split pieces, inventory check, install.

python verify.py [--install] [--inventory INV]
1. Pins (inputs-sha256.json): this batch, the split helper, the shared composer, both source routes' evidence code,
   the stock Graphics.pas and NASM.
2. Evidence, recomputed every run:
   * graphics_ident_name: delphi-graphics-identifier-names-20261124 `objects()` compiles its carrier layer afresh and
     checks all 70 Colors/FontCharsets names (compiled literal == native literal == payload generated from the
     source, both TIdentMapEntry tables and both consumers); it must report exactly this field as its single
     `existing_assembly_chunk_boundary` record.
   * published_default: editor-published-schema-20261126 `fixture()` (fresh D7 probe of every accessor encoding) and
     `derive()` (unchanged rule: same class size/parent/property list/type in game and editor, equal decoded
     declaration, emitted bytes == game) are run with only this field's four bytes free, against every pinned
     sibling editor build (EDITORS); each must yield exactly the recorded declaration.
3. Pieces: chunk_split_fields cuts each generated payload at the preceding manifest's chunk rows; the pieces restore
   the payload; every affected chunk is reassembled by NASM over an image whose selected bytes are inverted and must
   equal the native chunk.
4. --inventory INV (required for --install): every piece byte lies in rows that are unowned (installed: owned by this
   batch).
5. --install writes decomp/recovered/chunk_split_fields_01/*.asm, the manifest rows and proof.json.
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

GRAPHICS = p.HERE.parent/"delphi-graphics-identifier-names-20261124"
EDITORS = {"C:/cos-vanilla/editor.exe": "6501a96b41536dcdb3489ba977bac18c0113093dd3f38404f4a12622a82f2228",
           "C:/games/Real Warfare/editor.exe": "61d6d54e2cfa2cbbe6edd2ce7e9b403a368208f7b355081fb3fb760eeb4a2333"}
NO_WINDOW = 0x08000000


def graphics_evidence(prior, fields):
    wanted = [f for f in fields if f["kind"] == "graphics_ident_name"]
    if not wanted:
        return None
    g = p.load(GRAPHICS/"verify.py", "_chunk_split01_graphics")
    ledger = {r["va"]: r for r in g.read(p.ROOT/"recovery/accepted.json")["functions"]}
    native = g.load_image()
    cases = g.read(GRAPHICS/"cases.json")["targets"]
    with tempfile.TemporaryDirectory(prefix="chunk-split01-", dir=p.ROOT/".local") as tmp:
        rows, _, references, omitted = g.objects(Path(tmp)/"carrier", prior, cases, native, ledger)
    field, = wanted
    p.require(omitted == dict(symbol=field["symbol"], va=field["va"], size=15, reason="existing_assembly_chunk_boundary"),
              "Graphics names batch reports a different chunk-boundary record")
    p.require(field["table"] == "Colors" and len(rows) == 69, "Unexpected Graphics names evidence")
    return dict(compiled_checked_names=len(rows) + 1, consumers=[r["symbol"] for r in references], record=omitted)


def schema_evidence(native, fields):
    wanted = [f for f in fields if f["kind"] == "published_default"]
    if not wanted:
        return None
    sys.path.insert(0, str(p.SCHEMA))
    import declarations as d
    game = d.DelphiImage(native)
    p.require(game.digest == d.NATIVE_SHA, "Wrong schema game image")
    d.fixture()
    out = []
    for field in wanted:
        free = bytearray(len(game.data))
        free[field["file_offset"]:field["file_offset"]+4] = b"\1"*4
        seen = {}
        for path, expected in EDITORS.items():
            editor = d.DelphiImage(Path(path).read_bytes())
            p.require(editor.digest == expected, "Changed sibling editor " + path)
            classes, bindings, rows = d.derive(game, editor, free)
            p.require(rows == [[field["file_offset"], field["class"], field["property"], "default"]],
                      "Editor derive differs: " + path)
            decl = classes[field["class"]][field["property"]]
            p.require(decl == {"declared_type": field["declared_type"], "default": field["declaration"]},
                      "Editor declaration differs: " + path)
            seen[path] = expected
        out.append(dict(symbol=field["symbol"], editors=seen, steam_editor_sha256=d.EDITOR_SHA,
                        steam_editor_present=d.EDITOR.is_file()))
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
    evidence = dict(graphics=graphics_evidence(prior, fields), schema=schema_evidence(native, fields))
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
    with tempfile.TemporaryDirectory(prefix="chunk-split01-") as tmp:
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
        p.require(not installed, "Chunk split overlay already installed")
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
    p.require(json.loads(p.read(p.EXP+"proof.json")) == json.loads(encode(report)), "Different chunk split proof")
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
