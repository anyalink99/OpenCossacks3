"""Verify Delphi import layout against the installed declarations and a fresh linker."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import re
import subprocess
import sys
import tempfile
import pefile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))
from layout import render

ASM = "decomp/recovered/asm/owned_opaque_audit_imports.asm"
START, RVA, VA = 0x4fc200, 0x507000, 0x907000
NATIVE = "1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"


def check(condition, message):
    if not condition:
        raise ValueError(message)


def declarations(root):
    source = (root / ASM).read_text(encoding="ascii")
    names = re.findall(r"^\s*db '([^']+)', 0$", source, re.M)
    inventory = json.loads((root / "decomp/reference/pe_inventory.json").read_bytes())
    groups = [(entry["dll"], [symbol["name"] for symbol in entry["symbols"]]) for entry in inventory["imports"]]
    declared = [name for dll, symbols in groups for name in [dll, *symbols]]
    remaining = iter(declared)
    check(all(any(name == candidate for candidate in remaining) for name in names), "Installed import names disagree")
    return source, groups


def source_entries(root):
    source, groups = declarations(Path(root))
    strings = []
    image = render(groups, RVA, strings)
    start = 0
    for end, following in strings + [(len(image), len(image))]:
        if start < end:
            yield START + start, "DelphiImportLayout.%04x" % start, image[start:end]
        start = following


def fresh():
    d7 = ROOT / "decomp/recovered/tools/Delphi7"
    with tempfile.TemporaryDirectory() as temp:
        work = Path(temp)
        (work / "ImportProbe.dpr").write_text("program ImportProbe; uses Windows; begin GetTickCount; end.")
        subprocess.run([str(d7 / "bin/DCC32.EXE"), "-B", "-Q", "-U" + str(d7 / "lib"), "ImportProbe.dpr"],
                       cwd=work, capture_output=True, check=True)
        pe = pefile.PE(data=(work / "ImportProbe.exe").read_bytes())
        section, = [s for s in pe.sections if s.Name.rstrip(b"\0") == b".idata"]
        imports = [(entry.dll.decode("ascii"), [item.name.decode("ascii") if item.name else item.ordinal
                    for item in entry.imports]) for entry in pe.DIRECTORY_ENTRY_IMPORT]
        check(any("GetTickCount" in methods for _, methods in imports), "Missing declared import")
        result = render(imports, section.VirtualAddress)
        check(result == section.get_data()[:section.Misc_VirtualSize], "Fresh linker output differs")
        return len(result)


def run(discover):
    native = (ROOT / "decomp/game/cossacks.exe").read_bytes()
    check(sha256(native).hexdigest() == NATIVE, "Baseline mismatch")
    _, groups = declarations(ROOT)
    image = render(groups, RVA)
    check(native[START:START + len(image)] == image, "Game import layout differs")
    entries = list(source_entries(ROOT))
    spans = [[VA + offset - START, VA + offset - START + len(data)] for offset, _, data in entries]
    targets = {"targets": [{"va": spans[0][0], "ranges": spans}]}
    size = sum(len(data) for _, _, data in entries)
    outputs = {"recovery-targets.json": targets, "proof.json": {"native_sha256": NATIVE,
               "directory_bytes": len(image), "new_bytes": size, "fresh_linker_directory_bytes": fresh(),
               "declaration_sha256": sha256((ROOT / ASM).read_bytes().replace(b"\r\n", b"\n")).hexdigest()}}
    poisoned = bytearray(native)
    for offset, _, data in entries:
        poisoned[offset:offset + len(data)] = bytes(b ^ 255 for b in data)
    for offset, _, data in source_entries(ROOT):
        poisoned[offset:offset + len(data)] = data
    check(poisoned == native, "Full image replay failed")
    for name, obj in outputs.items():
        path = HERE / name
        if discover:
            path.write_bytes((json.dumps(obj, separators=(",", ":")) + "\n").encode())
        check(json.loads(path.read_bytes()) == obj, "Changed proof")
    print(outputs["proof.json"])


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--discover", action="store_true")
    run(parser.parse_args().discover)

