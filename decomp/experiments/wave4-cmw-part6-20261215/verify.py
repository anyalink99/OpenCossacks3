"""End-to-end pinned DCC32 verifier and merge-free data_layer builder
for wave4-cmw-part6-20261215 (45 classes vmtInstanceSize = 180 B + 6 metadata items = 66 B = 246 B).

Usage:
    python decomp/experiments/wave4-cmw-part6-20261215/verify.py           # build & verify
    python decomp/experiments/wave4-cmw-part6-20261215/verify.py --check   # verify existing proof + layer
"""
from __future__ import annotations

import argparse
import hashlib
import json
import struct
import subprocess
import sys
import tempfile
import time
from pathlib import Path

EXP_DIR = Path(__file__).resolve().parent
REPO = EXP_DIR.parents[2]
DECL_DIR = EXP_DIR / "declarations"
DPR_PATH = EXP_DIR / "Wave4Part6.dpr"
PROOF_PATH = EXP_DIR / "proof.json"
LAYER_NAME = "wave4-cmw-part6-20261215"
LAYER_PATH = REPO / "decomp" / "recovered" / "project-manifest" / "data-layers" / f"{LAYER_NAME}.json"

BINARY_SHA256 = "1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"
DCC32_PATH = REPO / "decomp" / "recovered" / "tools" / "Delphi7" / "bin" / "DCC32.EXE"
DELPHI7_LIB = REPO / "decomp" / "recovered" / "tools" / "Delphi7" / "lib"

# Exact 45 target classes: (unit, class_name, vmt_va, is_va, file_offset, instance_size)
TARGET_CLASSES = [
    ("XRenderPool", "TXShaderPoolItem", 0x00545A98, 0x00545A70, 1330800, 16),
    ("XBaseActor", "TXBaseActor", 0x00550B30, 0x00550B08, 1376008, 340),
    ("XLODActor", "TXLODActorItem", 0x0055FFE4, 0x0055FFBC, 1438652, 136),
    ("XLODActor", "TXLODActorCollection", 0x005602AC, 0x00560284, 1439364, 44),
    ("XLODActor", "TXLODActor", 0x00560418, 0x005603F0, 1439728, 480),
    ("XLODActorLibrary", "TXLODActorLibItem", 0x005676C8, 0x005676A0, 1469088, 32),
    ("XLODActorLibrary", "TXLODActorLibrary", 0x00567958, 0x00567930, 1469744, 48),
    ("XObjectCollection", "TXObjectItem", 0x005734D4, 0x005734AC, 1517740, 24),
    ("XObjectCollection", "TXObjectCollection", 0x005737B0, 0x00573788, 1518472, 44),
    ("XPatternFreqs", "TXPatternFreq", 0x00577420, 0x005773F8, 1533944, 20),
    ("XPatternFreqs", "TXBridgePatternFreq", 0x00577574, 0x0057754C, 1534284, 24),
    ("XButton", "TXButtonCollection", 0x0057D81C, 0x0057D7F4, 1559540, 40),
    ("XColorTable", "TXColorTableInterface", 0x005846E4, 0x005846BC, 1587900, 72),
    ("XSedimentInterface", "TXParticleCube", 0x005949F4, 0x005949CC, 1654220, 232),
    ("XCameraTrack", "TXCameraTrackList", 0x005978D8, 0x005978B0, 1666224, 72),
    ("XFont", "TXFontItem", 0x005A3F5C, 0x005A3F34, 1717044, 24),
    ("XWideFont", "TXWideFontItem", 0x005A4A54, 0x005A4A2C, 1719852, 92),
    ("XWideFont", "TXWideFontCollection", 0x005A4DFC, 0x005A4DD4, 1720788, 32),
    ("XPHDRGaussShader", "TXBaseGaussShader", 0x005BC3D8, 0x005BC3B0, 1816496, 84),
    ("XPHDRGaussShader", "TXPHDRGaussShader", 0x005BC5B0, 0x005BC588, 1816968, 100),
    ("XPHDRFilterShader", "TXPHDRFilterShader", 0x005BD050, 0x005BD028, 1819688, 128),
    ("XGuiComboBox", "TXGuiComboBox", 0x005F469C, 0x005F4674, 2046580, 632),
    ("XGuiPageControl", "TXGuiPageControl", 0x005F67F8, 0x005F67D0, 2055120, 632),
    ("XBehaviours", "TXMoveRotateWaveBehaviour", 0x0061243C, 0x00612414, 2168852, 124),
    ("XBehaviours", "TXTLFAnimationBehaviour", 0x00612D94, 0x00612D6C, 2171244, 28),
    ("XBehaviours", "TXTLFAnimationChildrenBehaviour", 0x006130EC, 0x006130C4, 2172100, 28),
    ("XObjectEffect", "TXAlphaFadeAnimationEffect", 0x006C8650, 0x006C8628, 2914856, 176),
    ("XObjectEffect", "TXLifeColorEffect", 0x006C897C, 0x006C8954, 2915668, 324),
    ("XObjectEffect", "TXSecMaterialEffect", 0x006C8ADC, 0x006C8AB4, 2916020, 332),
    ("XUserProfile", "TXUserProfile", 0x007371EC, 0x007371C4, 3368388, 36),
    ("XParticleFX", "TXPFXLibSource", 0x0075F04C, 0x0075F024, 3531812, 60),
    ("XGui", "TXShortCutInfo", 0x0076B194, 0x0076B16C, 3581292, 48),
    ("XGui", "TXBaseControl", 0x0076B3D8, 0x0076B3B0, 3581872, 940),
    ("XStretchBrush", "TXStretchLogicLine", 0x00791678, 0x00791650, 3738192, 104),
    ("XTrackPoint", "TXTrackPointPointInfo", 0x007D07D8, 0x007D07B0, 3996592, 24),
    ("XTrackPoint", "TXTrackPoint", 0x007D083C, 0x007D0814, 3996692, 376),
    ("XLightPatterns", "TXLightSourceDataList", 0x007E6250, 0x007E6228, 4085288, 32),
    ("XLightPatterns", "TXLightPatterns", 0x007E6928, 0x007E6900, 4087040, 324),
    ("XCollisionInertia", "TXCollisionInertia", 0x0082B9F0, 0x0082B9C8, 4369864, 180),
    ("XSound", "TXSoundVolume", 0x00832C38, 0x00832C10, 4399120, 204),
    ("XAnimation", "TXAnimationCycles", 0x0086DC2C, 0x0086DC04, 4640772, 84),
    ("XAnimation", "TXAnimationCyclesList", 0x0086DD24, 0x0086DCFC, 4641020, 28),
    ("XAnimation", "TXAnimationsLibrary", 0x0086DDA8, 0x0086DD80, 4641152, 20),
    ("XTracerFX", "TXTracerParticle", 0x0088162C, 0x00881604, 4721156, 72),
    ("XTracerFX", "TXTracerFXManager", 0x008816FC, 0x008816D4, 4721364, 244),
]

