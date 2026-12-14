"""Run any class-metadata-witness verify.py or tests.py under cmw_fast_evidence acceleration (zero disk cache).

Usage:
    python decomp/experiments/fast-publication-template-20261214/run_cmw_fast.py <script.py> [script args...]

Intercepts both `import evidence` (used by tests.py) and `physical.load('evidence', ...)` (used by verify.py)
to install cmw_fast_evidence.accelerated() on the live evidence module, preserving every gate, rule, and refusal
while cutting declared_fields() from ~240s to ~16s (~15x faster, zero disk cache).
"""
import contextlib
import importlib
from pathlib import Path
import runpy
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
TOOLCHAIN = ROOT / 'decomp/toolchain/c3'


def main():
    if len(sys.argv) < 2:
        raise SystemExit('Usage: run_cmw_fast.py <path/to/cmw/verify.py|tests.py> [args...]')
    target = Path(sys.argv[1])
    if not target.is_absolute():
        target = (ROOT / target).resolve()
    exp_dir = target.parent
    sys.path.insert(0, str(TOOLCHAIN))
    sys.path.insert(0, str(exp_dir))
    import cmw_fast_evidence as CFE  # noqa: E402

    old_argv = sys.argv
    sys.argv = [str(target), *old_argv[2:]]
    t0 = time.perf_counter()
    with contextlib.ExitStack() as stack:
        # 1. Accelerate `import evidence` (used by tests.py)
        if (exp_dir / 'evidence.py').exists():
            ev = importlib.import_module('evidence')
            stack.enter_context(CFE.accelerated(ev))

        # 2. Intercept `physical.load('evidence', ...)` (used by verify.py)
        if (exp_dir / 'physical.py').exists():
            phys = importlib.import_module('physical')
            if hasattr(phys, 'load'):
                orig_load = phys.load

                def hooked_load(name, directory=None):
                    mod = orig_load(name) if directory is None else orig_load(name, directory)
                    if name == 'evidence':
                        stack.enter_context(CFE.accelerated(mod))
                    return mod

                phys.load = hooked_load

        try:
            runpy.run_path(str(target), run_name='__main__')
        finally:
            sys.argv = old_argv
            dt = time.perf_counter() - t0
            print(f'[run_cmw_fast] {target.relative_to(ROOT).as_posix()} finished in {dt:.2f}s',
                  file=sys.stderr, flush=True)


if __name__ == '__main__':
    main()
