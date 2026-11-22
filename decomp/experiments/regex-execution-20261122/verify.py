"""Verify the original Delphi RegExpr search loop and its register-ABI helper."""
import argparse
import importlib.util
import json
from pathlib import Path
import re
import shutil
import sys
import tempfile

import pefile


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.parent
REC = ROOT / "decomp/recovered"
TOOLCHAIN = ROOT / "decomp/toolchain/c3"
sys.path[:0] = [str(TOOLCHAIN), str(ROOT / "tools")]

from address_link import image_bytes, prove_body, replay_link, sha
from fixed_image_save_closure import compile_pascal
from graph_link import code_symbols
from library_batch import map_entries
from project_manifest import encode, ensure


MODULE = HERE.name
CARRIER = "pascal-regex-execution"
PREVIOUS = EXP / "regex-62"
OLD_REPORT = PREVIOUS / "proof.json"
IDR = ROOT / "derived/cossacks_idr.map"
CHECKER = PREVIOUS / "bitset_finally.py"
LINE_CHECK = EXP / "glscene-scene-batch-20261025/build.py"
DECLARATION_CHECK = EXP / "rtl-probe123-batch-20261120/verify.py"
CLASS_CHECK = EXP / "save-replay-18/metadata_contract.py"
FUNCTIONS = (
    ("RegExpr.TRegExpr.RegMatch", 0x4AEBB8, 0x4AEBF9, 0x4AEBFC),
    ("RegExpr.TRegExpr.ExecPrim", 0x4AEC14, 0x4AEDA0, 0x4AEDA0),
)
RUNTIME = {
    "System.@LStrFromPChar": 0x4055F8,
    "System.@LStrLen": 0x4056C0,
    "System.@LStrClr": 0x405400,
    "System.@HandleFinally": 0x404D1C,
    "SysUtils.StrLComp": 0x40D800,
    "SysUtils.StrScan": 0x40D86C,
}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def read(path):
    return json.loads(path.read_bytes())


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    loaded = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(loaded)
    return loaded


def named(entries, label):
    address, = {entry["address"] for entry in entries if entry["symbol"].casefold() == label.casefold()}
    return address


def compile_carrier(manifest, stage):
    seed = next(layer for layer in manifest["pascal_layers"] if layer.get("module") == "regex-62")
    layer = {key: item for key, item in seed.items() if key not in ("claim", "functions", "skipped")}
    layer.update(module=MODULE, source_directory=CARRIER, sources=[])
    for name in ("RegExpr.pas", "RegexProbe.dpr"):
        path = f"{CARRIER}/{name}"
        target = stage / path
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(REC / path, target)
        layer["sources"].append(dict(path=path, sha256=sha(target.read_bytes())))
    settings = dict(layer)
    for key in ("compiler", "library_directory"):
        settings[key] = str(REC / layer[key])
    for key in ("libraries", "compiler_support"):
        settings[key] = [dict(row, path=str(REC / row["path"])) for row in layer.get(key, ())]
    compiled = compile_pascal(stage, settings)
    detail = (stage / CARRIER / "build/RegexProbe.map").read_text()
    return layer, compiled, detail


