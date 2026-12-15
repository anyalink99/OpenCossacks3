"""End-to-end DCC32 verifier and merge-free data_layer builder
for wave4-cmw-part3-20261215 (18 classes vmtInstanceSize = 72 B +
6 vmtClassName / alignment fill items = 88 B; total = 160 B).

Usage:
    python decomp/experiments/wave4-cmw-part3-20261215/verify.py           # build & verify
    python decomp/experiments/wave4-cmw-part3-20261215/verify.py --check   # verify existing proof + layer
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
BASE_CMW = REPO / "decomp" / "experiments" / "class-metadata-witness-202-20261214"
DATA_LAYERS_DIR = REPO / "decomp" / "recovered" / "project-manifest" / "data-layers"
LAYER_NAME = "wave4-cmw-part3-20261215"
LAYER_PATH = DATA_LAYERS_DIR / f"{LAYER_NAME}.json"
PROOF_PATH = EXP_DIR / "proof.json"
DECL_DIR = EXP_DIR / "declarations"
DPR_PATH = EXP_DIR / "Wave4Part3.dpr"
DCC32_REL = "decomp/recovered/tools/Delphi7/bin/DCC32.EXE"
LIB_REL = "decomp/recovered/tools/Delphi7/lib"

BINARY_SHA256 = "1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"

# Canonical Delphi 7 4-byte CODE alignment nop fill sequences
DELPHI_ALIGN_FILL = {
    0: b"",
    1: b"\x90",
    2: b"\x8b\xc0",
    3: b"\x8d\x40\x00",
}
DELPHI_ALIGN_DESC = {
    1: "1 B nop",
    2: "2 B mov eax, eax",
    3: "3 B lea eax, [eax+$00]",
}

# Exact 18 target classes from cmw_part3.json (72 B vmtInstanceSize)
# (unit_name, cls_name, vmt_va, is_va, file_offset, instance_size, parent_name, parent_size)
TARGET_CLASSES = [
    ("dsUnit", "TDSVariableInfo", 0x005191D0, 0x005191A8, 1148328, 52, "TObject", 4),
    ("dsDebugger", "TDSWatcher", 0x0051B654, 0x0051B62C, 1157676, 20, "TObject", 4),
    ("dsProgram", "TDSProgram", 0x0051CAFC, 0x0051CAD4, 1162964, 128, "TDSTypeCompileBase", 96),
    ("x64_Tokenizer", "TX64_Token", 0x0052145C, 0x00521434, 1181748, 44, "TDSToken", 32),
    ("tga", "TTGAImage", 0x00542AAC, 0x00542A84, 1318532, 64, "TBitmap", 60),
    ("FileOSM", "TFileOSM", 0x00550370, 0x00550348, 1374024, 36, "TObject", 4),
    ("XLanPublicServer", "TXLanPublicServerSession", 0x005B334C, 0x005B3324, 1779492, 36, "TObject", 4),
    ("XLan", "TSendDataThread", 0x005B4C94, 0x005B4C6C, 1785964, 76, "TThread", 60),
    ("XProfiler", "TProfilerItem", 0x005F09F8, 0x005F09D0, 2031056, 96, "TObject", 4),
    ("XProfiler", "TProfilerManager", 0x005F0A64, 0x005F0A3C, 2031164, 32, "TObject", 4),
    ("XDMScript", "TXSerialPostInfo", 0x007056BC, 0x00705694, 3164820, 16, "TObject", 4),
    ("XDMScript", "TScriptThread", 0x007058A0, 0x00705878, 3165304, 68, "TThread", 60),
    ("XFOWRender", "TLOSData", 0x00761DE8, 0x00761DC0, 3543488, 100, "TObject", 4),
    ("XCollisionMask", "TPathData", 0x00849DA8, 0x00849D80, 4493696, 52, "TObject", 4),
    ("dds", "TDDSImage32", 0x0088D880, 0x0088D858, 4770904, 160, "TObject", 4),
    ("dds", "EDDSException", 0x0088D8D8, 0x0088D8B0, 4770992, 12, "Exception", 12),
    ("XHardwareInfo", "TXHardwareInfo", 0x008D24FC, 0x008D24D4, 5052628, 96, "TObject", 4),
    ("frmConfig", "TFormConfig", 0x008E9458, 0x008E9430, 5146672, 908, "TForm", 760),
]

# Exact 6 metadata items from cmw_part3.json (88 B: vmtClassName ShortString + optional Delphi 4-byte alignment fill)
# (unit_name, cls_name, va, file_offset, total_size)
TARGET_METADATA = [
    ("dsUnit", "TDSVariableInfo", 0x005191EA, 1148394, 18),
    ("x64_Tokenizer", "TX64_Token", 0x00521464, 1181796, 12),
    ("XProfiler", "TProfilerItem", 0x005F0A0A, 2031114, 14),
    ("XDMScript", "TXSerialPostInfo", 0x007056CE, 3164878, 18),
    ("XCollisionMask", "TPathData", 0x00849DBA, 4493754, 10),
    ("dds", "EDDSException", 0x0088D8D8, 4771032, 16),
]


def sha256_bytes(b: bytes) -> str:
    return hashlib.sha256(b).hexdigest()


def read_shortstr(img, va: int) -> tuple[bytes, str]:
    off = img.off(va)
    if off is None:
        raise RuntimeError(f"Cannot map ShortString VA 0x{va:08X}")
    n = img.data[off]
    raw = img.data[off : off + 1 + n]
    return raw, raw[1:].decode("latin1")


def read_init_table(img, vmt: int) -> list[list]:
    it = img.u32(vmt - 64)
    if it == 0:
        return []
    off = img.off(it)
    nlen = img.data[off + 1]
    pos = off + 2 + nlen + 4  # kind(1) + name(1+nlen) + dataSize(4)
    count = struct.unpack_from("<I", img.data, pos)[0]
    pos += 4
    out = []
    for _ in range(count):
        ti_ptr, foff = struct.unpack_from("<II", img.data, pos)
        ti_va = img.u32(ti_ptr) if ti_ptr else 0
        tk = img.data[img.off(ti_va)] if ti_va else -1
        out.append([foff, tk])
        pos += 8
    return out


def read_field_table(img, vmt: int) -> list[list]:
    ft = img.u32(vmt - 56)
    if ft == 0:
        return []
    off = img.off(ft)
    cnt = struct.unpack_from("<H", img.data, off)[0]
    pos = off + 6  # count(2) + classTabPtr(4)
    out = []
    for _ in range(cnt):
        foff, _cidx = struct.unpack_from("<IH", img.data, pos)
        nlen = img.data[pos + 6]
        name = img.data[pos + 7 : pos + 7 + nlen].decode("latin1")
        out.append([foff, name])
        pos += 7 + nlen
    return out


def run_verify(check_only: bool) -> dict:
    t0 = time.perf_counter()

    sys.path.insert(0, str(BASE_CMW))
    sys.path.insert(0, str(REPO / "decomp" / "toolchain" / "c3"))
    import witness as W
    import git_merkle_anchor as GMA
    import data_layers as DL

    def read_fn(p: str) -> bytes:
        return (REPO / p.replace("\\", "/")).read_bytes()

    # 1. Load baseline image + anchor
    blob = (REPO / "decomp" / "game" / "cossacks.exe").read_bytes()
    actual_sha = sha256_bytes(blob)
    if actual_sha != BINARY_SHA256:
        raise RuntimeError(f"Baseline SHA mismatch: {actual_sha} != {BINARY_SHA256}")
    native = W.Image(blob)

    anchor = json.loads((REPO / "recovery" / "anchor.json").read_text(encoding="utf-8"))
    _, base_avail = GMA.load_anchor_state(anchor)

    # Load all other existing data-layers for strict disjointness verification
    other_layers = []
    other_occupied: set[int] = set()
    if DATA_LAYERS_DIR.exists():
        for lp in sorted(DATA_LAYERS_DIR.glob("*.json")):
            if lp.resolve() == LAYER_PATH.resolve():
                continue
            ld = json.loads(lp.read_bytes())
            DL.validate_layer_schema(ld)
            other_layers.append(ld)
            for w in ld["writes"]:
                for o in range(w["file_offset"], w["file_offset"] + w["size"]):
                    other_occupied.add(o)

    # 2. Verify pure LF & pin all Pascal + script inputs
    pas_files = sorted(DECL_DIR.glob("*.pas"))
    if not pas_files:
        raise RuntimeError(f"No .pas files in {DECL_DIR}")

    input_pins: dict[str, str] = {}
    exp_rel = f"decomp/experiments/{LAYER_NAME}"
    for p in pas_files:
        raw = p.read_bytes()
        if b"\r" in raw:
            raise RuntimeError(f"CRLF detected in {p}")
        input_pins[f"{exp_rel}/declarations/{p.name}"] = sha256_bytes(raw)

    dpr_bytes = DPR_PATH.read_bytes()
    if b"\r" in dpr_bytes:
        raise RuntimeError(f"CRLF detected in {DPR_PATH}")
    input_pins[f"{exp_rel}/Wave4Part3.dpr"] = sha256_bytes(dpr_bytes)

    verify_bytes = Path(__file__).read_bytes()
    if b"\r" in verify_bytes:
        raise RuntimeError("CRLF detected in verify.py")
    input_pins[f"{exp_rel}/verify.py"] = sha256_bytes(verify_bytes)

    # 3. Compile Wave4Part3.dpr via pinned Delphi 7 DCC32.EXE (-B -GD)
    t_dcc = time.perf_counter()
    dcc32 = REPO / DCC32_REL
    lib_dir = REPO / LIB_REL
    with tempfile.TemporaryDirectory() as td:
        tdp = Path(td)
        shutil.copy2(DPR_PATH, tdp / DPR_PATH.name)
        for p in pas_files:
            shutil.copy2(p, tdp / p.name)
        proc = subprocess.run(
            [str(dcc32), "-B", "-GD", f"-U{lib_dir}", DPR_PATH.name],
            cwd=td,
            capture_output=True,
            text=True,
        )
        if proc.returncode != 0:
            raise RuntimeError(f"DCC32 failed (rc={proc.returncode}):\n{proc.stdout}\n{proc.stderr}")
        dll_bytes = (tdp / "Wave4Part3.dll").read_bytes()
        map_bytes = (tdp / "Wave4Part3.map").read_bytes()
    dcc_seconds = round(time.perf_counter() - t_dcc, 3)

    compiled = W.Image(dll_bytes)
    compiled_vmts = {name: vmt for vmt, name in compiled.vmts().items()}
    print(f"[dcc32] Wave4Part3.dll ({len(dll_bytes)} B, map={len(map_bytes)} B) compiled in {dcc_seconds}s")

    # 4. Verify all 18 classes (vmtInstanceSize, parent, vmtInitTable, vmtFieldTable)
    writes = []
    class_records = []
    cls_vmt_map = {}

    for unit_name, cls_name, vmt_va, is_va, expected_off, expected_sz, exp_parent, exp_parent_sz in TARGET_CLASSES:
        if cls_name not in compiled_vmts:
            raise RuntimeError(f"Class {cls_name} missing from compiled Wave4Part3.dll")
        wv = compiled_vmts[cls_name]
        cls_vmt_map[cls_name] = (vmt_va, wv)

        compiled_is = compiled.u32(wv - 40)
        native_is = native.u32(is_va)
        if compiled_is != expected_sz or native_is != expected_sz:
            raise RuntimeError(
                f"{unit_name}.{cls_name}: vmtInstanceSize mismatch "
                f"compiled={compiled_is} native={native_is} expected={expected_sz}"
            )

        # Verify parent name and parent InstanceSize match both compiled and native
        w_parent_ptr = compiled.u32(wv - 36)
        w_parent_vmt = compiled.u32(w_parent_ptr) if w_parent_ptr else 0
        _, w_parent_name = read_shortstr(compiled, compiled.u32(w_parent_vmt - 44)) if w_parent_vmt else (b"", "")
        w_parent_is = compiled.u32(w_parent_vmt - 40) if w_parent_vmt else 0

        n_parent_ptr = native.u32(vmt_va - 36)
        n_parent_vmt = native.u32(n_parent_ptr) if n_parent_ptr else 0
        _, n_parent_name = read_shortstr(native, native.u32(n_parent_vmt - 44)) if n_parent_vmt else (b"", "")
        n_parent_is = native.u32(n_parent_vmt - 40) if n_parent_vmt else 0

        if (w_parent_name, w_parent_is) != (exp_parent, exp_parent_sz) or (n_parent_name, n_parent_is) != (exp_parent, exp_parent_sz):
            raise RuntimeError(
                f"{unit_name}.{cls_name}: parent mismatch "
                f"compiled=({w_parent_name},{w_parent_is}) native=({n_parent_name},{n_parent_is}) expected=({exp_parent},{exp_parent_sz})"
            )

        # Cross-check vmtInitTable managed field offsets & type kinds
        n_init = read_init_table(native, vmt_va)
        w_init = read_init_table(compiled, wv)
        if n_init != w_init:
            raise RuntimeError(f"{unit_name}.{cls_name}: vmtInitTable mismatch native={n_init} compiled={w_init}")

        # Cross-check vmtFieldTable published field offsets & names
        n_ft = read_field_table(native, vmt_va)
        w_ft = read_field_table(compiled, wv)
        if n_ft != w_ft:
            raise RuntimeError(f"{unit_name}.{cls_name}: vmtFieldTable mismatch native={n_ft} compiled={w_ft}")

        file_off = native.off(is_va)
        if file_off != expected_off:
            raise RuntimeError(f"{unit_name}.{cls_name}: file_offset {file_off} != expected {expected_off}")

        for o in range(file_off, file_off + 4):
            if base_avail[o] != 0:
                raise RuntimeError(f"{unit_name}.{cls_name}: byte at offset {o} already owned in anchor (avail={base_avail[o]})")
            if o in other_occupied:
                raise RuntimeError(f"{unit_name}.{cls_name}: byte at offset {o} overlaps existing data-layer")

        emitted = struct.pack("<I", compiled_is)
        baseline_slice = blob[file_off : file_off + 4]
        if emitted != baseline_slice:
            raise RuntimeError(f"{unit_name}.{cls_name}: emitted {emitted.hex()} != baseline {baseline_slice.hex()}")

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
            "parent": w_parent_name,
            "parent_size": w_parent_is,
            "init_table_fields": len(w_init),
            "field_table_entries": len(w_ft),
            "bytes_hex": emitted.hex(),
        })

    # 5. Verify all 6 metadata items (vmtClassName ShortString from Wave4Part3.dll + canonical Delphi 4-byte alignment fill)
    metadata_records = []
    for unit_name, cls_name, meta_va, expected_off, expected_total_sz in TARGET_METADATA:
        vmt_va, wv = cls_vmt_map[cls_name]
        native_cname_va = native.u32(vmt_va - 44)
        if native_cname_va != meta_va:
            raise RuntimeError(
                f"{unit_name}.{cls_name}: native vmtClassName pointer 0x{native_cname_va:08X} != 0x{meta_va:08X}"
            )

        compiled_cname_raw, compiled_cname_str = read_shortstr(compiled, compiled.u32(wv - 44))
        if compiled_cname_str != cls_name:
            raise RuntimeError(f"{unit_name}.{cls_name}: compiled ClassName {compiled_cname_str!r} != {cls_name!r}")

        cname_len = len(compiled_cname_raw)
        pad_len = (4 - ((meta_va + cname_len) % 4)) % 4
        if cname_len + pad_len != expected_total_sz:
            raise RuntimeError(
                f"{unit_name}.{cls_name}: cname({cname_len}) + pad({pad_len}) != expected {expected_total_sz}"
            )

        pad_bytes = DELPHI_ALIGN_FILL[pad_len]
        file_off = native.off(meta_va)
        if file_off != expected_off:
            raise RuntimeError(f"{unit_name}.{cls_name}: metadata file_offset {file_off} != expected {expected_off}")

        for o in range(file_off, file_off + expected_total_sz):
            if base_avail[o] != 0:
                raise RuntimeError(f"{unit_name}.{cls_name} metadata: offset {o} already owned in anchor")
            if o in other_occupied:
                raise RuntimeError(f"{unit_name}.{cls_name} metadata: offset {o} overlaps existing data-layer")

        # Verify ShortString bytes
        cname_baseline = blob[file_off : file_off + cname_len]
        if compiled_cname_raw != cname_baseline:
            raise RuntimeError(
                f"{unit_name}.{cls_name}: ClassName emitted {compiled_cname_raw.hex()} != baseline {cname_baseline.hex()}"
            )

        writes.append({
            "va": meta_va,
            "file_offset": file_off,
            "size": cname_len,
            "bytes_hex": compiled_cname_raw.hex(),
            "baseline_sha256": sha256_bytes(cname_baseline),
            "symbol": f"{unit_name}.{cls_name}.vmtClassName",
            "role": "class_metadata_vmt_class_name",
        })

        # Verify trailing canonical alignment fill if present
        if pad_len > 0:
            pad_va = meta_va + cname_len
            pad_off = file_off + cname_len
            pad_baseline = blob[pad_off : pad_off + pad_len]
            if pad_bytes != pad_baseline:
                raise RuntimeError(
                    f"{unit_name}.{cls_name}: align pad emitted {pad_bytes.hex()} != baseline {pad_baseline.hex()}"
                )
            writes.append({
                "va": pad_va,
                "file_offset": pad_off,
                "size": pad_len,
                "bytes_hex": pad_bytes.hex(),
                "baseline_sha256": sha256_bytes(pad_baseline),
                "symbol": f"CODE alignment fill 0x{pad_va:08x}..0x{pad_va + pad_len:08x} ({DELPHI_ALIGN_DESC[pad_len]})",
                "role": "code_alignment_fill",
            })

        metadata_records.append({
            "unit": unit_name,
            "cls": cls_name,
            "va": f"0x{meta_va:08x}",
            "file_offset": file_off,
            "class_name_bytes": cname_len,
            "align_pad_bytes": pad_len,
            "total_bytes": expected_total_sz,
            "bytes_hex": (compiled_cname_raw + pad_bytes).hex(),
        })

    writes.sort(key=lambda w: w["file_offset"])
    total_bytes = sum(w["size"] for w in writes)
    if total_bytes != 160:
        raise RuntimeError(f"Expected 160 total bytes, got {total_bytes}")

    # 6. Write / check proof.json and data-layer JSON (pure LF)
    proof_obj = {
        "schema": 1,
        "name": LAYER_NAME,
        "binary_sha256": BINARY_SHA256,
        "compiler": DCC32_REL,
        "compiler_flags": ["-B", "-GD"],
        "dcc32_dll_bytes": len(dll_bytes),
        "dcc32_map_bytes": len(map_bytes),
        "inputs_sha256": input_pins,
        "total_classes": len(class_records),
        "class_bytes": sum(4 for _ in class_records),
        "total_metadata_items": len(metadata_records),
        "metadata_bytes": sum(m["total_bytes"] for m in metadata_records),
        "total_writes": len(writes),
        "total_bytes": total_bytes,
        "classes": class_records,
        "metadata": metadata_records,
    }
    proof_bytes = (json.dumps(proof_obj, indent=2) + "\n").encode("utf-8")

    if not check_only:
        PROOF_PATH.write_bytes(proof_bytes)
    else:
        if not PROOF_PATH.exists() or PROOF_PATH.read_bytes() != proof_bytes:
            raise RuntimeError("proof.json mismatch in --check mode")

    layer_inputs = dict(input_pins)
    layer_inputs[f"{exp_rel}/proof.json"] = sha256_bytes(proof_bytes)

    layer_obj = {
        "schema": 1,
        "name": LAYER_NAME,
        "route": "class-metadata-witness",
        "evidence": f"{exp_rel}/proof.json",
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

    # 7. Validate schema + poisoned-opaque replay + combined disjointness with all existing data-layers
    DL.validate_layer_schema(layer_obj)
    rebuilt_img, replay_report = DL.verify_and_apply(
        blob, [layer_obj], blob, read=read_fn, poisoned_replay=True
    )
    replay_sha = sha256_bytes(rebuilt_img)
    if replay_sha != BINARY_SHA256:
        raise RuntimeError(f"Poisoned replay SHA mismatch: {replay_sha}")

    all_layers = other_layers + [layer_obj]
    _, combined_bytes = DL.check_disjoint_and_pins(all_layers, blob, read=read_fn)

    elapsed = round(time.perf_counter() - t0, 3)
    print(
        f"[PASS] {LAYER_NAME}: {len(class_records)} classes (72 B) + "
        f"{len(metadata_records)} metadata items (88 B) = {total_bytes} / 160 B "
        f"({len(writes)} writes), poisoned_replay={replay_sha[:16]}..., "
        f"all_layers_disjoint={combined_bytes} B, elapsed={elapsed}s"
    )
    return proof_obj


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument(
        "--check",
        action="store_true",
        help="Verify existing proof.json and data-layer JSON without writing",
    )
    args = ap.parse_args()
    run_verify(check_only=args.check)


if __name__ == "__main__":
    main()
