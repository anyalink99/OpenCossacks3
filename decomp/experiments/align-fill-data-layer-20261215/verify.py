"""Merge-free declarative Delphi 7 CODE alignment-fill data_layer generator and verifier
(align-fill-data-layer-20261215, +11 B).

Independently proves and emits the 6 canonical Delphi 7 linker `CODE` alignment-fill gaps
(total 11 B) from shared claim `4875b154-4a81-4968-9cbb-547e51587b08`:

- Every gap lies strictly inside the PE `CODE` section, has size in `{1, 2, 3}`, and ends on a
  4-byte boundary (`(va + size) % 4 == 0`).
- Every gap is bounded immediately on BOTH sides (`file_offset - 1` and `file_offset + size`)
  by already source-owned bytes (`installed_pascal` or `source_owned_data`) in `recovery/anchor.json`.
- Every gap's bytes are derived purely from its length via the canonical Delphi 7 linker `CODE`
  NOP sequence: `1 -> 90` (`nop`), `2 -> 8b c0` (`mov eax, eax`), `3 -> 8d 40 00` (`lea eax, [eax+0]`).

Usage:
    python decomp/experiments/align-fill-data-layer-20261215/verify.py           # generate proof.json + data-layer JSON
    python decomp/experiments/align-fill-data-layer-20261215/verify.py --check   # verify without mutating files
"""
from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path
import struct
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
TOOLCHAIN = ROOT / 'decomp/toolchain/c3'
if str(TOOLCHAIN) not in sys.path:
    sys.path.insert(0, str(TOOLCHAIN))

import data_layers as DL  # noqa: E402
import git_merkle_anchor as GMA  # noqa: E402

LAYER_NAME = 'align-fill-data-layer-20261215'
CLAIM_ID = '4875b154-4a81-4968-9cbb-547e51587b08'
BASELINE_REL = 'decomp/game/cossacks.exe'
ANCHOR_REL = 'recovery/anchor.json'
PROOF_REL = f'decomp/experiments/{LAYER_NAME}/proof.json'
SCRIPT_REL = f'decomp/experiments/{LAYER_NAME}/verify.py'
LAYER_REL = f'decomp/recovered/project-manifest/data-layers/{LAYER_NAME}.json'

EXPECTED_BINARY_SHA256 = '1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'
EXPECTED_BINARY_SIZE = 5768048
EXPECTED_TOTAL_BYTES = 11

# Canonical Delphi 7 linker CODE alignment NOP sequences by gap length (1..3 B).
DELPHI7_CODE_PAD: dict[int, tuple[bytes, str]] = {
    1: (b'\x90', 'nop'),
    2: (b'\x8b\xc0', 'mov eax, eax'),
    3: (b'\x8d\x40\x00', 'lea eax, [eax+0]'),
}

# Exact 6 VA ranges from shared claim 4875b154-4a81-4968-9cbb-547e51587b08 (11 B).
CLAIMED_VA_RANGES: tuple[tuple[int, int], ...] = (
    (0x0048095B, 0x0048095C),
    (0x004C8B36, 0x004C8B38),
    (0x00857C6E, 0x00857C70),
    (0x008A6FFF, 0x008A7000),
    (0x008D185E, 0x008D1860),
    (0x008EE379, 0x008EE37C),
)

SOURCE_OWNED_AVAIL = (1, 3)  # installed_pascal (1) or source_owned_data (3)


def require(cond: bool, msg: str) -> None:
    if not cond:
        raise ValueError(msg)


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def parse_code_section(image: bytes) -> dict:
    """Parse 32-bit PE headers and return the CODE section descriptor."""
    pe_off = struct.unpack_from('<I', image, 0x3C)[0]
    require(image[pe_off:pe_off + 4] == b'PE\0\0', 'Not a valid PE image')
    num_sections = struct.unpack_from('<H', image, pe_off + 6)[0]
    opt_size = struct.unpack_from('<H', image, pe_off + 20)[0]
    opt_off = pe_off + 24
    magic = struct.unpack_from('<H', image, opt_off)[0]
    require(magic == 0x10B, f'Expected PE32 optional header magic 0x10b, got {magic:#x}')
    image_base = struct.unpack_from('<I', image, opt_off + 28)[0]

    sec_off = opt_off + opt_size
    for i in range(num_sections):
        name = image[sec_off + 40 * i : sec_off + 40 * i + 8].rstrip(b'\0').decode('ascii', errors='replace')
        vsz, rva, rsz, ptr = struct.unpack_from('<IIII', image, sec_off + 40 * i + 8)
        if name == 'CODE':
            return {
                'name': name,
                'image_base': image_base,
                'va': image_base + rva,
                'rva': rva,
                'virtual_size': vsz,
                'raw_offset': ptr,
                'raw_size': rsz,
            }
    raise ValueError('Missing CODE section in PE image')


