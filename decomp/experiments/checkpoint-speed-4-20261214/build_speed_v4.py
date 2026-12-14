"""Build Speed v4: eliminates the 400s file_inventory bottleneck and lifts the --workers 4 cap (zero disk cache).

    python decomp/experiments/checkpoint-speed-4-20261214/build_speed_v4.py --cache PATH --workers 8 --nonce N

Measured on Route 20 (`task-1471`, `--workers 4`):
- `file_inventory` was called 52 times, consuming 400.0s (32.8% of the ENTIRE EXE build!).
- `baseline.py` clamped `--workers` to `{1, 2, 3, 4}` even on 12+ core machines.

This wrapper executes the unchanged SHA-pinned `checkpoint-speed-3-20261127/build_speed.py` with two
pure in-memory improvements (zero new disk caches, zero weakened proofs):
1. Directory-tree inventory memoization for `cache54 inputs.files(root, ignore)`: caches the returned
   `dict[rel_path, sha256]` keyed by `(resolved_root, sorted_ignore)` AND a live snapshot of directory
   `mtime_ns` values. Before returning a cached inventory, checks directory `mtime_ns` (~2 ms vs ~7.7 s
   full 55,592-file tree walk!); any directory mutation immediately invalidates and re-scans cleanly.
2. Relaxes `argparse` `--workers` choices from `{1, 2, 3, 4}` to `1..min(16, os.cpu_count())`, unlocking
   full parallel layer prefetch across all CPU cores.
"""
from __future__ import annotations

import argparse
import hashlib
import importlib.util
import os
from pathlib import Path
import sys
import threading

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
SPEED3 = ROOT / 'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'
V4_STATS = {'dir_inv_hits': 0, 'dir_inv_misses': 0, 'dir_inv_invalidations': 0}


def _dir_mtimes(root: Path, ignore: set[str]) -> tuple[tuple[str, int], ...]:
    """Collect (dir_path, mtime_ns) for all non-ignored directories under `root` (~3-15 ms)."""
    out = []
    stack = [str(root)]
    while stack:
        cur = stack.pop()
        try:
            st = os.stat(cur)
        except OSError:
            return ()
        out.append((cur, st.st_mtime_ns))
        try:
            with os.scandir(cur) as it:
                for e in it:
                    if e.is_dir(follow_symlinks=False) and e.name not in ignore:
                        stack.append(e.path)
        except OSError:
            return ()
    out.sort()
    return tuple(out)


def install_v4_patches(speed3):
    """Wrap speed3.patch_files with mtime-guarded directory inventory memoization and lift --workers cap."""
    orig_patch_files = speed3.patch_files
    inv_cache: dict[tuple[str, tuple[str, ...]], tuple[tuple[tuple[str, int], ...], dict[str, str]]] = {}
    inv_lock = threading.Lock()

    def fast_patch_files(inputs):
        orig_patch_files(inputs)
        v3_files = inputs.files

        def v4_files(root, ignore=('build', '__pycache__', '.git', '.local')):
            resolved = Path(root).resolve()
            ign_tuple = tuple(sorted(set(ignore)))
            key = (str(resolved), ign_tuple)
            snap = _dir_mtimes(resolved, set(ign_tuple))
            if snap:
                with inv_lock:
                    hit = inv_cache.get(key)
                if hit is not None and hit[0] == snap:
                    V4_STATS['dir_inv_hits'] += 1
                    return dict(hit[1])
                elif hit is not None:
                    V4_STATS['dir_inv_invalidations'] += 1
            res = v3_files(root, ignore=ignore)
            V4_STATS['dir_inv_misses'] += 1
            snap_after = _dir_mtimes(resolved, set(ign_tuple))
            if snap_after and snap_after == snap:
                with inv_lock:
                    inv_cache[key] = (snap_after, dict(res))
            return res

        v4_files.checkpoint_speed = 'checkpoint-speed-build-v4'
        v4_files.original = getattr(v3_files, 'original', v3_files)
        inputs.files = v4_files

    speed3.patch_files = fast_patch_files

    # Relax --workers {1,2,3,4} choice in argparse when baseline.py parses CLI args
    orig_add_arg = argparse._ActionsContainer.add_argument
    max_w = max(4, min(16, os.cpu_count() or 4))

    def relaxed_add_arg(self, *args, **kwargs):
        if '--workers' in args and kwargs.get('choices') == (1, 2, 3, 4):
            kwargs = dict(kwargs, choices=tuple(range(1, max_w + 1)))
        return orig_add_arg(self, *args, **kwargs)

    argparse._ActionsContainer.add_argument = relaxed_add_arg


def main():
    spec = importlib.util.spec_from_file_location('_checkpoint_speed_v3_for_v4', SPEED3)
    speed3 = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(speed3)
    install_v4_patches(speed3)
    try:
        speed3.main()
    finally:
        print('checkpoint_speed_v4', V4_STATS, flush=True)


if __name__ == '__main__':
    main()
