"""Re-check the fourth literal batch on the manifest view right after this layer.

Run from the repository root: python decomp/experiments/pascal-literal-constants-4-20261129/verify.py
Every literal is re-bound to its attesting round proof (accepted experiment, pinned SHA-256, listed native bytes) and to
the reading patch of an installed ledger body, and compared with the native image; the rows peel off to the predecessor
manifest, and no attested row overlaps another source field of its chunk.
"""
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path[:0] = [str(HERE)]
import physical as p

OTHER_KEYS = ('source_strings', 'source_alignment_fill', 'source_literal_constants', 'source_enum_typeinfo')
import json as _j


def read(path):
    return (ROOT / path).read_bytes()


def main():
    manifest = json.loads(read('decomp/recovered/project.json'))
    native = read('decomp/game/cossacks.exe')
    rows = list(p.owners(read, manifest, native))
    proof = json.loads(read(p.REPORT))
    p.require(sum(r['size'] for r in rows) == proof['physical_bytes'] and len(rows) == proof['literals'], 'Owned literals differ')
    added = {e['file_offset']: e['rows'] for e in _j.loads(read(p.ADDITIONS))['chunks']}
    for chunk in manifest['chunks']:
        rows4 = added.get(chunk['file_offset'], [])
        mine = [(r['offset'], r['offset'] + r['size']) for r in rows4]
        other3 = [(r['offset'], r['offset'] + r['size']) for r in chunk.get(p.KEY, ()) if r not in rows4]
        p.require(not any(a < d and c < b for a, b in mine for c, d in other3), 'Attested literal overlaps a batch-3 literal')
        other = [(f['offset'], f['offset'] + f['size']) for key in OTHER_KEYS for f in chunk.get(key, ())]
        p.require(not any(a < d and c < b for a, b in mine for c, d in other), 'Attested literal overlaps a source field')
    p.prior_manifest(read, manifest)
    print(json.dumps(dict(literals=len(rows), bytes=proof['physical_bytes'])))


if __name__ == '__main__':
    main()
