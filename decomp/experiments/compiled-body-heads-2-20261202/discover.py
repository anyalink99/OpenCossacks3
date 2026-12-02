"""Select unowned CODE bytes right before an installed body that a fresh compile of its layer lays out identically.

Usage: python discover.py INVENTORY_DIR [--check] [--cache DIR] [--workers N] [--report FILE]

The counterpart of compiled-body-trailers-20261201 at the other end of a routine: the bytes in front of a
procedure are the previous routine's pool, its zero tail or code fill, or a unit's constant table that the
compiler places just before the next routine. When the installed body's layer compiles them identically in front
of the compiled body, they are owned from that compile.

* **Anchor**: an installed body of a compilable layer (compiled-typeinfo-tails-20261130's `plan.layers`) with a
  link-proof `compiled_va`. Its native start `va` and compiled start `compiled_va` correspond.
* **Piece**: the maximal unowned run that ends exactly at the native body start, inside one opaque read, outside
  every excluded reservation.
* **Value**: the same number of bytes ending at the compiled body start. A piece is selected only when the
  compiled bytes equal the native bytes.

Writes selection.json, layers.json and recovery-targets.json in the row format of compiled-literal-operands-20261130
(file offset, symbol, role, width, ['raw', hex], layer, function, compiled address of the piece).
"""
import argparse
from bisect import bisect_right
from concurrent.futures import ThreadPoolExecutor
import csv
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path
import re
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
TAILS = HERE.parent / 'compiled-typeinfo-tails-20261130'
sys.path.insert(0, str(TAILS))
import describe as dsc  # noqa: E402
_spec = spec_from_file_location('_compiled_typeinfo_tails_plan', TAILS / 'plan.py')
plan = module_from_spec(_spec)
_spec.loader.exec_module(plan)
# Pinned-layout compile (DCC32 emits two layouts for the SynEdit carrier): compiled-typeinfo-tails-v2-20261201.
_spec = spec_from_file_location('_compiled_typeinfo_tails_v2_layout',
                                HERE.parent / 'compiled-typeinfo-tails-v2-20261201' / 'layout.py')
layout = module_from_spec(_spec)
_spec.loader.exec_module(layout)

PREFIX = 'compiled_body_heads_2_31/'
OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$', re.M)


def read(path):
    return (ROOT / path).read_bytes()


def dumps(value):
    return (json.dumps(value, indent=1, sort_keys=True) + '\n').encode()


def manifest_view():
    manifest = json.loads(read('decomp/recovered/project.json'))
    if any(c['source'].startswith(PREFIX) for c in manifest['chunks']):
        spec = spec_from_file_location('_compiled_heads2_31_physical', HERE / 'physical.py')
        physical = module_from_spec(spec)
        spec.loader.exec_module(physical)
        manifest = physical.prior_manifest(read, manifest)
    return manifest


def anchors(functions):
    """[(compiled start, native start, function)] of the installed bodies with a link-proof compiled_va."""
    out = []
    for f in functions:
        cva = (f.get('link_proof') or {}).get('compiled_va')
        if cva is not None and f.get('va') is not None:
            out.append((cva, f['va'], f['name']))
    return out


