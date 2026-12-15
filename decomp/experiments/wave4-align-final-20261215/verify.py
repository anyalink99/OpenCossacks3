"""Final Wave 4 Delphi 7 CODE alignment fill verifier & merge-free data-layer builder (+44 B, 24 gaps).

Proves every remaining unowned gap in CODE (after anchor + Wave 3 + Wave 4 CODE/DATA layers) is a
canonical Delphi 7 4-byte alignment fill (1 B 90, 2 B 8bc0, 3 B 8d4000) bounded on both sides
by source-owned bytes.

Usage:
    python decomp/experiments/wave4-align-final-20261215/verify.py
    python decomp/experiments/wave4-align-final-20261215/verify.py --check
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
LAYER_PATH = LAYERS_DIR / "wave4-align-final-20261215.json"
PROOF_PATH = EXP_DIR / "proof.json"
BINARY_SHA256 = "1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"
DRM_SIZE = 5621248

CANONICAL_FILL = {
    1: (bytes.fromhex("90"), "1 B nop"),
    2: (bytes.fromhex("8bc0"), "2 B mov eax, eax"),
    3: (bytes.fromhex("8d4000"), "3 B lea eax, [eax+0]"),
}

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

    # Locate CODE section bounds from PE header
    pe = struct.unpack_from("<I", blob, 0x3C)[0]
    nsec = struct.unpack_from("<H", blob, pe + 6)[0]
    opthdr = struct.unpack_from("<H", blob, pe + 20)[0]
    so = pe + 24 + opthdr
    code_raw = code_end = code_va = None
    for i in range(nsec):
        o = so + i * 40
        nm = blob[o:o + 8].rstrip(b"\0").decode("latin1")
        _, rva, rsz, raw = struct.unpack_from("<IIII", blob, o + 8)
        if nm == "CODE":
            code_raw, code_end, code_va = raw, raw + rsz, 0x400000 + rva
            break
    assert code_raw is not None

    writes = []
    gaps = []
    i = code_raw
    while i < code_end:
        if avail[i] == 0:
            j = i
            while j < code_end and avail[j] == 0:
                j += 1
            sz = j - i
            va0 = code_va + (i - code_raw)
            va1 = va0 + sz
            if sz not in CANONICAL_FILL:
                raise RuntimeError(f"Non-alignment unowned gap in CODE: 0x{va0:08X}..0x{va1:08X} ({sz} B)")
            if va1 % 4 != 0:
                raise RuntimeError(f"Gap end not 4-byte aligned: 0x{va1:08X}")
            if i <= code_raw or j >= code_end or avail[i - 1] == 0 or avail[j] == 0:
                raise RuntimeError(f"Gap not bounded on both sides by source-owned bytes: 0x{va0:08X}")
            expected, desc = CANONICAL_FILL[sz]
            actual = blob[i:j]
            if actual != expected:
                raise RuntimeError(f"Gap 0x{va0:08X} bytes {actual.hex()} != canonical {expected.hex()}")
            writes.append({
                "va": va0,
                "file_offset": i,
                "size": sz,
                "bytes_hex": expected.hex(),
                "baseline_sha256": sha256_bytes(actual),
                "symbol": f"CODE alignment fill 0x{va0:08x}..0x{va1:08x} ({desc})",
                "role": "code_alignment_fill",
            })
            gaps.append({
                "va": f"0x{va0:08x}",
                "va_end": f"0x{va1:08x}",
                "file_offset": i,
                "size": sz,
                "bytes_hex": expected.hex(),
                "prev_avail": int(avail[i - 1]),
                "next_avail": int(avail[j]),
            })
            i = j
        else:
            i += 1

    total_bytes = sum(w["size"] for w in writes)
    proof_obj = {
        "schema": 1,
        "name": "wave4-align-final-20261215",
        "binary_sha256": BINARY_SHA256,
        "prerequisite_layers": PREREQ_LAYERS,
        "total_gaps": len(gaps),
        "total_bytes": total_bytes,
        "code_remaining_unowned_after": 0,
        "gaps": gaps,
    }
    proof_bytes = (json.dumps(proof_obj, indent=2) + "\n").encode("utf-8")
    if not check_only:
        PROOF_PATH.write_bytes(proof_bytes)
    elif not PROOF_PATH.exists() or PROOF_PATH.read_bytes() != proof_bytes:
        raise RuntimeError("proof.json mismatch in --check mode")

    layer_obj = {
        "schema": 1,
        "name": "wave4-align-final-20261215",
        "route": "linker-alignment-fill",
        "evidence": "decomp/experiments/wave4-align-final-20261215/proof.json",
        "binary_sha256": BINARY_SHA256,
        "inputs_sha256": {
            "decomp/experiments/wave4-align-final-20261215/proof.json": sha256_bytes(proof_bytes),
            "decomp/experiments/wave4-align-final-20261215/verify.py": sha256_bytes(Path(__file__).read_bytes()),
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
        "name": "wave4-align-final-20261215",
        "gaps": len(gaps),
        "bytes": total_bytes,
        "code_remaining_unowned_after": 0,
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
