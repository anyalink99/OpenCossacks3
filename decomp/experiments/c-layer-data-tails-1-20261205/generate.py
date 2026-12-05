"""Select unowned bytes of the accepted C layers' compiled _DATA segments (c-layer-data-tails-1-20261205).

Usage: python generate.py INVENTORY_DIR   (guarded inventory of the tree)
A candidate is an unowned (no_accepted_pascal) DATA row of the inventory lying wholly inside the _DATA extent of
c-zlib104-core-20261124 or c-jpeg6b-core-20261123, whose native bytes equal the freshly compiled segment bytes.
Writes selection.json (with the compiled bytes and relocated fields of each gap) and recovery-targets.json.
"""
import csv
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import physical  # noqa: E402
import compiled as C  # noqa: E402

ROOT = physical.ROOT


def main(directory):
    directory = Path(directory)
    manifest = json.loads((ROOT / 'decomp/recovered/project.json').read_bytes())
    exe = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    comp = C.compile_all(manifest)
    ranges = list(csv.DictReader(open(directory / 'physical-ranges.csv', encoding='utf-8-sig')))
    picked = []
    for r in ranges:
        if r['section'] != 'DATA' or r['source_availability'] != 'no_accepted_pascal':
            continue
        a, b, va = int(r['file_start'], 16), int(r['file_end'], 16), int(r['va_start'], 16)
        for module, c in comp.items():
            lo, hi = c['base'], c['base'] + len(c['image'])
            if lo <= va and va + b - a <= hi:
                payload = c['image'][va - lo:va - lo + b - a]
                physical.require(exe[a:b] == payload, 'Compiled C data differs from native at %08x' % va)
                unit, offset = C.locate(comp, module, va)
                picked.append(dict(layer=module, object=unit, object_offset=offset, file_offset=a, va=va, size=b - a,
                                   hex=payload.hex(), absolute=[f for f in c['absolute'] if va <= f < va + b - a]))
    picked.sort(key=lambda g: g['va'])
    (HERE / 'selection.json').write_bytes((json.dumps(picked, indent=1) + '\n').encode())
    spans = [[g['va'], g['va'] + g['size']] for g in picked]
    (HERE / 'recovery-targets.json').write_bytes((json.dumps(dict(targets=[dict(va=spans[0][0], ranges=spans)] if spans else []),
                                                             separators=(',', ':')) + '\n').encode())
    print(json.dumps(dict(gaps=len(picked), bytes=sum(g['size'] for g in picked),
                          by_layer={m: sum(g['size'] for g in picked if g['layer'] == m) for m in comp})))


if __name__ == '__main__':
    main(sys.argv[1])
