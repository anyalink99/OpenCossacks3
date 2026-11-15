"""Fresh strict Pascal proofs for native skeleton and indexed face groups."""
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
    raise RuntimeError("GLScene proofs require assertions")

EXP = Path(__file__).resolve().parent
D = EXP.parents[1]
ROOT = D.parent
MODULE = "fast-script-98ac"
UNIT = "pascal-" + MODULE
SOURCE = D / "recovered" / UNIT
COMPILER_DEPS = "pascal-glscene-scene/svn-2004-06-30-GLScene"
PROBE = "GLVectorProbe98ac"
CLASS_NAMES = ("TSkeletonFrame", "TSkeleton", "TFaceGroup", "TFGVertexIndexList",
               "TFGVertexNormalTexIndexList")

spec = importlib.util.spec_from_file_location("_gl98ac_jpeg", D / "experiments/fast-script-98aa/verify.py")
jpeg = importlib.util.module_from_spec(spec)
spec.loader.exec_module(jpeg)
stock, prior, base = jpeg.stock, jpeg.prior, jpeg.base
from address_link import address_fields, decode, image_bytes, prove_body, relocation_types, replay_link, sha
from geometry_catalog import linked_body
from graph_link import code_symbols

read, enclose, link_proof = jpeg.read, jpeg.encoded, jpeg.proof


def sources():
    paths = {p for folder in (UNIT, COMPILER_DEPS)
             for p in (D / "recovered" / folder).iterdir()
             if p.suffix.lower() in (".pas", ".dpr", ".res", ".inc")}
    return {p.relative_to(D / "recovered").as_posix(): sha(p.read_bytes()) for p in sorted(paths)}


def inputs():
    paths = {D / p for p in jpeg.input_hashes()}
    paths.update(D / "recovered" / p for p in sources())
    paths.update([SOURCE / "README.md", SOURCE / "upstream.json", SOURCE / ".gitattributes"])
    paths.update(EXP / p for p in ("verify.py", "README.md", "selection.json", "accepted-dependencies.json"))
    paths.add(D / "experiments/glscene-scene-batch-20261025/history-archives.json")
    for q in read(EXP / "accepted-dependencies.json"):
        for path in q["proof_sources"]:
            if path.startswith("decomp/experiments/"):
                paths.add(ROOT / path)
    return {p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in sorted(paths)}


def retained_math(c, n, names, bounds, entries, index):
    compiler_simd = names["VectorGeometry.vSIMD"]
    image_simd = 0x8F4C08
    c_source = (D / "recovered" / COMPILER_DEPS / "VectorGeometry.pas").read_text(encoding="latin-1")
    assert re.search(r"(?im)^\s*vSIMD\s*:\s*Byte\s*=\s*0\s*;", c_source)
    assert image_bytes(c, compiler_simd, 1) == image_bytes(n, image_simd, 1) == b"\0"
    for pe, at in ((c, compiler_simd), (n, image_simd)):
        sec = pe.get_section_by_rva(at - pe.OPTIONAL_HEADER.ImageBase)
        assert sec.Characteristics & 0x80000000 and at not in relocation_types(pe)

    result = {}
    evidence = []
    for symbol, va, size in (("VectorGeometry.MatrixMultiply", 0x4A405C, 987),
                             ("VectorGeometry.SinCos", 0x4A6634, 16)):
        candidates = {}
        for row in entries:
            at = row["address"]
            if row["symbol"] == symbol:
                code = linked_body(c, at, bounds[at]["upper_bound"])
                if code is not None and len(code) == size:
                    candidates[at] = code
        (at, code), = candidates.items()
        assert index["ranges"][str(va)]["chunks"] == [dict(start=va, end=va+size)]
        raw = linked_body(n, va, va+size)
        binding = {compiler_simd: image_simd} if "MatrixMultiply" in symbol else {}
        if binding:
            # Both whole bodies contain the same SIMD dispatch tests and both
            # math implementations. The one-byte selector remains native.
            assert code[:2] == raw[:2] == b"\x80\x3d" and code[6] == raw[6] == 1
        patches = prove_body(code, at, c, raw, va, n, binding)
        result[at] = va
        evidence.append(dict(symbol=symbol, compiled_va=at, native_va=va, size=size,
                             native_sha256=sha(raw), compiled_sha256=sha(code), patches=patches,
                             source_credit=0, abi="Original retained VectorGeometry overload"))
    return result, evidence


