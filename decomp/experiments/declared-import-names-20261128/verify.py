"""Compile the selected external declarations and replay the native import section."""
import argparse
import json
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path
from unittest.mock import patch

import pefile
import physical as p


def fresh_link():
    selection = json.loads(p.read(p.EXP + "selection.json"))
    layer = json.loads(p.read(p.LAYER))
    routines = {f["va"]: f for f in layer["functions"]}
    chosen = [routines[va] for va in sorted({va for _, va in selection})]
    compiler = p.ROOT / p.REC / "tools/Delphi7"
    with tempfile.TemporaryDirectory(prefix="import28-") as temp:
        work = Path(temp)
        for f in chosen:
            name = f["unit"] + ".pas"
            shutil.copyfile(p.ROOT / p.REC / layer["source_directory"] / name, work / name)
        program = "program Imports;\nuses " + ", ".join(f["unit"] for f in chosen) + ";\nbegin\n"
        program += "\n".join("  " + f["unit"] + "." + f["name"] + ";" for f in chosen) + "\nend.\n"
        (work / "Imports.dpr").write_text(program, encoding="ascii")
        result = subprocess.run([str(compiler / "bin/DCC32.EXE"), "-B", "-Q", "-GD", "-U" + str(compiler / "lib"),
                                 "Imports.dpr"], cwd=work, capture_output=True)
        p.require(result.returncode == 0, result.stdout.decode("latin1"))
        pe = pefile.PE(data=(work / "Imports.exe").read_bytes())
        actual = {(d.dll.decode("ascii").lower(), s.name.decode("ascii")) for d in pe.DIRECTORY_ENTRY_IMPORT for s in d.imports if s.name}
        for f in chosen:
            proof = f["link_proof"]
            p.require((proof["import_dll"].lower(), proof["import_name"]) in actual, "Fresh Delphi import missing")
        print("Freshly linked", len(chosen), "external declarations", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--install", action="store_true")
    args = parser.parse_args()
    fresh_link()
    with patch.dict(sys.modules, {"producer": p.producer, "physical": p}):
        verify = p.load(p.OLD / "verify.py")
    verify.main(args.install)
