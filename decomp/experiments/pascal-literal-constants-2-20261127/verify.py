"""Re-check the second literal batch on the manifest view right after this layer.

Run from the repository root: python decomp/experiments/pascal-literal-constants-2-20261127/verify.py
Every literal is re-bound to its body's link-proof patch (ledger body, literal read, native
target, compiled SHA-256 of the encoded value) and compared with the native image; the installer
rule re-checks all literal rows of the manifest.
"""
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path[:0] = [str(HERE), str(ROOT / 'decomp/toolchain/c3')]
import physical as p
import alignment_fill_install as rule


def read(path):
    return (ROOT / path).read_bytes()


def main():
    manifest = json.loads(read('decomp/recovered/project.json'))
    native = read('decomp/game/cossacks.exe')
    rows = list(p.owners(read, manifest, native))
    proof = json.loads(read(p.REPORT))
    p.require(sum(r['size'] for r in rows) == proof['physical_bytes'] and len(rows) == proof['literals'], 'Owned literals differ')
    rule.check_literals(manifest)
    p.prior_manifest(read, manifest)
    print(json.dumps(dict(literals=len(rows), bytes=proof['physical_bytes'])))


if __name__ == '__main__':
    main()
