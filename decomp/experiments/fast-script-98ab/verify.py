"""Compile and prove the selected official Indy socket and UDP routines."""
import argparse
import copy
import importlib.util
import json
import re
import shutil
import sys
import tempfile
from collections import defaultdict
from pathlib import Path

if sys.flags.optimize:
    raise RuntimeError("Indy proofs require assertions")

EXP = Path(__file__).resolve().parent
D = EXP.parents[1]
ROOT = D.parent
MODULE = "fast-script-98ab"
UNIT = "pascal-" + MODULE
SOURCE = D / "recovered" / UNIT
PROBE = "ScriptProbe98ab"
HANDLER = 0x404D1C
MAP_PROOF_ADDRESSES = {"IdStack.TIdStack.CheckForSocketError"}

spec = importlib.util.spec_from_file_location("_indy98ab_jpeg", D / "experiments/fast-script-98aa/verify.py")
jpeg = importlib.util.module_from_spec(spec)
spec.loader.exec_module(jpeg)
stock, prior, base = jpeg.stock, jpeg.prior, jpeg.base
from address_link import address_fields, decode, prove_body, relocation_types, replay_link, resource_string_identity, sha
from graph_link import code_symbols
import native_abi

encoded, read, link_proof = jpeg.encoded, jpeg.read, jpeg.proof


def sources():
    return {p.name: sha(p.read_bytes()) for p in sorted(SOURCE.iterdir())
            if p.suffix in (".pas", ".dpr", ".inc")}


def inputs():
    paths = {D / p for p in jpeg.input_hashes()}
    paths.update(EXP / p for p in ("native_abi.py", "verify.py", "selection.json", "native-idr-evidence.map", "README.md"))
    paths.update(p for p in SOURCE.iterdir() if p.is_file())
    return {p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in sorted(paths)}


def carrier_bindings(c, n, names):
    original_read = stock.read

    def scoped_read(name):
        values = original_read(name)
        if name in ("imports.json", "frozen-boundaries.json"):
            return [row for row in values if row.get("symbol") in names]
        if name in ("classes.json", "class-cells.json"):
            return []
        return values

    stock.read = scoped_read
    try:
        bindings, evidence = stock.terminals(c, n, names)
    finally:
        stock.read = original_read

    classes = read(D / "reference/delphi_metadata.json")["classes"]
    targets = {p.stem.lower() for p in SOURCE.glob("*.pas")}
    for row in classes:
        if (row.get("unit") or "").lower() not in targets and row["name"] not in (
                "EIdStackSetSizeExceeded", "EIdSocketError", "TIdStackWindows", "TIdStack"):
            continue
        try:
            cv, nv = prior.class_identity(c, n, row["name"])
        except (ValueError, AssertionError):
            continue
        if row["vmt"] != nv:
            continue
        bindings[cv], bindings[cv - 76] = nv, nv - 76
        evidence.append(dict(kind="named_indy_class_extent", name=row["name"], compiled_va=cv,
                             native_va=nv, instance_size=row["size"]))
        for slot in row["virtual_methods"]:
            ca, na = prior.ptr(c, cv + slot["offset"]), prior.ptr(n, nv + slot["offset"])
            assert na == slot["address"]
            if ca and na and ca not in bindings:
                bindings[ca] = na
                evidence.append(dict(kind="named_indy_VMT_slot", class_name=row["name"],
                                     offset=slot["offset"], compiled_va=ca, native_va=na))
    return bindings, evidence


def storage_bindings(c, n, names, bindings):
    winsock, winsock_evidence = native_abi.names_to_slots(c, n, names)
    stack_class = prior.class_identity(c, n, "TIdStackWindows")
    stack, stack_evidence = native_abi.shared_stack_slots(c, n, names, stack_class)
    slots = {**winsock, **stack}
    for compiled, (native, _) in slots.items():
        assert compiled not in bindings or bindings[compiled] == native
        bindings[compiled] = native
    return slots, [winsock_evidence, stack_evidence]


