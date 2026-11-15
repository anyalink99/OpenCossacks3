"""Fresh lookup and traversal proofs using the installed GLScene source carrier."""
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
    raise RuntimeError("GLScene lookup proofs require assertions")

EXP = Path(__file__).resolve().parent
D = EXP.parents[1]
ROOT = D.parent
PREVIOUS = D / "experiments/fast-script-98ac"
MODULE = "fast-script-98ad"
spec = importlib.util.spec_from_file_location("_gl_mesh98ac", PREVIOUS / "verify.py")
mesh = importlib.util.module_from_spec(spec)
spec.loader.exec_module(mesh)
from address_link import decode, image_bytes, prove_body, replay_link, sha
from graph_link import code_symbols

read, encoded = mesh.read, mesh.enclose
HANDLER = 0x404D1C
NATIVE_DEPENDENCIES = {
    "PersistentClasses.TPersistentObjectList.Clear": (0x89DE2C, "StorageList.TStorageList.Clear"),
    "PersistentClasses.TPersistentObjectList.Get": (0x89DF30, "StorageList.TStorageList.Get"),
    "GLVectorFileObjects.TFaceGroup.PrepareMaterialLibraryCache":
        (0x5062D8, "GLVectorFileObjects.TFaceGroup.PrepareMaterialLibraryCache"),
    "GLVectorFileObjects.TFaceGroup.DropMaterialLibraryCache":
        (0x506304, "GLVectorFileObjects.TFaceGroup.DropMaterialLibraryCache"),
}


def inputs():
    paths = {D / p for p in mesh.inputs()}
    paths.add(PREVIOUS / "proof.json")
    paths.add(mesh.SOURCE / "LOOKUPS.md")
    paths.update(EXP / p for p in ("README.md", "verify.py", "selection.json", "native-idr-evidence.map"))
    return {p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in sorted(paths)}


def bounded(c, n, index, c_at, n_at, upper, handler):
    chunks = index["ranges"][str(n_at)]["chunks"]
    native_upper = max(q["end"] for q in chunks)
    try:
        native_upper = mesh.prior.native_bounds.upper(n, n_at, index, HANDLER)
    except ValueError:
        pass
    code, cg = mesh.prior.managed.bounded(c, c_at, upper, handler)
    raw, ng = mesh.prior.managed.bounded(n, n_at, native_upper, HANDLER)
    assert all(n_at <= q["start"] < q["end"] <= n_at + len(raw) for q in chunks)
    return code, raw, cg, ng, chunks