def bindings_for(c, n, names, manifest):
    original = stock.read

    def scoped(name):
        values = original(name)
        if name in ("imports.json", "frozen-boundaries.json"):
            return [row for row in values if row.get("symbol") in names]
        if name in ("classes.json", "class-cells.json"):
            return []
        return values

    stock.read = scoped
    try:
        bindings, evidence = stock.terminals(c, n, names)
    finally:
        stock.read = original
    accepted = {q["va"]: q for q in read(ROOT / "recovery/accepted.json")["functions"]}
    installed = {q["va"]: q for layer in [manifest["pascal"], *manifest["pascal_layers"]]
                 for q in layer["functions"]}
    for q in read(EXP / "accepted-dependencies.json"):
        va, at = q["va"], names[q["symbol"]]
        old = installed[va]
        assert q["installed_symbol"] == old.get("map_symbol", old["name"])
        assert q["sha256"] == old["baseline_sha256"] == sha(image_bytes(n, va, q["size"]))
        assert set(q["proof_sources"]) <= set(accepted[va]["proof_sources"])
        assert at not in bindings or bindings[at] == va
        bindings[at] = va
        evidence.append(dict(q, compiled_va=at, native_va=va, kind="accepted_native_dependency", source_credit=0))
    return bindings, evidence


def prove():
    native, index, manifest, pins = base.p.inputs()
    config = stock.settings(manifest)
    config.update(source_directory=UNIT, entry_point=PROBE+".dpr", output_image=PROBE+".dll",
                  unit_directories=[COMPILER_DEPS])
    scratch = ROOT / ".local" / MODULE
    scratch.mkdir(parents=True, exist_ok=True)
    archive = Path(tempfile.mkdtemp(prefix="proof-", dir=scratch))
    for folder in (UNIT, COMPILER_DEPS):
        shutil.copytree(D / "recovered" / folder, archive / folder, ignore=shutil.ignore_patterns("build"))
    carrier = base.carrier_compile.compile_carrier(archive, config)
    map_text = (archive / UNIT / "build" / (PROBE+".map")).read_text()
    entries = base.b.b.b.map_entries(map_text, carrier)
    symbols = {q["symbol"]: q["address"] for q in entries}
    shape = code_symbols(map_text, carrier, "GLVectorFileObjects", allow_methods=True)
    helper_shape = code_symbols(map_text, carrier, "VectorGeometry", allow_methods=True)
    bindings, evidence = bindings_for(carrier, native, symbols, manifest)
    helper_bindings, helpers = retained_math(carrier, native, symbols, helper_shape, entries, index)
    bindings.update(helper_bindings)

    comp_matrix = symbols["VectorGeometry.IdentityHmgMatrix"]
    matrix_value = image_bytes(carrier, comp_matrix, 64)
    assert matrix_value == image_bytes(native, 0x8F4B44, 64)
    assert prior.ptr(native, 0x8FC984) == 0x8F4B44
    class_rows = []
    for name in CLASS_NAMES:
        cv, nv = prior.class_identity(carrier, native, name)
        row = dict(name=name, compiled_vmt=cv, native_vmt=nv, size=prior.ptr(native, nv-40))
        class_rows.append(row)

    source_text = (SOURCE / "GLVectorFileObjects.pas").read_text(encoding="latin-1")
    clean = re.sub(r"\{.*?\}|\(\*.*?\*\)|//[^\n]*",
                   lambda match: "\n" * match[0].count("\n"), source_text, flags=re.S)
    heads = list(re.finditer(r"(?im)^[ \t]*(?:procedure|function|constructor|destructor)\s+([\w.]+)", clean))
    lines = stock.scene.line_table(map_text, carrier, "GLVectorFileObjects")
    selection = read(EXP / "selection.json")
    relc, reln = relocation_types(carrier), relocation_types(native)
    rows = []
    for q in selection:
        symbol, va, size = q["symbol"], q["va"], q["size"]
        name = symbol.split(".", 1)[1]
        assert name.split(".", 1)[0] in CLASS_NAMES
        at, = {entry["address"] for entry in entries if entry["symbol"] == symbol}
        code = linked_body(carrier, at, shape[at]["upper_bound"])
        chunks = index["ranges"][str(va)]["chunks"]
        assert chunks == [dict(start=va, end=va+size)]
        raw = linked_body(native, va, va+size)
        assert len(raw) == len(code) == size
        left = address_fields(decode(code, at), at, carrier)
        right = address_fields(decode(raw, va), va, native)
        assert [(f.offset, f.width, f.kind) for f in left] == [(f.offset, f.width, f.kind) for f in right]
        for a, b in zip(left, right):
            if a.relative or a.target in bindings:
                continue
            if relc.get(a.target) != 3 or reln.get(b.target) != 3:
                continue
            if prior.ptr(carrier, a.target) == comp_matrix and b.target == 0x8FC984:
                assert sha(image_bytes(native, prior.ptr(native, b.target), 64)) == sha(matrix_value)
                bindings[a.target] = b.target
                evidence.append(dict(kind="typed_matrix_data_cell", symbol="VectorGeometry.IdentityHmgMatrix",
                                     compiled_va=a.target, native_va=b.target, width=64,
                                     initial_sha256=sha(matrix_value)))
                continue
            cls = stock.scene.class_cell(carrier, a.target, native, b.target)
            if cls and cls["compiled_class"]["instance_size"] == cls["native_class"]["instance_size"]:
                bindings[a.target] = b.target
                evidence.append(dict(cls, compiled_va=a.target, native_va=b.target))

        patches = prove_body(code, at, carrier, raw, va, native, bindings)
        bindings[at] = va
        owned = []
        for i, h in enumerate(heads):
            if h[1].lower() != name.lower():
                continue
            start, end = h.start(), heads[i+1].start() if i+1 < len(heads) else len(clean)
            piece = clean[start:end]
            if not re.search(r"\bbegin\b", piece, re.I) or re.search(r"\b(asm|assembler|external)\b", piece, re.I):
                continue
            lo, hi = clean.count("\n", 0, start)+1, clean.count("\n", 0, end)+1
            if any(at <= address < at+size and lo <= line <= hi for address, line in lines):
                owned.append((lo, hi))
        source_lines, = owned
        list_c, list_n = decode(code, at), decode(raw, va)
        row = dict(symbol=symbol, map_symbol=symbol, name=name, va=va, compiled_va=at, size=size,
                   indexed_bytes=size, outside_index_bytes=0, compiled_sha256=sha(code), native_sha256=sha(raw),
                   native=raw.hex(), code=code.hex(), patches=patches, instruction_sizes=[i.size for i in list_c],
                   compiled_finally_handlers=[], native_chunks=chunks, source_lines=source_lines,
                   graph=dict(MAP_upper=shape[at]["upper_bound"], offsets=[i.address-at for i in list_c]),
                   native_graph=dict(index_end=va+size, offsets=[i.address-va for i in list_n]),
                   status="full_pascal_exact")
        assert replay_link(code, at, carrier, va, link_proof(row)) == raw
        rows.append(row)
        print(f"MATCH {va:08X} {size} {symbol}", flush=True)

    linked = {p["compiled_target"] for q in rows for p in q["patches"]}
    report = dict(schema=1, module=MODULE, functions=rows,
                  native_boundaries=[q for q in evidence if q["compiled_va"] in linked],
                  exact_zero_credit_math_helpers=helpers, class_extents=class_rows,
                  pins={k:v for k,v in pins.items() if k!="manifest_sha256"}, sources=sources(),
                  accepted_count=len(rows), indexed_bytes=sum(q["size"] for q in rows),
                  full_native_bytes=sum(q["size"] for q in rows), outside_index_bytes=0,
                  source_edit_completed=False, behavior_tested=False, full_image_tested=False)
    (archive / "proof.json").write_bytes(enclose(report))
    return json.loads(enclose(report)), native, index, manifest


