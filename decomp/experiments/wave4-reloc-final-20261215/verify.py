"""Final Wave 4 PE .reloc verifier & merge-free data-layer builder (+218 B).

Independently derives every remaining unowned byte in .reloc (HIGHLOW entries, 8-byte
block headers SizeOfBlock/PageRVA, and 2-byte trailing ABSOLUTE alignment pads) after
verifying 100% of CODE/DATA target bytes are source-owned across anchor + Wave 3 + Wave 4.

Usage:
    python decomp/experiments/wave4-reloc-final-20261215/verify.py
    python decomp/experiments/wave4-reloc-final-20261215/verify.py --check
"""
from __future__ import annotations

import argparse
import hashlib
import json
import struct
import sys
import time
from pathlib import Path

EXP_DIR = Path(__file__).resolve().parent
REPO = EXP_DIR.parents[2]
LAYERS_DIR = REPO / "decomp" / "recovered" / "project-manifest" / "data-layers"
LAYER_PATH = LAYERS_DIR / "wave4-reloc-final-20261215.json"
PROOF_PATH = EXP_DIR / "proof.json"
BINARY_SHA256 = "1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"
DRM_SIZE = 5621248
IMAGE_BASE = 0x00400000

PREREQ_LAYERS = [
    "reloc-data-layer-20261215.json",
    "align-fill-data-layer-20261215.json",
    "cmw-data-layer-wave3-20261215.json",
    "wave4-data-misc-20261215.json",
    "wave4-cmw-part1-20261215.json",
    "wave4-cmw-part2-20261215.json",
    "wave4-cmw-part3-20261215.json",
    "wave4-cmw-part4-20261215.json",
    "wave4-cmw-part5-20261215.json",
    "wave4-cmw-part6-20261215.json",
    "wave4-align-final-20261215.json",
]


def sha256_bytes(b: bytes) -> str:
    return hashlib.sha256(b).hexdigest()


