"""End-to-end pinned DCC32.EXE verifier and merge-free data_layer builder
for wave4-cmw-part4-20261215 (Terrain/Map/HeightField/Space:
19 classes vmtInstanceSize = 76 B + 7 InitTable spans = 112 B -> 188 B total).

Usage:
    python decomp/experiments/wave4-cmw-part4-20261215/verify.py           # build & verify
    python decomp/experiments/wave4-cmw-part4-20261215/verify.py --check   # verify existing proof + layer
"""
from __future__ import annotations

import argparse
import hashlib
import json
import shutil
import struct
import subprocess
import sys
import tempfile
import time
from pathlib import Path

EXP_DIR = Path(__file__).resolve().parent
REPO = EXP_DIR.parents[2]
DECL_DIR = EXP_DIR / "declarations"
DPR_PATH = EXP_DIR / "Wave4Part4.dpr"
PROOF_PATH = EXP_DIR / "proof.json"
LAYER_NAME = "wave4-cmw-part4-20261215"
LAYER_PATH = REPO / "decomp" / "recovered" / "project-manifest" / "data-layers" / f"{LAYER_NAME}.json"
DCC32 = REPO / "decomp" / "recovered" / "tools" / "Delphi7" / "bin" / "DCC32.EXE"
DLIB = REPO / "decomp" / "recovered" / "tools" / "Delphi7" / "lib"

BINARY_SHA256 = "1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"

# Base ancestor classes verified for exact vmtInstanceSize parity before target checks
BASE_CLASSES = [
    ("TPersistentObject", 0x008),
    ("TPersistentObjectList", 0x01C),
    ("TOSWBaseSceneObject", 0x0A0),
    ("TOSWCustomSceneObject", 0x0A8),
    ("TOSWImmaterialSceneObject", 0x0A8),
    ("TOSWCameraInvariantObject", 0x0AC),
    ("TOSWSceneObject", 0x0A8),
    ("TOSWBaseMesh", 0x0DC),
    ("TOSWSprite", 0x17C),
    ("TOSWDummyCube", 0x0C8),
    ("TOSWProxyObject", 0x0AC),
]

# Exact 19 target classes from cmw_part4.json: (unit, cls, vmt_va, is_va, file_offset, instance_size)
TARGET_CLASSES = [
    ("XCover", "TXCoverMesh", 0x00574438, 0x00574410, 1521680, 308),
    ("XSkyDome", "TXSkyDome", 0x0058BE3C, 0x0058BE14, 1618452, 236),
    ("XClouds", "TXCloudsBlock", 0x0058FB68, 0x0058FB40, 1634112, 1900),
    ("XMapGenerator", "TXMapGenerator", 0x0071C78C, 0x0071C764, 3259236, 196),
    ("XMapCover", "TXClimaticZoneItem", 0x0072F04C, 0x0072F024, 3335204, 52),
    ("XMiniMap", "TXMiniMap", 0x00771698, 0x00771670, 3607152, 592),
    ("XWorldViewer", "TXWorldViewer", 0x007765A0, 0x00776578, 3627384, 220),
    ("XHorizonRender", "TXHorizonRender", 0x007776D8, 0x007776B0, 3631792, 288),
    ("XTopology", "TXTopZone", 0x007D9DE8, 0x007D9DC0, 4035008, 100),
    ("XDecal", "TXDecal", 0x00809788, 0x00809760, 4229984, 344),
    ("XDecal", "TXDecalItem", 0x00809BC0, 0x00809B98, 4231064, 20),
    ("XDecal", "TXDecalCollection", 0x00809CB0, 0x00809C88, 4231304, 40),
    ("XTerrain", "TXTerrain", 0x0080CB8C, 0x0080CB64, 4243300, 240),
    ("XHeightField", "TXHeightFieldCacheInfo", 0x0081243C, 0x00812414, 4266004, 460),
    ("XHeightField", "TXHeightField", 0x008126AC, 0x00812684, 4266628, 420),
    ("XSpacePartition", "TXSpaceSector", 0x0081ED00, 0x0081ECD8, 4317400, 96),
    ("XSpacePartition", "TXSpacePartition", 0x0081EE2C, 0x0081EE04, 4317700, 480),
    ("XCliff", "TXCliffProxy", 0x0084E9E4, 0x0084E9BC, 4513212, 176),
    ("XCliff", "TXWaterProxy", 0x0084EB18, 0x0084EAF0, 4513520, 184),
]