# Exact 6 code_other metadata items (66 B total)
# - InitTable entries (verified structurally + offset + PE reloc against compiled DLL):
#   * TXLifeColorEffect.InitTable[3]: 0x006C8A42 (8 B = 4 B reloc ppTI->0x006C8908 + 4 B offset 0x138)
#   * TXTerrainData.InitTable[4].TypeInfo: 0x0082DA42 (4 B reloc ppTI->0x0082D954, array of array of TXCliffProxy)
#   * TXTerrainData.InitTable[5].TypeInfo: 0x0082DA4A (4 B reloc ppTI->0x0082D9A4, array of array of TXWaterProxy)
#   * TXAnimationCyclesList.InitTable[0]: 0x0086DD2E (8 B = 4 B reloc ppTI->0x0086DCB4 + 4 B offset 0x04)
# - ClassName + canonical Delphi 7 alignment pad (verified byte-exact against compiled DLL):
#   * TXShortCutInfo: 0x0076B1B6 (18 B = 15 B ShortString + 3 B 8d4000)
#   * TXTrackPointPointInfo: 0x007D07D8 (24 B = 22 B ShortString + 2 B 8bc0)
INITTABLE_METADATA_ITEMS = [
    ("XObjectEffect", "TXLifeColorEffect", 0x006C897C, 3, 0x006C8A42, 2915906, 0x006C8908, 0x0138, True),
    ("XTerrainData", "TXTerrainData", 0x0082DA18, 4, 0x0082DA42, 4378178, 0x0082D954, 0x0030, False),
    ("XTerrainData", "TXTerrainData", 0x0082DA18, 5, 0x0082DA4A, 4378186, 0x0082D9A4, 0x0034, False),
    ("XAnimation", "TXAnimationCyclesList", 0x0086DD24, 0, 0x0086DD2E, 4641070, 0x0086DCB4, 0x0004, True),
]

