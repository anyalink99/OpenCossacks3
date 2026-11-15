"""Fresh official JPEG Pascal proofs with retained native codec boundaries."""
import argparse
import copy
import importlib.util
import json
import re
import shutil
import sys
import tempfile
from pathlib import Path

if sys.flags.optimize:
    raise RuntimeError("JPEG proofs require assertions")

EXP = Path(__file__).resolve().parent
DECOMP = EXP.parents[1]
ROOT = DECOMP.parent
STOCK = DECOMP / "experiments/fast-vcl-117"
MODULE = "fast-script-98aa"
UNIT = "pascal-fast-script-98aa"
SOURCE = DECOMP / "recovered" / UNIT
PROBE = "ScriptProbe98aa"
HANDLER = 0x404D1C
BOUNDARIES = {0x436588, 0x4DFC0C}


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


stock = load("_jpeg98aa_stock", STOCK / "build.py")
prior = stock.prior
base = stock.base
from address_link import decode, image_bytes, prove_body, relocation_types
from address_link import replay_link, resource_string_identity, sha
from graph_link import code_symbols


def encoded(value):
    return (json.dumps(value, indent=2, sort_keys=True) + "\n").encode()


def read(path):
    return json.loads(path.read_bytes())


def source_hashes():
    return {p.name: sha(p.read_bytes()) for p in sorted(SOURCE.iterdir())
            if p.suffix.lower() in (".pas", ".obj", ".dpr")}


def input_hashes():
    paths = {EXP / name for name in ("verify.py", "README.md", "native-idr-evidence.map")}
    paths.update(p for p in SOURCE.iterdir() if p.is_file())
    # The prior verifier pins every transitive helper and its historical evidence.
    paths.update(DECOMP / p for p in read(STOCK / "inputs-sha256.json"))
    paths.add(STOCK / "inputs-sha256.json")
    paths.update(Path(m.__file__) for m in (stock, prior, base, base.b, base.b.b, base.b.b.b))
    for module in tuple(sys.modules.values()):
        path = getattr(module, "__file__", None)
        if path:
            p = Path(path).resolve()
            if p.suffix == ".py" and p.is_relative_to(DECOMP):
                paths.add(p)
    return {p.relative_to(DECOMP).as_posix(): sha(p.read_bytes()) for p in sorted(paths)}


def bindings_for_carrier(carrier, native, names):
    original_read = stock.read

    def scoped_read(name):
        data = original_read(name)
        if name in ("imports.json", "frozen-boundaries.json"):
            return [row for row in data if row.get("symbol") in names]
        if name in ("classes.json", "class-cells.json"):
            return []
        return data

    stock.read = scoped_read
    try:
        bindings, evidence = stock.terminals(carrier, native, names)
    finally:
        stock.read = original_read

    for name in ("TJPEGData", "TJPEGImage", "EInvalidGraphicOperation"):
        compiled_vmt, native_vmt = prior.class_identity(carrier, native, name)
        bindings[compiled_vmt] = native_vmt
        bindings[compiled_vmt - 76] = native_vmt - 76
        evidence.append(dict(kind="named_class_extent", name=name,
                             compiled_va=compiled_vmt, native_va=native_vmt,
                             instance_size=prior.ptr(native, native_vmt - 40)))
    return bindings, evidence


def retained_jpeg_values(carrier, native, names, bindings):
    # Defaults are declared as one eight-byte typed record in the original source.
    compiled_defaults, native_defaults = names["jpeg.JPEGDefaults"], 0x8F4E24
    record_size = 8
    defaults = image_bytes(carrier, compiled_defaults, record_size)
    assert defaults == image_bytes(native, native_defaults, record_size)
    for pe, address in ((carrier, compiled_defaults), (native, native_defaults)):
        assert pe.get_section_by_rva(address - pe.OPTIONAL_HEADER.ImageBase).Characteristics & 0x80000000
        assert not set(range(address, address + record_size)) & relocation_types(pe).keys()

    # The exception text is the original JConsts.SChangeJPGSize resource.
    native_cell = 0x8FBAEC
    compiled_module, native_module = names["SysInit.HInstance"], 0x8FD668
    text = {0: "Cannot change the size of a JPEG image"}
    assert relocation_types(native)[native_cell] == 3
    assert resource_string_identity(native, prior.ptr(native, native_cell)) == (native_module, text)
    cells = []
    for cell, kind in relocation_types(carrier).items():
        if kind != 3:
            continue
        section = carrier.get_section_by_rva(cell - carrier.OPTIONAL_HEADER.ImageBase)
        if section is None or section.Characteristics & 0x20000000:
            continue
        if resource_string_identity(carrier, prior.ptr(carrier, cell)) == (compiled_module, text):
            cells.append(cell)
    compiled_cell, = cells
    bindings[compiled_cell] = native_cell
    bindings[compiled_module] = native_module
    return [dict(rebuilt=compiled_defaults, native=native_defaults, size=record_size)], [
        dict(kind="typed_record", symbol="jpeg.JPEGDefaults", compiled_va=compiled_defaults,
             native_va=native_defaults, size=record_size, initial_sha256=sha(defaults)),
        dict(kind="resource_string_cell", symbol="JConsts.SChangeJPGSize",
             compiled_va=compiled_cell, native_va=native_cell, languages=text)]