# Exact 7 InitTable spans (112 B) from cmw_part4.json:
# (unit, cls, span_va, span_file_offset, span_size, start_field_idx, field_count)
TARGET_INIT_SPANS = [
    ("XClouds", "TXCloudsBlock", 0x0058FC32, 1634354, 8, 2, 1),
    ("XMapGenerator", "TXMapGenerator", 0x0071C7B6, 3259318, 24, 4, 3),
    ("XMapGenerator", "TXMapGenerator", 0x0071C7FE, 3259390, 24, 13, 3),
    ("XTopology", "TXTopZone", 0x007D9DF2, 4035058, 16, 0, 2),
    ("XHeightField", "TXHeightFieldCacheInfo", 0x00812446, 4266054, 8, 0, 1),
    ("XHeightField", "TXHeightField", 0x00812766, 4266854, 24, 0, 3),
    ("XSpacePartition", "TXSpacePartition", 0x0081EEE6, 4317926, 8, 0, 1),
]


def sha256_bytes(b: bytes) -> str:
    return hashlib.sha256(b).hexdigest()


def parse_typeinfo(img, ti_va: int) -> dict:
    off = img.off(ti_va)
    if off is None:
        raise RuntimeError(f"Unmappable TypeInfo VA 0x{ti_va:08X}")
    b = img.data
    kind = b[off]
    nlen = b[off + 1]
    name = b[off + 2:off + 2 + nlen].decode("latin1", errors="replace")
    info = {"kind": kind, "name": name}
    pos = off + 2 + nlen
    if kind == 17:  # tkDynArray
        el_size, el_ti_pp, var_type = struct.unpack_from("<III", b, pos)
        info["el_size"] = el_size
        info["var_type"] = var_type
        info["el_type"] = parse_typeinfo(img, img.u32(el_ti_pp)) if el_ti_pp else None
    elif kind == 13:  # tkArray
        tot_sz, el_cnt, el_ti_pp = struct.unpack_from("<III", b, pos)
        info["tot_size"] = tot_sz
        info["el_count"] = el_cnt
        info["el_type"] = parse_typeinfo(img, img.u32(el_ti_pp)) if el_ti_pp else None
    elif kind == 14:  # tkRecord
        rsz, rcnt = struct.unpack_from("<II", b, pos)
        info["rec_size"] = rsz
        fields = []
        for k in range(rcnt):
            rpp, roff = struct.unpack_from("<II", b, pos + 8 + k * 8)
            fields.append((roff, parse_typeinfo(img, img.u32(rpp))))
        info["fields"] = fields
    return info


def shape_sig(ti: dict):
    k = ti["kind"]
    if k == 10:  # tkLString
        return ("String",)
    if k == 17:  # tkDynArray
        return ("DynArray", ti["el_size"], ti["var_type"], shape_sig(ti["el_type"]) if ti["el_type"] else None)
    if k == 13:  # tkArray
        return ("Array", ti["tot_size"], ti["el_count"], shape_sig(ti["el_type"]) if ti["el_type"] else None)
    if k == 14:  # tkRecord
        return ("Record", ti["rec_size"], tuple((o, shape_sig(ft)) for o, ft in ti["fields"]))
    return (k, ti["name"])


