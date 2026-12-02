"""Alignment fill before type-information records: witness, poisoned replay, install, inventory check.

python verify.py [--install]      DCC32 witnesses + production fill rule on poisoned slots (+ install)
python verify.py --inventory DIR  each fill owned by this batch, neighbours of the declared kinds (typed.kind)

The fills are emitted by the accepted installer decomp/toolchain/c3/alignment_fill_install.py from
declared rows {offset, size, fill: code, prev, next: struct}; the bytes come from its rule, never from
the template. witness.py shows the code fill before type information in a fresh compile;
the procedure-padding witness of installed-pascal-alignment-20261124 shows the three code fills.
"""
import argparse
import bisect
import csv
import importlib.util
import json
from pathlib import Path
import sys

import physical as p
import typed
import witness

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REC = ROOT / 'decomp/recovered'
sys.path[:0] = [str(ROOT / 'tools'), str(ROOT / 'decomp/toolchain/c3')]
import alignment_fill_install as rule  # noqa: E402
from project_manifest import encode, pack  # noqa: E402
from generate import reads  # noqa: E402


def read(path):
    return (ROOT / path).read_bytes()


def pins():
    for path, expected in json.loads(read(f'decomp/experiments/{p.MODULE}/inputs-sha256.json')).items():
        p.require(p.digest(read(path)) == expected, 'Changed pinned input: ' + path)


def compile_fixtures():
    old = HERE.parent / 'installed-pascal-alignment-20261124/verify.py'
    spec = importlib.util.spec_from_file_location('procedure_padding_witness', old)
    padding = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(padding)
    padding.fixture(ROOT)
    return witness.check(REC / 'tools/Delphi7')


def main(install):
    pins()
    fixture = compile_fixtures()
    native = read('decomp/game/cossacks.exe')
    current = json.loads((REC / 'project.json').read_bytes())
    manifest = current if install else p.prior_manifest(read, current)
    additions = json.loads((HERE / 'additions.json').read_bytes())
    by_offset = {r['file_offset']: r for r in manifest['chunks']}
    starts = {a: k for a, b, k in rule.owners(manifest)}
    total = count = 0
    for entry in additions['chunks']:
        start = entry['file_offset']
        chunk = by_offset[start]
        p.require(p.row_hash(chunk) == entry['prior_row_sha256'], 'Changed predecessor row')
        chunk[p.TAG] = p.MODULE
        chunk[p.KEY] = sorted([*chunk.get(p.KEY, []), *entry['fills']], key=lambda f: f['offset'])
        original = native[start:start + chunk['size']]
        damaged = bytearray(original)
        for f in entry['fills']:
            lo, n = f['offset'], f['size']
            p.require(f['next'] == 'struct' and f['fill'] == 'code', 'Not a type-information fill')
            p.require(start + lo + n not in starts, 'A manifest item starts where a type record is declared')
            damaged[lo:lo + n] = bytes(v ^ 255 for v in damaged[lo:lo + n])
            count += 1
            total += n
        restored = rule.emit(chunk, damaged, reads(chunk), lambda c, s, r: s)
        p.require(restored == original, 'Poisoned chunk mismatch')
    rule.check(manifest)
    report = dict(module=p.MODULE, image_sha256=p.digest(native), additions_sha256=p.digest(read(p.ADDITIONS)),
                  installer_sha256=p.digest(read(p.INSTALLER)), chunks=len(additions['chunks']), fills=count,
                  physical_bytes=total)
    if install:
        p.require(not (HERE / 'proof.json').exists(), 'Already installed')
        (HERE / 'proof.json').write_bytes(encode(report))
        (REC / 'project.json').write_bytes(encode(manifest))
        pack(REC)
    else:
        p.require(manifest['chunks'] == current['chunks'], 'Installed row differs')
    p.require(json.loads(read(p.REPORT)) == report and sum(r['size'] for r in p.owners(read, manifest, native)) == total,
              'Changed proof')
    print(json.dumps(dict(report, witness=fixture)))


def inventory_check(directory):
    directory = Path(directory)
    ranges = list(csv.DictReader(open(directory / 'physical-ranges.csv', encoding='utf-8-sig')))
    owners = json.loads((directory / 'owners.json').read_bytes())
    starts = [int(r['file_start'], 16) for r in ranges]
    additions = json.loads((HERE / 'additions.json').read_bytes())
    bad = total = 0
    for entry in additions['chunks']:
        for fill in entry['fills']:
            total += 1
            at = entry['file_offset'] + fill['offset']
            i = bisect.bisect_right(starts, at) - 1
            own = owners[int(ranges[i]['owner_id'])]
            after = owners[int(ranges[i + 1]['owner_id'])]
            ok = (int(ranges[i]['file_start'], 16) == at and int(ranges[i]['file_end'], 16) == at + fill['size']
                  and 'alignment fill' in (own.get('symbol') or '') and own.get('evidence') == p.REPORT)
            ok = ok and typed.kind(owners[int(ranges[i - 1]['owner_id'])]) == fill['prev']
            ok = ok and typed.record_start(after) and typed.kind(after) == fill['next']
            bad += not ok
    print(json.dumps(dict(fills=total, failing=bad)))
    if bad:
        raise SystemExit(1)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--inventory')
    args = parser.parse_args()
    if args.inventory:
        inventory_check(args.inventory)
    else:
        main(args.install)
