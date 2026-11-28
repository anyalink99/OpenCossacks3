"""Resolve the property roles from two linked images and verify the Delphi compiler layout."""
import argparse
import csv
import json
import os
import shutil
import subprocess
import tempfile
from pathlib import Path

import physical as p

parser = p.load(p.HERE.parent / "detached-class-property-schema-20261127/delphi.py")
EDITOR = Path(os.environ.get("COSSACKS_EDITOR_EXE", "C:/Program Files (x86)/Steam/steamapps/common/Cossacks 3/editor.exe"))
GAME_SHA = "1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"
EDITOR_SHA = "1ff4020ccbd77db59eba20fb349f82083d4f658733ead904c267d09afc7887e1"


def direct(image, field):
    value = image.u32(field)
    return image.lo <= value < image.hi and field in image.reloc


def fixture():
    compiler = p.ROOT / "decomp/recovered/tools/Delphi7"
    with tempfile.TemporaryDirectory(prefix="accessor28-") as tmp:
        work = Path(tmp)
        shutil.copyfile(p.HERE / "AccessorWitness.dpr", work / "AccessorWitness.dpr")
        result = subprocess.run([str(compiler / "bin/DCC32.EXE"), "-B", "-Q", "-GD", "-U" + str(compiler / "lib"),
                                 "AccessorWitness.dpr"], cwd=work, capture_output=True)
        p.require(result.returncode == 0, result.stdout.decode("latin1"))
        compiled = parser.DelphiImage((work / "AccessorWitness.exe").read_bytes())
        map_text = (work / "AccessorWitness.map").read_text(encoding="latin1")
    record, _ = compiled.classes["AccessorWitness", "TAccessorWitness"]["props"]["Value"]
    for role, method in (("read", "ReadValue"), ("write", "WriteValue"), ("stored", "IsStored")):
        field = record + p.OFFSETS[role]
        p.require(direct(compiled, field), "Missing compiler relocation for " + role)
        offset = compiled.u32(field) - compiled.lo
        symbol = "TAccessorWitness." + method
        rows = [line.strip().split() for line in map_text.splitlines()]
        p.require(any(len(row) >= 2 and row[0].upper() == f"0001:{offset:08X}" and row[1].endswith(symbol) for row in rows),
                  "Compiler MAP does not bind " + role)


def observations(game, editor):
    for (unit, cls), a in game.classes.items():
        b = editor.classes.get((unit, cls))
        keys = ("parent", "own", "total", "size")
        if not b or any(a[key] != b[key] for key in keys) or list(a["props"]) != list(b["props"]):
            continue
        for prop, (record, typ) in a["props"].items():
            other, etype = b["props"][prop]
            if not typ or typ != etype:
                continue
            for role, offset in p.OFFSETS.items():
                g, e = record + offset, other + offset
                if direct(editor, e) and direct(game, g) and game.u32(g) != editor.u32(e):
                    yield [unit, cls, prop, role, record, game.reloc[g]]


def main(directory):
    fixture()
    game = parser.DelphiImage(p.read("decomp/game/cossacks.exe"))
    editor = parser.DelphiImage(EDITOR.read_bytes())
    p.require((game.digest, editor.digest) == (GAME_SHA, EDITOR_SHA), "Different source images")
    rows = sorted(observations(game, editor), key=lambda r: r[-1])
    selected = p.HERE / "selection.json"
    if directory:
        free = bytearray(len(game.data))
        with (directory / "physical-ranges.csv").open(encoding="utf-8-sig") as stream:
            for r in csv.DictReader(stream):
                if r["section"] == ".reloc" and r["source_availability"] == "no_accepted_pascal":
                    a,b = (int(r[k],16) for k in ("file_start","file_end"))
                    free[a:b] = bytes([1]) * (b-a)
        rows = [row for row in rows if all(free[row[-1]:row[-1]+2])]
        p.require(rows and len(set(r[-1] for r in rows)) == len(rows), "Duplicate or missing physical ownership")
        selected.write_bytes((json.dumps(rows, separators=(",", ":"))+"\n").encode())
        sec = game.sections[".reloc"]
        delta = game.base + sec.VirtualAddress - sec.PointerToRawData
        spans = []
        for row in rows:
            va = row[-1] + delta
            if spans and spans[-1][1] == va:
                spans[-1][1] += 2
            else:
                spans.append([va,va+2])
        batch = {"targets":[{"va":spans[0][0],"ranges":spans}]}
        (p.HERE/"recovery-targets.json").write_bytes((json.dumps(batch)+"\n").encode())
    else:
        found = {tuple(r) for r in rows}
        rows = json.loads(selected.read_bytes())
        p.require(len({r[-1] for r in rows}) == len(rows) and all(tuple(r) in found for r in rows), "Property witness differs")
    print("Direct accessor relocation words",len(rows),"bytes",2*len(rows),flush=True)


if __name__ == "__main__":
    cli = argparse.ArgumentParser()
    cli.add_argument("--discover", type=Path)
    main(cli.parse_args().discover)