def parse_inittable(img, vmt_va: int) -> tuple[int, int, list[dict]]:
    init_va = img.u32(vmt_va - 64)
    if init_va == 0:
        return 0, 0, []
    off = img.off(init_va)
    if off is None:
        raise RuntimeError(f"Unmappable vmtInitTable VA 0x{init_va:08X}")
    b = img.data
    nlen = b[off + 1]
    fields_va = init_va + 2 + nlen + 8
    _t_sz, fcnt = struct.unpack_from("<II", b, off + 2 + nlen)
    fstart = off + 2 + nlen + 8
    entries = []
    for i in range(fcnt):
        ti_pp, foff = struct.unpack_from("<II", b, fstart + i * 8)
        ti_va = img.u32(ti_pp)
        ti_info = parse_typeinfo(img, ti_va)
        entries.append({
            "index": i,
            "entry_va": fields_va + i * 8,
            "entry_file_offset": fstart + i * 8,
            "ti_pp": ti_pp,
            "ti_va": ti_va,
            "field_offset": foff,
            "shape": shape_sig(ti_info),
            "type_kind": ti_info["kind"],
            "type_name": ti_info["name"],
        })
    return init_va, fields_va, entries


def check_pure_lf(path: Path) -> None:
    raw = path.read_bytes()
    if b"\r" in raw:
        raise RuntimeError(f"CRLF/CR detected in {path}")