def proof(row):
    keys = ("compiled_va", "size", "compiled_sha256", "native_sha256",
            "instruction_sizes", "patches", "compiled_finally_handlers")
    return dict(schema=1, native_va=row["va"], **{key: row[key] for key in keys})


def prove():
    native, index, manifest, pins = base.p.inputs()
    config = stock.settings(manifest)
    config.update(source_directory=UNIT, entry_point=PROBE + ".dpr", output_image=PROBE + ".dll")
    archive_root = ROOT / ".local" / MODULE
    archive_root.mkdir(parents=True, exist_ok=True)
    archive = Path(tempfile.mkdtemp(prefix="proof-", dir=archive_root))
    shutil.copytree(SOURCE, archive / UNIT, ignore=shutil.ignore_patterns("build"))
    carrier = base.carrier_compile.compile_carrier(archive, config)
    map_text = (archive / UNIT / "build" / (PROBE + ".map")).read_text()
    entries = base.b.b.b.map_entries(map_text, carrier)
    names = {row["symbol"]: row["address"] for row in entries}
    code_names = {}
    for row in entries:
        if row["segment"] == 1:
            code_names.setdefault(row["symbol"].lower(), set()).add(row["address"])
    map_bounds = {}
    for unit in ("jpeg", "Graphics"):
        map_bounds.update(code_symbols(map_text, carrier, unit, allow_methods=True))
    bindings, evidence = bindings_for_carrier(carrier, native, names)
    assert bindings[names["System.@HandleFinally"]] == HANDLER
    spans, data_evidence = retained_jpeg_values(carrier, native, names, bindings)
    evidence.extend(data_evidence)

    idr_text = (EXP / "native-idr-evidence.map").read_text()
    evidence_rows = [(int(va, 16), symbol) for symbol, va in
                     re.findall(r"^ 0001:[0-9A-Fa-f]{8} (.+)_([0-9A-Fa-f]{8})$", idr_text, re.M)]
    assert len(evidence_rows) == len(set(va for va, _ in evidence_rows)) == 20

    source_text = (SOURCE / "jpeg.pas").read_text(encoding="latin-1")
    clean_source = re.sub(r"\{.*?\}|\(\*.*?\*\)|//[^\n]*",
                          lambda m: "\n" * m[0].count("\n"), source_text, flags=re.S)
    implementation_start = clean_source.lower().index("\nimplementation\n")
    headers = list(re.finditer(
        r"(?im)^\s*(?:procedure|function|constructor|destructor)\s+([\w.]+)",
        clean_source[implementation_start:]))
    line_entries = stock.scene.line_table(map_text, carrier, "jpeg")
    ordered = sorted(evidence_rows, key=lambda item: (item[0] not in BOUNDARIES, item[0]))
    rows = []
    retained = []
    for va, expected in ordered:
        at, = code_names[expected.lower()]
        map_symbol = next(row["symbol"] for row in entries if row["address"] == at and row["symbol"].lower() == expected.lower())
        assert map_symbol.lower() == expected.lower()
        compiled_upper = map_bounds[at]["upper_bound"]
        chunks = index["ranges"][str(va)]["chunks"]
        try:
            native_upper = prior.native_bounds.upper(native, va, index, HANDLER)
        except ValueError:
            native_upper = max(chunk["end"] for chunk in chunks)
        code, graph = prior.managed.bounded(carrier, at, compiled_upper, names["System.@HandleFinally"])
        raw, native_graph = prior.managed.bounded(native, va, native_upper, HANDLER)
        assert all(va <= chunk["start"] < chunk["end"] <= va + len(raw) for chunk in chunks)
        patches = prove_body(code, at, carrier, raw, va, native, bindings,
                             spans=spans, finally_handlers=(HANDLER,))
        assert at not in bindings or bindings[at] == va
        bindings[at] = va
        indexed = sum(chunk["end"] - chunk["start"] for chunk in chunks)
        row = dict(name=map_symbol.split(".", 1)[1], symbol=map_symbol, map_symbol=map_symbol,
                   va=va, compiled_va=at, size=len(raw), indexed_bytes=indexed,
                   outside_index_bytes=len(raw)-indexed, code=code.hex(), native=raw.hex(),
                   graph=graph, native_graph=native_graph, patches=patches,
                   native_sha256=sha(raw), compiled_sha256=sha(code),
                   instruction_sizes=[i.size for i in decode(code, at)],
                   compiled_finally_handlers=[names["System.@HandleFinally"]],
                   native_chunks=chunks)
        assert replay_link(code, at, carrier, va, proof(row)) == raw
        if va in BOUNDARIES:
            retained.append(dict(row, status="zero_credit_dependency", source_credit=0))
            continue

        candidates = []
        for i, header in enumerate(headers):
            if header[1].lower() != row["name"].lower():
                continue
            start = implementation_start + header.start()
            end = implementation_start + headers[i+1].start() if i+1 < len(headers) else len(clean_source)
            part = clean_source[start:end]
            if not re.search(r"\bbegin\b", part, flags=re.I) or re.search(r"\b(asm|assembler|external)\b", part, flags=re.I):
                continue
            line_start = clean_source.count("\n", 0, start) + 1
            line_end = clean_source.count("\n", 0, end) + 1
            if any(at <= address < at + len(code) and line_start <= line <= line_end
                   for address, line in line_entries):
                candidates.append((line_start, line_end))
        source_lines, = candidates
        rows.append(dict(row, status="full_pascal_exact", source_lines=source_lines))
        print(f"MATCH {va:08X} {indexed} {map_symbol}", flush=True)

    retained_targets = {f["target"] for row in rows + retained for f in row["graph"]["fields"]}
    relevant = [entry for entry in evidence if entry["compiled_va"] in retained_targets
                or entry.get("kind") in ("named_class_extent", "typed_record")]
    report = dict(schema=1, module=MODULE, functions=rows, zero_credit_dependencies=retained,
                  native_boundaries=relevant, pins={k: v for k, v in pins.items() if k != "manifest_sha256"},
                  sources=source_hashes(), accepted_count=len(rows),
                  indexed_bytes=sum(row["indexed_bytes"] for row in rows),
                  full_native_bytes=sum(row["size"] for row in rows),
                  outside_index_bytes=sum(row["outside_index_bytes"] for row in rows),
                  source_edit_completed=False, behavior_tested=False, full_image_tested=False)
    (archive / "proof.json").write_bytes(encoded(report))
    return json.loads(encoded(report)), native, index, manifest