def derive_all(check_existing_proof: dict | None = None) -> tuple[dict, dict, dict]:
    """Independently prove all 6 alignment-fill gaps and derive proof + data_layer JSONs."""
    t0 = time.perf_counter()
    image = (ROOT / BASELINE_REL).read_bytes()
    bsha = sha256_bytes(image)
    require(len(image) == EXPECTED_BINARY_SIZE and bsha == EXPECTED_BINARY_SHA256,
            f'Baseline binary mismatch: len={len(image)}, sha256={bsha}')

    anchor = json.loads((ROOT / ANCHOR_REL).read_bytes())
    require(anchor['binary_sha256'] == bsha and anchor['file_bytes'] == EXPECTED_BINARY_SIZE,
            'Anchor binary metadata mismatch')
    origin, avail = GMA.load_anchor_state(anchor)

    code = parse_code_section(image)
    code_va_lo = code['va']
    code_va_hi = code['va'] + code['raw_size']
    code_off_lo = code['raw_offset']
    code_off_hi = code['raw_offset'] + code['raw_size']

    expect_unowned_now = True
    if check_existing_proof is not None and anchor['base_rev'] != check_existing_proof.get('anchor_base_rev'):
        expect_unowned_now = False

    writes: list[dict] = []
    proof_gaps: list[dict] = []

    for va_lo, va_hi in CLAIMED_VA_RANGES:
        size = va_hi - va_lo
        require(size in DELPHI7_CODE_PAD, f'Invalid alignment fill size {size} at {va_lo:#010x}')
        require(code_va_lo < va_lo < va_hi < code_va_hi,
                f'Gap [{va_lo:#010x},{va_hi:#010x}) not strictly interior to CODE')
        require(va_hi % 4 == 0, f'Gap end {va_hi:#010x} is not 4-byte aligned')

        off_lo = code['raw_offset'] + (va_lo - code['va'])
        off_hi = off_lo + size
        require(code_off_lo < off_lo < off_hi < code_off_hi, 'Gap file offset outside CODE interior')
        require(off_hi % 4 == 0, f'Gap file end {off_hi:#x} is not 4-byte aligned')

        # Check gap unowned state in anchor
        for k in range(off_lo, off_hi):
            if expect_unowned_now:
                require(avail[k] == 0 and origin[k] == 0,
                        f'Gap byte at {k:#x} already owned in anchor (avail={avail[k]}, origin={origin[k]})')
            else:
                require(avail[k] in SOURCE_OWNED_AVAIL,
                        f'Post-adoption gap byte at {k:#x} not source-owned (avail={avail[k]})')

        # Check immediate source-owned neighbors on BOTH sides
        prev_avail, prev_orig = int(avail[off_lo - 1]), int(origin[off_lo - 1])
        next_avail, next_orig = int(avail[off_hi]), int(origin[off_hi])
        require(prev_avail in SOURCE_OWNED_AVAIL,
                f'Byte before {va_lo:#010x} ({off_lo - 1:#x}) is not source-owned: {GMA.AVAILABILITY[prev_avail]}')
        require(next_avail in SOURCE_OWNED_AVAIL,
                f'Byte after {va_hi:#010x} ({off_hi:#x}) is not source-owned: {GMA.AVAILABILITY[next_avail]}')

        # Derive canonical Delphi 7 CODE alignment NOP purely from gap size
        emitted, mnemonic = DELPHI7_CODE_PAD[size]
        base_slice = image[off_lo:off_hi]
        require(emitted == base_slice,
                f'Native bytes at {va_lo:#010x} ({base_slice.hex()}) != canonical Delphi 7 {size}-byte fill ({emitted.hex()})')

        symbol = f'CODE alignment fill {va_lo:#010x}..{va_hi:#010x} ({size} B {mnemonic})'
        role = 'code_alignment_fill'
        writes.append({
            'va': va_lo,
            'file_offset': off_lo,
            'size': size,
            'bytes_hex': emitted.hex(),
            'baseline_sha256': sha256_bytes(base_slice),
            'symbol': symbol,
            'role': role,
        })
        proof_gaps.append({
            'va_start': va_lo,
            'va_end': va_hi,
            'file_offset': off_lo,
            'size': size,
            'section': 'CODE',
            'end_mod_4': va_hi % 4,
            'fill_kind': 'delphi7_code_nop',
            'mnemonic': mnemonic,
            'bytes_hex': emitted.hex(),
            'prev_byte_va': va_lo - 1,
            'prev_availability': GMA.AVAILABILITY[prev_avail],
            'prev_origin': GMA.ORIGINS[prev_orig],
            'next_byte_va': va_hi,
            'next_availability': GMA.AVAILABILITY[next_avail],
            'next_origin': GMA.ORIGINS[next_orig],
        })

    total_bytes = sum(w['size'] for w in writes)
    require(total_bytes == EXPECTED_TOTAL_BYTES, f'Expected {EXPECTED_TOTAL_BYTES} B, got {total_bytes} B')

    proof = {
        'schema': 1,
        'name': LAYER_NAME,
        'route': 'linker-alignment-fill',
        'claim_id': CLAIM_ID,
        'binary': BASELINE_REL,
        'binary_size': len(image),
        'binary_sha256': bsha,
        'anchor_base_rev': check_existing_proof['anchor_base_rev'] if (
            check_existing_proof is not None and not expect_unowned_now
        ) else anchor['base_rev'],
        'code_section': code,
        'total_gaps': len(writes),
        'total_bytes': total_bytes,
        'va_ranges': [[lo, hi] for lo, hi in CLAIMED_VA_RANGES],
        'gaps': proof_gaps,
    }
    proof_bytes = (json.dumps(proof, indent=2) + '\n').encode('utf-8')
    script_bytes = (ROOT / SCRIPT_REL).read_bytes()

    layer = {
        'schema': DL.SCHEMA,
        'name': LAYER_NAME,
        'route': 'linker-alignment-fill',
        'evidence': PROOF_REL,
        'binary_sha256': bsha,
        'inputs_sha256': {
            PROOF_REL: sha256_bytes(proof_bytes),
            SCRIPT_REL: sha256_bytes(script_bytes),
        },
        'writes': writes,
    }

    mem_files = {
        PROOF_REL: proof_bytes,
        SCRIPT_REL: script_bytes,
    }
    out_img, replay_summary = DL.verify_and_apply(
        image, [layer], image,
        read=lambda rel: mem_files.get(rel) if rel in mem_files else (ROOT / rel).read_bytes(),
        poisoned_replay=True,
    )
    require(out_img == image and replay_summary['bytes'] == EXPECTED_TOTAL_BYTES,
            'Poisoned-opaque replay verification failed')

    summary = {
        'passed': True,
        'name': LAYER_NAME,
        'claim_id': CLAIM_ID,
        'gaps': len(writes),
        'bytes': total_bytes,
        'poisoned_replay': replay_summary,
        'elapsed_ms': round((time.perf_counter() - t0) * 1000.0, 2),
    }
    return proof, layer, summary


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--check', action='store_true',
                        help='Re-derive and verify existing proof.json and data-layer JSON without writing')
    args = parser.parse_args()

    proof_path = ROOT / PROOF_REL
    layer_path = ROOT / LAYER_REL

    if args.check:
        require(proof_path.is_file(), f'Missing proof file: {PROOF_REL}')
        require(layer_path.is_file(), f'Missing data-layer file: {LAYER_REL}')
        existing_proof = json.loads(proof_path.read_bytes())
        existing_layer = json.loads(layer_path.read_bytes())
        proof, layer, summary = derive_all(check_existing_proof=existing_proof)
        require(existing_proof == proof, f'On-disk {PROOF_REL} differs from freshly derived proof')
        require(existing_layer == layer, f'On-disk {LAYER_REL} differs from freshly derived layer')
        image = (ROOT / BASELINE_REL).read_bytes()
        out_img, disk_summary = DL.verify_and_apply(
            image, [existing_layer], image,
            read=lambda rel: (ROOT / rel).read_bytes(),
            poisoned_replay=True,
        )
        require(out_img == image and disk_summary['bytes'] == EXPECTED_TOTAL_BYTES,
                'On-disk data_layers replay mismatch')
        summary['mode'] = 'check'
        print(json.dumps(summary, indent=2))
        return

    proof, layer, summary = derive_all()
    proof_path.parent.mkdir(parents=True, exist_ok=True)
    layer_path.parent.mkdir(parents=True, exist_ok=True)
    proof_path.write_bytes((json.dumps(proof, indent=2) + '\n').encode('utf-8'))
    layer_path.write_bytes((json.dumps(layer, indent=2) + '\n').encode('utf-8'))
    summary['mode'] = 'generate'
    print(json.dumps(summary, indent=2))


if __name__ == '__main__':
    main()
