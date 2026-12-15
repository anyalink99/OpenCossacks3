"""End-to-end DCC32 + strict CMW evidence verifier and merge-free data_layer builder
for cmw-data-layer-wave3-20261215 (17 classes, +68 B vmtInstanceSize).

Usage:
    python decomp/experiments/cmw-data-layer-wave3-20261215/verify.py           # build & verify
    python decomp/experiments/cmw-data-layer-wave3-20261215/verify.py --check   # verify existing proof + layer
"""
from __future__ import annotations

import argparse
import hashlib
import json
import re
import struct
import sys
import tempfile
import time
from collections import defaultdict
from pathlib import Path

EXP_DIR = Path(__file__).resolve().parent
REPO = EXP_DIR.parents[2]
BASE_CMW = REPO / "decomp" / "experiments" / "class-metadata-witness-202-20261214"
LAYER_PATH = REPO / "decomp" / "recovered" / "project-manifest" / "data-layers" / "cmw-data-layer-wave3-20261215.json"
PROOF_PATH = EXP_DIR / "proof.json"
DECL_DIR = EXP_DIR / "declarations"
DECL_JSON = EXP_DIR / "declarations.json"

BINARY_SHA256 = "1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"
CLAIM_ID = "1c7ca641-32b7-40e4-98cc-e8a5408d8205"

# Exact 17 claimed target classes (strictly inside claim 1c7ca641; zero overlap with other actors)
TARGET_CLASSES = [
    ("OSWSpaceText", "TOSWSpaceText", 0x0053E96C, 0x0053E944, 0x100),
    ("OSWSpaceText", "TOSWSpaceText2D", 0x0053EABC, 0x0053EA94, 0x100),
    ("XStateMachine", "TXDWSState", 0x00862630, 0x00862608, 0x030),
    ("OSWFileObj", "TOBJFGVertexNormalTexIndexList", 0x00558BD8, 0x00558BB0, 0x040),
    ("x64_Library", "TX64_Mnemonic", 0x00522018, 0x00521FF0, 0x01C),
    ("XAir", "TXAir", 0x0058E72C, 0x0058E704, 0x05C),
    ("XLanPublicServer", "TXLanPublicServerClient", 0x005B32C0, 0x005B3298, 0x040),
    ("XWorld", "TXWorld", 0x007D7108, 0x007D70E0, 0x06C),
    ("XSpacePartition", "TXSpaceChild", 0x0081ECA4, 0x0081EC7C, 0x080),
    ("XTerrainBorders", "TXTerrainBorders", 0x00778304, 0x007782DC, 0x160),
    ("XCliff", "TXCliffBlock", 0x0084E308, 0x0084E2E0, 0x10C),
    ("XCamera", "TXCameraList", 0x007A50E8, 0x007A50C0, 0x120),
    ("XShadowMap", "TXShadowMap", 0x0081B028, 0x0081B000, 0x1B0),
    ("OSWAnimatedSprite", "TOSWAnimatedSprite", 0x007EBF50, 0x007EBF28, 0x1DC),
    ("XCamera", "TXCamera", 0x007A4FA4, 0x007A4F7C, 0x3D4),
    ("XGroup", "TXGroup", 0x007AF634, 0x007AF60C, 0x1B0),
    ("XGameObjectsGrid", "TXGameObjectsGrid", 0x007C03E0, 0x007C03B8, 0x064),
]

# Non-declared stubs placed in unit .pas solely for published PropType resolution (excluded from declarations.json)
ALLOWED_UNDECLARED_STUBS = {"TXLightShader", "TSpriteAnimation"}


def sha256_bytes(b: bytes) -> str:
    return hashlib.sha256(b).hexdigest()