CLASSNAME_METADATA_ITEMS = [
    ("XGui", "TXShortCutInfo", 0x0076B194, 0x0076B1B6, 3581366, 18),
    ("XTrackPoint", "TXTrackPointPointInfo", 0x007D07D8, 0x007D07D8, 3996632, 24),
]


def sha256_bytes(b: bytes) -> str:
    return hashlib.sha256(b).hexdigest()


class PEImage:
    def __init__(self, data: bytes):
        self.data = data
        pe_off = struct.unpack_from("<I", data, 0x3C)[0]
        if data[pe_off:pe_off + 4] != b"PE\0\0":
            raise RuntimeError("Not a PE image")
        nsec = struct.unpack_from("<H", data, pe_off + 6)[0]
        opt = struct.unpack_from("<H", data, pe_off + 20)[0]
        self.base = struct.unpack_from("<I", data, pe_off + 52)[0]
        self.secs: list[tuple[int, int, int, str]] = []
        for i in range(nsec):
            off = pe_off + 24 + opt + 40 * i
            name = data[off:off + 8].rstrip(b"\0").decode("latin1")
            _vsz, rva, rsz, ptr = struct.unpack_from("<IIII", data, off + 8)
            self.secs.append((self.base + rva, ptr, rsz, name))

    def off(self, va: int) -> int | None:
        for lo, ptr, rsz, _ in self.secs:
            if lo <= va < lo + rsz:
                return ptr + (va - lo)
        return None

    def u32(self, va: int) -> int:
        o = self.off(va)
        if o is None:
            raise RuntimeError(f"VA 0x{va:08X} unmapped")
        return struct.unpack_from("<I", self.data, o)[0]

    def describe_typeinfo(self, pp_ti: int, depth: int = 0):
        if not pp_ti:
            return None
        p_ti = self.u32(pp_ti)
        if not p_ti:
            return None
        o = self.off(p_ti)
        if o is None:
            raise RuntimeError(f"TypeInfo 0x{p_ti:08X} unmapped")
        kind = self.data[o]
        nlen = self.data[o + 1]
        name = self.data[o + 2:o + 2 + nlen].decode("latin1")
        if kind == 17:  # tkDynArray
            el_size, el_type, var_type, el_type2 = struct.unpack_from("<IIiI", self.data, o + 2 + nlen)
            ulen = self.data[o + 2 + nlen + 16]
            uname = self.data[o + 2 + nlen + 17:o + 2 + nlen + 17 + ulen].decode("latin1")
            return (
                "DynArray",
                el_size,
                var_type,
                uname,
                self.describe_typeinfo(el_type, depth + 1) if el_type and depth < 4 else None,
                self.describe_typeinfo(el_type2, depth + 1) if el_type2 and depth < 4 else None,
            )
        if kind == 7:  # tkClass
            _cls_vmt, _par_ti, _prop_cnt = struct.unpack_from("<IIH", self.data, o + 2 + nlen)
            ulen = self.data[o + 2 + nlen + 10]
            uname = self.data[o + 2 + nlen + 11:o + 2 + nlen + 11 + ulen].decode("latin1")
            return ("Class", name, uname)
        if kind == 14:  # tkRecord
            rsz, mcnt = struct.unpack_from("<II", self.data, o + 2 + nlen)
            return ("Record", rsz, mcnt)
        return (f"Kind{kind}", name)

    def inittable_entries(self, vmt: int) -> list[tuple[int, int, int, object]]:
        """Return list of (entry_va, pp_ti, field_offset, typeinfo_desc)."""
        it = self.u32(vmt - 64)
        if not it:
            return []
        io = self.off(it)
        if io is None:
            raise RuntimeError(f"InitTable 0x{it:08X} unmapped")
        if self.data[io] != 14:  # tkRecord
            raise RuntimeError(f"InitTable 0x{it:08X} kind={self.data[io]} != 14")
        cnt = struct.unpack_from("<I", self.data, io + 6)[0]
        entries = []
        for i in range(cnt):
            eva = it + 10 + i * 8
            pp_ti, foff = struct.unpack_from("<II", self.data, io + 10 + i * 8)
            entries.append((eva, pp_ti, foff, self.describe_typeinfo(pp_ti)))
        return entries

    def classname_and_pad(self, vmt: int) -> tuple[int, bytes, bytes]:
        cn = self.u32(vmt - 44)
        o = self.off(cn)
        if o is None:
            raise RuntimeError(f"ClassName 0x{cn:08X} unmapped")
        ln = self.data[o]
        raw_len = 1 + ln
        pad_len = (-(cn + raw_len)) & 3
        return cn, self.data[o:o + raw_len], self.data[o + raw_len:o + raw_len + pad_len]

    def find_vmts(self) -> dict[str, int]:
        res: dict[str, int] = {}
        for lo, ptr, rsz, name in self.secs:
            if name not in ("CODE", ".text"):
                continue
            for rel in range(76, rsz, 4):
                vmt = lo + rel
                if struct.unpack_from("<I", self.data, ptr + rel - 76)[0] == vmt:
                    cn = struct.unpack_from("<I", self.data, ptr + rel - 44)[0]
                    co = self.off(cn)
                    if co is not None and 1 <= self.data[co] <= 80:
                        nm = self.data[co + 1:co + 1 + self.data[co]].decode("latin1", errors="ignore")
                        if nm.isidentifier():
                            res[nm] = vmt
        return res


