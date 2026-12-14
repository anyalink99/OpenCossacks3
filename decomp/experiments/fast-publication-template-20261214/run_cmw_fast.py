"""Run any class-metadata-witness verify.py or tests.py under cmw_fast_evidence acceleration (zero disk cache).

Usage:
    python decomp/experiments/fast-publication-template-20261214/run_cmw_fast.py \
        [--base-declarations path/to/prev/declarations.json] <script.py> [script args...]

Modes:
- Default (full accelerated): intercepts both `import evidence` and `physical.load('evidence', ...)` to install
  `cmw_fast_evidence.accelerated()`, cutting `declared_fields()` from ~240s to ~16.2s (~15x faster).
- With `--base-declarations <path>` (delta accelerated): binds `declared_fields()` to
  `cmw_fast_evidence.declared_fields_delta()` against the SHA-256-verified base `declarations.json`, cutting
  `declared_fields()` from ~240s to ~1.19s (~200x faster!) while still checking every new, modified, and
  B2-affected class in full.
"""
import contextlib
import hashlib
import importlib
from pathlib import Path
import runpy
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
TOOLCHAIN = ROOT / 'decomp/toolchain/c3'


def _attach_delta_declared_fields(CFE, ev, base_decl_rel: str, base_decl_sha: str):
    """Wrap ev.declared_fields to verify only new/modified/B2-affected classes vs SHA-pinned base_decl_rel."""
    orig_df = ev.declared_fields

    def delta_df(read, native, decl, meta, idr_text):
        ev.declared_fields = orig_df
        try:
            items, _checked, _skipped = CFE.declared_fields_delta(
                ev, read, native, decl, meta, idr_text, base_decl_rel, base_decl_sha
            )
            return items
        finally:
            ev.declared_fields = delta_df

    ev.declared_fields = delta_df


def main():
    argv = list(sys.argv[1:])
    base_decl_path = None
    if len(argv) >= 2 and argv[0] == '--base-declarations':
        base_decl_path = Path(argv[1])
        if not base_decl_path.is_absolute():
            base_decl_path = (ROOT / base_decl_path).resolve()
        argv = argv[2:]
    if not argv:
        raise SystemExit('Usage: run_cmw_fast.py [--base-declarations PATH] <path/to/cmw/verify.py|tests.py> [args...]')

    target = Path(argv[0])
    if not target.is_absolute():
        target = (ROOT / target).resolve()
    exp_dir = target.parent
    base_decl_sha = hashlib.sha256(base_decl_path.read_bytes()).hexdigest() if base_decl_path else None
    base_decl_rel = base_decl_path.relative_to(ROOT).as_posix() if base_decl_path else None

    sys.path.insert(0, str(TOOLCHAIN))
    sys.path.insert(0, str(exp_dir))
    import cmw_fast_evidence as CFE  # noqa: E402

    old_argv = sys.argv
    sys.argv = [str(target), *argv[1:]]
    t0 = time.perf_counter()
    with contextlib.ExitStack() as stack:
        if (exp_dir / 'evidence.py').exists():
            ev = importlib.import_module('evidence')
            stack.enter_context(CFE.accelerated(ev))
            if base_decl_rel is not None:
                _attach_delta_declared_fields(CFE, ev, base_decl_rel, base_decl_sha)

        if (exp_dir / 'physical.py').exists():
            phys = importlib.import_module('physical')
            if hasattr(phys, 'load'):
                orig_load = phys.load

                def hooked_load(name, directory=None):
                    mod = orig_load(name) if directory is None else orig_load(name, directory)
                    if name == 'evidence':
                        stack.enter_context(CFE.accelerated(mod))
                        if base_decl_rel is not None:
                            _attach_delta_declared_fields(CFE, mod, base_decl_rel, base_decl_sha)
                    return mod

                phys.load = hooked_load

        try:
            runpy.run_path(str(target), run_name='__main__')
        finally:
            sys.argv = old_argv
            dt = time.perf_counter() - t0
            mode = 'delta' if base_decl_path else 'full'
            print(f'[run_cmw_fast:{mode}] {target.relative_to(ROOT).as_posix()} finished in {dt:.2f}s',
                  file=sys.stderr, flush=True)


if __name__ == '__main__':
    main()
