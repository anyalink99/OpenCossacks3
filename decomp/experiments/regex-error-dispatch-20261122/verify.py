"""Fresh Delphi 7 source, MAP, ownership and switch replay for TRegExpr.ErrorMsg."""
import argparse
import importlib.util
import json
from pathlib import Path
import shutil
import sys
import tempfile

import pefile


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REC = ROOT / "decomp/recovered"
EXP = HERE.parent
TOOLCHAIN = ROOT / "decomp/toolchain/c3"
sys.path[:0] = [str(TOOLCHAIN), str(ROOT / "tools")]

from address_link import image_bytes, relocation_types, sha
from d7_switch_link import bounded, prove, replay
from graph_link import code_symbols
from library_batch import map_entries
from project_manifest import encode, ensure


MODULE = HERE.name
SEED = "regex-62"
SOURCE_DIR = "pascal-regex-error-dispatch"
SYMBOL = "RegExpr.TRegExpr.ErrorMsg"
RUNTIME = "System.@LStrAsg"
VA = 0x4AAD88
END = 0x4AB0EE
NATIVE_UPPER = 0x4AB874
RTL_VA = 0x405454


def require(condition, message):
    if not condition:
        raise ValueError(message)


def read(path):
    return json.loads(path.read_bytes())


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def named(entries, symbol):
    address, = {row["address"] for row in entries if row["symbol"].casefold() == symbol.casefold()}
    return address


def word(pe, address):
    return int.from_bytes(image_bytes(pe, address, 4), "little")


def class_slot(pe, vmt, target):
    name = word(pe, vmt - 44)
    require(word(pe, vmt - 76) == vmt and image_bytes(pe, name, 9) == b"\x08TRegExpr"
            and word(pe, vmt - 40) == 336, "Wrong TRegExpr VMT identity or instance size")
    cell = vmt + 4
    require(relocation_types(pe).get(cell) == 3 and word(pe, cell) == target,
            "TRegExpr VMT slot 1 is not the selected ErrorMsg entry")
    return dict(vmt=vmt, slot=1, slot_address=cell, target=target, instance_size=336)


def carrier(manifest, directory):
    seed = next(row for row in manifest["pascal_layers"] if row.get("module") == SEED)
    settings = {key: value for key, value in seed.items()
                if key not in ("module", "functions", "claim", "skipped")}
    settings.update(module=MODULE, source_directory=SOURCE_DIR, sources=[])
    for filename in ("RegExpr.pas", "RegexProbe.dpr"):
        path = f"{SOURCE_DIR}/{filename}"
        incoming = REC / path
        target = directory / path
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(incoming, target)
        settings["sources"].append(dict(path=path, sha256=sha(incoming.read_bytes())))
    build = dict(settings)
    for key in ("compiler", "library_directory"):
        build[key] = str(REC / settings[key])
    for key in ("libraries", "compiler_support"):
        build[key] = [dict(row, path=str(REC / row["path"])) for row in settings.get(key, ())]
    compiler = load("_error_dispatch_compiler", EXP / "save-replay-38/carrier_compile.py")
    compiled = compiler.compile_pascal(directory, build)
    detail = (directory / SOURCE_DIR / "build/RegexProbe.map").read_text()
    return settings, compiled, detail


