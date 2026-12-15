"""Merge-free declarative PE .reloc data_layer generator and verifier (reloc-data-layer-20261215, +92 B).

Independently derives 39 atomic PE base-relocation fields (28 HIGHLOW entries = 56 B,
7 SizeOfBlock header dwords = 28 B, 4 ABSOLUTE alignment padding words = 8 B; total 92 B)
matching the 30 merged VA ranges in shared claim `9be6a229-f787-4c9f-9870-8420666f16bc`:

- Every HIGHLOW entry `(3 << 12) | (target_va & 0xFFF)` is derived purely from its target VA in
  `CODE` or `DATA`, after proving all 4 bytes of `[target_va, target_va + 4)` are already
  source-owned (`installed_pascal` or `source_owned_data`) in `recovery/anchor.json`.
- Every `SizeOfBlock` dword `8 + 2 * (n_highlow + n_pad)` and every trailing `ABSOLUTE` padding
  word `(0 << 12) | 0` is derived purely from the block's complete set of entries, after proving
  that `PageRVA` is already owned, every HIGHLOW entry in the 4 KB page block targets an already
  source-owned 4-byte `CODE`/`DATA` cell in `recovery/anchor.json`, and any padding word sits at
  `block_end - 2` only when `n_highlow` is odd.

Usage:
    python decomp/experiments/reloc-data-layer-20261215/verify.py           # generate proof.json + data-layer JSON
    python decomp/experiments/reloc-data-layer-20261215/verify.py --check   # verify without mutating files
"""
from __future__ import annotations

import argparse
from collections import Counter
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

LAYER_NAME = 'reloc-data-layer-20261215'
CLAIM_ID = '9be6a229-f787-4c9f-9870-8420666f16bc'
BASELINE_REL = 'decomp/game/cossacks.exe'
ANCHOR_REL = 'recovery/anchor.json'
PROOF_REL = f'decomp/experiments/{LAYER_NAME}/proof.json'
SCRIPT_REL = f'decomp/experiments/{LAYER_NAME}/verify.py'
LAYER_REL = f'decomp/recovered/project-manifest/data-layers/{LAYER_NAME}.json'

EXPECTED_BINARY_SHA256 = '1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'
EXPECTED_BINARY_SIZE = 5768048
EXPECTED_TOTAL_BYTES = 92

# Exact 30 merged VA ranges from shared claim 9be6a229-f787-4c9f-9870-8420666f16bc (92 B).
CLAIMED_VA_RANGES: tuple[tuple[int, int], ...] = (
    (9504828, 9504832),
    (9505208, 9505210),
    (9505422, 9505424),
    (9516548, 9516554),
    (9587358, 9587362),
    (9587364, 9587366),
    (9587368, 9587370),
    (9664388, 9664392),
    (9664522, 9664524),
    (9664526, 9664528),
    (9664530, 9664532),
    (9664674, 9664676),
    (9676508, 9676510),
    (9709076, 9709080),
    (9709166, 9709170),
    (9709174, 9709176),
    (9725956, 9725960),
    (9725978, 9725992),
    (9725994, 9725996),
    (9740520, 9740524),
    (9740778, 9740780),
    (9740966, 9740968),
    (9743840, 9743844),
    (9744516, 9744518),
    (9745002, 9745004),
    (9745244, 9745246),
    (9745328, 9745330),
    (9746100, 9746102),
    (9746438, 9746440),
    (9746642, 9746644),
)

SOURCE_OWNED_AVAIL = (1, 3)  # installed_pascal (1) or source_owned_data (3)


