"""End-to-end DCC32 verifier and merge-free data_layer builder
for wave4-cmw-part2-20261215 (22 classes vmtInstanceSize = 88 B + 5 metadata items = 48 B; total 136 B).

Usage:
    python decomp/experiments/wave4-cmw-part2-20261215/verify.py           # build & verify
    python decomp/experiments/wave4-cmw-part2-20261215/verify.py --check   # verify existing proof + layer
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
LAYER_NAME = "wave4-cmw-part2-20261215"
LAYER_PATH = REPO / "decomp" / "recovered" / "project-manifest" / "data-layers" / f"{LAYER_NAME}.json"
PROOF_PATH = EXP_DIR / "proof.json"
DECL_DIR = EXP_DIR / "declarations"
DPR_PATH = EXP_DIR / "Wave4Part2.dpr"
DCC32_PATH = REPO / "decomp" / "recovered" / "tools" / "Delphi7" / "bin" / "DCC32.EXE"
DELPHI_LIB = REPO / "decomp" / "recovered" / "tools" / "Delphi7" / "lib"

BINARY_SHA256 = "1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"

# External ancestor classes verified against cossacks.exe to ensure exact base layouts
ANCESTOR_CLASSES = [
    ("TOSWBaseSceneObject", 0x004C659C, 160),
    ("TOSWImmaterialSceneObject", 0x004C708C, 168),
    ("TOSWSceneObject", 0x004C753C, 168),
    ("TOSWCameraInvariantObject", 0x004C73F0, 172),
    ("TOSWMesh", 0x004F2A4C, 192),
    ("TOSWCustomAtmosphere", 0x007FE5BC, 216),
    ("TOSWBehaviour", 0x004C67FC, 12),
    ("TOSWObjectPostEffect", 0x004C6AD4, 16),
    ("TOSWCadencedComponent", 0x0050A608, 52),
]

# Exact 22 target classes (unit, cls, vmt_va, is_va, file_offset, instance_size, parent_cls, parent_size)
TARGET_CLASSES = [
    ("OSWPerlinPFX", "TOSWPerlinPFXManager", 0x0050BBE8, 0x0050BBC0, 1093568, 296, "TOSWBaseSpritePFXManager", 260),
    ("OSWBitmapFont", "TOSWFlatText", 0x0053B0F0, 0x0053B0C8, 1287368, 188, "TOSWImmaterialSceneObject", 168),
    ("OSWGraph", "TOSWHeightField", 0x00541BC4, 0x00541B9C, 1314716, 212, "TOSWSceneObject", 168),
    ("OSWLensFlare", "TOSWLensFlare", 0x0057F2BC, 0x0057F294, 1566356, 296, "TOSWBaseSceneObject", 160),
    ("OSWLensFlare", "TOSWTextureLensFlare", 0x0057F79C, 0x0057F774, 1567604, 400, "TOSWBaseSceneObject", 160),
    ("OSWMovement", "TOSWMovement", 0x00604658, 0x00604630, 2112048, 48, "TOSWBehaviour", 12),
    ("OSWAtmosphere", "TOSWAtmosphere", 0x007FE71C, 0x007FE6F4, 4184820, 216, "TOSWCustomAtmosphere", 216),
    ("OSWTrail", "TOSWTrail", 0x008019B4, 0x0080198C, 4197772, 56364, "TOSWMesh", 192),
    ("OSWObjects", "TOSWDummyCube", 0x008739A4, 0x0087397C, 4664700, 200, "TOSWCameraInvariantObject", 172),
    ("OSWObjects", "TOSWLineBase", 0x008745F8, 0x008745D0, 4667856, 220, "TOSWImmaterialSceneObject", 168),
    ("OSWObjects", "TOSWNodedLines", 0x008747E4, 0x008747BC, 4668348, 256, "TOSWLineBase", 220),
    ("OSWObjects", "TOSWLines", 0x00874A14, 0x008749EC, 4668908, 276, "TOSWNodedLines", 256),
    ("OSWFountainFX", "TOSWBFountainFX", 0x00879640, 0x00879618, 4688408, 296, "TOSWObjectPostEffect", 16),
    ("OSWThorFX", "TOSWBThorFX", 0x0087DF88, 0x0087DF60, 4707168, 80, "TOSWObjectPostEffect", 16),
    ("OSWFireFX", "TOSWBFireFX", 0x00885150, 0x00885128, 4736296, 48, "TOSWObjectPostEffect", 16),
    ("OSWParticleFX", "TOSWParticleFXManager", 0x008875DC, 0x008875B4, 4745652, 100, "TOSWCadencedComponent", 52),
    ("OSWParticleFX", "TOSWParticleFXEffect", 0x008877E0, 0x008877B8, 4746168, 24, "TOSWObjectPostEffect", 16),
    ("OSWParticleFX", "TOSWSourcePFXEffect", 0x00887D60, 0x00887D38, 4747576, 92, "TOSWParticleFXEffect", 24),
    ("OSWParticleFX", "TOSWDynamicPFXManager", 0x00888188, 0x00888160, 4748640, 132, "TOSWParticleFXManager", 100),
    ("OSWParticleFX", "TOSWLifeColoredPFXManager", 0x008884DC, 0x008884B4, 4749492, 180, "TOSWDynamicPFXManager", 132),
    ("OSWParticleFX", "TOSWBaseSpritePFXManager", 0x008886A4, 0x0088867C, 4749948, 260, "TOSWLifeColoredPFXManager", 180),
    ("OSWState", "TOSWStateCache", 0x0088ED88, 0x0088ED60, 4776288, 404, "TObject", 4),
]

# 4 DMT index table items (unit, cls, vmt_va, dmt_idx_va, file_offset, size, expected_hex)
TARGET_DMT_ITEMS = [
    ("OSWParticleFX", "TOSWParticleFXManager", 0x008875DC, 0x00887644, 4745796, 4, "efffeeff"),
    ("OSWParticleFX", "TOSWDynamicPFXManager", 0x00888188, 0x008881DE, 4748766, 2, "edff"),
    ("OSWParticleFX", "TOSWLifeColoredPFXManager", 0x008884DC, 0x00888532, 4749618, 6, "efffeeffedff"),
    ("OSWParticleFX", "TOSWBaseSpritePFXManager", 0x008886A4, 0x00888714, 4750100, 4, "efffeeff"),
]

# 1 InitTable entries block (32 B = 4 entries x (PPTypeInfo + FieldOffset)) on TOSWLensFlare
LENSFLARE_INITTABLE = {
    "unit": "OSWLensFlare",
    "cls": "TOSWLensFlare",
    "vmt_va": 0x0057F2BC,
    "entries_va": 0x0057F376,
    "file_offset": 1566582,
    "size": 32,
    "fields": [
        ("FSin20Res", 0x0057F220, 0xCC),
        ("FCos20Res", 0x0057F220, 0xD0),
        ("FSinRes", 0x0057F248, 0xD4),
        ("FCosRes", 0x0057F248, 0xD8),
    ],
}


def sha256_bytes(b: bytes) -> str:
    return hashlib.sha256(b).hexdigest()


class PEImage:
    """Minimal 32-bit PE reader for VMT, InitTable, and DMT inspection."""

    def __init__(self, data: bytes) -> None:
        self.data = data
        pe_off = struct.unpack_from("<I", data, 0x3C)[0]
        if data[pe_off:pe_off + 4] != b"PE\0\0":
            raise RuntimeError("Invalid PE header")
        num_sec = struct.unpack_from("<H", data, pe_off + 6)[0]
        opt_sz = struct.unpack_from("<H", data, pe_off + 20)[0]
        self.image_base = struct.unpack_from("<I", data, pe_off + 52)[0]
        sec_off = pe_off + 24 + opt_sz
        self.sections: list[tuple[int, int, int, int]] = []
        for i in range(num_sec):
            vsz, rva, rsz, ptr = struct.unpack_from("<IIII", data, sec_off + 40 * i + 8)
            self.sections.append((self.image_base + rva, max(vsz, rsz), ptr, rsz))

    def off(self, va: int) -> int | None:
        for base, span, ptr, rsz in self.sections:
            if base <= va < base + span:
                delta = va - base
                if delta < rsz:
                    return ptr + delta
        return None

    def u8(self, va: int) -> int:
        o = self.off(va)
        if o is None:
            raise RuntimeError(f"Unmapped VA {va:#x}")
        return self.data[o]

    def u16(self, va: int) -> int:
        o = self.off(va)
        if o is None:
            raise RuntimeError(f"Unmapped VA {va:#x}")
        return struct.unpack_from("<H", self.data, o)[0]

    def u32(self, va: int) -> int:
        o = self.off(va)
        if o is None:
            raise RuntimeError(f"Unmapped VA {va:#x}")
        return struct.unpack_from("<I", self.data, o)[0]

    def short_str(self, va: int) -> str:
        o = self.off(va)
        if o is None:
            raise RuntimeError(f"Unmapped VA {va:#x}")
        n = self.data[o]
        return self.data[o + 1:o + 1 + n].decode("latin1")

    def find_vmts(self) -> dict[str, int]:
        """Scan sections for Delphi 7 VMTs (vmtSelfPtr at vmt - 76 == vmt) and return {ClassName: vmt_va}."""
        out: dict[str, int] = {}
        for base, _span, ptr, rsz in self.sections:
            for rel in range(0, rsz - 76, 4):
                self_ptr = struct.unpack_from("<I", self.data, ptr + rel)[0]
                vmt_va = base + rel + 76
                if self_ptr != vmt_va:
                    continue
                name_va = struct.unpack_from("<I", self.data, ptr + rel + 32)[0]
                no = self.off(name_va)
                if no is None or no >= len(self.data):
                    continue
                nlen = self.data[no]
                if not (1 <= nlen <= 64) or no + 1 + nlen > len(self.data):
                    continue
                raw_name = self.data[no + 1:no + 1 + nlen]
                if not all(33 <= b < 127 for b in raw_name):
                    continue
                cls_name = raw_name.decode("latin1")
                if cls_name[0].isalpha() or cls_name[0] == "_":
                    out[cls_name] = vmt_va
        return out


def parse_init_table(img: PEImage, init_va: int) -> list[dict]:
    """Parse Delphi 7 vmtInitTable into list of {type_info_ptr, kind, name, el_size, el_type_ptr, var_type, offset}."""
    if init_va == 0:
        return []
    nlen = img.u8(init_va + 1)
    p = init_va + 2 + nlen
    _isz = img.u32(p)
    cnt = img.u32(p + 4)
    p += 8
    entries = []
    for i in range(cnt):
        tp_ptr = img.u32(p + i * 8)
        foff = img.u32(p + i * 8 + 4)
        tp = img.u32(tp_ptr)
        tk = img.u8(tp)
        tnlen = img.u8(tp + 1)
        tname = img.data[img.off(tp) + 2:img.off(tp) + 2 + tnlen].decode("latin1")
        entry = {
            "type_info_ptr": tp_ptr,
            "kind": tk,
            "type_name": tname,
            "offset": foff,
        }
        if tk == 17:  # tkDynArray
            td_off = img.off(tp) + 2 + tnlen
            el_size, el_type_ptr, var_type = struct.unpack_from("<III", img.data, td_off)
            entry["el_size"] = el_size
            entry["el_type_ptr"] = el_type_ptr
            entry["var_type"] = var_type
        entries.append(entry)
    return entries


def parse_dmt_indices(img: PEImage, dmt_va: int) -> bytes:
    """Return raw little-endian word array of dynamic method indices from vmtDynamicTable."""
    if dmt_va == 0:
        return b""
    cnt = img.u16(dmt_va)
    o = img.off(dmt_va)
    assert o is not None
    return img.data[o + 2:o + 2 + 2 * cnt]


def compile_witness() -> tuple[bytes, float]:
    t0 = time.perf_counter()
    with tempfile.TemporaryDirectory() as td:
        tdp = Path(td)
        shutil.copy2(DPR_PATH, tdp / DPR_PATH.name)
        shutil.copytree(DECL_DIR, tdp / "declarations")
        cmd = [
            str(DCC32_PATH), "-B", "-GD", "-Q",
            f"-U{DELPHI_LIB};{tdp / 'declarations'}",
            f"-N{tdp}",
            f"-E{tdp}",
            DPR_PATH.name,
        ]
        res = subprocess.run(cmd, cwd=str(tdp), capture_output=True, text=True)
        if res.returncode != 0:
            raise RuntimeError(f"DCC32 failed (rc={res.returncode}):\n{res.stdout}\n{res.stderr}")
        dll_path = tdp / "Wave4Part2.dll"
        if not dll_path.exists():
            raise RuntimeError("DCC32 succeeded but Wave4Part2.dll not found")
        dll_bytes = dll_path.read_bytes()
    return dll_bytes, round(time.perf_counter() - t0, 3)


def run_verify(check_only: bool) -> dict:
    t0 = time.perf_counter()

    sys.path.insert(0, str(REPO / "decomp" / "toolchain" / "c3"))
    import git_merkle_anchor as GMA
    import data_layers as DL

    # 1. Load baseline image, anchor, and PE relocations
    blob = (REPO / "decomp" / "game" / "cossacks.exe").read_bytes()
    actual_sha = sha256_bytes(blob)
    if actual_sha != BINARY_SHA256:
        raise RuntimeError(f"Baseline SHA mismatch: {actual_sha} != {BINARY_SHA256}")

    native = PEImage(blob)
    relocs = DL.parse_pe_relocs(blob)
    anchor = json.loads((REPO / "recovery" / "anchor.json").read_text(encoding="utf-8"))
    _, base_avail = GMA.load_anchor_state(anchor)

    def read_fn(p: str) -> bytes:
        return (REPO / p.replace("\\", "/")).read_bytes()

    # Collect occupied file ranges from all other existing data-layers to enforce zero overlap
    # (race-free while sibling Wave 4 agents may be writing their own verify.py concurrently).
    layers_dir = LAYER_PATH.parent
    other_occupied: list[tuple[int, int]] = []
    other_layer_count = 0
    if layers_dir.exists():
        for lp in sorted(layers_dir.glob("*.json")):
            if lp.stem == LAYER_NAME:
                continue
            try:
                other = json.loads(lp.read_bytes())
            except Exception:
                continue
            if other.get("name") == LAYER_NAME:
                continue
            other_layer_count += 1
            for w in other.get("writes", []):
                other_occupied.append((w["file_offset"], w["file_offset"] + w["size"]))

    # 2. Compile Wave4Part2.dpr with pinned DCC32.EXE (-B -GD)
    dll_bytes, dcc_seconds = compile_witness()
    compiled = PEImage(dll_bytes)
    wvmts = compiled.find_vmts()
    print(f"[dcc32] Compiled Wave4Part2.dll ({len(dll_bytes)} B, {len(wvmts)} VMTs) in {dcc_seconds}s")

    # 3. Verify external ancestor classes match native vmtInstanceSize
    for anc_name, anc_vmt, anc_sz in ANCESTOR_CLASSES:
        if anc_name not in wvmts:
            raise RuntimeError(f"Ancestor {anc_name} missing from compiled Wave4Part2.dll")
        wsz = compiled.u32(wvmts[anc_name] - 40)
        nsz = native.u32(anc_vmt - 40)
        if wsz != anc_sz or nsz != anc_sz:
            raise RuntimeError(f"Ancestor {anc_name}: compiled={wsz} native={nsz} expected={anc_sz}")

    writes: list[dict] = []
    class_records: list[dict] = []

    def assert_unowned_in_anchor(fo: int, sz: int, label: str) -> None:
        for o in range(fo, fo + sz):
            if base_avail[o] != 0:
                raise RuntimeError(f"{label}: file_offset {o} already owned in anchor (avail={base_avail[o]})")

    # 4. Verify all 22 target classes (vmtInstanceSize + full InitTable & DMT parity)
    for unit_name, cls_name, vmt_va, is_va, file_off, expected_sz, par_cls, par_sz in TARGET_CLASSES:
        if cls_name not in wvmts:
            raise RuntimeError(f"Target {cls_name} missing from compiled Wave4Part2.dll")
        wv = wvmts[cls_name]

        # Check class name & parent chain
        n_cls_name = native.short_str(native.u32(vmt_va - 44))
        w_cls_name = compiled.short_str(compiled.u32(wv - 44))
        if n_cls_name != cls_name or w_cls_name != cls_name:
            raise RuntimeError(f"{cls_name}: name mismatch native={n_cls_name!r} compiled={w_cls_name!r}")

        w_par_ptr = compiled.u32(wv - 36)
        w_par_vmt = compiled.u32(w_par_ptr)
        w_par_name = compiled.short_str(compiled.u32(w_par_vmt - 44))
        w_par_sz = compiled.u32(w_par_vmt - 40)
        if w_par_name != par_cls or w_par_sz != par_sz:
            raise RuntimeError(f"{cls_name}: compiled parent {w_par_name}({w_par_sz}) != {par_cls}({par_sz})")

        # Check vmtInstanceSize
        compiled_is = compiled.u32(wv - 40)
        native_is = native.u32(is_va)
        if is_va != vmt_va - 40:
            raise RuntimeError(f"{cls_name}: is_va {is_va:#x} != vmt_va - 40")
        if native.off(is_va) != file_off:
            raise RuntimeError(f"{cls_name}: file_offset {file_off} != mapped {native.off(is_va)}")
        if compiled_is != expected_sz or native_is != expected_sz:
            raise RuntimeError(f"{cls_name}: compiled_is={compiled_is} native_is={native_is} expected={expected_sz}")

        # Check InitTable parity (for every class that has one on either side)
        n_it = parse_init_table(native, native.u32(vmt_va - 64))
        w_it = parse_init_table(compiled, compiled.u32(wv - 64))
        if [(e["offset"], e["kind"]) for e in n_it] != [(e["offset"], e["kind"]) for e in w_it]:
            raise RuntimeError(f"{cls_name}: InitTable mismatch native={n_it} compiled={w_it}")

        # Check DMT parity (for every class that has one on either side)
        n_dmt = parse_dmt_indices(native, native.u32(vmt_va - 48))
        w_dmt = parse_dmt_indices(compiled, compiled.u32(wv - 48))
        if n_dmt != w_dmt:
            raise RuntimeError(f"{cls_name}: DMT mismatch native={n_dmt.hex()} compiled={w_dmt.hex()}")

        # Verify anchor availability & baseline bytes & non-relocated
        assert_unowned_in_anchor(file_off, 4, f"{unit_name}.{cls_name}.vmtInstanceSize")
        if is_va in relocs:
            raise RuntimeError(f"{cls_name}: unexpected PE reloc on vmtInstanceSize at {is_va:#x}")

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
            "parent": par_cls,
            "vmt": f"0x{vmt_va:08x}",
            "is_va": f"0x{is_va:08x}",
            "file_offset": file_off,
            "instance_size": compiled_is,
            "bytes_hex": emitted.hex(),
            "init_table_fields": len(w_it),
            "dmt_index_bytes": len(w_dmt),
        })

    # 5. Verify all 4 DMT index tables (16 B) emitted verbatim by DCC32.EXE
    dmt_records = []
    for unit_name, cls_name, vmt_va, idx_va, file_off, sz, expected_hex in TARGET_DMT_ITEMS:
        wv = wvmts[cls_name]
        w_dmt = parse_dmt_indices(compiled, compiled.u32(wv - 48))
        n_dmt_va = native.u32(vmt_va - 48)
        if n_dmt_va + 2 != idx_va:
            raise RuntimeError(f"{cls_name}: native DMT idx VA {n_dmt_va + 2:#x} != {idx_va:#x}")
        if native.off(idx_va) != file_off:
            raise RuntimeError(f"{cls_name}: DMT file_offset {file_off} != {native.off(idx_va)}")
        if len(w_dmt) != sz or w_dmt.hex() != expected_hex:
            raise RuntimeError(f"{cls_name}: compiled DMT {w_dmt.hex()} != expected {expected_hex}")
        assert_unowned_in_anchor(file_off, sz, f"{unit_name}.{cls_name}.vmtDynamicTable.Indices")
        for va_check in range(idx_va, idx_va + sz):
            if va_check in relocs:
                raise RuntimeError(f"{cls_name}: unexpected PE reloc inside DMT indices at {va_check:#x}")
        baseline_slice = blob[file_off:file_off + sz]
        if w_dmt != baseline_slice:
            raise RuntimeError(f"{cls_name}: DMT emitted {w_dmt.hex()} != baseline {baseline_slice.hex()}")

        writes.append({
            "va": idx_va,
            "file_offset": file_off,
            "size": sz,
            "bytes_hex": w_dmt.hex(),
            "baseline_sha256": sha256_bytes(baseline_slice),
            "symbol": f"{unit_name}.{cls_name}.vmtDynamicTable.Indices",
            "role": "class_metadata_dmt_indices",
        })
        dmt_records.append({
            "unit": unit_name,
            "cls": cls_name,
            "va": f"0x{idx_va:08x}",
            "file_offset": file_off,
            "size": sz,
            "bytes_hex": w_dmt.hex(),
        })

    # 6. Verify TOSWLensFlare InitTable (32 B: 4 entries x [PPTypeInfo (relocated) + FieldOffset])
    lf = LENSFLARE_INITTABLE
    lf_wv = wvmts[lf["cls"]]
    lf_w_it = parse_init_table(compiled, compiled.u32(lf_wv - 64))
    lf_n_it = parse_init_table(native, native.u32(lf["vmt_va"] - 64))
    if len(lf_w_it) != 4 or len(lf_n_it) != 4:
        raise RuntimeError(f"TOSWLensFlare InitTable count mismatch: compiled={len(lf_w_it)} native={len(lf_n_it)}")

    # Verify exact dynamic-array TTypeData and exact sharing pattern:
    # entries [0, 1] share one anonymous array-of-Single TypeInfo; entries [2, 3] share a distinct second one.
    if not (lf_w_it[0]["type_info_ptr"] == lf_w_it[1]["type_info_ptr"]
            and lf_w_it[2]["type_info_ptr"] == lf_w_it[3]["type_info_ptr"]
            and lf_w_it[0]["type_info_ptr"] != lf_w_it[2]["type_info_ptr"]):
        raise RuntimeError(f"TOSWLensFlare compiled InitTable sharing pattern mismatch: {lf_w_it}")
    if not (lf_n_it[0]["type_info_ptr"] == lf_n_it[1]["type_info_ptr"]
            and lf_n_it[2]["type_info_ptr"] == lf_n_it[3]["type_info_ptr"]
            and lf_n_it[0]["type_info_ptr"] != lf_n_it[2]["type_info_ptr"]):
        raise RuntimeError(f"TOSWLensFlare native InitTable sharing pattern mismatch: {lf_n_it}")

    assert_unowned_in_anchor(lf["file_offset"], lf["size"], "OSWLensFlare.TOSWLensFlare.InitTable")
    lf_records = []
    for idx, (fname, expected_tp_ptr, expected_off) in enumerate(lf["fields"]):
        we = lf_w_it[idx]
        ne = lf_n_it[idx]
        if (we["kind"] != 17 or we["el_size"] != 4 or we["el_type_ptr"] != 0 or we["var_type"] != 4):
            raise RuntimeError(f"TOSWLensFlare.{fname}: compiled dynarray TypeData mismatch: {we}")
        if (ne["kind"] != 17 or ne["el_size"] != 4 or ne["el_type_ptr"] != 0 or ne["var_type"] != 4):
            raise RuntimeError(f"TOSWLensFlare.{fname}: native dynarray TypeData mismatch: {ne}")
        if we["offset"] != expected_off or ne["offset"] != expected_off:
            raise RuntimeError(f"TOSWLensFlare.{fname}: offset mismatch compiled={we['offset']:#x} native={ne['offset']:#x} expected={expected_off:#x}")
        if ne["type_info_ptr"] != expected_tp_ptr:
            raise RuntimeError(f"TOSWLensFlare.{fname}: native TypeInfo ptr {ne['type_info_ptr']:#x} != {expected_tp_ptr:#x}")

        ptr_va = lf["entries_va"] + idx * 8
        ptr_fo = lf["file_offset"] + idx * 8
        off_va = ptr_va + 4
        off_fo = ptr_fo + 4

        if native.off(ptr_va) != ptr_fo or native.off(off_va) != off_fo:
            raise RuntimeError(f"TOSWLensFlare.{fname}: VA/file_offset mismatch")
        if ptr_va not in relocs:
            raise RuntimeError(f"TOSWLensFlare.{fname}: missing expected PE HIGHLOW reloc at {ptr_va:#x}")
        if off_va in relocs:
            raise RuntimeError(f"TOSWLensFlare.{fname}: unexpected PE reloc on offset at {off_va:#x}")

        ptr_bytes = struct.pack("<I", expected_tp_ptr)
        off_bytes = struct.pack("<I", we["offset"])
        if blob[ptr_fo:ptr_fo + 4] != ptr_bytes:
            raise RuntimeError(f"TOSWLensFlare.{fname}: ptr bytes mismatch")
        if blob[off_fo:off_fo + 4] != off_bytes:
            raise RuntimeError(f"TOSWLensFlare.{fname}: offset bytes mismatch")

        writes.append({
            "va": ptr_va,
            "file_offset": ptr_fo,
            "size": 4,
            "bytes_hex": ptr_bytes.hex(),
            "baseline_sha256": sha256_bytes(ptr_bytes),
            "reloc_target_va": expected_tp_ptr,
            "symbol": f"OSWLensFlare.TOSWLensFlare.InitTable[{idx}].{fname}.TypeInfoPtr",
            "role": "class_metadata_init_table_typeinfo_ptr",
        })
        writes.append({
            "va": off_va,
            "file_offset": off_fo,
            "size": 4,
            "bytes_hex": off_bytes.hex(),
            "baseline_sha256": sha256_bytes(off_bytes),
            "symbol": f"OSWLensFlare.TOSWLensFlare.InitTable[{idx}].{fname}.FieldOffset",
            "role": "class_metadata_init_table_field_offset",
        })
        lf_records.append({
            "index": idx,
            "field": fname,
            "ptr_va": f"0x{ptr_va:08x}",
            "reloc_target_va": f"0x{expected_tp_ptr:08x}",
            "offset_va": f"0x{off_va:08x}",
            "field_offset": f"0x{we['offset']:02x}",
        })

    writes.sort(key=lambda w: w["file_offset"])
    total_bytes = sum(w["size"] for w in writes)
    if total_bytes != 136 or len(writes) != 34:
        raise RuntimeError(f"Unexpected total: writes={len(writes)} bytes={total_bytes}")

    # 7. Pin all source inputs (pure LF check + SHA-256)
    exp_rel = "decomp/experiments/wave4-cmw-part2-20261215"
    layer_inputs: dict[str, str] = {}
    pas_files = sorted(DECL_DIR.glob("*.pas"))
    for p in pas_files:
        raw = p.read_bytes()
        if b"\r\n" in raw:
            raise RuntimeError(f"CRLF found in {p.name}")
        layer_inputs[f"{exp_rel}/declarations/{p.name}"] = sha256_bytes(raw)
    dpr_raw = DPR_PATH.read_bytes()
    if b"\r\n" in dpr_raw:
        raise RuntimeError("CRLF found in Wave4Part2.dpr")
    layer_inputs[f"{exp_rel}/Wave4Part2.dpr"] = sha256_bytes(dpr_raw)
    verify_raw = Path(__file__).read_bytes()
    if b"\r\n" in verify_raw:
        raise RuntimeError("CRLF found in verify.py")
    layer_inputs[f"{exp_rel}/verify.py"] = sha256_bytes(verify_raw)

    proof_obj = {
        "schema": 1,
        "name": LAYER_NAME,
        "binary_sha256": BINARY_SHA256,
        "compiler": "decomp/recovered/tools/Delphi7/bin/DCC32.EXE",
        "compiler_flags": ["-B", "-GD", "-Q"],
        "dcc32_dll_bytes": len(dll_bytes),
        "total_classes": len(class_records),
        "vmt_instance_size_bytes": 88,
        "dmt_index_items": len(dmt_records),
        "dmt_index_bytes": 16,
        "init_table_bytes": 32,
        "total_writes": len(writes),
        "total_bytes": total_bytes,
        "classes": class_records,
        "dmt_items": dmt_records,
        "lensflare_init_table": lf_records,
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

    # 8. Validate schema + zero overlap with ALL existing data-layers + poisoned-opaque replay
    DL.validate_layer_schema(layer_obj)
    rebuilt_solo, solo_report = DL.verify_and_apply(
        blob,
        [layer_obj],
        blob,
        read=read_fn,
        occupied_file_ranges=other_occupied,
        poisoned_replay=True,
    )
    if sha256_bytes(rebuilt_solo) != BINARY_SHA256:
        raise RuntimeError("Poisoned replay SHA mismatch")

    elapsed = round(time.perf_counter() - t0, 3)
    print(
        f"[PASS] {LAYER_NAME}: {len(class_records)} classes (88 B) + 4 DMTs (16 B) + "
        f"TOSWLensFlare InitTable (32 B) = {total_bytes} / 136 B, "
        f"disjoint_vs_other_layers={other_layer_count} ({len(other_occupied)} spans, 0 overlap), "
        f"poisoned_replay={solo_report['output_sha256'][:16]}..., elapsed={elapsed}s"
    )
    return proof_obj


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true", help="Verify existing proof.json and data-layer JSON without writing")
    args = ap.parse_args()
    run_verify(check_only=args.check)


if __name__ == "__main__":
    main()
