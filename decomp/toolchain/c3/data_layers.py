"""Merge-free declarative data_layers for Cossacks 3 recovery (zero shared 64 KB .asm chunk conflicts).

Architecture:
- Today, each data overlay (class-metadata-witness, initialized-globals, owned-field-relocations,
  vmt-header-pointers, linker-alignment-fill) rewrites shared 64 KB `chunk_XXXXXXXX.asm` files and
  chains `prior_manifest` hashes in `project-manifest/base.json`. When two parallel contributors
  recover disjoint VAs inside the same 64 KB segment, git cannot merge them and one side must
  re-install dozens of stacked routes sequentially (6-12 hours).
- With `data_layers`, each data route writes ONLY its own standalone JSON file under
  `decomp/recovered/project-manifest/data-layers/<name>.json` (exact mirror of `pascal_layers`).
- Parallel contributors recovering disjoint VAs in the same 64 KB segment merge cleanly with
  `git merge` in 0 seconds.
- At build/checkpoint time, `verify_and_apply()` validates every layer's inputs, enforces strict
  zero-overlap across all layers (and optional code intervals), verifies PE HIGHLOW relocation
  presence for relocated pointers, runs poisoned-opaque inversion replay (`byte ^ 0xFF` -> exact
  baseline restoration), and applies all layers in a single O(M) pass.
- At inventory time, `inventory_owners()` emits exact `source_owned_data` owner records in O(M)
  with zero `prior_manifest` recursion.
"""
from __future__ import annotations

import hashlib
import json
from pathlib import Path
import struct
from typing import Iterable


SCHEMA = 1


def require(condition: bool, message: str) -> None:
    if not condition:
        raise ValueError(message)


