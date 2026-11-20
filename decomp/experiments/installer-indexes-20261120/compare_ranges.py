"""Verify each native fallback contribution, including stock DCU rows."""
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
sys.path[:0] = [str(ROOT/'decomp/experiments/fixed-map-bindings-127'), str(ROOT/'decomp/toolchain/c3')]
from install import FallbackIndex, pascal_sets, validate_ranges


def compare(manifest):
    layers = pascal_sets(manifest)
    validate_ranges(layers,manifest['original_size'])
    entries = [item for chunk in manifest['chunks'] for item in chunk['fallbacks']]
    index = FallbackIndex(manifest['chunks'])
    bodies = counted = total_bytes = 0
    for layer in layers:
        for row in layer['functions']:
            lo, hi = row['va'], row['va'] + row['size']
            matches = [f['size'] for f in entries if lo <= f['va'] < hi]
            actual = index.totals(row)
            if actual != (sum(matches),len(matches)):
                raise ValueError(f'Fallback totals differ at {lo:#x}')
            bodies += 1
            total_bytes += actual[0]
            counted += actual[1]
    return dict(bodies=bodies, chunks=len(manifest['chunks']), fallbacks=len(entries),
                counted=counted, total_bytes=total_bytes)


if __name__ == '__main__':
    print(json.dumps(compare(json.loads((ROOT/'decomp/recovered/project.json').read_bytes()))))
