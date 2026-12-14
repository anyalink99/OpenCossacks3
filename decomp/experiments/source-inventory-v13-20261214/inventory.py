"""Inductive Base-Anchored Delta Physical Inventory v13 (O(Delta), ~1-2s vs ~1,500s v10, zero disk cache).

    # 1. Build compact ~48 KB cryptographic anchor from a verified v10/v12 physical output:
    python decomp/experiments/source-inventory-v13-20261214/inventory.py \
        --build-anchor --base 9851434895ee84aca1f327574bee00ffdc635e8a \
        --from-physical .local/inv-v12-final --anchor .local/anchor-985143489.json

    # 2. Run O(Delta) verified physical inventory on HEAD (or WORKTREE):
    python decomp/experiments/source-inventory-v13-20261214/inventory.py \
        --anchor .local/anchor-985143489.json --head HEAD --output .local/inv-v13

Mathematical soundness (Cryptographic Induction over Git Merkle DAG):
1. Verifies every pinned Git OID in the BASE anchor against `.git` (~100 ms).
2. Verifies via `git_merkle_anchor.classify_delta(BASE, HEAD)` (~200 ms) that ZERO historical
   adapters, historical Pascal layers, historical ASM chunks, native binaries, compilers, or
   core checkers changed between BASE and HEAD. If ANY historical input changed, refuses delta
   mode (or delegates to full `source-inventory-v12` with `--fallback-v12`).
3. Unpacks the verified 48 KB per-byte `(origin, availability)` state vector of all 5,768,048 bytes
   of `cossacks.exe` in ~15 ms via C `bytes.translate`.
4. Executes ONLY the newly added Delta:
   - Declarative `data_layers` (`decomp/toolchain/c3/data_layers.py`): pins, PE HIGHLOW relocs,
     zero-overlap, poisoned-opaque (`b ^ 0xFF`) inversion replay against `cossacks.exe`.
   - New legacy `data_overlays` (if registered additively in `inventory.py`): verifies pure additive
     registration vs BASE, peels only the new overlay(s), runs only their fresh `owners()`.
   - New `pascal_layers` shards (`project-manifest/layers/*.json`): verifies every function's
     `baseline_sha256` against `cossacks.exe` and ledger extent agreement.
5. Enforces strict non-overlap against ALL 5,768,048 bytes of BASE (`not any(origin[lo:hi])` and
   `not any(avail[lo:hi])`), computes exact updated `primary_metric`, and emits `summary.json`,
   `delta-owners.json`, and an updated ~48 KB `next-anchor.json`.
"""
from __future__ import annotations

import argparse
from collections import Counter
import hashlib
import importlib.util
import json
from pathlib import Path
import re
import subprocess
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
TOOLCHAIN = ROOT / 'decomp/toolchain/c3'
if str(TOOLCHAIN) not in sys.path:
    sys.path.insert(0, str(TOOLCHAIN))

import data_layers as DL  # noqa: E402
import git_merkle_anchor as GMA  # noqa: E402

INV_FROZEN_REL = 'decomp/experiments/native-index-audit-20261116/physical/inventory.py'


def require(cond: bool, msg: str) -> None:
    if not cond:
        raise ValueError(msg)


def _git_show(root: Path, rev: str, path: str) -> bytes:
    res = subprocess.run(['git', 'show', f'{rev}:{path}'], cwd=root, capture_output=True)
    if res.returncode != 0:
        raise RuntimeError(f'git show {rev}:{path} failed: {res.stderr.decode("utf-8", "replace").strip()}')
    return res.stdout


def _extract_adapter_names(inv_text: str) -> list[str]:
    start = inv_text.index('def storage_adapters(manifest, read):')
    end = inv_text.index('    extension = None', start)
    body = inv_text[start:end]
    return re.findall(r"^    \w+\s*=\s*'([a-z0-9][a-z0-9-]*-2026\d{4})'", body, re.M)


def _offsets(sections: list[dict], image_base: int, lo: int, hi: int) -> tuple[int, int]:
    require(lo < hi, 'Empty ownership interval')
    min_raw = min(s['raw_offset'] for s in sections if s['raw_size'])
    for s in sections:
        if s['va'] <= lo < hi <= s['va'] + s['raw_size']:
            return s['raw_offset'] + lo - s['va'], s['raw_offset'] + hi - s['va']
    if image_base <= lo < hi <= image_base + min_raw:
        return lo - image_base, hi - image_base
    raise ValueError(f'Ownership outside file-backed sections: {lo:08X}:{hi:08X}')


