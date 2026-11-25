"""Emit the Delphi 7 linker alignment between independently accepted source bodies."""
from hashlib import sha256
import json
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import capstone
import pefile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
FILL = {1: bytes.fromhex("90"), 2: bytes.fromhex("8bc0"), 3: bytes.fromhex("8d4000")}
NATIVE = "1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"


def read(path):
    return json.loads(path.read_bytes())


def check(result, message):
    if not result:
        raise ValueError(message)


def source_entries(root):
    root = Path(root)
    project = read(root / "decomp/recovered/project.json")
    ledger = {row["va"]: row for row in read(root / "recovery/accepted.json")["functions"]}
    functions = {}
    for layer in [project["pascal"], *project["pascal_layers"]]:
        if not str(layer.get("compiler", "")).replace("\\", "/").lower().endswith("delphi7/bin/dcc32.exe"):
            continue
        for fn in layer["functions"]:
            if fn["va"] in ledger:
                functions.setdefault(fn["va"], fn)
    last = 0
    for a, b in read(HERE / "selection.json"):
        left, right = functions[a], functions[b]
        for owner in (left, right):
            va, size = owner["va"], owner["size"]
            check(ledger[va]["ranges"] == [[va, va + size]], "Incomplete adjacent body")
            check(owner.get("map_symbol") or (owner.get("name") and owner.get("link_proof", {}).get("compiled_va")), "Missing adjacent binding")
        end = a + left["size"]
        n = (-end) % 4
        pos = left["file_offset"] + left["size"]
        check(n in FILL and end + n == b and pos + n == right["file_offset"] and pos >= last, "Misaligned owner")
        last = pos + n
        yield pos, "D7Alignment.%08x.%08x" % (a, b), FILL[n]


def fixture(root):
    d7 = root / "decomp/recovered/tools/Delphi7"
    with tempfile.TemporaryDirectory() as temporary:
        work = Path(temporary)
        shutil.copyfile(HERE / "AlignmentFixture.dpr", work / "AlignmentFixture.dpr")
        subprocess.run([str(d7 / "bin/DCC32.EXE"), "-B", "-Q", "-GD", "-U" + str(d7 / "lib"),
                        "AlignmentFixture.dpr"], cwd=work, capture_output=True, check=True)
        blob = (work / "AlignmentFixture.dll").read_bytes()
        pe = pefile.PE(data=blob)
        names = sorted((sym.address, sym.name.decode()) for sym in pe.DIRECTORY_ENTRY_EXPORT.symbols)
        found = {}
        dis = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
        maptext = (work / "AlignmentFixture.map").read_text(encoding="latin1")
        for (a, symbol), (b, _) in zip(names, names[1:]):
            check(re.search(r"\b" + re.escape(symbol) + r"\b", maptext, re.I), "Missing MAP symbol")
            start = pe.get_offset_from_rva(a)
            for ins in dis.disasm(blob[start:start + b - a], a):
                if ins.mnemonic == "ret":
                    end = ins.address + ins.size
                    length = (-end) % 4
                    if length and end + length == b:
                        check(blob[start + end - a:start + b - a] == FILL[length], "Linker pattern")
                        found[length] = symbol
                    break
        check(set(found) == set(FILL), "Incomplete fresh compiler alignment")
        return found


def run(freeze):
    native = (ROOT / "decomp/game/cossacks.exe").read_bytes()
    check(sha256(native).hexdigest() == NATIVE, "Baseline hash")
    entries = list(source_entries(ROOT))
    targets = read(HERE / "recovery-targets.json")["targets"][0]["ranges"]
    check(len(entries) == len(targets), "Claim size mismatch")
    poisoned = bytearray(native)
    for (offset, _, data), (start, end) in zip(entries, targets):
        check(start == offset + 0x400c00 and end == start + len(data), "Claim mismatch")
        check(native[offset:offset + len(data)] == data, "Compiler alignment differs")
        poisoned[offset:offset + len(data)] = bytes(v ^ 255 for v in data)
    for offset, _, data in entries:
        poisoned[offset:offset + len(data)] = data
    check(poisoned == native, "Image replay failed")
    proof = {"native_sha256": NATIVE, "gaps": len(entries), "physical_bytes": sum(len(x[2]) for x in entries),
             "fresh_compiler_witnesses": {str(k): v for k, v in fixture(ROOT).items()}}
    path = HERE / "proof.json"
    if freeze:
        path.write_bytes((json.dumps(proof, sort_keys=True) + "\n").encode())
    check(read(path) == proof, "Changed frozen alignment")
    print(proof)


if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser()
    parser.add_argument("--freeze", action="store_true")
    run(parser.parse_args().freeze)