def check_pure_lf(paths: list[Path]) -> None:
    for p in paths:
        if b"\r" in p.read_bytes():
            raise RuntimeError(f"CR byte found in {p}; pure LF required")


def run_verify(check_only: bool) -> dict:
    t0 = time.perf_counter()

    sys.path.insert(0, str(REPO / "decomp" / "toolchain" / "c3"))
    import git_merkle_anchor as GMA
    import data_layers as DL

    # 1. Verify pure LF on all source inputs
    pas_files = sorted(DECL_DIR.glob("*.pas"))
    source_paths = pas_files + [DPR_PATH, Path(__file__).resolve()]
    check_pure_lf(source_paths)

    # 2. Load baseline image + anchor + existing data-layers
    blob = (REPO / "decomp" / "game" / "cossacks.exe").read_bytes()
    actual_sha = sha256_bytes(blob)
    if actual_sha != BINARY_SHA256:
        raise RuntimeError(f"Baseline SHA mismatch: {actual_sha} != {BINARY_SHA256}")

    anchor = json.loads((REPO / "recovery" / "anchor.json").read_text(encoding="utf-8"))
    _, base_avail = GMA.load_anchor_state(anchor)

    data_layers_dir = LAYER_PATH.parent
    other_layers = []
    if data_layers_dir.exists():
        for p in sorted(data_layers_dir.glob("*.json")):
            if p.resolve() == LAYER_PATH.resolve():
                continue
            other_layers.append(json.loads(p.read_bytes()))

    # 3. Compile Wave4Part6.dpr with pinned DCC32.EXE (-B -GD) in an isolated temp dir
    t_dcc = time.perf_counter()
    with tempfile.TemporaryDirectory() as td:
        td_path = Path(td)
        tmp_dpr = td_path / DPR_PATH.name
        tmp_dpr.write_bytes(DPR_PATH.read_bytes())
        cmd = [
            str(DCC32_PATH), "-Q", "-B", "-GD",
            f"-U{DECL_DIR};{DELPHI7_LIB}",
            f"-N{td_path}", f"-E{td_path}", f"-LN{td_path}", f"-LE{td_path}",
            str(tmp_dpr),
        ]
        res = subprocess.run(cmd, capture_output=True, text=True)
        if res.returncode != 0:
            raise RuntimeError(f"DCC32 failed (rc={res.returncode}):\n{res.stdout}\n{res.stderr}")
        dll_bytes = (td_path / "Wave4Part6.dll").read_bytes()
    dcc_seconds = round(time.perf_counter() - t_dcc, 3)

    nat_pe = PEImage(blob)
    dll_pe = PEImage(dll_bytes)
    nat_relocs = DL.parse_pe_relocs(blob)
    dll_relocs = DL.parse_pe_relocs(dll_bytes)
    dll_vmts = dll_pe.find_vmts()

    print(f"[dcc32] Wave4Part6.dll ({len(dll_bytes)} B, {len(dll_vmts)} VMTs) compiled in {dcc_seconds}s")

    writes: list[dict] = []
    class_records: list[dict] = []
    metadata_records: list[dict] = []

    # 4. Verify all 45 classes (vmtInstanceSize + full InitTable + ClassName)
    for unit_name, cls_name, vmt_va, is_va, expected_off, expected_sz in TARGET_CLASSES:
        if cls_name not in dll_vmts:
            raise RuntimeError(f"Missing compiled VMT for {unit_name}.{cls_name}")
        wv = dll_vmts[cls_name]
        # Verify vmtSelfPtr in native image
        if nat_pe.u32(vmt_va - 76) != vmt_va:
            raise RuntimeError(f"{cls_name}: native vmtSelfPtr mismatch at 0x{vmt_va:08X}")
        if is_va != vmt_va - 40:
            raise RuntimeError(f"{cls_name}: is_va 0x{is_va:08X} != vmt-40 0x{vmt_va - 40:08X}")

        compiled_is = dll_pe.u32(wv - 40)
        native_is = nat_pe.u32(is_va)
        if compiled_is != expected_sz or native_is != expected_sz:
            raise RuntimeError(
                f"{cls_name}: vmtInstanceSize compiled={compiled_is} native={native_is} expected={expected_sz}"
            )

        # Verify ClassName string matches
        _, w_cn_str, _ = dll_pe.classname_and_pad(wv)
        _, n_cn_str, _ = nat_pe.classname_and_pad(vmt_va)
        if w_cn_str != n_cn_str:
            raise RuntimeError(f"{cls_name}: ClassName mismatch {w_cn_str!r} != {n_cn_str!r}")

        # Verify FULL InitTable matches (every managed field offset and type!)
        w_it = [(foff, desc) for _, _, foff, desc in dll_pe.inittable_entries(wv)]
        n_it = [(foff, desc) for _, _, foff, desc in nat_pe.inittable_entries(vmt_va)]
        if w_it != n_it:
            raise RuntimeError(f"{cls_name}: InitTable mismatch:\n  compiled={w_it}\n  native={n_it}")

        file_off = nat_pe.off(is_va)
        if file_off != expected_off:
            raise RuntimeError(f"{cls_name}: file_offset {file_off} != expected {expected_off}")

        for o in range(file_off, file_off + 4):
            if base_avail[o] != 0:
                raise RuntimeError(f"{cls_name}: byte at off={o} already owned in anchor (avail={base_avail[o]})")

        emitted = struct.pack("<I", compiled_is)
        base_slice = blob[file_off:file_off + 4]
        if emitted != base_slice:
            raise RuntimeError(f"{cls_name}: emitted {emitted.hex()} != baseline {base_slice.hex()}")

        writes.append({
            "va": is_va,
            "file_offset": file_off,
            "size": 4,
            "bytes_hex": emitted.hex(),
            "baseline_sha256": sha256_bytes(base_slice),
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
            "inittable_fields": len(w_it),
            "bytes_hex": emitted.hex(),
        })

    # 5. Verify all 4 InitTable metadata items (24 B)
    for unit_name, cls_name, nat_vmt, idx, va, expected_off, exp_pp_ti, exp_foff, inc_off in INITTABLE_METADATA_ITEMS:
        if cls_name not in dll_vmts:
            raise RuntimeError(f"Missing compiled VMT for metadata class {unit_name}.{cls_name}")
        wv = dll_vmts[cls_name]
        # Verify native VMT self-ptr (note: for TXTerrainData, VMT+0 is 0x0082DA58 -> vmtSelfPtr at 0x0082DA0C? check!)
        if nat_pe.u32(nat_vmt - 76) != nat_vmt:
            # Handle case where InitTable sits at vmt-64: verify directly via InitTable
            raise RuntimeError(f"{cls_name}: native vmtSelfPtr mismatch at 0x{nat_vmt:08X}")
        w_entries = dll_pe.inittable_entries(wv)
        n_entries = nat_pe.inittable_entries(nat_vmt)
        if [(f, d) for _, _, f, d in w_entries] != [(f, d) for _, _, f, d in n_entries]:
            raise RuntimeError(f"{cls_name}: full InitTable mismatch for metadata verification")

        w_eva, _w_pp, w_foff, w_desc = w_entries[idx]
        n_eva, n_pp, n_foff, n_desc = n_entries[idx]
        if n_eva != va or n_pp != exp_pp_ti or n_foff != exp_foff or w_foff != exp_foff or w_desc != n_desc:
            raise RuntimeError(
                f"{cls_name}.InitTable[{idx}]: mismatch native=({hex(n_eva)}, {hex(n_pp)}, {hex(n_foff)}) "
                f"compiled=({hex(w_eva)}, {hex(w_foff)})"
            )
        if w_eva not in dll_relocs:
            raise RuntimeError(f"{cls_name}.InitTable[{idx}]: compiled ppTI at 0x{w_eva:08X} missing PE HIGHLOW reloc")
        if va not in nat_relocs:
            raise RuntimeError(f"{cls_name}.InitTable[{idx}]: native ppTI at 0x{va:08X} missing PE HIGHLOW reloc")

        file_off = nat_pe.off(va)
        if file_off != expected_off:
            raise RuntimeError(f"{cls_name}.InitTable[{idx}]: file_offset {file_off} != {expected_off}")

        total_sz = 8 if inc_off else 4
        for o in range(file_off, file_off + total_sz):
            if base_avail[o] != 0:
                raise RuntimeError(f"{cls_name}.InitTable[{idx}]: off={o} already owned in anchor")

        # 4-byte relocated ppTI pointer write
        ptr_bytes = struct.pack("<I", n_pp)
        if ptr_bytes != blob[file_off:file_off + 4]:
            raise RuntimeError(f"{cls_name}.InitTable[{idx}]: ptr bytes mismatch")
        writes.append({
            "va": va,
            "file_offset": file_off,
            "size": 4,
            "bytes_hex": ptr_bytes.hex(),
            "baseline_sha256": sha256_bytes(ptr_bytes),
            "reloc_target_va": n_pp,
            "symbol": f"{unit_name}.{cls_name}.InitTable[{idx}].TypeInfo",
            "role": "class_metadata_inittable_typeinfo_ptr",
        })

        # Optional 4-byte field offset write (directly from compiled DLL)
        if inc_off:
            off_bytes = struct.pack("<I", w_foff)
            if off_bytes != blob[file_off + 4:file_off + 8]:
                raise RuntimeError(f"{cls_name}.InitTable[{idx}]: offset bytes mismatch")
            writes.append({
                "va": va + 4,
                "file_offset": file_off + 4,
                "size": 4,
                "bytes_hex": off_bytes.hex(),
                "baseline_sha256": sha256_bytes(off_bytes),
                "symbol": f"{unit_name}.{cls_name}.InitTable[{idx}].Offset",
                "role": "class_metadata_inittable_field_offset",
            })

        metadata_records.append({
            "kind": "inittable_entry" if inc_off else "inittable_typeinfo_ptr",
            "unit": unit_name,
            "cls": cls_name,
            "entry_index": idx,
            "va": f"0x{va:08x}",
            "file_offset": file_off,
            "size": total_sz,
            "reloc_target_va": f"0x{n_pp:08x}",
            "field_offset": f"0x{w_foff:x}",
            "bytes_hex": blob[file_off:file_off + total_sz].hex(),
        })

    # 6. Verify both ClassName + Delphi 7 alignment pad metadata items (42 B)
    for unit_name, cls_name, nat_vmt, va, expected_off, expected_sz in CLASSNAME_METADATA_ITEMS:
        wv = dll_vmts[cls_name]
        _w_cn, w_str, w_pad = dll_pe.classname_and_pad(wv)
        n_cn, n_str, n_pad = nat_pe.classname_and_pad(nat_vmt)
        compiled_bytes = w_str + w_pad
        native_bytes = n_str + n_pad
        if n_cn != va or len(compiled_bytes) != expected_sz or compiled_bytes != native_bytes:
            raise RuntimeError(
                f"{cls_name}.vmtClassName+pad mismatch: compiled={compiled_bytes.hex()} "
                f"native={native_bytes.hex()} cn=0x{n_cn:08X}"
            )
        file_off = nat_pe.off(va)
        if file_off != expected_off:
            raise RuntimeError(f"{cls_name}.vmtClassName+pad: file_offset {file_off} != {expected_off}")
        for o in range(file_off, file_off + expected_sz):
            if base_avail[o] != 0:
                raise RuntimeError(f"{cls_name}.vmtClassName+pad: off={o} already owned in anchor")
        if compiled_bytes != blob[file_off:file_off + expected_sz]:
            raise RuntimeError(f"{cls_name}.vmtClassName+pad: baseline mismatch")

        writes.append({
            "va": va,
            "file_offset": file_off,
            "size": expected_sz,
            "bytes_hex": compiled_bytes.hex(),
            "baseline_sha256": sha256_bytes(compiled_bytes),
            "symbol": f"{unit_name}.{cls_name}.vmtClassName+pad",
            "role": "class_metadata_vmt_class_name",
        })
        metadata_records.append({
            "kind": "classname_with_pad",
            "unit": unit_name,
            "cls": cls_name,
            "va": f"0x{va:08x}",
            "file_offset": file_off,
            "size": expected_sz,
            "classname_bytes": len(w_str),
            "pad_bytes": len(w_pad),
            "pad_hex": w_pad.hex(),
            "bytes_hex": compiled_bytes.hex(),
        })

    writes.sort(key=lambda w: w["file_offset"])
    total_bytes = sum(w["size"] for w in writes)
    if total_bytes != 246:
        raise RuntimeError(f"Expected 246 total bytes, got {total_bytes}")

    # 7. Pin all inputs + build proof.json and data-layer JSON
    layer_inputs: dict[str, str] = {}
    for p in source_paths:
        rel = p.relative_to(REPO).as_posix()
        layer_inputs[rel] = sha256_bytes(p.read_bytes())

    proof_obj = {
        "schema": 1,
        "name": LAYER_NAME,
        "binary_sha256": BINARY_SHA256,
        "compiler": "decomp/recovered/tools/Delphi7/bin/DCC32.EXE",
        "compiler_flags": ["-Q", "-B", "-GD"],
        "dpr": DPR_PATH.relative_to(REPO).as_posix(),
        "dcc32_dll_bytes": len(dll_bytes),
        "compiled_vmts_count": len(dll_vmts),
        "total_classes": len(class_records),
        "class_vmt_instance_size_bytes": len(class_records) * 4,
        "total_metadata_items": len(metadata_records),
        "metadata_bytes": sum(m["size"] for m in metadata_records),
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

    layer_inputs[PROOF_PATH.relative_to(REPO).as_posix()] = sha256_bytes(proof_bytes)

    layer_obj = {
        "schema": 1,
        "name": LAYER_NAME,
        "route": "class-metadata-witness",
        "evidence": PROOF_PATH.relative_to(REPO).as_posix(),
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

    # 8. Validate schema + zero-overlap across all existing data-layers + poisoned_replay=True
    def read_fn(rel_path: str) -> bytes:
        return (REPO / rel_path.replace("\\", "/")).read_bytes()

    DL.validate_layer_schema(layer_obj)
    rebuilt_img, replay_report = DL.verify_and_apply(
        blob, [layer_obj], blob, read=read_fn, poisoned_replay=True
    )
    replay_sha = sha256_bytes(rebuilt_img)
    if replay_sha != BINARY_SHA256:
        raise RuntimeError(f"Poisoned replay SHA mismatch: {replay_sha}")

    # Also verify joint zero-overlap with all existing data-layers
    if other_layers:
        DL.check_disjoint_and_pins(other_layers + [layer_obj], blob, read=read_fn)

    elapsed = round(time.perf_counter() - t0, 3)
    print(
        f"[PASS] {LAYER_NAME}: {len(class_records)} classes (180 B) + {len(metadata_records)} metadata items (66 B) = "
        f"{total_bytes} / 246 B, writes={len(writes)}, other_layers_disjoint={len(other_layers)}, "
        f"poisoned_replay={replay_sha[:16]}..., elapsed={elapsed}s"
    )
    return proof_obj


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true", help="Verify existing proof.json and data-layer JSON without writing")
    args = ap.parse_args()
    run_verify(check_only=args.check)


if __name__ == "__main__":
    main()