def require(cond: bool, msg: str) -> None:
    if not cond:
        raise ValueError(msg)


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def parse_pe_layout(image: bytes) -> dict:
    """Parse 32-bit PE headers, sections, and complete .reloc block directory."""
    pe_off = struct.unpack_from('<I', image, 0x3C)[0]
    require(image[pe_off:pe_off + 4] == b'PE\0\0', 'Not a valid PE image')
    num_sections = struct.unpack_from('<H', image, pe_off + 6)[0]
    opt_size = struct.unpack_from('<H', image, pe_off + 20)[0]
    opt_off = pe_off + 24
    magic = struct.unpack_from('<H', image, opt_off)[0]
    require(magic == 0x10B, f'Expected PE32 optional header magic 0x10b, got {magic:#x}')
    image_base = struct.unpack_from('<I', image, opt_off + 28)[0]
    reloc_dir_rva, reloc_dir_size = struct.unpack_from('<II', image, opt_off + 96 + 5 * 8)

    sec_off = opt_off + opt_size
    sections: list[dict] = []
    for i in range(num_sections):
        raw_name = image[sec_off + 40 * i : sec_off + 40 * i + 8]
        name = raw_name.rstrip(b'\0').decode('ascii', errors='replace')
        vsz, rva, rsz, ptr = struct.unpack_from('<IIII', image, sec_off + 40 * i + 8)
        sections.append({
            'name': name,
            'va': image_base + rva,
            'rva': rva,
            'virtual_size': vsz,
            'raw_offset': ptr,
            'raw_size': rsz,
        })

    reloc_sec = next((s for s in sections if s['name'] == '.reloc'), None)
    require(reloc_sec is not None, 'Missing .reloc section')
    require(reloc_dir_rva == reloc_sec['rva'], 'Base relocation directory RVA != .reloc section RVA')
    require(0 < reloc_dir_size <= reloc_sec['raw_size'], 'Invalid base relocation directory size')

    r_start = reloc_sec['raw_offset']
    r_end = r_start + reloc_dir_size
    pos = r_start
    blocks: list[dict] = []
    while pos < r_end:
        require(pos + 8 <= r_end, f'Truncated relocation block header at {pos:#x}')
        page_rva, blk_sz = struct.unpack_from('<II', image, pos)
        require(page_rva % 0x1000 == 0, f'Unaligned PageRVA {page_rva:#x} at {pos:#x}')
        require(blk_sz >= 8 and blk_sz % 4 == 0 and pos + blk_sz <= r_end,
                f'Malformed relocation block size {blk_sz} at {pos:#x}')
        entries: list[dict] = []
        pad_offsets: list[int] = []
        for at in range(pos + 8, pos + blk_sz, 2):
            w = struct.unpack_from('<H', image, at)[0]
            typ = w >> 12
            ofs = w & 0xFFF
            if typ == 3:
                entries.append({
                    'file_offset': at,
                    'type': typ,
                    'offset_in_page': ofs,
                    'target_va': image_base + page_rva + ofs,
                })
            elif typ == 0 and ofs == 0:
                pad_offsets.append(at)
                entries.append({
                    'file_offset': at,
                    'type': 0,
                    'offset_in_page': 0,
                    'target_va': None,
                })
            else:
                raise ValueError(f'Unsupported relocation entry type={typ} ofs={ofs:#x} at {at:#x}')
        n_hl = sum(1 for e in entries if e['type'] == 3)
        n_pad = len(pad_offsets)
        require(8 + 2 * (n_hl + n_pad) == blk_sz, f'Block size formula mismatch at {pos:#x}')
        pad_off = pad_offsets[0] if pad_offsets == [pos + blk_sz - 2] else (None if not pad_offsets else -1)
        blocks.append({
            'file_start': pos,
            'file_end': pos + blk_sz,
            'va_start': reloc_sec['va'] + (pos - r_start),
            'va_end': reloc_sec['va'] + (pos + blk_sz - r_start),
            'page_rva': page_rva,
            'page_va': image_base + page_rva,
            'size_of_block': blk_sz,
            'n_highlow': n_hl,
            'n_pad': n_pad,
            'pad_file_offset': pad_off,
            'entries': entries,
        })
        pos += blk_sz
    require(pos == r_end, f'Relocation directory walk ended at {pos:#x}, expected {r_end:#x}')

    return {
        'image_base': image_base,
        'sections': sections,
        'reloc_section': reloc_sec,
        'reloc_dir_size': reloc_dir_size,
        'blocks': blocks,
    }


def va_to_file_offset(sections: list[dict], va: int, size: int = 1) -> tuple[int, str]:
    for s in sections:
        if s['va'] <= va and va + size <= s['va'] + s['raw_size']:
            return s['raw_offset'] + (va - s['va']), s['name']
    raise ValueError(f'VA span [{va:#x}, {va + size:#x}) outside file-backed PE sections')


def merge_ranges(spans: list[tuple[int, int]]) -> list[tuple[int, int]]:
    out: list[tuple[int, int]] = []
    for lo, hi in sorted(spans):
        if out and out[-1][1] == lo:
            out[-1] = (out[-1][0], hi)
        else:
            out.append((lo, hi))
    return out