def install(report, native, index, manifest, update):
    rows = report["functions"]
    intervals = sorted((row["va"], row["va"] + row["size"]) for row in rows)
    assert len(intervals) == len(set(intervals)) == 18
    assert all(a[1] <= b[0] for a, b in zip(intervals, intervals[1:]))
    selected = {row["va"] for row in rows}

    def overlaps(lo, hi):
        return any(lo < b and a < hi for a, b in intervals)

    for va, indexed in index["ranges"].items():
        if int(va) not in selected:
            assert not any(overlaps(chunk["start"], chunk["end"]) for chunk in indexed["chunks"])
    for layer in [manifest["pascal"], *manifest["pascal_layers"]]:
        if layer.get("module") != MODULE:
            assert not any(overlaps(f["va"], f["va"] + f["size"]) for f in layer.get("functions", []))
    for row in read(ROOT / "recovery/accepted.json")["functions"]:
        if row["va"] in selected:
            assert "decomp/experiments/fast-script-98aa/proof.json" in row["proof_sources"]
        else:
            assert not any(overlaps(lo, hi) for lo, hi in row["ranges"])

    layer = copy.deepcopy(manifest["pascal"])
    layer.pop("skipped", None)
    layer.update(module=MODULE, origin="recovered_pascal", compiler_profile=base.carrier_compile.PROFILE,
                 source_directory=UNIT, entry_point=PROBE + ".dpr", output_image=PROBE + ".dll",
                 claim="Original Delphi 7 JPEG Pascal adapters with retained IJG native codec",
                 sources=[dict(path=UNIT + "/" + name, sha256=value) for name, value in report["sources"].items()],
                 functions=[dict(name=row["name"], map_symbol=row["map_symbol"], unit="jpeg",
                                 va=row["va"], size=row["size"], indexed_bytes=row["indexed_bytes"],
                                 file_offset=native.get_offset_from_rva(row["va"] - manifest["image_base"]),
                                 baseline_sha256=row["native_sha256"], instructions=len(row["instruction_sizes"]),
                                 link_proof=proof(row)) for row in rows])
    old = [q for q in manifest["pascal_layers"] if q.get("module") == MODULE]
    if update:
        assert not old
        manifest["pascal_layers"].append(layer)
        (DECOMP / "recovered/project.json").write_bytes((json.dumps(manifest, indent=2) + "\n").encode())
    else:
        assert old == [layer]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--freeze", action="store_true")
    args = parser.parse_args()
    inputs = input_hashes()
    if not args.freeze:
        assert inputs == read(EXP / "inputs-sha256.json")
    for name, row in read(SOURCE / "upstream.json")["sources"].items():
        path = SOURCE / name
        assert path.stat().st_size == row["size"] and sha(path.read_bytes()) == row["sha256"]
    report, native, index, manifest = prove()
    assert input_hashes() == inputs
    install(report, native, index, manifest, args.freeze)
    if args.freeze:
        assert not (EXP / "proof.json").exists()
        (EXP / "proof.json").write_bytes(encoded(report))
        (EXP / "inputs-sha256.json").write_bytes(encoded(inputs))
    else:
        assert read(EXP / "proof.json") == report
    print(json.dumps({k: report[k] for k in ("accepted_count", "indexed_bytes", "full_native_bytes")}), flush=True)


if __name__ == "__main__":
    main()