def install(report, native, index, manifest, update):
    rows = report["functions"]
    spans = sorted((q["va"], q["va"]+q["size"]) for q in rows)
    assert len(spans) == len(set(spans)) == 13 and report["indexed_bytes"] == 1409
    assert all(a[1] <= b[0] for a, b in zip(spans, spans[1:]))
    selected = {q["va"] for q in rows}

    def overlaps(lo, hi):
        return any(lo<b and a<hi for a,b in spans)

    for va, row in index["ranges"].items():
        if int(va) not in selected:
            assert not any(overlaps(ch["start"],ch["end"]) for ch in row["chunks"])
    for layer in [manifest["pascal"], *manifest["pascal_layers"]]:
        if layer.get("module") != MODULE:
            assert not any(overlaps(q["va"],q["va"]+q["size"]) for q in layer["functions"])
    for row in read(ROOT / "recovery/accepted.json")["functions"]:
        if row["va"] in selected:
            assert "decomp/experiments/fast-script-98ac/proof.json" in row["proof_sources"]
        else:
            assert not any(overlaps(lo,hi) for lo,hi in row["ranges"])
    layer = copy.deepcopy(manifest["pascal"])
    layer.pop("skipped", None)
    layer.update(module=MODULE, origin="recovered_pascal", compiler_profile=base.carrier_compile.PROFILE,
                 source_directory=UNIT, entry_point=PROBE+".dpr", output_image=PROBE+".dll",
                 unit_directories=[COMPILER_DEPS], claim="Exact original GLScene skeleton matrices and face group lifetime",
                 sources=[dict(path=name,sha256=h) for name,h in report["sources"].items()],
                 functions=[dict(name=q["name"], unit="GLVectorFileObjects", map_symbol=q["map_symbol"],
                                 va=q["va"], size=q["size"], indexed_bytes=q["indexed_bytes"],
                                 file_offset=native.get_offset_from_rva(q["va"]-manifest["image_base"]),
                                 baseline_sha256=q["native_sha256"], instructions=len(q["instruction_sizes"]),
                                 link_proof=link_proof(q)) for q in rows])
    old = [q for q in manifest["pascal_layers"] if q.get("module") == MODULE]
    if update:
        assert not old
        manifest["pascal_layers"].append(layer)
        (D / "recovered/project.json").write_bytes((json.dumps(manifest,indent=2)+"\n").encode())
    else:
        assert old == [layer]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--freeze", action="store_true")
    args = parser.parse_args()
    hashes = inputs()
    if not args.freeze:
        assert hashes == read(EXP / "inputs-sha256.json")
    for name,row in read(SOURCE / "upstream.json")["files"].items():
        file = SOURCE / name
        assert file.stat().st_size == row["size"] and sha(file.read_bytes()) == row["sha256"]
    report,native,index,manifest = prove()
    assert inputs() == hashes
    install(report,native,index,manifest,args.freeze)
    if args.freeze:
        assert not (EXP / "proof.json").exists()
        (EXP / "proof.json").write_bytes(enclose(report))
        (EXP / "inputs-sha256.json").write_bytes(enclose(hashes))
    else:
        assert report == read(EXP / "proof.json")
    print(json.dumps({k:report[k] for k in ("accepted_count","indexed_bytes","full_native_bytes")}),flush=True)


if __name__ == "__main__":
    main()
