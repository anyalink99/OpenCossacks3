"""Canonical baseline with a versioned cache context that leaves out derived catalog overlays.

The canonical cache (validation-cache-54) keys every compile and assembly by a context that
hashes every file under decomp/reference. Each accepted batch regenerates the derived catalog
overlays there (native_index_recovery_overlay_v2.json and siblings) and no builder reads them,
so every checkpoint missed the whole cache. This wrapper keeps every other part of the context,
removes only the files listed in DERIVED from `reference_inputs`, and adds a context version, so
entries of the old and new key never mix. It then runs the unchanged
recovery-iteration-126/profile_baseline.py with the same arguments.

Correctness does not rest on the key alone: the build still ends in the whole-image byte and
SHA-256 comparison with the pinned original, and the cache store stays authenticated.

    python decomp/experiments/checkpoint-speed-20261124/cache_context.py --cache PATH --workers 4 --nonce N
"""
import runpy
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
VERSION = 'reference-without-derived-catalog-overlays-v1'
# Derived from accepted.json by native-index-integration-20261122/generate.py and
# tools/native_catalog_overlay.py; read only by catalog tools and the route's catalog check.
DERIVED = ('native_index_recovery_overlay_v2.json',)


def patch():
    sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
    import fixed_image_cached
    backend = fixed_image_cached.backend
    if getattr(backend.context, 'checkpoint_speed', None) == VERSION:
        return backend
    original = backend.context

    def context():
        value = original()
        reference = dict(value['reference_inputs'])
        missing = [name for name in DERIVED if name not in reference]
        if missing:
            raise ValueError('Derived overlay not in reference inputs: ' + ', '.join(missing))
        for name in DERIVED:
            del reference[name]
        return dict(value, reference_inputs=reference, cache_context_version=VERSION)
    context.checkpoint_speed = VERSION
    backend.context = context
    return backend


def main():
    patch()
    script = ROOT / 'decomp/experiments/recovery-iteration-126/profile_baseline.py'
    sys.argv = [str(script), *sys.argv[1:]]
    runpy.run_path(str(script), run_name='__main__')


if __name__ == '__main__':
    main()