def witnesses(native, compiled, entries):
    matches = re.findall(r"^\s*0001:[\da-f]+\s+(\S+)_([\da-f]{8})\s*$",
                         IDR.read_text(encoding="latin1"), flags=re.I | re.M)
    native_names = {label.casefold(): {int(at, 16) for name, at in matches if name.casefold() == label.casefold()}
                    for label in RUNTIME}
    require(all(native_names[label.casefold()] == {va} for label, va in RUNTIME.items()),
            "Different retained Delphi RTL or SysUtils names")
    previous = read(OLD_REPORT)
    match_prim, = [row for row in previous["native_boundaries"] if row["symbol"] == "RegExpr.TRegExpr.MatchPrim"]
    require(sha(image_bytes(native, match_prim["native_va"], 16)) == match_prim["prefix_sha256"],
            "Different retained MatchPrim identity")
    is_program, = [row for row in previous["functions"] if row["symbol"] == "RegExpr.TRegExpr.IsProgrammOk"]
    require(image_bytes(native, is_program["va"], is_program["size"]).hex() == is_program["native"],
            "Different previously installed program checker")
    public_exec, = [row for row in previous["functions"] if row["va"] == 0x4AEBFC]
    require(public_exec["symbol"] == "RegExpr.TRegExpr.Exec"
            and image_bytes(native, public_exec["va"], public_exec["size"]).hex() == public_exec["native"],
            "Different public Exec caller witness")
    exec_refs = [patch["offset"] for patch in public_exec["patches"]
                 if patch["native_target"] == 0x4AEC14 and patch["relative"]]
    require(len(exec_refs) == 1, "Public Exec does not identify one ExecPrim entry")

    class_probe = load("_regexec_types", CLASS_CHECK)
    native_vmt, = class_probe.vmts(native, "TRegExpr")
    compiled_vmt, = class_probe.vmts(compiled, "TRegExpr")
    require(class_probe.pointer(native, native_vmt - 40) == class_probe.pointer(compiled, compiled_vmt - 40) == 336,
            "Different RegExpr instance ABI")
    require(class_probe.pointer(native, native_vmt) == 0x4AEF44
            and class_probe.pointer(compiled, compiled_vmt) == named(entries, "RegExpr.TRegExpr.Error"),
            "Different indirect Error slot ABI")
    typed = {
        **RUNTIME,
        "RegExpr.TRegExpr.MatchPrim": match_prim["native_va"],
        "RegExpr.TRegExpr.IsProgrammOk": is_program["va"],
        **{label: va for label, va, _, _ in FUNCTIONS},
    }
    bindings = {named(entries, label): va for label, va in typed.items()}
    require(len(bindings) == len(typed), "Aliased retained calls")
    abi = dict(native_vmt=native_vmt, compiled_vmt=compiled_vmt, instance_size=336,
               compiled_error_slot=class_probe.pointer(compiled, compiled_vmt), native_error_slot=0x4AEF44,
               exec_caller=dict(va=public_exec["va"], operand_offset=exec_refs[0], target=0x4AEC14))
    return bindings, abi, typed


def relative_frames(graph, entry):
    return [{name: value - entry for name, value in frame.items()} for frame in graph["frames"]]


