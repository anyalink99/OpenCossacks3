"""End-to-end DCC32 verifier and merge-free data_layer builder for
wave4-cmw-part5-20261215 (35 classes vmtInstanceSize = 140 B + 5 metadata items = 64 B -> 204 B).

Usage:
    python decomp/experiments/wave4-cmw-part5-20261215/verify.py           # build & verify
    python decomp/experiments/wave4-cmw-part5-20261215/verify.py --check   # verify existing proof + layer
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
DPR_PATH = EXP_DIR / "Wave4Part5.dpr"
PROOF_PATH = EXP_DIR / "proof.json"
LAYER_PATH = REPO / "decomp" / "recovered" / "project-manifest" / "data-layers" / "wave4-cmw-part5-20261215.json"

DCC32_PATH = REPO / "decomp" / "recovered" / "tools" / "Delphi7" / "bin" / "DCC32.EXE"
D7_LIB_DIR = REPO / "decomp" / "recovered" / "tools" / "Delphi7" / "lib"

LAYER_NAME = "wave4-cmw-part5-20261215"
BINARY_SHA256 = "1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"

# Exact 35 target classes from wave4_splits/cmw_part5.json:
# (unit_name, cls_name, parent_name, vmt_va, is_va, file_offset, instance_size)
TARGET_CLASSES = [
    ("XSelectionBrush", "TXSelectionBrush", "TOSWBaseSceneObject", 0x00510F14, 0x00510EEC, 1114860, 220),
    ("XRenderPool", "TXRenderPoolItem", "TObject", 0x005459CC, 0x005459A4, 1330596, 52),
    ("XRace", "TXRace", "TCollectionItem", 0x00572674, 0x0057264C, 1514060, 56),
    ("XRace", "TXRaces", "TCollection", 0x005729CC, 0x005729A4, 1514916, 32),
    ("XViewer", "TXViewer", "TComponent", 0x0057BCDC, 0x0057BCB4, 1552564, 188),
    ("XArrowBrush", "TXArrowBrush", "TOSWBaseSceneObject", 0x00599C78, 0x00599C50, 1675344, 276),
    ("XEnvironment", "TXEnvironment", "TOSWBaseSceneObject", 0x0059CAC8, 0x0059CAA0, 1687200, 260),
    ("XCursor", "TXCursorLayer", "TOSWHUDSprite", 0x005A60F4, 0x005A60CC, 1725644, 408),
    ("XAIRegionViewer", "TXAIRegionViewer", "TOSWBaseSceneObject", 0x005BBDA8, 0x005BBD80, 1814912, 188),
    ("XGroupDataViewer", "TXGroupDataViewerItem", "TCollectionItem", 0x005D63D4, 0x005D63AC, 1922988, 56),
    ("XGroupDataViewer", "TXGroupZoneItem", "TCollectionItem", 0x005D670C, 0x005D66E4, 1923812, 24),
    ("XGroupDataViewer", "TXGroupSelectionViewer", "TObject", 0x005D67BC, 0x005D6794, 1923988, 44),
    ("XGroupDataViewer", "TXGroupZonesCollection", "TCollection", 0x005D685C, 0x005D6834, 1924148, 96),
    ("XGroupDataViewer", "TXGroupDataViewer", "TOSWBaseSceneObject", 0x005D6924, 0x005D68FC, 1924348, 348),
    ("XGroupDataViewer", "TXPlayerZoneItem", "TCollectionItem", 0x005D6DE4, 0x005D6DBC, 1925564, 56),
    ("XRenderer", "TXRender", "TComponent", 0x005D9F70, 0x005D9F48, 1938248, 56),
    ("XRenderer", "TXRenderTree", "TOSWBaseSceneObject", 0x005DA064, 0x005DA03C, 1938492, 356),
    ("XDScriptDebug", "TXDebugLines", "TXTracerParticle", 0x006EB540, 0x006EB518, 3057944, 76),
    ("XDScriptDebug", "TXDebugLinesManager", "TXTracerFXManager", 0x006EB5A4, 0x006EB57C, 3058044, 252),
    ("XProject", "TXProject", "TComponent", 0x0070EFC4, 0x0070EF9C, 3203996, 468),
    ("XEditorBrushes", "TXBrushSceneObject", "TObject", 0x00742B44, 0x00742B1C, 3415836, 56),
    ("XEditorBrushes", "TXEditorBrush", "TOSWBaseSceneObject", 0x00742BA4, 0x00742B7C, 3415932, 540),
    ("XArmiesViewer", "TXArmiesViewer", "TOSWBaseSceneObject", 0x00765C3C, 0x00765C14, 3559444, 176),
    ("XAIRegion", "TXAIRegion", "TCollectionItem", 0x007664EC, 0x007664C4, 3561668, 116),
    ("XAIRegion", "TXAIRegions", "TCollection", 0x00766A04, 0x007669DC, 3562972, 28),
    ("XAIRegion", "TXAIRegionManager", "TOSWUpdateAbleComponent", 0x00766AD8, 0x00766AB0, 3563184, 76),
    ("XPlayer", "TXArmy", "TObject", 0x007897E0, 0x007897B8, 3705784, 168),
    ("XPlayer", "TXPlayers", "TOSWCadenceAbleComponent", 0x0078991C, 0x007898F4, 3706100, 176),
    ("XPlayer", "TXPlayer", "TObject", 0x007899CC, 0x007899A4, 3706276, 128),
    ("XPlayer", "TXProgressPlayers", "TThread", 0x00789B38, 0x00789B10, 3706640, 92),
    ("XStretchBrush", "TXStretchGroupInfo", "TObject", 0x00791220, 0x007911F8, 3737080, 112),
    ("XScenario", "TXActionGroup", "TXAction", 0x007A25B8, 0x007A2590, 3807632, 152),
    ("XScenario", "TXScenario", "TObject", 0x007A2668, 0x007A2640, 3807808, 40),
    ("XScenario", "TXScenarioList", "TObject", 0x007A26D4, 0x007A26AC, 3807916, 40),
    ("XGroup", "TXGroups", "TCollection", 0x007B02D4, 0x007B02AC, 3864236, 28),
]


def sha256_bytes(b: bytes) -> str:
    return hashlib.sha256(b).hexdigest()


def parse_pe_sections(blob: bytes) -> tuple[int, list[tuple[int, int, int, int]]]:
    pe_off = struct.unpack_from("<I", blob, 0x3C)[0]
    if blob[pe_off:pe_off + 4] != b"PE\0\0":
        raise RuntimeError("Not a PE image")
    num_sec = struct.unpack_from("<H", blob, pe_off + 6)[0]
    opt_sz = struct.unpack_from("<H", blob, pe_off + 20)[0]
    image_base = struct.unpack_from("<I", blob, pe_off + 52)[0]
    sec_off = pe_off + 24 + opt_sz
    secs = []
    for i in range(num_sec):
        vsz, rva, rsz, ptr = struct.unpack_from("<IIII", blob, sec_off + 40 * i + 8)
        secs.append((image_base + rva, max(vsz, rsz), ptr, rsz))
    return image_base, secs


def va_to_off(secs: list[tuple[int, int, int, int]], va: int) -> int:
    for sva, svsz, sptr, srsz in secs:
        if sva <= va < sva + srsz:
            return sptr + (va - sva)
    raise RuntimeError(f"VA 0x{va:08X} outside PE raw sections")


def read_u32(blob: bytes, secs: list[tuple[int, int, int, int]], va: int) -> int:
    return struct.unpack_from("<I", blob, va_to_off(secs, va))[0]


def read_shortstring(blob: bytes, secs: list[tuple[int, int, int, int]], va: int) -> str:
    off = va_to_off(secs, va)
    n = blob[off]
    return blob[off + 1:off + 1 + n].decode("latin1")


def read_init_offsets(blob: bytes, secs: list[tuple[int, int, int, int]], vmt_va: int) -> list[int]:
    it_va = read_u32(blob, secs, vmt_va - 64)
    if it_va == 0:
        return []
    off = va_to_off(secs, it_va)
    nlen = blob[off + 1]
    pos = off + 2 + nlen + 4
    cnt = struct.unpack_from("<I", blob, pos)[0]
    pos += 4
    out = []
    for _ in range(cnt):
        _ti_pptr, foff = struct.unpack_from("<II", blob, pos)
        pos += 8
        out.append(foff)
    return out


def read_dynarray_signature(blob: bytes, secs: list[tuple[int, int, int, int]], ti_pptr_va: int) -> dict:
    """Decode Delphi 7 tkDynArray TypeInfo (recursively for nested dynamic arrays)."""
    ti_va = read_u32(blob, secs, ti_pptr_va)
    off = va_to_off(secs, ti_va)
    kind = blob[off]
    if kind != 0x11:
        raise RuntimeError(f"Expected tkDynArray (0x11), got 0x{kind:02X} at 0x{ti_va:08X}")
    nlen = blob[off + 1]
    name = blob[off + 2:off + 2 + nlen].decode("latin1")
    pos = off + 2 + nlen
    el_size, el_type_pptr, var_type, _el_type2 = struct.unpack_from("<IIiI", blob, pos)
    ulen = blob[pos + 16]
    unit_name = blob[pos + 17:pos + 17 + ulen].decode("latin1")
    inner = read_dynarray_signature(blob, secs, el_type_pptr) if el_type_pptr != 0 else None
    return {
        "kind": kind,
        "el_size": el_size,
        "var_type": var_type,
        "unit_name": unit_name,
        "inner": inner,
        "anon_name": name,
    }


def scan_vmts_from_dll(dll_bytes: bytes, secs: list[tuple[int, int, int, int]]) -> dict[str, int]:
    """Find every Delphi 7 class VMT in compiled Wave4Part5.dll by vmtSelfPtr invariant."""
    code_va, _vsz, code_ptr, code_rsz = secs[0]
    found: dict[str, int] = {}
    for off in range(code_ptr + 76, code_ptr + code_rsz - 4, 4):
        vmt_va = code_va + (off - code_ptr)
        self_ptr = struct.unpack_from("<I", dll_bytes, off - 76)[0]
        if self_ptr != vmt_va:
            continue
        cn_va = struct.unpack_from("<I", dll_bytes, off - 44)[0]
        if not (code_va <= cn_va < code_va + code_rsz):
            continue
        cn_off = code_ptr + (cn_va - code_va)
        n = dll_bytes[cn_off]
        if not (1 <= n <= 64) or cn_off + 1 + n > len(dll_bytes):
            continue
        raw_name = dll_bytes[cn_off + 1:cn_off + 1 + n]
        if not all(33 <= b < 127 for b in raw_name):
            continue
        name = raw_name.decode("ascii")
        inst_sz = struct.unpack_from("<I", dll_bytes, off - 40)[0]
        if inst_sz < 4 or inst_sz > 65536:
            continue
        found[name] = vmt_va
    return found


def parent_name_of(blob: bytes, secs: list[tuple[int, int, int, int]], vmt_va: int) -> str:
    pptr = read_u32(blob, secs, vmt_va - 36)
    if pptr == 0:
        return ""
    pvmt = read_u32(blob, secs, pptr)
    pcn = read_u32(blob, secs, pvmt - 44)
    return read_shortstring(blob, secs, pcn)


def compile_wave4_part5() -> tuple[bytes, str, float]:
    t0 = time.perf_counter()
    with tempfile.TemporaryDirectory() as td:
        td_path = Path(td)
        shutil.copytree(DECL_DIR, td_path / "declarations")
        shutil.copy2(DPR_PATH, td_path / "Wave4Part5.dpr")
        cmd = [
            str(DCC32_PATH),
            "-B",
            "-GD",
            f"-U{D7_LIB_DIR};{td_path / 'declarations'}",
            f"-N{td_path}",
            f"-E{td_path}",
            "Wave4Part5.dpr",
        ]
        res = subprocess.run(cmd, cwd=td_path, capture_output=True, text=True)
        if res.returncode != 0:
            raise RuntimeError(f"DCC32 failed (rc={res.returncode}):\n{res.stdout}\n{res.stderr}")
        dll_bytes = (td_path / "Wave4Part5.dll").read_bytes()
        map_text = (td_path / "Wave4Part5.map").read_text(encoding="latin1")
    return dll_bytes, map_text, round(time.perf_counter() - t0, 3)


def run_verify(check_only: bool) -> dict:
    t0 = time.perf_counter()

    sys.path.insert(0, str(REPO / "decomp" / "toolchain" / "c3"))
    import data_layers as DL
    import git_merkle_anchor as GMA

    # 1. Verify pinned baseline binary
    blob = (REPO / "decomp" / "game" / "cossacks.exe").read_bytes()
    actual_sha = sha256_bytes(blob)
    if actual_sha != BINARY_SHA256:
        raise RuntimeError(f"Baseline SHA mismatch: {actual_sha} != {BINARY_SHA256}")
    _, n_secs = parse_pe_sections(blob)
    n_relocs = DL.parse_pe_relocs(blob)

    # 2. Load anchor + all OTHER existing data-layers for strict zero-overlap verification
    anchor = json.loads((REPO / "recovery" / "anchor.json").read_text(encoding="utf-8"))
    _, base_avail = GMA.load_anchor_state(anchor)

    data_layers_dir = REPO / "decomp" / "recovered" / "project-manifest" / "data-layers"
    other_layers = []
    other_occupied: dict[int, str] = {}
    for p in sorted(data_layers_dir.glob("*.json")):
        if p.name == LAYER_PATH.name:
            continue
        lyr = json.loads(p.read_bytes())
        DL.validate_layer_schema(lyr)
        other_layers.append(lyr)
        for w in lyr["writes"]:
            for o in range(w["file_offset"], w["file_offset"] + w["size"]):
                other_occupied[o] = lyr["name"]

    def assert_unowned(file_off: int, size: int, label: str) -> None:
        for o in range(file_off, file_off + size):
            if base_avail[o] != 0:
                raise RuntimeError(f"{label}: byte at file_offset {o} already owned in anchor (avail={base_avail[o]})")
            if o in other_occupied:
                raise RuntimeError(f"{label}: byte at file_offset {o} overlaps existing data_layer {other_occupied[o]}")

    # 3. Compile Wave4Part5.dpr via pinned DCC32.EXE (-B -GD)
    dll_bytes, map_text, dcc_seconds = compile_wave4_part5()
    _, d_secs = parse_pe_sections(dll_bytes)
    d_relocs = DL.parse_pe_relocs(dll_bytes)
    d_vmts = scan_vmts_from_dll(dll_bytes, d_secs)
    print(f"[dcc32] Compiled Wave4Part5.dll ({len(dll_bytes)} B, map={len(map_text)} chars) in {dcc_seconds}s")

    # 4. Verify all 35 target classes (vmtInstanceSize = 140 B)
    writes = []
    class_records = []
    for unit_name, cls_name, exp_parent, n_vmt, is_va, exp_fo, exp_sz in TARGET_CLASSES:
        if cls_name not in d_vmts:
            raise RuntimeError(f"Compiled DLL missing VMT for {unit_name}.{cls_name}")
        w_vmt = d_vmts[cls_name]

        # Verify ClassName + Parent chain + vmtInstanceSize + vmtInitTable managed-field offsets
        n_cn = read_shortstring(blob, n_secs, read_u32(blob, n_secs, n_vmt - 44))
        if n_cn != cls_name:
            raise RuntimeError(f"{cls_name}: native vmtClassName mismatch: {n_cn}")
        n_parent = parent_name_of(blob, n_secs, n_vmt)
        w_parent = parent_name_of(dll_bytes, d_secs, w_vmt)
        if n_parent != exp_parent or w_parent != exp_parent:
            raise RuntimeError(f"{cls_name}: parent mismatch native={n_parent} compiled={w_parent} expected={exp_parent}")

        w_is = read_u32(dll_bytes, d_secs, w_vmt - 40)
        n_is = read_u32(blob, n_secs, is_va)
        if w_is != exp_sz or n_is != exp_sz or is_va != n_vmt - 40:
            raise RuntimeError(f"{cls_name}: vmtInstanceSize compiled={w_is} native={n_is} expected={exp_sz}")

        n_init = read_init_offsets(blob, n_secs, n_vmt)
        w_init = read_init_offsets(dll_bytes, d_secs, w_vmt)
        if n_init != w_init:
            raise RuntimeError(f"{cls_name}: InitTable offsets mismatch native={n_init} compiled={w_init}")

        file_off = va_to_off(n_secs, is_va)
        if file_off != exp_fo:
            raise RuntimeError(f"{cls_name}: file_offset {file_off} != expected {exp_fo}")
        assert_unowned(file_off, 4, f"{unit_name}.{cls_name}.vmtInstanceSize")

        emitted = struct.pack("<I", w_is)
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
            "parent": exp_parent,
            "vmt": f"0x{n_vmt:08x}",
            "is_va": f"0x{is_va:08x}",
            "file_offset": file_off,
            "instance_size": w_is,
            "init_offsets": [f"0x{x:x}" for x in w_init],
            "bytes_hex": emitted.hex(),
        })

    print(f"[verify] 35 / 35 classes vmtInstanceSize + Parent + InitTable EXACT MATCH (140 B)")

    # 5. Verify all 5 metadata items (code_other = 64 B) directly from compiled Wave4Part5.dll
    metadata_records = []

    # 5a. TXDebugLinesManager.vmtFieldTable (4 B at 0x006EB56C -> 0x006EB5D8)
    w_vmt_dlm = d_vmts["TXDebugLinesManager"]
    w_vmt_dl = d_vmts["TXDebugLines"]
    n_vmt_dlm = 0x006EB5A4
    n_vmt_dl = 0x006EB540

    w_ft_va = read_u32(dll_bytes, d_secs, w_vmt_dlm - 56)
    if w_ft_va == 0 or (w_vmt_dlm - 56) not in d_relocs:
        raise RuntimeError("Compiled TXDebugLinesManager missing relocated vmtFieldTable")
    n_ft_ptr_va = n_vmt_dlm - 56  # 0x006EB56C
    n_ft_va = 0x006EB5D8
    if n_ft_ptr_va not in n_relocs or read_u32(blob, n_secs, n_ft_ptr_va) != n_ft_va:
        raise RuntimeError("Native TXDebugLinesManager.vmtFieldTable reloc/target mismatch")
    fo_ft_ptr = va_to_off(n_secs, n_ft_ptr_va)
    assert_unowned(fo_ft_ptr, 4, "XDScriptDebug.TXDebugLinesManager.vmtFieldTable")
    emitted_ft_ptr = struct.pack("<I", n_ft_va)
    base_ft_ptr = blob[fo_ft_ptr:fo_ft_ptr + 4]
    if emitted_ft_ptr != base_ft_ptr:
        raise RuntimeError("TXDebugLinesManager.vmtFieldTable byte mismatch")
    writes.append({
        "va": n_ft_ptr_va,
        "file_offset": fo_ft_ptr,
        "size": 4,
        "bytes_hex": emitted_ft_ptr.hex(),
        "baseline_sha256": sha256_bytes(base_ft_ptr),
        "reloc_target_va": n_ft_va,
        "symbol": "XDScriptDebug.TXDebugLinesManager.vmtFieldTable",
        "role": "class_metadata_vmt_field_table_ptr",
    })
    metadata_records.append({
        "symbol": "XDScriptDebug.TXDebugLinesManager.vmtFieldTable",
        "va": f"0x{n_ft_ptr_va:08x}",
        "file_offset": fo_ft_ptr,
        "size": 4,
        "compiled_va": f"0x{w_vmt_dlm - 56:08x}",
        "reloc_target_va": f"0x{n_ft_va:08x}",
        "bytes_hex": emitted_ft_ptr.hex(),
    })

    # 5b. TXDebugLinesManager FieldTable (24 B at 0x006EB5D8)
    w_ft_off = va_to_off(d_secs, w_ft_va)
    w_ft_raw = dll_bytes[w_ft_off:w_ft_off + 24]
    w_ct_va = struct.unpack_from("<I", w_ft_raw, 2)[0]
    if (w_ft_va + 2) not in d_relocs:
        raise RuntimeError("Compiled TXDebugLinesManager.FieldTable missing ClassTable reloc at +2")
    n_ct_va = 0x006EB604
    if (n_ft_va + 2) not in n_relocs:
        raise RuntimeError("Native TXDebugLinesManager.FieldTable missing PE reloc at 0x006EB5DA")
    emitted_ft = w_ft_raw[:2] + struct.pack("<I", n_ct_va) + w_ft_raw[6:24]
    fo_ft = va_to_off(n_secs, n_ft_va)
    assert_unowned(fo_ft, 24, "XDScriptDebug.TXDebugLinesManager.FieldTable")
    base_ft = blob[fo_ft:fo_ft + 24]
    if emitted_ft != base_ft:
        raise RuntimeError(f"TXDebugLinesManager.FieldTable mismatch: {emitted_ft.hex()} != {base_ft.hex()}")
    writes.append({
        "va": n_ft_va,
        "file_offset": fo_ft,
        "size": 24,
        "bytes_hex": emitted_ft.hex(),
        "baseline_sha256": sha256_bytes(base_ft),
        "symbol": "XDScriptDebug.TXDebugLinesManager.FieldTable",
        "role": "class_metadata_field_table",
    })
    metadata_records.append({
        "symbol": "XDScriptDebug.TXDebugLinesManager.FieldTable",
        "va": f"0x{n_ft_va:08x}",
        "file_offset": fo_ft,
        "size": 24,
        "compiled_va": f"0x{w_ft_va:08x}",
        "internal_reloc_va": f"0x{n_ft_va + 2:08x}",
        "internal_reloc_target_va": f"0x{n_ct_va:08x}",
        "published_field": "FDebugLines",
        "field_offset": "0xf8",
        "bytes_hex": emitted_ft.hex(),
    })

    # 5c. TXDebugLinesManager ClassTable + 2-byte align fill (8 B at 0x006EB604)
    w_ct_off = va_to_off(d_secs, w_ct_va)
    w_ct_raw = dll_bytes[w_ct_off:w_ct_off + 8]
    w_ct_target = struct.unpack_from("<I", w_ct_raw, 2)[0]
    if (w_ct_va + 2) not in d_relocs or w_ct_target != (w_vmt_dl - 76):
        raise RuntimeError(
            f"Compiled ClassTable target 0x{w_ct_target:08X} != TXDebugLines.vmtSelfPtr 0x{w_vmt_dl - 76:08X}"
        )
    n_dl_selfptr = n_vmt_dl - 76  # 0x006EB4F4
    if (n_ct_va + 2) not in n_relocs:
        raise RuntimeError("Native TXDebugLinesManager.ClassTable missing PE reloc at 0x006EB606")
    emitted_ct = w_ct_raw[:2] + struct.pack("<I", n_dl_selfptr) + w_ct_raw[6:8]
    fo_ct = va_to_off(n_secs, n_ct_va)
    assert_unowned(fo_ct, 8, "XDScriptDebug.TXDebugLinesManager.ClassTable")
    base_ct = blob[fo_ct:fo_ct + 8]
    if emitted_ct != base_ct:
        raise RuntimeError(f"TXDebugLinesManager.ClassTable mismatch: {emitted_ct.hex()} != {base_ct.hex()}")
    writes.append({
        "va": n_ct_va,
        "file_offset": fo_ct,
        "size": 8,
        "bytes_hex": emitted_ct.hex(),
        "baseline_sha256": sha256_bytes(base_ct),
        "symbol": "XDScriptDebug.TXDebugLinesManager.ClassTable",
        "role": "class_metadata_class_table",
    })
    metadata_records.append({
        "symbol": "XDScriptDebug.TXDebugLinesManager.ClassTable",
        "va": f"0x{n_ct_va:08x}",
        "file_offset": fo_ct,
        "size": 8,
        "compiled_va": f"0x{w_ct_va:08x}",
        "internal_reloc_va": f"0x{n_ct_va + 2:08x}",
        "internal_reloc_target_va": f"0x{n_dl_selfptr:08x}",
        "align_pad_hex": w_ct_raw[6:8].hex(),
        "bytes_hex": emitted_ct.hex(),
    })

    # 5d. TXBrushSceneObject ClassName ShortString + 1-byte NOP align pad (20 B at 0x00742B44)
    w_vmt_bso = d_vmts["TXBrushSceneObject"]
    w_cn_va = read_u32(dll_bytes, d_secs, w_vmt_bso - 44)
    if w_cn_va != w_vmt_bso:
        raise RuntimeError(f"Compiled TXBrushSceneObject vmtClassName 0x{w_cn_va:08X} != VMT 0x{w_vmt_bso:08X}")
    w_cn_off = va_to_off(d_secs, w_cn_va)
    emitted_cn = dll_bytes[w_cn_off:w_cn_off + 20]
    n_cn_va = 0x00742B44
    fo_cn = va_to_off(n_secs, n_cn_va)
    assert_unowned(fo_cn, 20, "XEditorBrushes.TXBrushSceneObject.vmtClassName")
    base_cn = blob[fo_cn:fo_cn + 20]
    if emitted_cn != base_cn:
        raise RuntimeError(f"TXBrushSceneObject.vmtClassName mismatch: {emitted_cn.hex()} != {base_cn.hex()}")
    writes.append({
        "va": n_cn_va,
        "file_offset": fo_cn,
        "size": 20,
        "bytes_hex": emitted_cn.hex(),
        "baseline_sha256": sha256_bytes(base_cn),
        "symbol": "XEditorBrushes.TXBrushSceneObject.vmtClassName",
        "role": "class_metadata_class_name",
    })
    metadata_records.append({
        "symbol": "XEditorBrushes.TXBrushSceneObject.vmtClassName",
        "va": f"0x{n_cn_va:08x}",
        "file_offset": fo_cn,
        "size": 20,
        "compiled_va": f"0x{w_cn_va:08x}",
        "align_pad_hex": emitted_cn[19:20].hex(),
        "bytes_hex": emitted_cn.hex(),
    })

    # 5e. TXStretchGroupInfo InitTable managed field entry (8 B at 0x0079122A)
    w_vmt_sgi = d_vmts["TXStretchGroupInfo"]
    w_it_va = read_u32(dll_bytes, d_secs, w_vmt_sgi - 64)
    w_it_entry_va = w_it_va + 10
    w_it_entry_off = va_to_off(d_secs, w_it_entry_va)
    w_it_entry_raw = dll_bytes[w_it_entry_off:w_it_entry_off + 8]
    if w_it_entry_va not in d_relocs:
        raise RuntimeError("Compiled TXStretchGroupInfo.InitTable entry missing PE reloc")
    w_ti_pptr = struct.unpack_from("<I", w_it_entry_raw, 0)[0]
    w_sig = read_dynarray_signature(dll_bytes, d_secs, w_ti_pptr)

    n_it_entry_va = 0x0079122A
    n_ti_pptr = 0x007911AC
    if n_it_entry_va not in n_relocs:
        raise RuntimeError("Native TXStretchGroupInfo.InitTable entry missing PE reloc at 0x0079122A")
    n_sig = read_dynarray_signature(blob, n_secs, n_ti_pptr)
    if w_sig != n_sig:
        raise RuntimeError(f"TXStretchGroupInfo DynArray TypeInfo mismatch: compiled={w_sig} vs native={n_sig}")

    emitted_it = struct.pack("<I", n_ti_pptr) + w_it_entry_raw[4:8]
    fo_it = va_to_off(n_secs, n_it_entry_va)
    assert_unowned(fo_it, 8, "XStretchBrush.TXStretchGroupInfo.InitTable.Occupied")
    base_it = blob[fo_it:fo_it + 8]
    if emitted_it != base_it:
        raise RuntimeError(f"TXStretchGroupInfo.InitTable.Occupied mismatch: {emitted_it.hex()} != {base_it.hex()}")
    writes.append({
        "va": n_it_entry_va,
        "file_offset": fo_it,
        "size": 8,
        "bytes_hex": emitted_it.hex(),
        "baseline_sha256": sha256_bytes(base_it),
        "symbol": "XStretchBrush.TXStretchGroupInfo.InitTable.Occupied",
        "role": "class_metadata_init_table_entry",
    })
    metadata_records.append({
        "symbol": "XStretchBrush.TXStretchGroupInfo.InitTable.Occupied",
        "va": f"0x{n_it_entry_va:08x}",
        "file_offset": fo_it,
        "size": 8,
        "compiled_va": f"0x{w_it_entry_va:08x}",
        "internal_reloc_va": f"0x{n_it_entry_va:08x}",
        "internal_reloc_target_va": f"0x{n_ti_pptr:08x}",
        "dynarray_signature": w_sig,
        "bytes_hex": emitted_it.hex(),
    })

    print("[verify] 5 / 5 metadata items (FieldTable/ClassTable/ClassName/InitTable) EXACT MATCH (64 B)")

    writes.sort(key=lambda w: w["file_offset"])
    total_bytes = sum(w["size"] for w in writes)
    if total_bytes != 204 or len(writes) != 40:
        raise RuntimeError(f"Unexpected totals: writes={len(writes)} bytes={total_bytes} (expected 40 / 204)")

    # 6. Collect input pins (all .pas declarations + Wave4Part5.dpr + verify.py)
    exp_rel = f"decomp/experiments/{LAYER_NAME}"
    layer_inputs: dict[str, str] = {}
    for p in sorted(DECL_DIR.glob("*.pas")):
        raw = p.read_bytes()
        if b"\r" in raw:
            raise RuntimeError(f"CRLF found in {p.name}; pure LF required")
        layer_inputs[f"{exp_rel}/declarations/{p.name}"] = sha256_bytes(raw)
    for extra in (DPR_PATH, Path(__file__)):
        raw = extra.read_bytes()
        if b"\r" in raw:
            raise RuntimeError(f"CRLF found in {extra.name}; pure LF required")
        layer_inputs[f"{exp_rel}/{extra.name}"] = sha256_bytes(raw)

    proof_obj = {
        "schema": 1,
        "name": LAYER_NAME,
        "binary_sha256": BINARY_SHA256,
        "compiler": "decomp/recovered/tools/Delphi7/bin/DCC32.EXE",
        "dcc32_flags": ["-B", "-GD"],
        "dcc32_dll_bytes": len(dll_bytes),
        "total_classes": len(class_records),
        "class_bytes": sum(4 for _ in class_records),
        "total_metadata_items": len(metadata_records),
        "metadata_bytes": sum(m["size"] for m in metadata_records),
        "total_writes": len(writes),
        "total_bytes": total_bytes,
        "classes": class_records,
        "metadata_items": metadata_records,
    }
    proof_bytes = (json.dumps(proof_obj, indent=2) + "\n").encode("utf-8")

    if not check_only:
        PROOF_PATH.write_bytes(proof_bytes)
    else:
        if not PROOF_PATH.exists() or PROOF_PATH.read_bytes() != proof_bytes:
            raise RuntimeError("proof.json mismatch in --check mode")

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

    # 7. Validate schema + poisoned-opaque replay + cross-layer disjointness via data_layers.py
    def read_fn(p: str) -> bytes:
        return (REPO / p.replace("\\", "/")).read_bytes()

    DL.validate_layer_schema(layer_obj)
    rebuilt_img, replay_report = DL.verify_and_apply(
        blob, [layer_obj], blob, read=read_fn, poisoned_replay=True
    )
    replay_sha = sha256_bytes(rebuilt_img)
    if replay_sha != BINARY_SHA256:
        raise RuntimeError(f"Poisoned replay SHA mismatch: {replay_sha}")

    # Also validate combined disjointness with all existing data-layers
    combined_writes, combined_bytes = DL.check_disjoint_and_pins(
        other_layers + [layer_obj], blob, read=read_fn
    )

    elapsed = round(time.perf_counter() - t0, 3)
    print(
        f"[PASS] {LAYER_NAME}: {len(class_records)} classes (140 B) + {len(metadata_records)} metadata (64 B) "
        f"= {total_bytes} / 204 B, poisoned_replay={replay_sha[:16]}..., "
        f"all_layers_disjoint={len(combined_writes)}w/{combined_bytes}B, elapsed={elapsed}s"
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