def run_delta(root: Path, anchor: dict, head_rev: str = 'HEAD', output_dir: Path | None = None,
              extra_data_layers: list[Path] | None = None, fallback_v12: bool = False) -> dict:
    """Execute O(Delta) verified physical inventory anchored at `anchor['base_rev']`."""
    t0 = time.perf_counter()
    timings: dict[str, float] = {}

    # 1. Verify BASE anchor integrity against Git
    t1 = time.perf_counter()
    GMA.verify_anchor_against_git(root, anchor)
    timings['anchor_verify_ms'] = round((time.perf_counter() - t1) * 1000.0, 2)

    # 2. Classify Git Merkle delta BASE -> HEAD
    t2 = time.perf_counter()
    base_rev = anchor['base_rev']
    delta = GMA.classify_delta(root, base_rev, head_rev, allow_inventory_registration=True)
    timings['git_delta_classify_ms'] = round((time.perf_counter() - t2) * 1000.0, 2)

    if not delta.can_use_delta:
        if fallback_v12 and output_dir is not None:
            v12 = root / 'decomp/experiments/source-inventory-v12-20261214/inventory.py'
            subprocess.run([sys.executable, str(v12), '--output', str(output_dir), '--profile'], cwd=root, check=True)
            return {'mode': 'fallback_v12', 'reasons': delta.invalidation_reasons}
        raise ValueError('Delta inventory refused (historical inputs modified): ' + '; '.join(delta.invalidation_reasons))

    # 3. Unpack BASE per-byte (origin, availability) vectors in ~15 ms
    t3 = time.perf_counter()
    origin, avail = GMA.load_anchor_state(anchor)
    size = anchor['file_bytes']
    require(len(origin) == len(avail) == size, 'Anchor byte-state length mismatch')
    blob = (root / 'decomp/game/cossacks.exe').read_bytes()
    require(hashlib.sha256(blob).hexdigest() == anchor['binary_sha256'] and len(blob) == size,
            'Reference binary cossacks.exe mismatch')
    sections = anchor['sections']
    image_base = 0x400000
    timings['unpack_and_native_ms'] = round((time.perf_counter() - t3) * 1000.0, 2)

    delta_owners: list[dict] = []
    added_routes: dict[str, int] = {}

    # 4a. Verify pure additive inventory.py registration if inventory.py was touched
    t4 = time.perf_counter()
    new_legacy_overlays: list[str] = []
    inv_changed = any(p == INV_FROZEN_REL for _, p in delta.all_changes)
    if inv_changed:
        base_inv = _git_show(root, base_rev, INV_FROZEN_REL).decode('utf-8')
        head_inv = ((root / INV_FROZEN_REL).read_bytes() if head_rev == 'WORKTREE'
                    else _git_show(root, head_rev, INV_FROZEN_REL)).decode('utf-8')
        base_names = _extract_adapter_names(base_inv)
        head_names = _extract_adapter_names(head_inv)
        # Every BASE adapter must stay present in exact relative order!
        base_set = set(base_names)
        kept = [n for n in head_names if n in base_set]
        require(kept == base_names, 'Historical adapter list reordered or removed in inventory.py')
        new_legacy_overlays = [n for n in head_names if n not in base_set]
        require(all(n in delta.added_experiments for n in new_legacy_overlays),
                'Newly registered overlay is not a newly added experiment')

    # Execute ONLY the newly registered legacy overlays (if any)
    if new_legacy_overlays:
        base_manifest = json.loads((root / 'decomp/recovered/project-manifest/base.json').read_bytes())
        read_cache: dict[str, bytes] = {}

        def fast_read(rel: str) -> bytes:
            hit = read_cache.get(rel)
            if hit is None:
                hit = (root / rel).read_bytes()
                read_cache[rel] = hit
            return hit

        cur_manifest = dict(base_manifest)
        # Peel only the newly added overlays in order (newest first in storage_adapters)
        for exp in new_legacy_overlays:
            phys_path = root / 'decomp/experiments' / exp / 'physical.py'
            spec = importlib.util.spec_from_file_location('_v13_delta_' + exp.replace('-', '_'), phys_path)
            ad = importlib.util.module_from_spec(spec)
            spec.loader.exec_module(ad)
            items = list(ad.owners(fast_read, cur_manifest, blob))
            n_bytes = 0
            for item in items:
                lo, hi = _offsets(sections, image_base, item['va'], item['va'] + item['size'])
                require(lo == item['file_offset'], f'Offset mismatch in {exp}')
                require(not any(origin[lo:hi]) and not any(avail[lo:hi]),
                        f'Overlapping BASE ownership at {lo:#x}:{hi:#x} in {exp}')
                origin[lo:hi] = bytes([5]) * (hi - lo)
                avail[lo:hi] = bytes([3]) * (hi - lo)
                delta_owners.append(item)
                n_bytes += hi - lo
            added_routes[exp] = n_bytes
            cur_manifest = ad.prior_manifest(fast_read, cur_manifest)

    # 4b. Verify declarative merge-free data_layers (from Git delta and/or explicit extra_data_layers)!
    layer_paths = [root / p for p in delta.added_data_layers]
    if extra_data_layers:
        layer_paths.extend(Path(p).resolve() for p in extra_data_layers)
    if layer_paths:
        loaded_layers = [json.loads(p.read_bytes()) for p in layer_paths]
        read_fn = lambda rel: (root / rel).read_bytes()
        out_bytes, dl_summary = DL.verify_and_apply(
            blob, loaded_layers, blob, read=read_fn, poisoned_replay=True
        )
        require(out_bytes == blob, 'Declarative data_layers replay diverged from native baseline')
        dl_owners = list(DL.inventory_owners(loaded_layers, blob, read=read_fn))
        by_layer: Counter = Counter()
        for item in dl_owners:
            lo, hi = _offsets(sections, image_base, item['va'], item['va'] + item['size'])
            require(lo == item['file_offset'], f'Offset mismatch in data_layer {item.get("evidence")}')
            require(not any(origin[lo:hi]) and not any(avail[lo:hi]),
                    f'Overlapping BASE ownership at {lo:#x}:{hi:#x} in data_layer {item.get("symbol")}')
            origin[lo:hi] = bytes([5]) * (hi - lo)
            avail[lo:hi] = bytes([3]) * (hi - lo)
            delta_owners.append(item)
            by_layer[item['evidence']] += hi - lo
        for ev_path, nb in by_layer.items():
            added_routes[ev_path] = nb

    # 4c. Verify newly added Pascal layer shards (if any)
    if delta.added_pascal_layers:
        ledger = json.loads((root / 'recovery/accepted.json').read_bytes())
        accepted = {row['va']: row for row in ledger['functions']}
        for shard_rel in delta.added_pascal_layers:
            layer = json.loads((root / shard_rel).read_bytes())
            for row in layer.get('functions', []):
                va, length = row['va'], row['size']
                lo, hi = _offsets(sections, image_base, va, va + length)
                require(hashlib.sha256(blob[lo:hi]).hexdigest() == row['baseline_sha256'],
                        f'Installed native hash mismatch in {shard_rel} at {va:08X}')
                require(not any(avail[lo:hi]), f'Overlapping BASE Pascal ownership at {va:08X}')
                is_source = va in accepted
                if is_source:
                    owned = accepted[va]['ranges']
                    require(sum(b - a for a, b in owned) == length and owned[0][0] == va
                            and owned[-1][1] == va + length, f'Ledger extent disagreement at {va:08X}')
                origin[lo:hi] = bytes([4 if is_source else 3]) * length
                if is_source:
                    avail[lo:hi] = bytes([1]) * length
                delta_owners.append({
                    'kind': 'installed_pascal' if is_source else 'stock_dcu',
                    'va': va, 'file_offset': lo, 'size': length,
                    'module': layer.get('module', shard_rel), 'name': row['name'],
                })

    timings['delta_verify_ms'] = round((time.perf_counter() - t4) * 1000.0, 2)

    # 5. Exact updated accounting (C-level bytearray.count -> ~5 ms instead of Counter loop!)
    t5 = time.perf_counter()
    c_orig = {k: origin.count(k) for k in range(len(GMA.ORIGINS))}
    c_orig = {k: v for k, v in c_orig.items() if v}
    c_avail = {k: avail.count(k) for k in range(len(GMA.AVAILABILITY))}
    c_avail = {k: v for k, v in c_avail.items() if v}
    require(sum(c_orig.values()) == sum(c_avail.values()) == size, 'Whole-image accounting mismatch')
    num = c_avail.get(1, 0) + c_avail.get(3, 0)
    delta_bytes = num - anchor['primary_metric']['numerator']

    result = {
        'schema': 1,
        'mode': 'inductive_delta_v13',
        'base_rev': base_rev,
        'head_rev': delta.head_rev,
        'binary_sha256': anchor['binary_sha256'],
        'file_bytes': size,
        'delta_added_bytes': delta_bytes,
        'delta_owner_records': len(delta_owners),
        'added_routes': added_routes,
        'primary_metric': {
            'name': 'file_bytes_generated_from_installed_pascal_and_source_data',
            'numerator': num,
            'denominator': size,
            'percentage': num / size * 100.0,
        },
        'source_availability': {GMA.AVAILABILITY[k]: v for k, v in sorted(c_avail.items())},
        'build_origin': {GMA.ORIGINS[k]: v for k, v in sorted(c_orig.items())},
        'delta_classification': delta.to_dict(),
    }

    if output_dir is not None:
        output_dir.mkdir(parents=True, exist_ok=True)
        (output_dir / 'summary-v13.json').write_text(json.dumps(result, indent=2) + '\n', encoding='utf-8')
        (output_dir / 'delta-owners.json').write_text(json.dumps(delta_owners, indent=2) + '\n', encoding='utf-8')
        if delta.head_rev != 'WORKTREE':
            # Fast incremental pack: decompress BASE raw nibbles (~10ms), patch ONLY delta_owners, recompress (~60ms)!
            import base64 as _b64, zlib as _zlib
            raw_state = bytearray(_zlib.decompress(_b64.b64decode(anchor['byte_state_zlib_b64'])))
            for item in delta_owners:
                lo, hi = _offsets(sections, image_base, item['va'], item['va'] + item['size'])
                val = ((5 << 4) | 3) if item['kind'] == 'source_owned_data' else (((4 << 4) | 1) if item['kind'] == 'installed_pascal' else (3 << 4))
                raw_state[lo:hi] = bytes([val]) * (hi - lo)
            packed = _zlib.compress(raw_state, level=6)
            next_anchor = dict(
                anchor,
                base_rev=delta.head_rev,
                primary_metric=result['primary_metric'],
                source_availability=result['source_availability'],
                build_origin=result['build_origin'],
                installed_routes={**anchor['installed_routes'], **added_routes},
                git_oids=GMA.tree_oids(root, delta.head_rev, list(anchor['git_oids'].keys())),
                byte_state_zlib_sha256=hashlib.sha256(packed).hexdigest(),
                byte_state_zlib_size=len(packed),
                byte_state_zlib_b64=_b64.b64encode(packed).decode('ascii'),
            )
            (output_dir / 'next-anchor.json').write_text(json.dumps(next_anchor, indent=1) + '\n', encoding='utf-8')

    timings['accounting_and_write_ms'] = round((time.perf_counter() - t5) * 1000.0, 2)
    timings['total_seconds'] = round(time.perf_counter() - t0, 3)
    result['timings'] = timings
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--build-anchor', action='store_true', help='build a compact BASE anchor from a verified physical dir')
    parser.add_argument('--base', default='HEAD', help='BASE commit rev (for --build-anchor)')
    parser.add_argument('--from-physical', type=Path, help='verified physical inventory output directory (for --build-anchor)')
    parser.add_argument('--anchor', type=Path, required=True, help='path to BASE anchor JSON')
    parser.add_argument('--head', default='HEAD', help='target rev or WORKTREE')
    parser.add_argument('--output', type=Path, help='output directory for v13 delta inventory')
    parser.add_argument('--extra-data-layer', type=Path, action='append', default=[])
    parser.add_argument('--fallback-v12', action='store_true')
    args = parser.parse_args()

    if args.build_anchor:
        require(args.from_physical is not None, '--from-physical is required with --build-anchor')
        anchor = GMA.build_anchor(ROOT, args.base, args.from_physical.resolve())
        args.anchor.parent.mkdir(parents=True, exist_ok=True)
        args.anchor.write_text(json.dumps(anchor, indent=1) + '\n', encoding='utf-8')
        print(json.dumps({
            'built_anchor': str(args.anchor),
            'base_rev': anchor['base_rev'],
            'zlib_bytes': anchor['byte_state_zlib_size'],
            'numerator': anchor['primary_metric']['numerator'],
            'seconds': anchor['built_seconds'],
        }, indent=2))
        return

    anchor = json.loads(args.anchor.read_bytes())
    res = run_delta(
        ROOT,
        anchor,
        head_rev=args.head,
        output_dir=args.output.resolve() if args.output else None,
        extra_data_layers=args.extra_data_layer,
        fallback_v12=args.fallback_v12,
    )
    print(json.dumps(res, indent=2))


if __name__ == '__main__':
    main()