def body_proofs(manifest, stage):
    native = pefile.PE(str(ROOT / "decomp/game/cossacks.exe"))
    native_hash = sha(native.__data__)
    require(native_hash == manifest["original_sha256"], "Different pinned reference image")
    declared = [{"va": va, "size": end - va} for _, va, end, _ in FUNCTIONS]
    require(read(HERE / "cases.json")["targets"] == declared, "Different guarded cases")
    layer, compiled, detail = compile_carrier(manifest, stage)
    entries = map_entries(detail, compiled)
    named_code = code_symbols(detail, compiled, "RegExpr", allow_methods=True)
    bindings, abi, typed = witnesses(native, compiled, entries)
    bound = load("_regexec_full_cfg", CHECKER).bounded
    lines = load("_regexec_line_map", LINE_CHECK).line_table(detail, compiled, "RegExpr")
    declaration = load("_regexec_source_owner", DECLARATION_CHECK)
    source = declaration.source_index(stage / CARRIER / "RegExpr.pas")
    index_path = ROOT / "decomp/reference/native_ranges.json"
    native_index = read(index_path)["ranges"]
    ledger = read(ROOT / "recovery/accepted.json")
    report_path = (HERE / "proof.json").relative_to(ROOT).as_posix()
    accepted = [span for item in ledger["functions"]
                if report_path not in item["proof_sources"] for span in item["ranges"]]
    installed = [(f["va"], f["va"] + f["size"]) for l in [manifest["pascal"], *manifest["pascal_layers"]]
                 if l.get("module") != MODULE for f in l["functions"]]
    native_finally = RUNTIME["System.@HandleFinally"]
    compiled_finally = named(entries, "System.@HandleFinally")
    rows, functions = [], []
    for label, va, end, native_upper in FUNCTIONS:
        require(not any(va < right and left < end for left, right in accepted + installed),
                "Overlap with another installed or accepted body")
        chunks = native_index[str(va)]["chunks"]
        require(all(va <= r["start"] < r["end"] <= end for r in chunks), "Incomplete indexed function")
        require(not any(va < c["end"] and c["start"] < end for key, r in native_index.items()
                        if int(key) != va for c in r["chunks"]), "Foreign indexed interval")
        at = named(entries, label)
        compiled_upper = named_code[at]["upper_bound"]
        code, graph = bound(compiled, at, compiled_upper, compiled_finally)
        original, native_graph = bound(native, va, native_upper, native_finally)
        require(len(code) == len(original) == end - va and graph["instructions"] == native_graph["instructions"]
                and relative_frames(graph, at) == relative_frames(native_graph, va), "Different complete CFG")
        owner = declaration.source_owner(source, lines, label.casefold(), at, len(code))
        patches = prove_body(code, at, compiled, original, va, native, bindings,
                             finally_handlers=[native_finally])
        link = dict(schema=1, compiled_va=at, native_va=va, size=len(code),
                    compiled_sha256=sha(code), native_sha256=sha(original),
                    instruction_sizes=[size for _, size in graph["instructions"]], patches=patches,
                    compiled_finally_handlers=[compiled_finally] if graph["frames"] else [])
        require(replay_link(code, at, compiled, va, link) == original, "Relocated Pascal replay differs")
        indexed = sum(c["end"] - c["start"] for c in chunks)
        functions.append(dict(name=label.split(".", 1)[1], unit="RegExpr", va=va, size=len(code),
                              indexed_bytes=indexed, map_symbol=label, instructions=len(graph["instructions"]),
                              baseline_sha256=link["native_sha256"], link_proof=link,
                              file_offset=native.get_offset_from_rva(va - manifest["image_base"])))
        rows.append(dict(va=va, size=len(code), symbol=label, compiled_va=at, code=code.hex(), native=original.hex(),
                         compiled_sha256=link["compiled_sha256"], native_sha256=link["native_sha256"],
                         graph=graph, native_graph=native_graph, patches=patches, native_chunks=chunks,
                         indexed_bytes=indexed, outside_index_bytes=len(code) - indexed, status="full_pascal_exact",
                         source=dict(owner, path=f"{CARRIER}/RegExpr.pas")))
    lexical_refs = [p["offset"] for p in rows[1]["patches"] if p["relative"] and p["native_target"] == rows[0]["va"]]
    require(len(lexical_refs) == 3, "Expected three RegMatch call sites from the proved ExecPrim entry")
    abi["regmatch_call_offsets"] = lexical_refs
    layer.update(claim="TRegExpr register ABI, exact search CFG and three paired RegMatch calls.", functions=functions)
    report = dict(module=MODULE, accepted_count=len(rows), functions=rows, abi=abi, named_native_bindings=typed,
                  full_native_bytes=sum(r["size"] for r in rows), indexed_bytes=sum(r["indexed_bytes"] for r in rows),
                  outside_index_bytes=sum(r["outside_index_bytes"] for r in rows),
                  pins=dict(binary_sha256=native_hash, index_sha256=sha(index_path.read_bytes())),
                  sources={source["path"]: source["sha256"] for source in layer["sources"]},
                  source_edit_tested=False, runtime_tested=False)
    input_paths = (Path(__file__), HERE / "cases.json", CHECKER, LINE_CHECK, DECLARATION_CHECK, CLASS_CHECK,
                   OLD_REPORT, IDR, TOOLCHAIN / "address_link.py", TOOLCHAIN / "graph_link.py",
                   EXP / "save-replay-38/carrier_compile.py", TOOLCHAIN / "fixed_image_save_closure.py",
                   *(REC / r["path"] for r in layer["sources"]))
    pins = {path.relative_to(ROOT).as_posix(): sha(path.read_bytes()) for path in input_paths}
    return layer, report, pins


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--install", action="store_true")
    args = parser.parse_args()
    ensure(REC)
    manifest_path = REC / "project.json"
    manifest = read(manifest_path)
    installed = [l for l in manifest["pascal_layers"] if l.get("module") == MODULE]
    with tempfile.TemporaryDirectory(prefix="regex-exe-", dir=ROOT / ".local") as folder:
        layer, report, pins = body_proofs(manifest, Path(folder))
    report_path, pins_path = HERE / "proof.json", HERE / "inputs-sha256.json"
    if args.install:
        require(not installed and not report_path.exists() and not pins_path.exists(), "Batch already installed")
        manifest["pascal_layers"].append(layer)
        manifest_path.write_bytes(encode(manifest))
        report_path.write_bytes(encode(report))
        pins_path.write_bytes(encode(pins))
    else:
        require(installed == [layer] and read(report_path) == report and read(pins_path) == pins,
                "Frozen RegExpr execution proof differs")
    print(f"Verified {len(report['functions'])} Pascal bodies, {report['full_native_bytes']} exact bytes.")


if __name__ == "__main__":
    main()