def run_verify(check_only: bool) -> dict:
    t0 = time.perf_counter()

    sys.path.insert(0, str(BASE_CMW))
    sys.path.insert(0, str(REPO / "decomp" / "toolchain" / "c3"))
    import witness as W
    import evidence as EV
    import discover as D
    import cmw_fast_evidence as FAST
    import git_merkle_anchor as GMA
    import data_layers as DL

    # 1. Load baseline image + anchor
    blob = (REPO / "decomp" / "game" / "cossacks.exe").read_bytes()
    actual_sha = sha256_bytes(blob)
    if actual_sha != BINARY_SHA256:
        raise RuntimeError(f"Baseline SHA mismatch: {actual_sha} != {BINARY_SHA256}")

    anchor = json.loads((REPO / "recovery" / "anchor.json").read_text(encoding="utf-8"))
    _, base_avail = GMA.load_anchor_state(anchor)

    # 2. Load & pin declarations.json
    base_decl_path = "decomp/experiments/class-metadata-witness-202-20261214/declarations.json"
    base_decl_sha = sha256_bytes((REPO / base_decl_path).read_bytes())

    decl_rel_dir = "decomp/experiments/cmw-data-layer-wave3-20261215/declarations/"
    decl = json.loads(DECL_JSON.read_text(encoding="utf-8"))

    # Pin all .pas files inside our own declarations/ directory
    pas_files = sorted(DECL_DIR.glob("*.pas"))
    new_files_map = {}
    for p in pas_files:
        new_files_map[decl_rel_dir + p.name] = sha256_bytes(p.read_bytes())
    if not check_only:
        decl["files"] = new_files_map
        DECL_JSON.write_bytes((json.dumps(decl, indent=2) + "\n").encode("utf-8"))
    else:
        if decl.get("files") != new_files_map:
            raise RuntimeError("declarations.json files pin mismatch in --check mode")

    decl_json_rel = "decomp/experiments/cmw-data-layer-wave3-20261215/declarations.json"

    def read_fn(p: str) -> bytes:
        p_norm = p.replace("\\", "/")
        return (REPO / p_norm).read_bytes()

    manifest = json.loads((REPO / "decomp" / "recovered" / "project.json").read_bytes())
    native = W.Image(blob)
    native.typeinfo_cells_cache = native.typeinfo_cells()
    meta = json.loads((REPO / "decomp" / "reference" / "delphi_metadata.json").read_bytes())
    idr_text = (REPO / "derived" / "cossacks_idr.map").read_text(encoding="latin1")

    # 3. Run strict cmw_fast_evidence.declared_fields_delta against pinned CMW-202 baseline
    t_ev = time.perf_counter()
    items_checked, skipped, checked_cls = FAST.declared_fields_delta(
        EV, read_fn, native, decl, meta, idr_text, base_decl_path, base_decl_sha
    )
    ev_seconds = round(time.perf_counter() - t_ev, 3)
    print(f"[evidence] declared_fields_delta PASS in {ev_seconds}s "
          f"(items_checked={items_checked}, skipped={skipped}, checked_classes={checked_cls})")

    # 4. Run declared_methods + virtual_placeholders on all changed/new .pas files
    v2_deps = {int(s["dep"], 16) for c in decl["classes"] for s in c.get("virtual_slots", [])}
    base_hashes = {p.name: sha256_bytes(p.read_bytes()) for p in (BASE_CMW / "declarations").glob("*.pas")}
    changed_pas = []
    for p in pas_files:
        if base_hashes.get(p.name) != new_files_map[decl_rel_dir + p.name]:
            changed_pas.append(p.name)
            txt = p.read_text(encoding="latin1")
            EV.declared_methods(txt)
            W.require(EV.virtual_placeholders(txt) <= v2_deps, f"V2 placeholder mismatch in {p.name}")
    print(f"[evidence] declared_methods + virtual_placeholders PASS on {len(changed_pas)} new/modified .pas units")

    # 5. Real pinned DCC32.EXE compilation of the FULL declarations group + discover.compare() + natural()
    t_dcc = time.perf_counter()
    D.ACCEPTED = EV.ledger(read_fn)
    D.NAMES = EV.accepted_names(manifest)
    D.SIB_DECL = decl
    byvmt = {c["vmt"]: c for c in meta["classes"] if native.u32(c["vmt"] - 76) == c["vmt"]}
    by_chain = defaultdict(list)
    for v in byvmt:
        by_chain[native.chain(v)].append(v)
    nunits = D.native_units(meta, idr_text, native)
    D.DECLARED = {c["cls"] for c in decl["classes"]}
    D.DECLARED_ENUMS = {e["name"] for e in decl.get("enums", [])}
    D.INTF_CLASSES = {c["cls"] for c in decl["classes"] if c.get("interfaces")}
    D.V2_CLASSES = {c["cls"]: c for c in decl["classes"] if c.get("virtual_slots")}

    with FAST.accelerated(EV):
        decl_units = D.b3_state(native, meta, byvmt, nunits, idr_text)

    group_files = []
    provenance = {}
    for u in decl["accepted_units"]:
        group_files.append(u["path"])
        provenance[u["path"]] = dict(kind="accepted-layer", pin=u["pin"])
    for p in pas_files:
        rp = decl_rel_dir + p.name
        group_files.append(rp)
        provenance[rp] = dict(kind="declared", pin=decl_json_rel)

    decl_group = dict(
        layer=decl_rel_dir.rstrip("/"),
        units=[Path(f).stem for f in group_files],
        files=group_files,
        unit_dirs={},
        declarations=group_files,
        provenance=provenance,
        compiler="decomp/recovered/tools/Delphi7/bin/DCC32.EXE",
        library="decomp/recovered/tools/Delphi7/lib",
    )
    D.GROUPS = {"declarations": decl_group}

    names_set = {c["name"] for c in meta["classes"]}
    enum_names = {n for (k, n), tis in native.typeinfo_cells_cache.items() if k == 3 and len(tis) == 1}
    refs, infos = [], []
    paths_by_stem = {Path(f).stem.lower(): f for f in group_files}
    for unit in decl_group["units"]:
        path = paths_by_stem[unit.lower()]
        text = D.strip(read_fn(path).decode("latin1"))
        m = re.search(r"^\s*implementation\b", text, re.I | re.M)
        head = text[:m.start()] if m else text
        for d in D.DECL.finditer(head):
            if d.group(2) is None and d.group("tail").strip().startswith(";"):
                continue
            if d.group(1) in names_set and (unit, d.group(1)) not in refs:
                refs.append((unit, d.group(1)))
        for e in D.ENUM.finditer(head):
            if e.group(1) in enum_names and (unit, e.group(1)) not in infos:
                infos.append((unit, e.group(1)))

    lines = [
        "library ClassWitness;",
        "uses " + ", ".join(decl_group["units"]) + ";",
        f"var Refs: array[0..{len(refs) - 1}] of TClass;",
        f"var Infos: array[0..{len(infos) - 1}] of Pointer;",
        "procedure Keep;",
        "begin",
    ]
    lines += [f"  Refs[{i}] := {u}.{c};" for i, (u, c) in enumerate(refs)]
    lines += [f"  Infos[{i}] := TypeInfo({u}.{c});" for i, (u, c) in enumerate(infos)]
    lines += ["end;", "exports Keep;", "begin", "end."]
    dpr_bytes = ("\n".join(lines) + "\n").encode("ascii")

    entry = dict(
        layer=decl_group["layer"],
        files=decl_group["files"],
        unit_dirs={},
        declarations=decl_group["declarations"],
        provenance=decl_group["provenance"],
        dpr="witness/declarations.dpr",
        compiler=decl_group["compiler"],
        library=decl_group["library"],
    )
    spec = dict(
        compiler="decomp/recovered/tools/Delphi7/bin/DCC32.EXE",
        library="decomp/recovered/tools/Delphi7/lib",
        groups={"declarations": entry},
    )

    def compile_reader(p: str) -> bytes:
        if p == W.EXP + entry["dpr"]:
            return dpr_bytes
        return read_fn(p)

    image = W.compile_group(compile_reader, spec, "declarations")
    dll_bytes = image.data
    dcc_seconds = round(time.perf_counter() - t_dcc, 3)

    # Compute unnatural classes using read_fn
    libclasses = D.library_classes()
    unnatural = set()
    kinds_map = {Path(p).stem.lower(): (p, decl_group["provenance"][p]["kind"]) for p in decl_group["declarations"]}
    for vmt, name in image.vmts().items():
        mod = image.module(vmt)
        if not mod or mod.lower() not in kinds_map:
            continue
        p = kinds_map[mod.lower()][0]
        txt = D.strip(read_fn(p).decode("latin1"))
        fork_ok = D.b3_allowed(name, mod) or D.b3_dup_allowed(name, mod)
        if (name in libclasses and not fork_ok) or not D.natural(D.class_body(txt, name)):
            unnatural.add(f"{mod}.{name}")

    target_keys = {f"{u}.{c}" for u, c, _, _, _ in TARGET_CLASSES}
    bad_natural = sorted(target_keys & unnatural)
    if bad_natural:
        raise RuntimeError(f"Target classes failed discover.natural(): {bad_natural}")

    kinds = defaultdict(lambda: None, {Path(p).stem.lower(): v["kind"] for p, v in decl_group["provenance"].items()})
    rows = D.compare(native, by_chain, decl_units, image, "declarations", unnatural, kinds)
    wvmts = W.classes_of(image)

    # Check ALL witnessed classes/enums for any bad/fork row (exact discover.py rule: binding is None and not ok)
    all_bad = defaultdict(list)
    for r in rows:
        if r["fork"] or (r["binding"] is None and not r["ok"]):
            all_bad[r["cls"]].append((r["role"], r["ok"], r["fork"]))

    unexpected_bad = {
        k: v for k, v in all_bad.items()
        if k.split(".", 1)[-1] not in ALLOWED_UNDECLARED_STUBS
    }
    if unexpected_bad:
        raise RuntimeError(f"Unexpected BAD/FORK items in DCC32 witness compare: {list(unexpected_bad.keys())[:20]}")

    witnessed_items = len({r["cls"] for r in rows})
    print(f"[dcc32] ClassWitness.dll ({len(dll_bytes)} B) + discover.compare() PASS in {dcc_seconds}s "
          f"(witnessed_items={witnessed_items}, bad={len(all_bad)} [stubs only], unnatural={len(unnatural)})")

    # 6. Build exact 17 writes (68 B vmtInstanceSize) strictly from compiled ClassWitness.dll + verified baseline
    rows_by_cls = defaultdict(list)
    for r in rows:
        rows_by_cls[r["cls"]].append(r)

    writes = []
    class_records = []
    for unit_name, cls_name, vmt_va, is_va, expected_sz in TARGET_CLASSES:
        key = f"{unit_name}.{cls_name}"
        krows = rows_by_cls.get(key, [])
        if not krows:
            raise RuntimeError(f"Target {key} missing from discover.compare() rows!")
        bad_rows = [r for r in krows if not r["ok"] or r["fork"]]
        if bad_rows:
            raise RuntimeError(f"{key}: non-ok/fork compare rows: {bad_rows[:5]}")

        if key not in wvmts:
            raise RuntimeError(f"Target {key} missing from compiled ClassWitness.dll!")
        wv = wvmts[key]
        compiled_is = image.u32(wv - 40)
        native_is = native.u32(is_va)
        if compiled_is != expected_sz or native_is != expected_sz:
            raise RuntimeError(
                f"{key}: compiled vmtInstanceSize 0x{compiled_is:X} vs native 0x{native_is:X} vs expected 0x{expected_sz:X}"
            )
        nv = next(r["vmt"] for r in krows)
        if nv != vmt_va:
            raise RuntimeError(f"{key}: matched vmt 0x{nv:X} != expected 0x{vmt_va:X}")

        why_props = EV.properties(native, image, nv, wv, "declared", D.ACCEPTED, D.NAMES)
        if why_props is not None:
            raise RuntimeError(f"{key}: evidence.properties failed: {why_props}")

        file_off = native.off(is_va)
        if file_off is None:
            raise RuntimeError(f"{key}: cannot map is_va 0x{is_va:X} to file_offset")

        # Verify unowned in recovery/anchor.json
        for off in range(file_off, file_off + 4):
            if base_avail[off] != 0:
                raise RuntimeError(f"{key}: byte at file_offset {off} (VA 0x{is_va + (off - file_off):X}) already owned in anchor (avail={base_avail[off]})")

        emitted = struct.pack("<I", compiled_is)
        baseline_slice = blob[file_off:file_off + 4]
        if emitted != baseline_slice:
            raise RuntimeError(f"{key}: emitted {emitted.hex()} != baseline {baseline_slice.hex()}")

        writes.append({
            "va": is_va,
            "file_offset": file_off,
            "size": 4,
            "bytes_hex": emitted.hex(),
            "baseline_sha256": sha256_bytes(baseline_slice),
            "symbol": f"{unit_name}.{cls_name}.vmtInstanceSize",
            "role": "class_metadata_vmt_instance_size",
        })
        class_records.append({
            "unit": unit_name,
            "cls": cls_name,
            "vmt": f"0x{vmt_va:08x}",
            "is_va": f"0x{is_va:08x}",
            "file_offset": file_off,
            "instance_size": compiled_is,
            "bytes_hex": emitted.hex(),
            "compare_rows_ok": len(krows),
        })

    writes.sort(key=lambda w: w["file_offset"])
    total_bytes = sum(w["size"] for w in writes)
    assert total_bytes == 68 and len(writes) == 17

    # 7. Poisoned-opaque replay check via data_layers.py
    layer_inputs = {
        "decomp/experiments/cmw-data-layer-wave3-20261215/declarations.json": sha256_bytes(DECL_JSON.read_bytes()),
        "decomp/experiments/cmw-data-layer-wave3-20261215/verify.py": sha256_bytes(Path(__file__).read_bytes()),
    }
    proof_obj = {
        "schema": 1,
        "name": "cmw-data-layer-wave3-20261215",
        "claim_id": CLAIM_ID,
        "binary_sha256": BINARY_SHA256,
        "base_declarations": base_decl_path,
        "base_declarations_sha256": base_decl_sha,
        "dcc32_dll_bytes": len(dll_bytes),
        "evidence_items_checked": items_checked,
        "evidence_items_skipped": skipped,
        "evidence_checked_classes": checked_cls,
        "changed_pas_units": changed_pas,
        "witnessed_items_count": witnessed_items,
        "witness_bad_stubs_only": sorted(all_bad.keys()),
        "witness_fork_count": 0,
        "total_classes": len(class_records),
        "total_bytes": total_bytes,
        "classes": class_records,
    }
    proof_bytes = (json.dumps(proof_obj, indent=2) + "\n").encode("utf-8")

    if not check_only:
        PROOF_PATH.write_bytes(proof_bytes)
    else:
        if not PROOF_PATH.exists() or PROOF_PATH.read_bytes() != proof_bytes:
            raise RuntimeError("proof.json mismatch in --check mode")

    layer_inputs["decomp/experiments/cmw-data-layer-wave3-20261215/proof.json"] = sha256_bytes(proof_bytes)
    layer_obj = {
        "schema": 1,
        "name": "cmw-data-layer-wave3-20261215",
        "route": "class-metadata-witness",
        "evidence": "decomp/experiments/cmw-data-layer-wave3-20261215/proof.json",
        "binary_sha256": BINARY_SHA256,
        "inputs_sha256": layer_inputs,
        "writes": writes,
    }
    layer_bytes = (json.dumps(layer_obj, indent=2) + "\n").encode("utf-8")

    if not check_only:
        LAYER_PATH.parent.mkdir(parents=True, exist_ok=True)
        LAYER_PATH.write_bytes(layer_bytes)
    else:
        if not LAYER_PATH.exists() or LAYER_PATH.read_bytes() != layer_bytes:
            raise RuntimeError("data-layer JSON mismatch in --check mode")

    # Verify via data_layers.verify_and_apply with poisoned_replay=True
    DL.validate_layer_schema(layer_obj)
    rebuilt_img, replay_report = DL.verify_and_apply(
        blob, [layer_obj], blob, read=read_fn, poisoned_replay=True
    )
    replay_sha = sha256_bytes(rebuilt_img)
    if replay_sha != BINARY_SHA256:
        raise RuntimeError(f"Poisoned replay SHA mismatch: {replay_sha}")

    elapsed = round(time.perf_counter() - t0, 3)
    print(f"[PASS] cmw-data-layer-wave3-20261215: {len(writes)} classes, +{total_bytes} B, "
          f"poisoned_replay={replay_sha[:16]}..., elapsed={elapsed}s")
    return proof_obj


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true", help="Verify existing proof.json and data-layer JSON without writing")
    args = ap.parse_args()
    run_verify(check_only=args.check)


if __name__ == "__main__":
    main()