def sha256(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def parse_pe_relocs(image: bytes) -> set[int]:
    """Return the set of all PE HIGHLOW (type 3) relocation target VAs in a 32-bit PE image."""
    pe_off = struct.unpack_from('<I', image, 0x3C)[0]
    require(image[pe_off:pe_off + 4] == b'PE\0\0', 'Not a PE image')
    num_sections = struct.unpack_from('<H', image, pe_off + 6)[0]
    opt_size = struct.unpack_from('<H', image, pe_off + 20)[0]
    image_base = struct.unpack_from('<I', image, pe_off + 52)[0]
    sec_off = pe_off + 24 + opt_size
    reloc_sec = None
    for i in range(num_sections):
        name = image[sec_off + 40 * i : sec_off + 40 * i + 8].rstrip(b'\0')
        _vsz, _rva, rsz, ptr = struct.unpack_from('<IIII', image, sec_off + 40 * i + 8)
        if name == b'.reloc':
            reloc_sec = (ptr, rsz)
            break
    if reloc_sec is None:
        return set()
    ptr, rsz = reloc_sec
    cur, end = ptr, ptr + rsz
    out: set[int] = set()
    while cur + 8 <= end:
        page_rva, blk_sz = struct.unpack_from('<II', image, cur)
        if blk_sz == 0:
            break
        for w_off in range(cur + 8, cur + blk_sz, 2):
            w = struct.unpack_from('<H', image, w_off)[0]
            if (w >> 12) == 3:
                out.add(image_base + page_rva + (w & 0xFFF))
        cur += blk_sz
    return out


def validate_layer_schema(layer: dict) -> None:
    require(isinstance(layer, dict) and layer.get('schema') == SCHEMA, 'Invalid data_layer schema')
    for key in ('name', 'route', 'evidence', 'binary_sha256', 'writes'):
        require(key in layer, f'Missing key {key} in data_layer')
    require(isinstance(layer['name'], str) and layer['name'], 'Empty data_layer name')
    require(isinstance(layer['writes'], list) and layer['writes'], f"Empty writes in {layer['name']}")
    for w in layer['writes']:
        for k in ('va', 'file_offset', 'size', 'bytes_hex', 'baseline_sha256', 'symbol', 'role'):
            require(k in w, f"Missing write key {k} in {layer['name']}")
        raw = bytes.fromhex(w['bytes_hex'])
        require(len(raw) == w['size'] > 0, f"Write size mismatch in {layer['name']}:{w['symbol']}")


def load_layers(directory: Path) -> list[dict]:
    """Load all *.json declarative data layers from `directory` in deterministic sorted order."""
    if not directory.exists():
        return []
    layers = []
    seen_names: set[str] = set()
    for path in sorted(directory.glob('*.json')):
        layer = json.loads(path.read_bytes())
        validate_layer_schema(layer)
        require(layer['name'] not in seen_names, f"Duplicate data_layer name: {layer['name']}")
        seen_names.add(layer['name'])
        layers.append(layer)
    return layers


def check_disjoint_and_pins(
    layers: list[dict],
    baseline_image: bytes,
    read=None,
    occupied_file_ranges: Iterable[tuple[int, int]] = (),
) -> tuple[list[tuple[int, int, bytes, dict, str]], int]:
    """Verify all layer pins, baseline hashes, PE relocations, and zero byte overlap across all layers.

    Returns (sorted_writes, total_bytes), where each write is (file_offset, size, raw_bytes, write_dict, layer_name).
    """
    base_sha = sha256(baseline_image)
    img_len = len(baseline_image)
    relocs: set[int] | None = None
    all_writes: list[tuple[int, int, bytes, dict, str]] = []
    intervals: list[tuple[int, int, str]] = [(lo, hi, '<occupied>') for lo, hi in occupied_file_ranges]

    for layer in layers:
        validate_layer_schema(layer)
        require(layer['binary_sha256'] == base_sha, f"Binary SHA-256 mismatch in {layer['name']}")
        if read is not None and layer.get('inputs_sha256'):
            for rel_path, expected_sha in layer['inputs_sha256'].items():
                require(sha256(read(rel_path)) == expected_sha, f"Input pin changed: {rel_path} ({layer['name']})")
        for w in layer['writes']:
            off, sz = w['file_offset'], w['size']
            require(0 <= off and off + sz <= img_len, f"Out-of-bounds write {off:#x}+{sz} in {layer['name']}")
            raw = bytes.fromhex(w['bytes_hex'])
            base_slice = baseline_image[off:off + sz]
            require(sha256(base_slice) == w['baseline_sha256'],
                    f"Baseline hash mismatch at {w['va']:#x} ({layer['name']}:{w['symbol']})")
            require(raw == base_slice,
                    f"Emitted bytes differ from baseline at {w['va']:#x} ({layer['name']}:{w['symbol']})")
            if w.get('reloc_target_va') is not None:
                if relocs is None:
                    relocs = parse_pe_relocs(baseline_image)
                require(w['va'] in relocs, f"Missing PE HIGHLOW reloc at {w['va']:#x} ({layer['name']})")
                require(struct.unpack('<I', raw)[0] == w['reloc_target_va'],
                        f"Reloc target mismatch at {w['va']:#x} ({layer['name']})")
            all_writes.append((off, sz, raw, w, layer['name']))
            intervals.append((off, off + sz, f"{layer['name']}:{w['symbol']}"))

    # Strict O(M log M) overlap check across ALL layers + occupied ranges
    intervals.sort(key=lambda x: (x[0], x[1]))
    for i in range(1, len(intervals)):
        prev_lo, prev_hi, prev_lbl = intervals[i - 1]
        cur_lo, cur_hi, cur_lbl = intervals[i]
        require(prev_hi <= cur_lo,
                f"Overlapping data_layer write: {prev_lbl} [{prev_lo:#x},{prev_hi:#x}) vs {cur_lbl} [{cur_lo:#x},{cur_hi:#x})")

    all_writes.sort(key=lambda x: x[0])
    total_bytes = sum(sz for _, sz, *_ in all_writes)
    return all_writes, total_bytes


def verify_and_apply(
    base_image: bytes,
    layers: list[dict],
    baseline_image: bytes,
    *,
    read=None,
    occupied_file_ranges: Iterable[tuple[int, int]] = (),
    poisoned_replay: bool = True,
) -> tuple[bytes, dict]:
    """Verify all declarative data_layers and apply them in a single O(M) pass.

    When `poisoned_replay=True` (default), first inverts EVERY target byte (`b ^ 0xFF`) in the
    working buffer, applies all layers, and asserts exact byte-for-byte restoration of `baseline_image`
    on every covered span (and full image when `base_image == baseline_image`).
    """
    writes, total_bytes = check_disjoint_and_pins(layers, baseline_image, read=read, occupied_file_ranges=occupied_file_ranges)
    buf = bytearray(base_image)
    if poisoned_replay:
        for off, sz, *_ in writes:
            for k in range(off, off + sz):
                buf[k] ^= 0xFF
        # Confirm poisoning actually mutated every single byte
        for off, sz, raw, *_ in writes:
            require(bytes(buf[off:off + sz]) != raw, f'Poisoning failed at {off:#x}')

    for off, sz, raw, *_ in writes:
        buf[off:off + sz] = raw

    out = bytes(buf)
    for off, sz, raw, w, lname in writes:
        require(out[off:off + sz] == baseline_image[off:off + sz],
                f'Post-apply mismatch at {w["va"]:#x} ({lname})')
    if base_image == baseline_image:
        require(out == baseline_image, 'Whole-image mismatch after poisoned replay')

    summary = dict(
        schema=SCHEMA,
        layers=len(layers),
        writes=len(writes),
        bytes=total_bytes,
        poisoned_replay=poisoned_replay,
        output_sha256=sha256(out),
    )
    return out, summary


def inventory_owners(layers: list[dict], baseline_image: bytes, read=None):
    """Yield exact `source_owned_data` owner dicts for physical inventory in O(M), zero prior_manifest peel."""
    writes, _ = check_disjoint_and_pins(layers, baseline_image, read=read)
    layer_by_name = {layer['name']: layer for layer in layers}
    for off, sz, _raw, w, lname in writes:
        layer = layer_by_name[lname]
        yield dict(
            kind='source_owned_data',
            va=w['va'],
            file_offset=off,
            size=sz,
            symbol=w['symbol'],
            source=f"decomp/recovered/project-manifest/data-layers/{lname}.json",
            route='data_layers',
            evidence=layer['evidence'],
        )