def run_verify(check_only: bool) -> dict:
    t0 = time.perf_counter()

    sys.path.insert(0, str(REPO / "decomp" / "experiments" / "class-metadata-witness-202-20261214"))
    sys.path.insert(0, str(REPO / "decomp" / "toolchain" / "c3"))
    import witness as W
    import git_merkle_anchor as GMA
    import data_layers as DL

    # 0. Verify pure LF across all owned text files
    pas_files = sorted(DECL_DIR.glob("*.pas"))
    for p in pas_files + [DPR_PATH, Path(__file__)]:
        check_pure_lf(p)

    # 1. Load baseline image, PE relocs, and recovery/anchor.json
    blob = (REPO / "decomp" / "game" / "cossacks.exe").read_bytes()
    actual_sha = sha256_bytes(blob)
    if actual_sha != BINARY_SHA256:
        raise RuntimeError(f"Baseline SHA mismatch: {actual_sha} != {BINARY_SHA256}")

    native = W.Image(blob)
    pe_relocs = DL.parse_pe_relocs(blob)

    anchor = json.loads((REPO / "recovery" / "anchor.json").read_text(encoding="utf-8"))
    _, base_avail = GMA.load_anchor_state(anchor)

    # Collect occupied ranges from all other existing data-layers/*.json
    occupied_ranges: list[tuple[int, int]] = []
    other_layer_names: list[str] = []
    dl_dir = LAYER_PATH.parent
    if dl_dir.exists():
        for lp in sorted(dl_dir.glob("*.json")):
            if lp.name == LAYER_PATH.name:
                continue
            other = json.loads(lp.read_bytes())
            other_layer_names.append(other["name"])
            for w in other.get("writes", []):
                occupied_ranges.append((w["file_offset"], w["file_offset"] + w["size"]))

    # 2. Real pinned DCC32.EXE compilation (-B -GD) of Wave4Part4.dpr
    t_dcc = time.perf_counter()
    with tempfile.TemporaryDirectory() as td:
        tdp = Path(td)
        shutil.copytree(DECL_DIR, tdp / "declarations")
        shutil.copy2(DPR_PATH, tdp / "Wave4Part4.dpr")
        cmd = [
            str(DCC32),
            "-B",
            "-GD",
            f"-U{DLIB}",
            f"-I{tdp / 'declarations'}",
            "Wave4Part4.dpr",
        ]
        res = subprocess.run(cmd, cwd=td, capture_output=True, text=True)
        if res.returncode != 0:
            raise RuntimeError(f"DCC32 failed (rc={res.returncode}):\n{res.stdout}\n{res.stderr}")
        dll_bytes = (tdp / "Wave4Part4.dll").read_bytes()
        map_bytes = (tdp / "Wave4Part4.map").read_bytes()
    dcc_seconds = round(time.perf_counter() - t_dcc, 3)

    compiled = W.Image(dll_bytes)
    compiled_vmts: dict[str, int] = {}
    for vmt, name in compiled.vmts().items():
        if name in compiled_vmts:
            raise RuntimeError(f"Duplicate compiled class name in Wave4Part4.dll: {name}")
        compiled_vmts[name] = vmt

    # 3. Verify all 11 base ancestor class sizes
    base_records = []
    for bname, exp_sz in BASE_CLASSES:
        if bname not in compiled_vmts:
            raise RuntimeError(f"Base class {bname} missing from compiled Wave4Part4.dll")
        csz = compiled.u32(compiled_vmts[bname] - 40)
        if csz != exp_sz:
            raise RuntimeError(f"Base class {bname}: compiled size 0x{csz:X} != expected 0x{exp_sz:X}")
        base_records.append({"cls": bname, "instance_size": csz})

    # 4. Verify all 19 target classes (vmtInstanceSize + complete InitTable parity)
    writes: list[dict] = []
    class_records: list[dict] = []
    compiled_inits_by_cls: dict[str, list[dict]] = {}
    native_inits_by_cls: dict[str, list[dict]] = {}

    for unit_name, cls_name, vmt_va, is_va, expected_off, expected_sz in TARGET_CLASSES:
        if cls_name not in compiled_vmts:
            raise RuntimeError(f"Target class {unit_name}.{cls_name} missing from Wave4Part4.dll")
        cvmt = compiled_vmts[cls_name]
        compiled_is = compiled.u32(cvmt - 40)
        native_is = native.u32(is_va)
        if is_va != vmt_va - 40:
            raise RuntimeError(f"{cls_name}: is_va 0x{is_va:X} != vmt_va - 40 (0x{vmt_va - 40:X})")
        if compiled_is != expected_sz or native_is != expected_sz:
            raise RuntimeError(
                f"{cls_name}: compiled 0x{compiled_is:X} vs native 0x{native_is:X} vs expected 0x{expected_sz:X}"
            )
        file_off = native.off(is_va)
        if file_off != expected_off:
            raise RuntimeError(f"{cls_name}: mapped offset {file_off} != expected {expected_off}")

        # Verify complete InitTable parity (count, offsets, recursive TypeInfo shape)
        _, _, c_entries = parse_inittable(compiled, cvmt)
        n_init_va, _, n_entries = parse_inittable(native, vmt_va)
        c_sigs = [(e["field_offset"], e["shape"]) for e in c_entries]
        n_sigs = [(e["field_offset"], e["shape"]) for e in n_entries]
        if c_sigs != n_sigs:
            raise RuntimeError(f"{cls_name}: InitTable mismatch!\n  compiled={c_sigs}\n  native={n_sigs}")
        compiled_inits_by_cls[cls_name] = c_entries
        native_inits_by_cls[cls_name] = n_entries

        # Verify unowned in recovery/anchor.json
        for o in range(file_off, file_off + 4):
            if base_avail[o] != 0:
                raise RuntimeError(f"{cls_name}: byte at file_offset {o} already owned in anchor (avail={base_avail[o]})")

        emitted = struct.pack("<I", compiled_is)
        baseline_slice = blob[file_off:file_off + 4]
        if emitted != baseline_slice:
            raise RuntimeError(f"{cls_name}: emitted {emitted.hex()} != baseline {baseline_slice.hex()}")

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
            "init_table_va": f"0x{n_init_va:08x}" if n_init_va else None,
            "init_table_fields": len(n_entries),
        })

    # 5. Verify all 7 InitTable code_other spans (112 B = 14 entries * 8 B)
    init_span_records: list[dict] = []
    for unit_name, cls_name, span_va, span_off, span_sz, start_idx, count in TARGET_INIT_SPANS:
        if span_sz != count * 8:
            raise RuntimeError(f"{cls_name}: span_sz {span_sz} != count*8 ({count * 8})")
        c_entries = compiled_inits_by_cls[cls_name]
        n_entries = native_inits_by_cls[cls_name]
        span_entries_proof = []
        for k in range(count):
            idx = start_idx + k
            ce = c_entries[idx]
            ne = n_entries[idx]
            exp_va = span_va + k * 8
            exp_off = span_off + k * 8
            if ne["entry_va"] != exp_va or ne["entry_file_offset"] != exp_off:
                raise RuntimeError(
                    f"{cls_name}.InitTable[{idx}]: VA/off mismatch 0x{ne['entry_va']:X}/{ne['entry_file_offset']} "
                    f"!= 0x{exp_va:X}/{exp_off}"
                )
            if ce["field_offset"] != ne["field_offset"] or ce["shape"] != ne["shape"]:
                raise RuntimeError(f"{cls_name}.InitTable[{idx}]: compiled entry != native entry")

            # Verify PE HIGHLOW relocation on ti_pp pointer
            ti_pp = ne["ti_pp"]
            if exp_va not in pe_relocs:
                raise RuntimeError(f"{cls_name}.InitTable[{idx}]: missing PE HIGHLOW reloc at 0x{exp_va:08X}")
            if (exp_va + 4) in pe_relocs:
                raise RuntimeError(f"{cls_name}.InitTable[{idx}]: unexpected PE reloc on offset at 0x{exp_va + 4:08X}")

            # Verify unowned in recovery/anchor.json
            for o in range(exp_off, exp_off + 8):
                if base_avail[o] != 0:
                    raise RuntimeError(
                        f"{cls_name}.InitTable[{idx}]: byte at file_offset {o} already owned in anchor"
                    )

            ptr_bytes = struct.pack("<I", ti_pp)
            off_bytes = struct.pack("<I", ce["field_offset"])
            base_ptr = blob[exp_off:exp_off + 4]
            base_off = blob[exp_off + 4:exp_off + 8]
            if ptr_bytes != base_ptr or off_bytes != base_off:
                raise RuntimeError(f"{cls_name}.InitTable[{idx}]: emitted bytes differ from baseline")

            writes.append({
                "va": exp_va,
                "file_offset": exp_off,
                "size": 4,
                "bytes_hex": ptr_bytes.hex(),
                "baseline_sha256": sha256_bytes(base_ptr),
                "symbol": f"{unit_name}.{cls_name}.InitTable[{idx}].TypeInfoPtr",
                "role": "class_metadata_init_table_typeinfo_ptr",
                "reloc_target_va": ti_pp,
            })
            writes.append({
                "va": exp_va + 4,
                "file_offset": exp_off + 4,
                "size": 4,
                "bytes_hex": off_bytes.hex(),
                "baseline_sha256": sha256_bytes(base_off),
                "symbol": f"{unit_name}.{cls_name}.InitTable[{idx}].FieldOffset",
                "role": "class_metadata_init_table_field_offset",
            })
            span_entries_proof.append({
                "field_index": idx,
                "entry_va": f"0x{exp_va:08x}",
                "file_offset": exp_off,
                "native_ti_pp": f"0x{ti_pp:08x}",
                "native_ti_va": f"0x{ne['ti_va']:08x}",
                "compiled_field_offset": ce["field_offset"],
                "type_kind": ce["type_kind"],
                "native_type_name": ne["type_name"],
                "pe_highlow_reloc_verified": True,
            })

        init_span_records.append({
            "unit": unit_name,
            "cls": cls_name,
            "span_va": f"0x{span_va:08x}",
            "file_offset": span_off,
            "size": span_sz,
            "entries": span_entries_proof,
        })

    writes.sort(key=lambda w: w["file_offset"])
    vmt_bytes = sum(w["size"] for w in writes if w["role"] == "class_metadata_vmt_instance_size")
    init_bytes = sum(w["size"] for w in writes if w["role"].startswith("class_metadata_init_table_"))
    total_bytes = sum(w["size"] for w in writes)
    if vmt_bytes != 76 or init_bytes != 112 or total_bytes != 188:
        raise RuntimeError(f"Byte count mismatch: vmt={vmt_bytes}, init={init_bytes}, total={total_bytes}")

    # 6. Pin all inputs and write/check proof.json + data-layer JSON (pure LF)
    exp_rel = f"decomp/experiments/{LAYER_NAME}"
    inputs_sha = {}
    for p in pas_files:
        inputs_sha[f"{exp_rel}/declarations/{p.name}"] = sha256_bytes(p.read_bytes())
    inputs_sha[f"{exp_rel}/Wave4Part4.dpr"] = sha256_bytes(DPR_PATH.read_bytes())
    inputs_sha[f"{exp_rel}/verify.py"] = sha256_bytes(Path(__file__).read_bytes())

    proof_obj = {
        "schema": 1,
        "name": LAYER_NAME,
        "binary_sha256": BINARY_SHA256,
        "compiler": "decomp/recovered/tools/Delphi7/bin/DCC32.EXE",
        "dcc32_flags": ["-B", "-GD"],
        "dcc32_dll_bytes": len(dll_bytes),
        "dcc32_map_bytes": len(map_bytes),
        "disjoint_checked_against_layers": other_layer_names,
        "base_classes": base_records,
        "total_classes": len(class_records),
        "vmt_instance_size_bytes": vmt_bytes,
        "total_init_spans": len(init_span_records),
        "init_table_bytes": init_bytes,
        "total_bytes": total_bytes,
        "classes": class_records,
        "init_spans": init_span_records,
    }
    proof_bytes = (json.dumps(proof_obj, indent=2) + "\n").encode("utf-8")
    assert b"\r" not in proof_bytes

    if not check_only:
        PROOF_PATH.write_bytes(proof_bytes)
    else:
        check_pure_lf(PROOF_PATH)
        if not PROOF_PATH.exists() or PROOF_PATH.read_bytes() != proof_bytes:
            raise RuntimeError("proof.json mismatch in --check mode")

    inputs_sha[f"{exp_rel}/proof.json"] = sha256_bytes(proof_bytes)
    layer_obj = {
        "schema": 1,
        "name": LAYER_NAME,
        "route": "class-metadata-witness",
        "evidence": f"{exp_rel}/proof.json",
        "binary_sha256": BINARY_SHA256,
        "inputs_sha256": inputs_sha,
        "writes": writes,
    }
    layer_bytes = (json.dumps(layer_obj, indent=2) + "\n").encode("utf-8")
    assert b"\r" not in layer_bytes

    if not check_only:
        LAYER_PATH.parent.mkdir(parents=True, exist_ok=True)
        LAYER_PATH.write_bytes(layer_bytes)
    else:
        check_pure_lf(LAYER_PATH)
        if not LAYER_PATH.exists() or LAYER_PATH.read_bytes() != layer_bytes:
            raise RuntimeError("data-layer JSON mismatch in --check mode")

    # 7. Validate schema + poisoned-opaque replay + strict disjointness via data_layers.py
    def read_fn(p: str) -> bytes:
        return (REPO / p.replace("\\", "/")).read_bytes()

    DL.validate_layer_schema(layer_obj)
    rebuilt_img, replay_report = DL.verify_and_apply(
        blob,
        [layer_obj],
        blob,
        read=read_fn,
        occupied_file_ranges=occupied_ranges,
        poisoned_replay=True,
    )
    if sha256_bytes(rebuilt_img) != BINARY_SHA256:
        raise RuntimeError("Poisoned replay SHA mismatch")

    elapsed = round(time.perf_counter() - t0, 3)
    print(
        f"[OK] {LAYER_NAME}: {len(class_records)} classes ({vmt_bytes} B) + "
        f"{len(init_span_records)} InitTable spans ({init_bytes} B) = {total_bytes} / 188 B PASS | "
        f"dcc32={dcc_seconds}s total={elapsed}s | poisoned_replay={replay_report['poisoned_replay']}"
    )
    return proof_obj


def main() -> None:
    parser = argparse.ArgumentParser(description=f"Verify {LAYER_NAME} (188 B)")
    parser.add_argument("--check", action="store_true", help="Verify existing proof.json and data-layer JSON")
    args = parser.parse_args()
    run_verify(check_only=args.check)


if __name__ == "__main__":
    main()