def bind_indirection(c, n, left, right, relc, reln, slots, names, bindings):
    if left.relative or relc.get(left.target) != 3 or reln.get(right.target) != 3:
        return None
    ca = prior.ptr(c, left.target)
    na = prior.ptr(n, right.target)
    if ca in slots and slots[ca][0] == na:
        return dict(kind="retained_named_storage_cell", symbol=slots[ca][1],
                    compiled_storage=ca, native_storage=na)
    if ca in bindings and bindings[ca] == na:
        return dict(kind="retained_known_class_cell", compiled_storage=ca, native_storage=na)
    a, b = resource_string_identity(c, ca), resource_string_identity(n, na)
    if a and b and a[0] == names["SysInit.HInstance"] and b[0] == 0x8FD668 and a[1] == b[1]:
        return dict(kind="retained_resource_string_cell", languages=a[1])
    return None


def source_owners(unit, map_text, carrier):
    source = next(p for p in SOURCE.glob("*.pas") if p.stem.lower() == unit.lower())
    text = source.read_text(encoding="latin-1")
    clean = re.sub(r"\{.*?\}|\(\*.*?\*\)|//[^\n]*",
                   lambda match: "\n" * match[0].count("\n"), text, flags=re.S)
    boundary = clean.lower().index("\nimplementation")
    heading = re.compile(r"(?im)^([ \t]*)(?:class\s+)?(?:procedure|function|constructor|destructor)\s+([\w.]+)")
    heads = list(heading.finditer(clean, boundary))
    units = defaultdict(list)
    for i, entry in enumerate(heads):
        start = entry.start()
        indent = len(entry[1])
        end = next((head.start() for head in heads[i+1:] if len(head[1]) <= indent), len(clean))
        body = clean[start:end]
        if re.search(r"\bbegin\b", body, re.I) and not re.search(r"\b(?:asm|assembler|external)\b", body, re.I):
            first = clean.count("\n", 0, start) + 1
            final = clean.count("\n", 0, end) + 1
            units[entry[2].lower()].append((first, final))
    return units, stock.scene.line_table(map_text, carrier, unit)


