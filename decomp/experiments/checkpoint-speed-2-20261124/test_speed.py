"""Run a test script unchanged, with NASM assemblies served from a content-keyed cache.

    python decomp/experiments/checkpoint-speed-2-20261124/test_speed.py TEST_SCRIPT [args ...]

The combined-publication transition test reassembles all 250 chunks against an inverted image
template twice (prior and current manifest), and again at every checkpoint. NASM output is a pure
function of the assembler binary and the bytes of the source and everything it includes. The key is
the SHA-256 of the assembler and of each input in the include closure, which cache54's `inputs.assembly`
resolves, named relative to the source's directory so the test's random temporary folder does not
matter. A hit writes the stored bytes to the target and returns success. A miss runs NASM and stores
its output. Failures are never stored.
"""
import hashlib
import json
import os
import runpy
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
STATS = dict(hits=0, misses=0, unsupported=0)


def common_root():
    import subprocess
    out = subprocess.run(['git', 'rev-parse', '--path-format=absolute', '--git-common-dir'], cwd=str(ROOT),
                         capture_output=True, text=True, check=True).stdout.strip()
    return Path(out).parent


def patch():
    sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
    sys.path.insert(0, str(ROOT / 'decomp/experiments/validation-cache-54'))
    import fixed_image
    import inputs
    store = common_root() / '.local/test-assembly-cache-v1'
    store.mkdir(parents=True, exist_ok=True)
    original = fixed_image.assemble

    def assemble(nasm, source, target):
        try:
            closure = inputs.assembly(nasm, source)
        except Exception:
            STATS['unsupported'] += 1
            return original(nasm, source, target)
        base = Path(source).resolve().parent
        files = sorted((os.path.relpath(p, base).replace('\\', '/'), digest) for p, digest in closure['inputs'].items())
        key = hashlib.sha256(json.dumps(dict(nasm=closure['nasm_sha256'], files=files), sort_keys=True).encode()).hexdigest()
        cached = store / (key + '.bin')
        if cached.is_file():
            Path(target).write_bytes(cached.read_bytes())
            STATS['hits'] += 1
            return 0, ''
        rc, log = original(nasm, source, target)
        if rc == 0:
            tmp = cached.with_suffix('.tmp%d' % os.getpid())
            tmp.write_bytes(Path(target).read_bytes())
            os.replace(tmp, cached)
        STATS['misses'] += 1
        return rc, log
    fixed_image.assemble = assemble


def main():
    script = Path(sys.argv[1]).resolve()
    patch()
    sys.argv = [str(script), *sys.argv[2:]]
    sys.path.insert(0, str(script.parent))
    try:
        runpy.run_path(str(script), run_name='__main__')
    finally:
        print('test_speed', STATS, file=sys.stderr, flush=True)


if __name__ == '__main__':
    main()