def verify_all_block_targets_owned(block: dict, sections: list[dict], avail: bytearray) -> dict:
    """Prove every HIGHLOW entry in `block` targets a 4-byte source-owned CODE/DATA cell."""
    sec_counts: Counter = Counter()
    for e in block['entries']:
        if e['type'] == 3:
            tva = e['target_va']
            toff, tsec = va_to_file_offset(sections, tva, 4)
            require(tsec in ('CODE', 'DATA'),
                    f'Relocation target {tva:#010x} in unexpected section {tsec}')
            require(all(avail[k] in SOURCE_OWNED_AVAIL for k in range(toff, toff + 4)),
                    f'Block {block["page_va"]:#010x} has unowned HIGHLOW target {tva:#010x} ({tsec})')
            sec_counts[tsec] += 1
    return dict(sec_counts)


def derive_all(check_existing_proof: dict | None = None) -> tuple[dict, dict, dict]:
    """Independently derive proof dict, data_layer dict, and verification summary."""
    t0 = time.perf_counter()
    image = (ROOT / BASELINE_REL).read_bytes()
    bsha = sha256_bytes(image)
    require(len(image) == EXPECTED_BINARY_SIZE and bsha == EXPECTED_BINARY_SHA256,
            f'Baseline binary mismatch: len={len(image)}, sha256={bsha}')

    anchor = json.loads((ROOT / ANCHOR_REL).read_bytes())
    require(anchor['binary_sha256'] == bsha and anchor['file_bytes'] == EXPECTED_BINARY_SIZE,
            'Anchor binary metadata mismatch')
    origin, avail = GMA.load_anchor_state(anchor)

    pe = parse_pe_layout(image)
    sections = pe['sections']
    reloc_sec = pe['reloc_section']
    blocks = pe['blocks']

    # Determine whether anchor is pre-adoption (normal case) or post-adoption (future --check after anchor advance).
    expect_unowned_now = True
    if check_existing_proof is not None and anchor['base_rev'] != check_existing_proof.get('anchor_base_rev'):
        expect_unowned_now = False

    writes: list[dict] = []
    proof_entries: list[dict] = []
    role_counts: Counter = Counter()
    role_bytes: Counter = Counter()
    verified_complete_blocks: dict[int, dict] = {}

    for va_lo, va_hi in CLAIMED_VA_RANGES:
        off_lo, sec_name = va_to_file_offset(sections, va_lo, va_hi - va_lo)
        require(sec_name == '.reloc', f'Claimed range [{va_lo:#x},{va_hi:#x}) is in {sec_name}, not .reloc')
        off_hi = off_lo + (va_hi - va_lo)

        # Verify anchor ownership state of the target .reloc bytes
        for k in range(off_lo, off_hi):
            if expect_unowned_now:
                require(avail[k] == 0 and origin[k] == 0,
                        f'Target .reloc byte at {k:#x} is already owned in anchor (avail={avail[k]}, origin={origin[k]})')
            else:
                require(avail[k] in SOURCE_OWNED_AVAIL,
                        f'Post-adoption .reloc byte at {k:#x} is not source-owned in anchor (avail={avail[k]})')

        # Find enclosing relocation block
        blk = next((b for b in blocks if b['file_start'] <= off_lo and off_hi <= b['file_end']), None)
        require(blk is not None, f'Range [{off_lo:#x},{off_hi:#x}) does not lie within a single .reloc block')

        entry_by_off = {e['file_offset']: e for e in blk['entries']}
        cur = off_lo
        while cur < off_hi:
            rel = cur - blk['file_start']
            cur_va = reloc_sec['va'] + (cur - reloc_sec['raw_offset'])

            if rel == 4:
                require(cur + 4 <= off_hi, f'Partial SizeOfBlock field at {cur:#x}')
                require(blk['pad_file_offset'] != -1 and blk['n_pad'] == (blk['n_highlow'] % 2),
                        f'Non-canonical padding in block {blk["file_start"]:#x}')
                # Prove PageRVA is already owned and ALL HIGHLOW targets in the block are source-owned
                require(all(avail[k] in SOURCE_OWNED_AVAIL for k in range(blk['file_start'], blk['file_start'] + 4)),
                        f'Block PageRVA at {blk["file_start"]:#x} is not owned')
                if blk['file_start'] not in verified_complete_blocks:
                    verified_complete_blocks[blk['file_start']] = verify_all_block_targets_owned(blk, sections, avail)
                derived_size = 8 + 2 * (blk['n_highlow'] + blk['n_pad'])
                emitted = struct.pack('<I', derived_size)
                base_slice = image[cur:cur + 4]
                require(emitted == base_slice, f'Derived SizeOfBlock mismatch at {cur_va:#010x}')

                symbol = (f"PE.reloc.SizeOfBlock[page={blk['page_va']:#010x},"
                          f"highlow={blk['n_highlow']},pad={blk['n_pad']}]")
                role = 'reloc_block_size'
                writes.append({
                    'va': cur_va,
                    'file_offset': cur,
                    'size': 4,
                    'bytes_hex': emitted.hex(),
                    'baseline_sha256': sha256_bytes(base_slice),
                    'symbol': symbol,
                    'role': role,
                })
                proof_entries.append({
                    'va': cur_va,
                    'file_offset': cur,
                    'size': 4,
                    'role': role,
                    'block_va': blk['va_start'],
                    'page_va': blk['page_va'],
                    'page_rva': blk['page_rva'],
                    'n_highlow': blk['n_highlow'],
                    'n_pad': blk['n_pad'],
                    'derived_value': derived_size,
                    'formula': f"8 + 2 * ({blk['n_highlow']} + {blk['n_pad']})",
                    'all_block_targets_source_owned': True,
                    'block_target_sections': verified_complete_blocks[blk['file_start']],
                    'bytes_hex': emitted.hex(),
                })
                role_counts[role] += 1
                role_bytes[role] += 4
                cur += 4

            elif rel >= 8 and rel % 2 == 0:
                require(cur + 2 <= off_hi, f'Odd byte length at {cur:#x}')
                ent = entry_by_off.get(cur)
                require(ent is not None, f'No relocation entry at {cur:#x}')

                if ent['type'] == 3:
                    tva = ent['target_va']
                    require((tva & ~0xFFF) == blk['page_va'],
                            f'Target VA {tva:#010x} outside block page {blk["page_va"]:#010x}')
                    toff, tsec = va_to_file_offset(sections, tva, 4)
                    require(tsec in ('CODE', 'DATA'), f'Target {tva:#010x} in unexpected section {tsec}')
                    target_avail = [int(avail[k]) for k in range(toff, toff + 4)]
                    target_orig = [int(origin[k]) for k in range(toff, toff + 4)]
                    require(all(a in SOURCE_OWNED_AVAIL for a in target_avail),
                            f'Target VA {tva:#010x} ({tsec}) not fully source-owned in anchor: avail={target_avail}')

                    derived_word = (3 << 12) | (tva & 0xFFF)
                    emitted = struct.pack('<H', derived_word)
                    base_slice = image[cur:cur + 2]
                    require(emitted == base_slice, f'Derived HIGHLOW word mismatch at {cur_va:#010x}')

                    symbol = f'PE.reloc.HIGHLOW[{tsec}:{tva:#010x}]'
                    role = 'reloc_highlow'
                    writes.append({
                        'va': cur_va,
                        'file_offset': cur,
                        'size': 2,
                        'bytes_hex': emitted.hex(),
                        'baseline_sha256': sha256_bytes(base_slice),
                        'symbol': symbol,
                        'role': role,
                    })
                    proof_entries.append({
                        'va': cur_va,
                        'file_offset': cur,
                        'size': 2,
                        'role': role,
                        'block_va': blk['va_start'],
                        'page_va': blk['page_va'],
                        'target_va': tva,
                        'target_file_offset': toff,
                        'target_section': tsec,
                        'target_availability': [GMA.AVAILABILITY[a] for a in target_avail],
                        'target_origin': [GMA.ORIGINS[o] for o in target_orig],
                        'derived_word': derived_word,
                        'formula': f'(3 << 12) | ({tva:#010x} & 0xfff)',
                        'bytes_hex': emitted.hex(),
                    })
                    role_counts[role] += 1
                    role_bytes[role] += 2
                    cur += 2

                elif ent['type'] == 0 and ent['offset_in_page'] == 0:
                    require(blk['pad_file_offset'] == cur and cur == blk['file_end'] - 2,
                            f'ABSOLUTE pad not unique at block end: {cur:#x}')
                    require(blk['n_highlow'] % 2 == 1 and blk['n_pad'] == 1,
                            f'ABSOLUTE pad on even block count at {cur:#x}')
                    if blk['file_start'] not in verified_complete_blocks:
                        verified_complete_blocks[blk['file_start']] = verify_all_block_targets_owned(blk, sections, avail)
                    derived_word = (0 << 12) | 0
                    emitted = struct.pack('<H', derived_word)
                    base_slice = image[cur:cur + 2]
                    require(emitted == base_slice, f'Derived ABSOLUTE pad mismatch at {cur_va:#010x}')

                    symbol = f"PE.reloc.ABSOLUTE_PAD[page={blk['page_va']:#010x},highlow={blk['n_highlow']}]"
                    role = 'reloc_padding'
                    writes.append({
                        'va': cur_va,
                        'file_offset': cur,
                        'size': 2,
                        'bytes_hex': emitted.hex(),
                        'baseline_sha256': sha256_bytes(base_slice),
                        'symbol': symbol,
                        'role': role,
                    })
                    proof_entries.append({
                        'va': cur_va,
                        'file_offset': cur,
                        'size': 2,
                        'role': role,
                        'block_va': blk['va_start'],
                        'page_va': blk['page_va'],
                        'n_highlow': blk['n_highlow'],
                        'derived_word': derived_word,
                        'formula': '(0 << 12) | 0',
                        'all_block_targets_source_owned': True,
                        'block_target_sections': verified_complete_blocks[blk['file_start']],
                        'bytes_hex': emitted.hex(),
                    })
                    role_counts[role] += 1
                    role_bytes[role] += 2
                    cur += 2
                else:
                    raise ValueError(f'Unexpected relocation entry at {cur:#x}: {ent}')
            else:
                raise ValueError(f'Unsupported block offset rel={rel} at {cur:#x}')

    # Verify exact claimed range coverage & byte total
    merged = merge_ranges([(w['va'], w['va'] + w['size']) for w in writes])
    require(tuple(merged) == CLAIMED_VA_RANGES,
            f'Derived VA ranges differ from claim: {len(merged)} vs {len(CLAIMED_VA_RANGES)}')
    total_bytes = sum(w['size'] for w in writes)
    require(total_bytes == EXPECTED_TOTAL_BYTES, f'Expected {EXPECTED_TOTAL_BYTES} B, derived {total_bytes} B')

    proof = {
        'schema': 1,
        'name': LAYER_NAME,
        'route': 'relocation-data-layer',
        'claim_id': CLAIM_ID,
        'binary': BASELINE_REL,
        'binary_size': len(image),
        'binary_sha256': bsha,
        'anchor_base_rev': check_existing_proof['anchor_base_rev'] if (
            check_existing_proof is not None and not expect_unowned_now
        ) else anchor['base_rev'],
        'reloc_blocks_parsed': len(blocks),
        'reloc_directory_size': pe['reloc_dir_size'],
        'total_writes': len(writes),
        'total_bytes': total_bytes,
        'merged_va_ranges': [[lo, hi] for lo, hi in merged],
        'role_counts': dict(sorted(role_counts.items())),
        'role_bytes': dict(sorted(role_bytes.items())),
        'entries': proof_entries,
    }
    proof_bytes = (json.dumps(proof, indent=2) + '\n').encode('utf-8')
    script_bytes = (ROOT / SCRIPT_REL).read_bytes()

    layer = {
        'schema': DL.SCHEMA,
        'name': LAYER_NAME,
        'route': 'relocation-data-layer',
        'evidence': PROOF_REL,
        'binary_sha256': bsha,
        'inputs_sha256': {
            PROOF_REL: sha256_bytes(proof_bytes),
            SCRIPT_REL: sha256_bytes(script_bytes),
        },
        'writes': writes,
    }

    # Verify poisoned-opaque replay in memory immediately (using fresh bytes for proof/script pins)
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
        'writes': len(writes),
        'merged_ranges': len(merged),
        'bytes': total_bytes,
        'role_counts': dict(sorted(role_counts.items())),
        'role_bytes': dict(sorted(role_bytes.items())),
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
        # Also verify directly from disk via data_layers.py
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