def build():
    native, index, manifest, pins = base.p.inputs()
    settings = stock.settings(manifest)
    settings.update(source_directory=UNIT, entry_point=PROBE + ".dpr", output_image=PROBE + ".dll")
    scratch = ROOT / ".local" / MODULE
    scratch.mkdir(parents=True, exist_ok=True)
    archive = Path(tempfile.mkdtemp(prefix="proof-", dir=scratch))
    shutil.copytree(SOURCE, archive / UNIT, ignore=shutil.ignore_patterns("build"))
    carrier = base.carrier_compile.compile_carrier(archive, settings)
    map_text = (archive / UNIT / "build" / (PROBE + ".map")).read_text()
    entries = base.b.b.b.map_entries(map_text, carrier)
    names = {row["symbol"]: row["address"] for row in entries}
    map_entries = defaultdict(set)
    for row in entries:
        if row["segment"] == 1:
            map_entries[row["symbol"].lower()].add(row["address"])

    selection = read(EXP / "selection.json")
    assert {q["symbol"] for q in selection if len(map_entries[q["symbol"].lower()])>1} == MAP_PROOF_ADDRESSES
    idr = {int(va, 16): symbol for symbol, va in re.findall(
        r"^ 0001:[0-9A-Fa-f]{8} (.+)_([0-9A-Fa-f]{8})$",
        (EXP / "native-idr-evidence.map").read_text(), re.M)}
    assert idr[0x5B0D8C] == "IdGlobal.Initialization"
    assert idr[0x5B11C0] == "IdComponent.TIdComponent.Create"

    bounds, owners = {}, {}
    for unit in sorted({q["symbol"].split(".", 1)[0] for q in selection}):
        bounds.update(code_symbols(map_text, carrier, unit, allow_methods=True))
        owners[unit] = source_owners(unit, map_text, carrier)
    bindings, abi = carrier_bindings(carrier, native, names)
    slots, storage_evidence = storage_bindings(carrier, native, names, bindings)
    relc, reln = relocation_types(carrier), relocation_types(native)
    externals = []
    selected = []
    for row in selection:
        va, expected, ordinal = row["va"], row["symbol"], row["ordinal"]
        assert idr[va] == expected
        unit, name = expected.split(".", 1)
        at = sorted(map_entries[expected.lower()])[ordinal]
        symbol = next(q["symbol"] for q in entries if q["symbol"].lower() == expected.lower() and q["address"] == at)
        upper = bounds[at]["upper_bound"]
        chunks = index["ranges"][str(va)]["chunks"]
        try:
            native_upper = prior.native_bounds.upper(native, va, index, HANDLER)
        except ValueError:
            native_upper = max(q["end"] for q in chunks)
        if name.endswith(".Create"):
            code, graph = stock.ctor.constructor_body(carrier, at, upper,
                (names["System.@ClassCreate"], names["System.@AfterConstruction"]))
            raw, native_graph = stock.ctor.constructor_body(native, va, native_upper, (0x4048EC, 0x404944))
        else:
            code, graph = prior.managed.bounded(carrier, at, upper, names["System.@HandleFinally"])
            raw, native_graph = prior.managed.bounded(native, va, native_upper, HANDLER)
        assert len(code) == len(raw)
        assert all(va <= q["start"] < q["end"] <= va + len(raw) for q in chunks)
        left = address_fields(decode(code, at), at, carrier)
        right = address_fields(decode(raw, va), va, native)
        assert [(f.offset, f.width, f.kind) for f in left] == [(f.offset, f.width, f.kind) for f in right]
        for a, b in zip(left, right):
            if at <= a.target < at + len(code) or a.target in bindings:
                continue
            evidence = bind_indirection(carrier, native, a, b, relc, reln, slots, names, bindings)
            if evidence:
                bindings[a.target] = b.target
                externals.append(dict(evidence, compiled_va=a.target, native_va=b.target))

        declared, lines = owners[unit]
        line_ranges = [pair for pair in declared[name.lower()]
                       if any(at <= address < at + len(code) and pair[0] <= line <= pair[1]
                              for address, line in lines)]
        assert len(line_ranges) == 1, (symbol, hex(at), declared[name.lower()], line_ranges)
        source_lines, = line_ranges
        indexed = sum(q["end"] - q["start"] for q in chunks)
        selected.append((dict(name=name, symbol=symbol, map_symbol=symbol, va=va, compiled_va=at, size=len(raw),
                              indexed_bytes=indexed, outside_index_bytes=len(raw)-indexed, code=code.hex(),
                              native=raw.hex(), graph=graph, native_graph=native_graph, compiled_sha256=sha(code),
                              native_sha256=sha(raw), instruction_sizes=[i.size for i in decode(code, at)],
                              compiled_finally_handlers=[names["System.@HandleFinally"]],
                              native_chunks=chunks, source_lines=source_lines),
                         code, raw))

    # The frozen selection follows dependency order. A body only supplies new
    # caller bindings after the full proof, including native replay, succeeds.
    rows = []
    for row, code, raw in selected:
        at, va = row["compiled_va"], row["va"]
        patches = prove_body(code, at, carrier, raw, va, native, bindings, finally_handlers=(HANDLER,))
        row.update(patches=patches, status="full_pascal_exact")
        assert replay_link(code, at, carrier, va, link_proof(row)) == raw
        assert at not in bindings or bindings[at] == va
        bindings[at] = va
        rows.append(row)
        print(f"MATCH {va:08X} {row['indexed_bytes']} {row['map_symbol']}", flush=True)

    referenced = {patch["compiled_target"] for row in rows for patch in row["patches"]}
    abi = [q for q in (abi + externals) if q["compiled_va"] in referenced or q.get("kind") == "named_indy_class_extent"]
    report = dict(schema=1, module=MODULE, functions=rows, native_boundaries=abi,
                  retained_data_owners=storage_evidence, pins={k: v for k, v in pins.items() if k != "manifest_sha256"},
                  accepted_count=len(rows), indexed_bytes=sum(q["indexed_bytes"] for q in rows),
                  full_native_bytes=sum(q["size"] for q in rows),
                  outside_index_bytes=sum(q["outside_index_bytes"] for q in rows),
                  sources=sources(), source_edit_completed=False, behavior_tested=False, full_image_tested=False)
    (archive / "proof.json").write_bytes(encoded(report))
    return json.loads(encoded(report)), native, index, manifest