def measure(manifest, directory):
    native = pefile.PE(str(ROOT / "decomp/game/cossacks.exe"))
    native_hash = sha(native.__data__)
    require(native_hash == manifest["original_sha256"], "Wrong pinned original image")
    expected = [{"va": VA, "size": END - VA}]
    require(read(HERE / "cases.json")["targets"] == expected, "Different guarded interval")
    settings, compiled, detail = carrier(manifest, directory)
    entries = map_entries(detail, compiled)
    at = named(entries, SYMBOL)
    upper = code_symbols(detail, compiled, "RegExpr", allow_methods=True)[at]["upper_bound"]
    target_info = read(EXP / "regex-62/targets.json")
    require(target_info[SYMBOL] == VA and target_info["RegExpr.TRegExpr.Create"] == NATIVE_UPPER,
            "Different native method boundary inventory")
    new_code, compiled_graph, instructions, _ = bounded(compiled, at, upper)
    old_code, native_graph, _, _ = bounded(native, VA, NATIVE_UPPER)
    require(len(old_code) == END - VA and compiled_graph == native_graph,
            "Different complete source/native switch topology")
    require(len(native_graph["tables"]) == 2, "Expected two guarded Delphi case tables")

    scene = load("_error_dispatch_source_map", EXP / "glscene-scene-batch-20261025/build.py")
    source_check = load("_error_dispatch_source_owner", EXP / "rtl-probe123-batch-20261120/verify.py")
    source_path = directory / SOURCE_DIR / "RegExpr.pas"
    declaration = source_check.source_owner(
        source_check.source_index(source_path),
        scene.line_table(detail, compiled, "RegExpr"),
        SYMBOL.casefold(),
        at,
        len(new_code),
    )
    require("AErrorID : integer" in declaration["declaration"]
            and "RegExprString" in declaration["declaration"], "Different Delphi method signature")
    runtime_at = named(entries, RUNTIME)
    catalog = read(ROOT / "decomp/reference/library_matches.json")
    identity, = [row for row in catalog["identities"] if row["symbol"].casefold() == RUNTIME.casefold()]
    require(catalog["input_sha256"] == native_hash and int(identity["address"], 16) == RTL_VA,
            "Different named Delphi AnsiString assignment ABI")
    metadata = read(ROOT / "decomp/reference/delphi_metadata.json")
    original_class, = [row for row in metadata["classes"] if row["name"] == "TRegExpr"]
    require(metadata["input_sha256"] == native_hash and original_class["size"] == 336,
            "Different frozen TRegExpr VMT witness")
    metadata_contract = EXP / "save-replay-18/metadata_contract.py"
    classes = load("_error_dispatch_vmt", metadata_contract)
    original_vmt = original_class["vmt"]
    compiled_vmt, = classes.vmts(compiled, "TRegExpr")
    ownership = dict(native=class_slot(native, original_vmt, VA), compiled=class_slot(compiled, compiled_vmt, at),
                     source=declaration, native_upper=NATIVE_UPPER, map_upper=upper)
    receipt = prove(new_code, at, compiled, old_code, VA, native, {runtime_at: RTL_VA})
    require(replay(new_code, at, compiled, VA, receipt) == old_code, "Fixed-slot replay differs")

    index_path = ROOT / "decomp/reference/native_ranges.json"
    index = read(index_path)["ranges"]
    require(not any(VA < chunk["end"] and chunk["start"] < END
                    for owner in index.values() for chunk in owner["chunks"]), "Foreign indexed interval")
    ledger = read(ROOT / "recovery/accepted.json")
    proof_path = (HERE / "proof.json").relative_to(ROOT).as_posix()
    require(not any(VA < end and start < END for row in ledger["functions"]
                    if proof_path not in row["proof_sources"] for start, end in row["ranges"]),
            "Foreign accepted interval")
    function = dict(va=VA, size=END - VA, unit="RegExpr", name="TRegExpr.ErrorMsg", map_symbol=SYMBOL,
                    file_offset=native.get_offset_from_rva(VA - manifest["image_base"]),
                    indexed_bytes=0, baseline_sha256=receipt["native_sha256"],
                    instructions=len(instructions), link_proof=receipt)
    settings.update(claim="Delphi 7 guarded error-code switch and exact AnsiString assignment replay.",
                    functions=[function])
    row = dict(va=VA, size=END - VA, symbol=SYMBOL, compiled_va=at, code=new_code.hex(), native=old_code.hex(),
               compiled_sha256=receipt["compiled_sha256"], native_sha256=receipt["native_sha256"],
               graph=compiled_graph, native_graph=native_graph, ownership=ownership,
               patches=receipt["patches"], indexed_bytes=0, outside_index_bytes=END - VA,
               native_chunks=[], status="full_pascal_exact",
               source=dict(declaration, path=f"{SOURCE_DIR}/RegExpr.pas"))
    proof = dict(module=MODULE, accepted_count=1, functions=[row], full_native_bytes=END - VA,
                 indexed_bytes=0, outside_index_bytes=END - VA,
                 pins=dict(binary_sha256=native_hash, index_sha256=sha(index_path.read_bytes())),
                 sources={row["path"]: row["sha256"] for row in settings["sources"]},
                 retained_runtime=dict(identity, compiled_va=runtime_at, source_credit=0),
                 source_edit_completed=False, runtime_tested=False)
    pin_files = (
        Path(__file__), HERE / "cases.json", TOOLCHAIN / "d7_switch_link.py",
        TOOLCHAIN / "d7_switch_install.py", TOOLCHAIN / "address_link.py", TOOLCHAIN / "graph_link.py",
        EXP / "save-replay-38/carrier_compile.py", EXP / "glscene-scene-batch-20261025/build.py", metadata_contract,
        EXP / "rtl-probe123-batch-20261120/verify.py", EXP / "regex-62/targets.json",
        ROOT / "decomp/reference/library_matches.json", ROOT / "decomp/reference/delphi_metadata.json",
        *(REC / row["path"] for row in settings["sources"]),
    )
    pins = {path.relative_to(ROOT).as_posix(): sha(path.read_bytes()) for path in pin_files}
    return settings, proof, pins


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--install", action="store_true")
    args = parser.parse_args()
    manifest_path = REC / "project.json"
    ensure(REC)
    manifest = read(manifest_path)
    existing = [row for row in manifest["pascal_layers"] if row.get("module") == MODULE]
    with tempfile.TemporaryDirectory(prefix="re-", dir=ROOT / ".local") as tmp:
        settings, report, pins = measure(manifest, Path(tmp))
    proof_path, pins_path = HERE / "proof.json", HERE / "inputs-sha256.json"
    if args.install:
        require(not existing and not proof_path.exists() and not pins_path.exists(), "Batch already exists")
        manifest["pascal_layers"].append(settings)
        manifest_path.write_bytes(encode(manifest))
        proof_path.write_bytes(encode(report))
        pins_path.write_bytes(encode(pins))
    else:
        require(existing == [settings] and read(proof_path) == report and read(pins_path) == pins,
                "Installed registry, proof or inputs differ")
    print(f"{SYMBOL}: {END - VA} exact bytes, 2 switch tables, 1 retained Delphi ABI binding")


if __name__ == "__main__":
    main()