def prove():
    n, index, manifest, pins = mesh.base.p.inputs()
    cfg = mesh.stock.settings(manifest)
    cfg.update(source_directory=mesh.UNIT, entry_point=mesh.PROBE+".dpr",
               output_image=mesh.PROBE+".dll", unit_directories=[mesh.COMPILER_DEPS])
    scratch = ROOT / ".local" / MODULE
    scratch.mkdir(parents=True, exist_ok=True)
    archive = Path(tempfile.mkdtemp(prefix="proof-", dir=scratch))
    for folder in (mesh.UNIT, mesh.COMPILER_DEPS):
        shutil.copytree(D/"recovered"/folder, archive/folder, ignore=shutil.ignore_patterns("build"))
    c = mesh.base.carrier_compile.compile_carrier(archive, cfg)
    mt = (archive/mesh.UNIT/"build"/(mesh.PROBE+".map")).read_text()
    entries = mesh.base.b.b.b.map_entries(mt, c)
    names = {q["symbol"]:q["address"] for q in entries}
    bindings, abi = mesh.bindings_for(c, n, names, manifest)
    index_owners = (EXP/"native-idr-evidence.map").read_text()
    assert "sysutils.AnsiLowerCase_0040BE88" in index_owners
    selected = read(EXP/"selection.json")
    assert all(f"OSWVectorFileObjects.sub_{q['va']:08X}_{q['va']:08X}" in index_owners for q in selected)
    installed = {q["va"]:q for layer in [manifest["pascal"], *manifest["pascal_layers"]]
                 for q in layer["functions"]}
    parent = {q["va"]:q for q in read(PREVIOUS/"proof.json")["functions"]}
    for symbol,(va, expected) in NATIVE_DEPENDENCIES.items():
        row = installed[va]
        assert expected == row.get("map_symbol", row["name"])
        raw = image_bytes(n, va, row["size"])
        assert sha(raw) == row["baseline_sha256"]
        if va in parent:
            assert parent[va]["native_sha256"] == sha(raw)
        at = names[symbol]
        assert at not in bindings or bindings[at] == va
        bindings[at] = va
        abi.append(dict(kind="previous_exact_native_body", symbol=symbol, compiled_va=at,
                        native_va=va, native_sha256=sha(raw), source_credit=0))

    at, va = names["SysUtils.AnsiLowerCase"], 0x40BE88
    limit = min(q["address"] for q in entries if q["segment"] == 1 and q["address"] > at)
    handler = names["System.@HandleFinally"]
    code, raw, g, ng, chunks = bounded(c, n, index, at, va, limit, handler)
    patches = prove_body(code, at, c, raw, va, n, bindings, finally_handlers=(HANDLER,))
    assert at not in bindings or bindings[at] == va
    bindings[at] = va
    lower = dict(symbol="SysUtils.AnsiLowerCase", compiled_va=at, native_va=va, code=code.hex(), native=raw.hex(),
                 graph=g, native_graph=ng, native_chunks=chunks, patches=patches, source_credit=0)

    bounds = code_symbols(mt, c, "GLVectorFileObjects", allow_methods=True)
    source = (mesh.SOURCE/"GLVectorFileObjects.pas").read_text(encoding="latin-1")
    source = re.sub(r"\{.*?\}|\(\*.*?\*\)|//[^\n]*", lambda m:"\n"*m[0].count("\n"), source, flags=re.S)
    heads = list(re.finditer(r"(?im)^[ \t]*(?:procedure|function|constructor|destructor)\s+([\w.]+)", source))
    lines = mesh.stock.scene.line_table(mt, c, "GLVectorFileObjects")
    layouts = []
    for name in sorted({q["symbol"].split(".")[1] for q in selected}):
        cv, = mesh.base.meta.vmts(c, name)
        nv, = mesh.base.meta.vmts(n, name)
        layouts.append(dict(name=name, compiled_vmt=cv, native_vmt=nv,
                            compiler_extent=mesh.prior.ptr(c, cv-40), native_extent=mesh.prior.ptr(n, nv-40),
                            owning_allocation=False))
    rows = []
    for q in selected:
        va, sym = q["va"], q["symbol"]
        at, = {entry["address"] for entry in entries if entry["symbol"] == sym}
        code, raw, g, ng, chunks = bounded(c, n, index, at, va, bounds[at]["upper_bound"], handler)
        assert len(code) == len(raw) == q["full_size"]
        indexed = sum(piece["end"]-piece["start"] for piece in chunks)
        assert indexed == q["indexed"]
        patches = prove_body(code, at, c, raw, va, n, bindings, finally_handlers=(HANDLER,))
        bindings[at] = va
        name = sym.split(".",1)[1]
        declared = []
        for i, h in enumerate(heads):
            if h[1].lower() != name.lower():
                continue
            end = heads[i+1].start() if i+1<len(heads) else len(source)
            body = source[h.start():end]
            if not re.search(r"\bbegin\b",body,re.I) or re.search(r"\b(asm|assembler|external)\b",body,re.I):
                continue
            lo,hi = source.count("\n",0,h.start())+1,source.count("\n",0,end)+1
            if any(at<=pc<at+len(code) and lo<=line<=hi for pc,line in lines):
                declared.append((lo,hi))
        source_lines, = declared
        row = dict(symbol=sym, name=name, map_symbol=sym, va=va, compiled_va=at, size=len(code),
                   indexed_bytes=indexed, outside_index_bytes=len(code)-indexed,
                   compiled_sha256=sha(code), native_sha256=sha(raw), code=code.hex(), native=raw.hex(),
                   graph=g, native_graph=ng, patches=patches, native_chunks=chunks,
                   instruction_sizes=[i.size for i in decode(code,at)], compiled_finally_handlers=[handler],
                   source_lines=source_lines, status="full_pascal_exact")
        assert replay_link(code, at, c, va, mesh.link_proof(row)) == raw
        rows.append(row)
        print(f"MATCH {va:08X} {indexed} {sym}", flush=True)

    referenced = {p["compiled_target"] for row in rows+[lower] for p in row["patches"]}
    result = dict(schema=1,module=MODULE,functions=rows,zero_credit_dependencies=[lower],
                  native_boundaries=[q for q in abi if q["compiled_va"] in referenced],
                  borrowed_native_views=layouts,pins={k:v for k,v in pins.items() if k!="manifest_sha256"},
                  sources=mesh.sources(),accepted_count=len(rows),indexed_bytes=sum(q["indexed_bytes"] for q in rows),
                  full_native_bytes=sum(q["size"] for q in rows),outside_index_bytes=sum(q["outside_index_bytes"] for q in rows),
                  source_edit_completed=False,behavior_tested=False,full_image_tested=False)
    (archive/"proof.json").write_bytes(encoded(result))
    return json.loads(encoded(result)),n,index,manifest