def install(report, native, index, manifest, update):
    rows = report["functions"]
    spans = sorted((row["va"], row["va"] + row["size"]) for row in rows)
    assert len(spans) == len(set(spans)) == 49
    assert all(a[1] <= b[0] for a, b in zip(spans, spans[1:]))
    selected = {row["va"] for row in rows}

    def overlaps(lo, hi):
        return any(lo < b and a < hi for a, b in spans)

    for va, row in index["ranges"].items():
        if int(va) not in selected:
            assert not any(overlaps(chunk["start"], chunk["end"]) for chunk in row["chunks"])
    for layer in [manifest["pascal"], *manifest["pascal_layers"]]:
        if layer.get("module") != MODULE:
            assert not any(overlaps(f["va"], f["va"] + f["size"]) for f in layer.get("functions", []))
    for row in read(ROOT / "recovery/accepted.json")["functions"]:
        if row["va"] in selected:
            assert "decomp/experiments/fast-script-98ab/proof.json" in row["proof_sources"]
        else:
            assert not any(overlaps(lo, hi) for lo, hi in row["ranges"])
    layer = copy.deepcopy(manifest["pascal"])
    layer.pop("skipped", None)
    layer.update(module=MODULE, origin="recovered_pascal", compiler_profile=base.carrier_compile.PROFILE,
                 source_directory=UNIT, entry_point=PROBE + ".dpr", output_image=PROBE + ".dll",
                 claim="Original Indy Pascal socket and UDP bodies, retaining native Winsock and stack owners",
                 sources=[dict(path=UNIT+"/"+name, sha256=h) for name, h in report["sources"].items()],
                 functions=[dict(name=row["name"], unit=row["map_symbol"].split(".",1)[0],
                                 va=row["va"], size=row["size"], indexed_bytes=row["indexed_bytes"],
                                 file_offset=native.get_offset_from_rva(row["va"]-manifest["image_base"]),
                                 baseline_sha256=row["native_sha256"], instructions=len(row["instruction_sizes"]),
                                 link_proof=link_proof(row),
                                 # The mixed builder uses proved compiled_va when a MAP name is ambiguous.
                                 **({"map_symbol":row["map_symbol"]} if row["map_symbol"] not in MAP_PROOF_ADDRESSES else {}))
                            for row in rows])
    old = [q for q in manifest["pascal_layers"] if q.get("module") == MODULE]
    if update:
        assert not old
        manifest["pascal_layers"].append(layer)
        (D / "recovered/project.json").write_bytes((json.dumps(manifest, indent=2) + "\n").encode())
    else:
        assert old == [layer]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--freeze", action="store_true")
    args = parser.parse_args()
    hashes = inputs()
    if not args.freeze:
        assert hashes == read(EXP / "inputs-sha256.json")
    for name, row in read(SOURCE / "upstream.json")["sources"].items():
        file = SOURCE / name
        assert file.stat().st_size == row["size"] and sha(file.read_bytes()) == row["sha256"]
    report, native, index, manifest = build()
    assert inputs() == hashes
    install(report, native, index, manifest, args.freeze)
    if args.freeze:
        assert not (EXP / "proof.json").exists()
        (EXP / "proof.json").write_bytes(encoded(report))
        (EXP / "inputs-sha256.json").write_bytes(encoded(hashes))
    else:
        assert read(EXP / "proof.json") == report
    print(json.dumps({key: report[key] for key in ("accepted_count", "indexed_bytes", "full_native_bytes")}), flush=True)


if __name__ == "__main__":
    main()