def main(directory, check, cache, workers, report):
    exe = read('decomp/game/cossacks.exe')
    manifest = manifest_view()
    code = [s for s in manifest['sections'] if s['name'] == 'CODE'][0]
    delta = code['va'] - code['raw_offset']
    free = bytearray(len(exe))
    for r in csv.DictReader(open(Path(directory) / 'physical-ranges.csv', encoding='utf-8-sig')):
        if r['source_availability'] == 'no_accepted_pascal':
            a, b = int(r['file_start'], 16), int(r['file_end'], 16)
            free[a:b] = b'\1' * (b - a)
    reads = sorted((int(m.group(2), 16), int(m.group(2), 16) + int(m.group(3), 16))
                   for c in manifest['chunks'] for m in OPAQUE.finditer(read('decomp/recovered/' + c['source'])))
    ostarts = [a for a, _ in reads]
    reserved = sorted(tuple(r) for r in json.loads((HERE / 'excluded-reservations.json').read_bytes()))
    vstarts = [a for a, _ in reserved]

    def blocked(va, size):
        k = bisect_right(vstarts, va + size) - 1
        return any(x < va + size and va < y for x, y in reserved[max(0, k - 3):k + 1])

    def piece(end):
        """Maximal unowned run ending at file offset `end` (a body start) inside one opaque read."""
        if end <= 0 or not free[end - 1] or free[end]:
            return None
        j = bisect_right(ostarts, end - 1) - 1
        if j < 0 or not reads[j][0] < end <= reads[j][1]:
            return None
        a = end - 1
        while a > reads[j][0] and free[a - 1]:
            a -= 1
        if blocked(a + delta, end - a):
            return None
        return a, end

    installed = plan.layers(manifest)
    pieces = {}  # (lo, hi) -> [(key, compiled end, function)]
    for key in sorted(installed):
        for cstart, nstart, fname in anchors(installed[key][1]):
            if not code['va'] < nstart < code['va'] + code['raw_size']:
                continue
            span = piece(nstart - delta)
            if span:
                pieces.setdefault(span, []).append((key, cstart - (span[1] - span[0]), fname))
    needed = sorted({key for readers in pieces.values() for key, _, _ in readers})
    scratch = Path('C:/Temp/cbh/c')
    scratch.mkdir(parents=True, exist_ok=True)

    def image(key):
        path = Path(cache) / (key.replace('/', '_').replace('#', '_') + '.dll') if cache else None
        if path and path.exists():
            return path.read_bytes()
        try:
            data = layout.compile_layer(plan, installed[key][0], installed[key][1], scratch)
        except Exception as error:  # report and continue
            print('compile failed', key, repr(error)[:200], flush=True)
            return None
        if path:
            path.write_bytes(data)
        return data
    if cache:
        Path(cache).mkdir(parents=True, exist_ok=True)
    with ThreadPoolExecutor(workers) as pool:
        images = dict(zip(needed, pool.map(image, needed)))
    compiled = {k: dsc.Image(v) for k, v in images.items() if v is not None}
    selection, mismatch = [], []
    for (lo, hi), readers in sorted(pieces.items()):
        data = exe[lo:hi]
        row = None
        for key, cend, fname in sorted(readers):
            if key not in compiled:
                continue
            try:
                value = compiled[key].bytes(cend, hi - lo)
            except ValueError:
                continue
            if value == data:
                row = [lo, 'head@%08x.%s' % (lo + delta, fname), 'head', hi - lo, ['raw', value.hex()], key,
                       fname, cend]
                break
        if row:
            selection.append(row)
        else:
            mismatch.append([lo + delta, hi - lo, sorted({k for k, _, _ in readers})])
    used = sorted({r[5] for r in selection})
    spans = []
    for row in selection:
        a = row[0] + delta
        if spans and spans[-1][1] == a:
            spans[-1][1] = a + row[3]
        else:
            spans.append([a, a + row[3]])
    outputs = {HERE / 'selection.json': (json.dumps(selection, indent=0) + '\n').encode(),
               HERE / 'layers.json': dumps({k: installed[k][0] for k in used}),
               HERE / 'recovery-targets.json': (json.dumps(dict(targets=[dict(va=spans[0][0], ranges=spans)]),
                                                           separators=(',', ':')) + '\n').encode()}
    for path, value in outputs.items():
        if check:
            if path.read_bytes() != value:
                raise SystemExit('Different ' + path.name)
        else:
            path.write_bytes(value)
    if report:
        Path(report).write_text(json.dumps(dict(mismatches=mismatch), indent=0))
    print(json.dumps(dict(layers_compiled=len(compiled), pieces=len(selection), bytes=sum(r[3] for r in selection),
                          layers=len(used), mismatch_pieces=len(mismatch), mismatch_bytes=sum(m[1] for m in mismatch))))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('inventory')
    ap.add_argument('--check', action='store_true')
    ap.add_argument('--cache')
    ap.add_argument('--workers', type=int, default=2)
    ap.add_argument('--report')
    a = ap.parse_args()
    main(a.inventory, a.check, a.cache, a.workers, a.report)