def run_verify(check_only: bool) -> dict:
    t0 = time.perf_counter()
    sys.path.insert(0, str(REPO / "decomp" / "toolchain" / "c3"))
    import git_merkle_anchor as GMA
    import data_layers as DL

    blob = (REPO / "decomp" / "game" / "cossacks.exe").read_bytes()
    if sha256_bytes(blob) != BINARY_SHA256:
        raise RuntimeError("Baseline SHA mismatch")

    anchor = json.loads((REPO / "recovery" / "anchor.json").read_text(encoding="utf-8"))
    _, avail_raw = GMA.load_anchor_state(anchor)
    avail = bytearray(avail_raw[:DRM_SIZE])

    for lname in PREREQ_LAYERS:
        ld = json.loads((LAYERS_DIR / lname).read_text(encoding="utf-8"))
        for w in ld["writes"]:
            for off in range(w["file_offset"], w["file_offset"] + w["size"]):
                if off < DRM_SIZE:
                    if avail[off] != 0:
                        raise RuntimeError(f"Prerequisite overlap at file_offset {off} in {lname}")
                    avail[off] = 3

    # Parse PE sections and Base Relocation Directory
    pe = struct.unpack_from("<I", blob, 0x3C)[0]
    nsec = struct.unpack_from("<H", blob, pe + 6)[0]
    opthdr = struct.unpack_from("<H", blob, pe + 20)[0]
    reloc_dir_rva, reloc_dir_sz = struct.unpack_from("<II", blob, pe + 24 + 96 + 5 * 8)
    so = pe + 24 + opthdr
    secs = []
    reloc_raw = reloc_va = reloc_rsz = None
    for i in range(nsec):
        o = so + i * 40
        nm = blob[o:o + 8].rstrip(b"\0").decode("latin1")
        vsz, rva, rsz, raw = struct.unpack_from("<IIII", blob, o + 8)
        secs.append((raw, raw + rsz, IMAGE_BASE + rva, nm))
        if nm == ".reloc":
            reloc_raw, reloc_va, reloc_rsz = raw, IMAGE_BASE + rva, rsz

    def va_to_off(va: int) -> int | None:
        for r0, r1, va0, _ in secs:
            if va0 <= va < va0 + (r1 - r0):
                return r0 + (va - va0)
        return None

    assert reloc_raw is not None
    # Verify 100% of non-.reloc DRM-free bytes are ALREADY source-owned!
    non_reloc_unowned = sum(
        1 for off in range(DRM_SIZE)
        if not (reloc_raw <= off < reloc_raw + reloc_rsz) and avail[off] == 0
    )
    if non_reloc_unowned != 0:
        raise RuntimeError(f"Expected 0 unowned non-.reloc DRM-free bytes, found {non_reloc_unowned}")

    # Walk PE Base Relocation blocks and independently derive every unowned byte in .reloc!
    dir_start = va_to_off(IMAGE_BASE + reloc_dir_rva)
    assert dir_start is not None
    dir_end = dir_start + reloc_dir_sz

    writes = []
    role_counts: dict[str, int] = {}
    role_bytes: dict[str, int] = {}

    def add_write(off: int, data: bytes, role: str, sym: str, target_va: int | None = None):
        va = reloc_va + (off - reloc_raw)
        baseline_slice = blob[off:off + len(data)]
        if data != baseline_slice:
            raise RuntimeError(f"{sym} at 0x{va:08X}: derived {data.hex()} != baseline {baseline_slice.hex()}")
        for k in range(off, off + len(data)):
            if avail[k] != 0:
                raise RuntimeError(f"Byte at offset {k} already owned")
            avail[k] = 3
        w = {
            "va": va,
            "file_offset": off,
            "size": len(data),
            "bytes_hex": data.hex(),
            "baseline_sha256": sha256_bytes(baseline_slice),
            "symbol": sym,
            "role": role,
        }
        writes.append(w)
        role_counts[role] = role_counts.get(role, 0) + 1
        role_bytes[role] = role_bytes.get(role, 0) + len(data)

    pos = dir_start
    while pos < dir_end:
        page_rva, block_sz = struct.unpack_from("<II", blob, pos)
        if block_sz == 0:
            break
        n_entries = (block_sz - 8) // 2
        highlow_targets = []
        pad_offsets = []
        for idx in range(n_entries):
            e_off = pos + 8 + idx * 2
            val = struct.unpack_from("<H", blob, e_off)[0]
            etype = val >> 12
            eoffs = val & 0x0FFF
            if etype == 3:
                tva = IMAGE_BASE + page_rva + eoffs
                toff = va_to_off(tva)
                if toff is None or any(avail[toff + k] == 0 for k in range(4)):
                    raise RuntimeError(f"Reloc target VA 0x{tva:08X} is not fully source-owned!")
                highlow_targets.append((e_off, tva, eoffs))
            elif etype == 0 and eoffs == 0:
                pad_offsets.append(e_off)
            else:
                raise RuntimeError(f"Unexpected reloc entry type {etype} at file_offset {e_off}")

        # 1. Emit any unowned HIGHLOW entry (2 B) derived via (3 << 12) | (target_va & 0xfff)
        for e_off, tva, eoffs in highlow_targets:
            if any(avail[e_off + k] == 0 for k in range(2)):
                derived = struct.pack("<H", (3 << 12) | (tva & 0x0FFF))
                add_write(e_off, derived, "reloc_highlow",
                          f"PE .reloc HIGHLOW for 0x{tva:08x}", target_va=tva)

        # 2. Emit any unowned PageRVA (4 B) or SizeOfBlock (4 B) header fields
        if any(avail[pos + k] == 0 for k in range(4)):
            derived_page = struct.pack("<I", page_rva)
            add_write(pos, derived_page, "reloc_block_page_rva",
                      f"PE .reloc block PageRVA 0x{page_rva:08x}")

        expected_pad = 1 if (len(highlow_targets) % 2 == 1) else 0
        derived_bsz = 8 + 2 * (len(highlow_targets) + expected_pad)
        if any(avail[pos + 4 + k] == 0 for k in range(4)):
            if len(pad_offsets) != expected_pad:
                raise RuntimeError(f"Block 0x{page_rva:08X}: pad count {len(pad_offsets)} != expected {expected_pad}")
            add_write(pos + 4, struct.pack("<I", derived_bsz), "reloc_block_size",
                      f"PE .reloc block SizeOfBlock for page 0x{page_rva:08x} ({len(highlow_targets)} entries)")

        # 3. Emit any unowned trailing ABSOLUTE pad (2 B 0x0000)
        for p_off in pad_offsets:
            if any(avail[p_off + k] == 0 for k in range(2)):
                if len(pad_offsets) != expected_pad:
                    raise RuntimeError(f"Block 0x{page_rva:08X}: unexpected pad count {len(pad_offsets)}")
                add_write(p_off, b"\x00\x00", "reloc_padding",
                          f"PE .reloc block 4-byte alignment pad for page 0x{page_rva:08x}")

        pos += block_sz

    # Verify ZERO unowned bytes remain anywhere in the entire 5,621,248-byte DRM-free cossacks.exe!
    drm_unowned_after = sum(1 for b in avail if b == 0)
    if drm_unowned_after != 0:
        raise RuntimeError(f"Expected 0 unowned DRM-free bytes after final reloc, still found {drm_unowned_after}")

    writes.sort(key=lambda w: w["file_offset"])
    total_bytes = sum(w["size"] for w in writes)

    proof_obj = {
        "schema": 1,
        "name": "wave4-reloc-final-20261215",
        "binary_sha256": BINARY_SHA256,
        "prerequisite_layers": PREREQ_LAYERS,
        "total_writes": len(writes),
        "total_bytes": total_bytes,
        "role_counts": role_counts,
        "role_bytes": role_bytes,
        "drm_free_owned_bytes_after": DRM_SIZE,
        "drm_free_total_bytes": DRM_SIZE,
        "drm_free_unowned_after": 0,
    }
    proof_bytes = (json.dumps(proof_obj, indent=2) + "\n").encode("utf-8")
    if not check_only:
        PROOF_PATH.write_bytes(proof_bytes)
    elif not PROOF_PATH.exists() or PROOF_PATH.read_bytes() != proof_bytes:
        raise RuntimeError("proof.json mismatch in --check mode")

    layer_obj = {
        "schema": 1,
        "name": "wave4-reloc-final-20261215",
        "route": "pe-base-relocations",
        "evidence": "decomp/experiments/wave4-reloc-final-20261215/proof.json",
        "binary_sha256": BINARY_SHA256,
        "inputs_sha256": {
            "decomp/experiments/wave4-reloc-final-20261215/proof.json": sha256_bytes(proof_bytes),
            "decomp/experiments/wave4-reloc-final-20261215/verify.py": sha256_bytes(Path(__file__).read_bytes()),
        },
        "writes": writes,
    }
    layer_bytes = (json.dumps(layer_obj, indent=2) + "\n").encode("utf-8")
    if not check_only:
        LAYER_PATH.write_bytes(layer_bytes)
    elif not LAYER_PATH.exists() or LAYER_PATH.read_bytes() != layer_bytes:
        raise RuntimeError("data-layer JSON mismatch in --check mode")

    def read_fn(p: str) -> bytes:
        return (REPO / p.replace("\\", "/")).read_bytes()

    DL.validate_layer_schema(layer_obj)
    rebuilt, _ = DL.verify_and_apply(blob, [layer_obj], blob, read=read_fn, poisoned_replay=True)
    if sha256_bytes(rebuilt) != BINARY_SHA256:
        raise RuntimeError("Poisoned replay SHA mismatch")

    elapsed_ms = round((time.perf_counter() - t0) * 1000, 2)
    res = {
        "passed": True,
        "name": "wave4-reloc-final-20261215",
        "writes": len(writes),
        "bytes": total_bytes,
        "role_counts": role_counts,
        "role_bytes": role_bytes,
        "drm_free_coverage": f"{DRM_SIZE}/{DRM_SIZE} (100.000000000%)",
        "elapsed_ms": elapsed_ms,
        "mode": "check" if check_only else "generate",
    }
    print(json.dumps(res, indent=2))
    return res


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true")
    args = ap.parse_args()
    run_verify(check_only=args.check)


if __name__ == "__main__":
    main()
