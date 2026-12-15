"""End-to-end pinned DCC32 verifier and merge-free data_layer builder
for wave4-cmw-part1-20261215 (34 classes vmtInstanceSize = 136 B + 4 metadata items = 56 B; 192 B total).

Usage:
    python decomp/experiments/wave4-cmw-part1-20261215/verify.py           # build & verify
    python decomp/experiments/wave4-cmw-part1-20261215/verify.py --check   # verify existing proof + layer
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
DPR_PATH = EXP_DIR / "Wave4Part1.dpr"
PROOF_PATH = EXP_DIR / "proof.json"
LAYER_DIR = REPO / "decomp" / "recovered" / "project-manifest" / "data-layers"
LAYER_PATH = LAYER_DIR / "wave4-cmw-part1-20261215.json"

DCC32 = REPO / "decomp" / "recovered" / "tools" / "Delphi7" / "bin" / "DCC32.EXE"
D7_LIB = REPO / "decomp" / "recovered" / "tools" / "Delphi7" / "lib"

BINARY_SHA256 = "1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"
LAYER_NAME = "wave4-cmw-part1-20261215"

# Exact 34 target classes: (unit, cls, vmt_va, is_va, file_offset, instance_size, parent_cls)
TARGET_CLASSES = [
    ("OSWFileStream", "TOSWMemoryStream", 0x004A148C, 0x004A1464, 657508, 28, "TMemoryStream"),
    ("OSWFileStream", "TOSWDMemoryStream", 0x004A15A4, 0x004A157C, 657788, 36, "TMemoryStream"),
    ("OSWFileStream", "TOSWZipWriter", 0x004A163C, 0x004A1614, 657940, 24, "TMemoryStream"),
    ("OSWFileStream", "TOSWZipReader", 0x004A16D0, 0x004A16A8, 658088, 12, "TStream"),
    ("OSWOpenGL", "EOpenGLError", 0x004AFFD8, 0x004AFFB0, 717744, 12, "Exception"),
    ("OSWApplicationFileIO", "TOSWApplicationFileIO", 0x004C2F0C, 0x004C2EE4, 795364, 64, "TComponent"),
    ("OSWScene", "TOSWSceneObject", 0x004C753C, 0x004C7514, 813332, 168, "TOSWImmaterialSceneObject"),
    ("OSWScene", "TOSWDirectOpenGL", 0x004C78F8, 0x004C78D0, 814288, 188, "TOSWImmaterialSceneObject"),
    ("OSWScene", "TOSWRenderPoint", 0x004C7AE8, 0x004C7AC0, 814784, 176, "TOSWImmaterialSceneObject"),
    ("OSWScene", "TOSWSceneBuffer", 0x004C8BA8, 0x004C8B80, 819072, 428, "TOSWUpdateAbleObject"),
    ("OSWTexture", "TOSWBlankImage", 0x004E7164, 0x004E713C, 943420, 52, "TOSWTextureImage"),
    ("OSWTexture", "TOSWPersistentImage", 0x004E7344, 0x004E731C, 943900, 56, "TOSWPictureImage"),
    ("OSWTexture", "TOSWPicFileImage", 0x004E743C, 0x004E7414, 944148, 64, "TOSWPictureImage"),
    ("OSWTexture", "TOSWCubeMapImage", 0x004E7690, 0x004E7668, 944744, 96, "TOSWTextureImage"),
    ("OSWTexture", "TOSWFloatDataImage", 0x004E784C, 0x004E7824, 945188, 52, "TOSWTextureImage"),
    ("OSWTexture", "TOSWShaderTexExItem", 0x004E857C, 0x004E8554, 948564, 48, "TObject"),
    ("OSWMesh", "TOSWMesh", 0x004F2A4C, 0x004F2A24, 990756, 192, "TOSWSceneObject"),
    ("OSWVectorFileObjects", "TSkeletonBoneList", 0x004F5B24, 0x004F5AFC, 1003260, 96, "TPersistentObjectList"),
    ("OSWVectorFileObjects", "TSkeletonRootBoneList", 0x004F5C1C, 0x004F5BF4, 1003508, 96, "TSkeletonBoneList"),
    ("OSWVectorFileObjects", "TSkeletonBone", 0x004F5D1C, 0x004F5CF4, 1003764, 112, "TSkeletonBoneList"),
    ("OSWVectorFileObjects", "TSkinnedMeshObject", 0x004F64CC, 0x004F64A4, 1005732, 264, "TMeshObject"),
    ("OSWVectorFileObjects", "TOSWBaseMesh", 0x004F6C38, 0x004F6C10, 1007632, 220, "TOSWSceneObject"),
    ("OSWPerlinNoise", "TOSWPerlin3DNoise", 0x0050B8C0, 0x0050B898, 1092760, 4100, "TObject"),
    ("OSWInstancePool", "TOSWInstancePoolItem", 0x005414C8, 0x005414A0, 1312928, 24, "TObject"),
    ("OSWInstancePool", "TOSWInstancePoolCollection", 0x00541530, 0x00541508, 1313032, 12, "TObject"),
    ("OSWImposter", "TImposter", 0x0055BAEC, 0x0055BAC4, 1420996, 304, "TObject"),
    ("OSWImposter", "TOSWImposterBuilder", 0x0055BD70, 0x0055BD48, 1421640, 116, "TOSWUpdateAbleComponent"),
    ("OSWImposter", "TOSWStaticImposterBuilderCorona", 0x0055C0E4, 0x0055C0BC, 1422524, 24, "TCollectionItem"),
    ("OSWImposter", "TStaticImposter", 0x0055C304, 0x0055C2DC, 1423068, 304, "TImposter"),
    ("OSWImposter", "TOSWStaticImposterBuilder", 0x0055C37C, 0x0055C354, 1423188, 164, "TOSWImposterBuilder"),
    ("OSWWin32Viewer", "TOSWSceneViewer", 0x005796AC, 0x00579684, 1542788, 592, "TWinControl"),
    ("OSWFullScreenViewer", "TOSWFullScreenViewer", 0x0057AAD0, 0x0057AAA8, 1547944, 256, "TOSWNonVisualViewer"),
    ("OSWProcTextures", "TOSWProcTextureNoise", 0x005935B8, 0x00593590, 1649040, 3140, "TOSWTextureImage"),
    ("OSWAnimatedSprite", "TSpriteAnimation", 0x007EBB30, 0x007EBB08, 4108040, 72, "TOSWCollectionItem"),
]

# Exact 4 code_other metadata items: 16 + 16 + 16 + 8 = 56 B
CODE_OTHER_CLASSNAME = {
    "unit": "OSWOpenGL",
    "cls": "EOpenGLError",
    "va": 0x004AFFD8,
    "file_offset": 717784,
    "size": 16,
    "pad_bytes": bytes.fromhex("8d4000"),
}

CODE_OTHER_INIT_TABLES = [
    {
        "unit": "OSWScene",
        "cls": "TOSWRenderPoint",
        "vmt_va": 0x004C7AE8,
        "fields_va": 0x004C7BA2,
        "file_offset": 815010,
        "size": 16,
        "native_typeinfo_pps": [0x004C7A54, 0x004C7A78],
    },
    {
        "unit": "OSWScene",
        "cls": "TOSWSceneBuffer",
        "vmt_va": 0x004C8BA8,
        "fields_va": 0x004C8BC6,
        "file_offset": 819142,
        "size": 16,
        "native_typeinfo_pps": [0x004C8B14, 0x004C8B38],
    },
    {
        "unit": "OSWTexture",
        "cls": "TOSWCubeMapImage",
        "vmt_va": 0x004E7690,
        "fields_va": 0x004E76DE,
        "file_offset": 944862,
        "size": 8,
        "native_typeinfo_pps": [0x004E762C],
    },
]


def sha256_bytes(b: bytes) -> str:
    return hashlib.sha256(b).hexdigest()


class PEImage:
    def __init__(self, data: bytes) -> None:
        self.data = data
        pe_off = struct.unpack_from("<I", data, 0x3C)[0]
        if data[pe_off:pe_off + 4] != b"PE\0\0":
            raise RuntimeError("Not a valid PE image")
        nsec = struct.unpack_from("<H", data, pe_off + 6)[0]
        optsz = struct.unpack_from("<H", data, pe_off + 20)[0]
        self.image_base = struct.unpack_from("<I", data, pe_off + 52)[0]
        self.sections: list[tuple[str, int, int, int]] = []
        for i in range(nsec):
            so = pe_off + 24 + optsz + 40 * i
            name = data[so:so + 8].rstrip(b"\0").decode("latin1")
            vsz, rva, rsz, ptr = struct.unpack_from("<IIII", data, so + 8)
            lo = self.image_base + rva
            hi = lo + max(vsz, rsz)
            self.sections.append((name, lo, hi, ptr))

    def va_to_off(self, va: int) -> int | None:
        for _name, lo, hi, ptr in self.sections:
            if lo <= va < hi:
                off = ptr + (va - lo)
                if 0 <= off < len(self.data):
                    return off
        return None

    def u8(self, va: int) -> int:
        off = self.va_to_off(va)
        if off is None:
            raise RuntimeError(f"Unmapped VA 0x{va:08X}")
        return self.data[off]

    def u32(self, va: int) -> int:
        off = self.va_to_off(va)
        if off is None:
            raise RuntimeError(f"Unmapped VA 0x{va:08X}")
        return struct.unpack_from("<I", self.data, off)[0]

    def read(self, va: int, size: int) -> bytes:
        off = self.va_to_off(va)
        if off is None or off + size > len(self.data):
            raise RuntimeError(f"Unmapped slice 0x{va:08X}+{size}")
        return self.data[off:off + size]

    def shortstr(self, va: int) -> str:
        n = self.u8(va)
        return self.read(va + 1, n).decode("latin1")

    def shortstr_raw(self, va: int) -> bytes:
        n = self.u8(va)
        return self.read(va, 1 + n)

    def vmt_parent_name(self, vmt: int) -> str | None:
        pptr = self.u32(vmt - 36)
        if pptr == 0:
            return None
        pvmt = self.u32(pptr)
        cname_va = self.u32(pvmt - 44)
        return self.shortstr(cname_va)

    def describe_typeinfo(self, tpp_va: int) -> tuple:
        """Return a canonical, address-independent structural signature for a Delphi 7 TTypeInfo."""
        tp = self.u32(tpp_va)
        kind = self.u8(tp)
        name = self.shortstr(tp + 1)
        td_va = tp + 2 + self.u8(tp + 1)
        if kind == 10:  # tkLString
            return ("tkLString", name)
        if kind == 17:  # tkDynArray
            el_size, el_type, var_type, _el_type2 = struct.unpack("<IIII", self.read(td_va, 16))
            el_sig = self.describe_typeinfo(el_type) if el_type != 0 else None
            return ("tkDynArray", el_size, el_sig, var_type)
        if kind == 13:  # tkArray
            arr_size, el_count, el_type = struct.unpack("<III", self.read(td_va, 12))
            el_sig = self.describe_typeinfo(el_type) if el_type != 0 else None
            return ("tkArray", arr_size, el_count, el_sig)
        return (f"kind_{kind}", name)

    def parse_init_table(self, vmt: int) -> list[dict]:
        init_va = self.u32(vmt - 64)
        if init_va == 0:
            return []
        kind = self.u8(init_va)
        nlen = self.u8(init_va + 1)
        if kind != 14 or nlen != 0:
            raise RuntimeError(f"Unexpected InitTable header at 0x{init_va:08X}: kind={kind} nlen={nlen}")
        pos = init_va + 2 + nlen
        rec_size, field_cnt = struct.unpack("<II", self.read(pos, 8))
        if rec_size != 0:
            raise RuntimeError(f"Unexpected class InitTable rec_size={rec_size} at 0x{init_va:08X}")
        fields_va = pos + 8
        out = []
        for i in range(field_cnt):
            fva = fields_va + i * 8
            tpp, foff = struct.unpack("<II", self.read(fva, 8))
            out.append({
                "index": i,
                "entry_va": fva,
                "tpp_va": tpp,
                "offset": foff,
                "type_sig": self.describe_typeinfo(tpp),
            })
        return out

    def scan_vmts(self) -> dict[str, int]:
        """Scan CODE section for all Delphi 7 VMTs (vmtSelfPtr == vmt)."""
        _name, code_lo, code_hi, code_ptr = self.sections[0]
        vmts: dict[str, int] = {}
        end_off = min(len(self.data), code_ptr + (code_hi - code_lo)) - 76
        for off in range(code_ptr, end_off, 4):
            va = code_lo + (off - code_ptr)
            if struct.unpack_from("<I", self.data, off)[0] == va + 76:
                vmt = va + 76
                cname_va = self.u32(vmt - 44)
                if self.va_to_off(cname_va) is not None:
                    n = self.u8(cname_va)
                    if 1 <= n <= 64:
                        try:
                            cname = self.shortstr(cname_va)
                        except Exception:
                            continue
                        if all(32 <= ord(ch) < 127 for ch in cname):
                            vmts[cname] = vmt
        return vmts


def compile_wave4_dll() -> tuple[bytes, bytes, float]:
    t0 = time.perf_counter()
    with tempfile.TemporaryDirectory(prefix="wave4_part1_") as td_str:
        td = Path(td_str)
        tmp_dpr = td / "Wave4Part1.dpr"
        tmp_dpr.write_bytes(DPR_PATH.read_bytes())
        cmd = [
            str(DCC32),
            "-B",
            "-GD",
            f"-U{D7_LIB};{DECL_DIR}",
            f"-N{td}",
            f"-E{td}",
            str(tmp_dpr),
        ]
        res = subprocess.run(cmd, cwd=td, capture_output=True, text=True)
        if res.returncode != 0:
            raise RuntimeError(f"DCC32 failed (rc={res.returncode}):\n{res.stdout}\n{res.stderr}")
        dll_bytes = (td / "Wave4Part1.dll").read_bytes()
        map_bytes = (td / "Wave4Part1.map").read_bytes()
    return dll_bytes, map_bytes, round(time.perf_counter() - t0, 3)


def run_verify(check_only: bool) -> dict:
    t0 = time.perf_counter()

    sys.path.insert(0, str(REPO / "decomp" / "toolchain" / "c3"))
    import git_merkle_anchor as GMA
    import data_layers as DL

    # 1. Load baseline cossacks.exe, anchor, and existing data layers
    blob = (REPO / "decomp" / "game" / "cossacks.exe").read_bytes()
    actual_sha = sha256_bytes(blob)
    if actual_sha != BINARY_SHA256:
        raise RuntimeError(f"Baseline SHA mismatch: {actual_sha} != {BINARY_SHA256}")

    native = PEImage(blob)
    native_relocs = DL.parse_pe_relocs(blob)

    anchor = json.loads((REPO / "recovery" / "anchor.json").read_text(encoding="utf-8"))
    _, base_avail = GMA.load_anchor_state(anchor)

    other_layers = []
    other_layer_offs: dict[int, str] = {}
    if LAYER_DIR.exists():
        for p in sorted(LAYER_DIR.glob("*.json")):
            if p.resolve() == LAYER_PATH.resolve():
                continue
            lobj = json.loads(p.read_bytes())
            DL.validate_layer_schema(lobj)
            other_layers.append(lobj)
            for w in lobj["writes"]:
                for o in range(w["file_offset"], w["file_offset"] + w["size"]):
                    other_layer_offs[o] = lobj["name"]

    def check_unowned(file_off: int, size: int, label: str) -> None:
        for off in range(file_off, file_off + size):
            if base_avail[off] != 0:
                raise RuntimeError(f"{label}: file_offset {off} already owned in anchor (avail={base_avail[off]})")
            if off in other_layer_offs:
                raise RuntimeError(f"{label}: file_offset {off} already owned in layer {other_layer_offs[off]}")

    # 2. Compile Wave4Part1.dpr with pinned Delphi 7 DCC32.EXE
    dll_bytes, map_bytes, dcc_seconds = compile_wave4_dll()
    compiled = PEImage(dll_bytes)
    wvmts = compiled.scan_vmts()
    print(f"[dcc32] Wave4Part1.dll ({len(dll_bytes)} B) + MAP ({len(map_bytes)} B) compiled in {dcc_seconds}s ({len(wvmts)} VMTs)")

    writes: list[dict] = []
    class_records: list[dict] = []

    # 3. Verify all 34 target classes: vmtClassName, vmtParent, vmtInstanceSize, and vmtInitTable
    for unit_name, cls_name, vmt_va, is_va, expected_off, expected_sz, expected_parent in TARGET_CLASSES:
        if cls_name not in wvmts:
            raise RuntimeError(f"Compiled DLL missing VMT for {unit_name}.{cls_name}")
        wv = wvmts[cls_name]

        # ClassName check
        nat_cname = native.shortstr(native.u32(vmt_va - 44))
        cmp_cname = compiled.shortstr(compiled.u32(wv - 44))
        if nat_cname != cls_name or cmp_cname != cls_name:
            raise RuntimeError(f"{cls_name}: ClassName mismatch native={nat_cname!r} compiled={cmp_cname!r}")

        # Parent check
        nat_parent = native.vmt_parent_name(vmt_va)
        cmp_parent = compiled.vmt_parent_name(wv)
        if nat_parent != expected_parent or cmp_parent != expected_parent:
            raise RuntimeError(
                f"{cls_name}: parent mismatch native={nat_parent!r} compiled={cmp_parent!r} expected={expected_parent!r}"
            )

        # vmtInstanceSize check
        if is_va != vmt_va - 40:
            raise RuntimeError(f"{cls_name}: is_va 0x{is_va:08X} != vmt_va - 40")
        file_off = native.va_to_off(is_va)
        if file_off != expected_off:
            raise RuntimeError(f"{cls_name}: file_offset {file_off} != expected {expected_off}")
        compiled_is = compiled.u32(wv - 40)
        native_is = native.u32(is_va)
        if compiled_is != expected_sz or native_is != expected_sz:
            raise RuntimeError(
                f"{cls_name}: vmtInstanceSize mismatch compiled={compiled_is} native={native_is} expected={expected_sz}"
            )

        # Full InitTable structural check across all 34 classes
        nat_init = native.parse_init_table(vmt_va)
        cmp_init = compiled.parse_init_table(wv)
        if len(nat_init) != len(cmp_init):
            raise RuntimeError(f"{cls_name}: InitTable field count mismatch native={len(nat_init)} compiled={len(cmp_init)}")
        for nf, cf in zip(nat_init, cmp_init):
            if nf["offset"] != cf["offset"] or nf["type_sig"] != cf["type_sig"]:
                raise RuntimeError(
                    f"{cls_name}: InitTable field[{nf['index']}] mismatch native=({nf['offset']}, {nf['type_sig']}) "
                    f"compiled=({cf['offset']}, {cf['type_sig']})"
                )

        check_unowned(file_off, 4, f"{unit_name}.{cls_name}.vmtInstanceSize")
        emitted = struct.pack("<I", compiled_is)
        baseline_slice = blob[file_off:file_off + 4]
        if emitted != baseline_slice:
            raise RuntimeError(f"{cls_name}: emitted bytes {emitted.hex()} != baseline {baseline_slice.hex()}")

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
            "parent": expected_parent,
            "vmt": f"0x{vmt_va:08x}",
            "is_va": f"0x{is_va:08x}",
            "file_offset": file_off,
            "instance_size": compiled_is,
            "init_fields": len(cmp_init),
            "bytes_hex": emitted.hex(),
        })

    # 4. Verify code_other #1: EOpenGLError vmtClassName (13 B) + canonical 3-byte Delphi 7 alignment pad (8d4000) = 16 B
    meta_records: list[dict] = []
    cn_spec = CODE_OTHER_CLASSNAME
    e_wv = wvmts[cn_spec["cls"]]
    e_cname_va = compiled.u32(e_wv - 44)
    compiled_cname_raw = compiled.shortstr_raw(e_cname_va)
    compiled_cname_16 = compiled.read(e_cname_va, cn_spec["size"])
    expected_16 = compiled_cname_raw + cn_spec["pad_bytes"]
    if compiled_cname_16 != expected_16:
        raise RuntimeError(
            f"EOpenGLError compiled ClassName+pad mismatch: {compiled_cname_16.hex()} != {expected_16.hex()}"
        )
    cn_off = native.va_to_off(cn_spec["va"])
    if cn_off != cn_spec["file_offset"]:
        raise RuntimeError(f"EOpenGLError file_offset {cn_off} != {cn_spec['file_offset']}")
    check_unowned(cn_off, cn_spec["size"], "OSWOpenGL.EOpenGLError.vmtClassName+pad")
    nat_16 = blob[cn_off:cn_off + cn_spec["size"]]
    if compiled_cname_16 != nat_16:
        raise RuntimeError(f"EOpenGLError ClassName+pad {compiled_cname_16.hex()} != baseline {nat_16.hex()}")

    cn_len = len(compiled_cname_raw)
    pad_len = len(cn_spec["pad_bytes"])
    writes.append({
        "va": cn_spec["va"],
        "file_offset": cn_off,
        "size": cn_len,
        "bytes_hex": compiled_cname_raw.hex(),
        "baseline_sha256": sha256_bytes(blob[cn_off:cn_off + cn_len]),
        "symbol": "OSWOpenGL.EOpenGLError.vmtClassName",
        "role": "class_metadata_vmt_class_name",
    })
    writes.append({
        "va": cn_spec["va"] + cn_len,
        "file_offset": cn_off + cn_len,
        "size": pad_len,
        "bytes_hex": cn_spec["pad_bytes"].hex(),
        "baseline_sha256": sha256_bytes(blob[cn_off + cn_len:cn_off + cn_len + pad_len]),
        "symbol": "OSWOpenGL.EOpenGLError.vmtClassName.pad",
        "role": "code_alignment_fill",
    })
    meta_records.append({
        "unit": cn_spec["unit"],
        "cls": cn_spec["cls"],
        "kind": "vmt_class_name_and_pad",
        "va": f"0x{cn_spec['va']:08x}",
        "file_offset": cn_off,
        "size": cn_spec["size"],
        "bytes_hex": compiled_cname_16.hex(),
    })

    # 5. Verify code_other #2..#4: vmtInitTable field entries for TOSWRenderPoint, TOSWSceneBuffer, TOSWCubeMapImage
    for it_spec in CODE_OTHER_INIT_TABLES:
        unit_name = it_spec["unit"]
        cls_name = it_spec["cls"]
        wv = wvmts[cls_name]
        cmp_fields = compiled.parse_init_table(wv)
        nat_fields = native.parse_init_table(it_spec["vmt_va"])
        if len(cmp_fields) != len(nat_fields) or len(cmp_fields) != len(it_spec["native_typeinfo_pps"]):
            raise RuntimeError(f"{cls_name}: InitTable field count mismatch")

        base_va = it_spec["fields_va"]
        base_off = native.va_to_off(base_va)
        if base_off != it_spec["file_offset"]:
            raise RuntimeError(f"{cls_name}: InitTable fields file_offset {base_off} != {it_spec['file_offset']}")
        if len(cmp_fields) * 8 != it_spec["size"]:
            raise RuntimeError(f"{cls_name}: InitTable size mismatch")
        check_unowned(base_off, it_spec["size"], f"{unit_name}.{cls_name}.vmtInitTable")

        assembled = bytearray()
        field_proof = []
        for idx, (cf, nf, expected_tpp) in enumerate(zip(cmp_fields, nat_fields, it_spec["native_typeinfo_pps"])):
            entry_va = base_va + idx * 8
            entry_off = base_off + idx * 8
            if nf["entry_va"] != entry_va:
                raise RuntimeError(f"{cls_name}: field[{idx}] entry_va mismatch")
            if nf["tpp_va"] != expected_tpp:
                raise RuntimeError(f"{cls_name}: field[{idx}] native tpp 0x{nf['tpp_va']:08X} != 0x{expected_tpp:08X}")
            if entry_va not in native_relocs:
                raise RuntimeError(f"{cls_name}: missing PE HIGHLOW reloc at 0x{entry_va:08X}")
            if cf["offset"] != nf["offset"] or cf["type_sig"] != nf["type_sig"]:
                raise RuntimeError(f"{cls_name}: field[{idx}] compiled vs native mismatch")

            tpp_bytes = struct.pack("<I", expected_tpp)
            off_bytes = struct.pack("<I", cf["offset"])
            assembled.extend(tpp_bytes)
            assembled.extend(off_bytes)

            if tpp_bytes != blob[entry_off:entry_off + 4]:
                raise RuntimeError(f"{cls_name}: field[{idx}] TypeInfoPP bytes mismatch")
            if off_bytes != blob[entry_off + 4:entry_off + 8]:
                raise RuntimeError(f"{cls_name}: field[{idx}] Offset bytes mismatch")

            writes.append({
                "va": entry_va,
                "file_offset": entry_off,
                "size": 4,
                "bytes_hex": tpp_bytes.hex(),
                "baseline_sha256": sha256_bytes(blob[entry_off:entry_off + 4]),
                "reloc_target_va": expected_tpp,
                "symbol": f"{unit_name}.{cls_name}.vmtInitTable.field[{idx}].TypeInfo",
                "role": "class_metadata_init_table_typeinfo_ptr",
            })
            writes.append({
                "va": entry_va + 4,
                "file_offset": entry_off + 4,
                "size": 4,
                "bytes_hex": off_bytes.hex(),
                "baseline_sha256": sha256_bytes(blob[entry_off + 4:entry_off + 8]),
                "symbol": f"{unit_name}.{cls_name}.vmtInitTable.field[{idx}].Offset",
                "role": "class_metadata_init_table_field_offset",
            })
            field_proof.append({
                "index": idx,
                "entry_va": f"0x{entry_va:08x}",
                "native_typeinfo_pp": f"0x{expected_tpp:08x}",
                "compiled_offset": cf["offset"],
                "type_sig": str(cf["type_sig"]),
            })

        if bytes(assembled) != blob[base_off:base_off + it_spec["size"]]:
            raise RuntimeError(f"{cls_name}: assembled InitTable bytes mismatch")
        meta_records.append({
            "unit": unit_name,
            "cls": cls_name,
            "kind": "vmt_init_table_fields",
            "va": f"0x{base_va:08x}",
            "file_offset": base_off,
            "size": it_spec["size"],
            "bytes_hex": bytes(assembled).hex(),
            "fields": field_proof,
        })

    writes.sort(key=lambda w: w["file_offset"])
    total_bytes = sum(w["size"] for w in writes)
    if total_bytes != 192:
        raise RuntimeError(f"Expected 192 total bytes, got {total_bytes}")

    # 6. Collect deterministic input pins (all .pas + Wave4Part1.dpr + verify.py)
    exp_rel = f"decomp/experiments/{LAYER_NAME}"
    layer_inputs: dict[str, str] = {}
    for pas in sorted(DECL_DIR.glob("*.pas")):
        layer_inputs[f"{exp_rel}/declarations/{pas.name}"] = sha256_bytes(pas.read_bytes())
    layer_inputs[f"{exp_rel}/Wave4Part1.dpr"] = sha256_bytes(DPR_PATH.read_bytes())
    layer_inputs[f"{exp_rel}/verify.py"] = sha256_bytes(Path(__file__).read_bytes())

    proof_obj = {
        "schema": 1,
        "name": LAYER_NAME,
        "binary_sha256": BINARY_SHA256,
        "compiler": "decomp/recovered/tools/Delphi7/bin/DCC32.EXE",
        "dcc32_dll_bytes": len(dll_bytes),
        "total_classes": len(class_records),
        "total_metadata_items": len(meta_records),
        "total_writes": len(writes),
        "total_bytes": total_bytes,
        "classes": class_records,
        "metadata_items": meta_records,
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

    # 7. Validate schema & poisoned-opaque replay (both standalone and combined with existing layers)
    def read_fn(p: str) -> bytes:
        return (REPO / p.replace("\\", "/")).read_bytes()

    DL.validate_layer_schema(layer_obj)
    rebuilt_img, replay_report = DL.verify_and_apply(
        blob, [layer_obj], blob, read=read_fn, poisoned_replay=True
    )
    replay_sha = sha256_bytes(rebuilt_img)
    if replay_sha != BINARY_SHA256:
        raise RuntimeError(f"Poisoned replay SHA mismatch: {replay_sha}")

    # Also check strict disjointness across all existing data layers in data-layers/
    all_layers = other_layers + [layer_obj]
    _, combined_bytes = DL.check_disjoint_and_pins(all_layers, blob, read=read_fn)

    elapsed = round(time.perf_counter() - t0, 3)
    print(
        f"[PASS] {LAYER_NAME}: {len(class_records)} classes (136 B) + {len(meta_records)} metadata items (56 B) = "
        f"{total_bytes} / 192 B ({len(writes)} writes), poisoned_replay={replay_sha[:16]}..., "
        f"combined_layers_bytes={combined_bytes}, elapsed={elapsed}s"
    )
    return proof_obj


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true", help="Verify existing proof.json and data-layer JSON without writing")
    args = ap.parse_args()
    run_verify(check_only=args.check)


if __name__ == "__main__":
    main()