def install(report, n, index, manifest, update):
    rows = report["functions"]
    spans = sorted((q["va"], q["va"]+q["size"]) for q in rows)
    assert len(spans)==len(set(spans))==11
    assert (report["indexed_bytes"],report["full_native_bytes"])==(421,437)
    assert all(a[1]<=b[0] for a,b in zip(spans,spans[1:]))
    vas = {q["va"] for q in rows}

    def overlaps(lo,hi):
        return any(lo < b and a < hi for a,b in spans)

    for va, src in index["ranges"].items():
        if int(va) not in vas:
            assert not any(overlaps(q["start"],q["end"]) for q in src["chunks"])
    for layer in [manifest["pascal"],*manifest["pascal_layers"]]:
        if layer.get("module")!=MODULE:
            assert not any(overlaps(q["va"],q["va"]+q["size"]) for q in layer["functions"])
    for q in read(ROOT/"recovery/accepted.json")["functions"]:
        if q["va"] in vas:
            assert "decomp/experiments/fast-script-98ad/proof.json" in q["proof_sources"]
        else:
            assert not any(overlaps(lo,hi) for lo,hi in q["ranges"])
    layer = copy.deepcopy(next(q for q in manifest["pascal_layers"] if q.get("module")==mesh.MODULE))
    layer.update(module=MODULE,claim="Exact GLScene list and format lookup methods",
                 functions=[dict(name=q["name"],unit="GLVectorFileObjects",map_symbol=q["map_symbol"],
                                 va=q["va"],size=q["size"],indexed_bytes=q["indexed_bytes"],
                                 file_offset=n.get_offset_from_rva(q["va"]-manifest["image_base"]),
                                 baseline_sha256=q["native_sha256"],instructions=len(q["instruction_sizes"]),
                                 link_proof=mesh.link_proof(q)) for q in rows])
    old = [q for q in manifest["pascal_layers"] if q.get("module")==MODULE]
    if update:
        assert not old
        manifest["pascal_layers"].append(layer)
        (D/"recovered/project.json").write_bytes((json.dumps(manifest,indent=2)+"\n").encode())
    else:
        assert old == [layer]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--freeze",action="store_true")
    args = ap.parse_args()
    hashes = inputs()
    if not args.freeze:
        assert hashes == read(EXP/"inputs-sha256.json")
    result,n,index,manifest = prove()
    assert hashes == inputs()
    install(result,n,index,manifest,args.freeze)
    if args.freeze:
        assert not (EXP/"proof.json").exists()
        (EXP/"proof.json").write_bytes(encoded(result))
        (EXP/"inputs-sha256.json").write_bytes(encoded(hashes))
    else:
        assert result == read(EXP/"proof.json")
    print(json.dumps({k:result[k] for k in ("accepted_count","indexed_bytes","full_native_bytes")}),flush=True)


if __name__ == "__main__":
    main()
