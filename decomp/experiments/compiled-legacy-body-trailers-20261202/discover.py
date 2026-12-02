"""compiled-legacy-body-trailers-20261202: compiled-body-trailers-2-20261201's discover.py with the layer and its
compile taken from legacy.py (the base Pascal layer `pascal`, manifest['pascal'], which compiled-typeinfo-tails'
plan.layers does not list) instead of plan.layers / layout.compile_layer.

Select unowned CODE bytes right after an installed body that a fresh compile of its layer lays out identically.

Usage: python discover.py INVENTORY_DIR [--check] [--cache DIR] [--workers N] [--report FILE]

After the last instruction of a routine Delphi 7 emits, in this order, what the routine still owns: the end RET
the compiler appends after a BASM body that ends in JMP/RET or after a call that does not return, the epilogue
after `raise ... at`, the routine's literal pool, and the alignment fill up to the next four-byte procedure start.
The installed body's extent ends at its last reachable instruction, so these bytes stayed native.

* **Anchor**: an installed body of a compilable layer (compiled-typeinfo-tails-20261130's `plan.layers`) with a
  link-proof `compiled_va`. Its native end `va + size` and compiled end `compiled_va + size` correspond.
* **Piece**: the maximal unowned run that starts exactly at the native body end, inside one opaque read, outside
  every excluded reservation, and ends on a four-byte boundary.
* **Value**: the piece's length in bytes from the compiled image at the compiled body end. A piece is selected
  only when the compiled bytes equal the native bytes.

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
_spec = spec_from_file_location('_compiled_legacy_trailers31_legacy', HERE / 'legacy.py')
legacy = module_from_spec(_spec)
_spec.loader.exec_module(legacy)

PREFIX = 'compiled_legacy_body_trailers_31/'
OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$', re.M)


def read(path):
    return (ROOT / path).read_bytes()


def dumps(value):
    return (json.dumps(value, indent=1, sort_keys=True) + '\n').encode()


def manifest_view():
    manifest = json.loads(read('decomp/recovered/project.json'))
    if any(c['source'].startswith(PREFIX) for c in manifest['chunks']):
        spec = spec_from_file_location('_compiled_legacy_trailers31_physical', HERE / 'physical.py')
        physical = module_from_spec(spec)
        spec.loader.exec_module(physical)
        manifest = physical.prior_manifest(read, manifest)
    return manifest


def anchors(functions):
    """[(compiled end, native end, function)] of the installed bodies with a link-proof compiled_va."""
    out = []
    for f in functions:
        cva = (f.get('link_proof') or {}).get('compiled_va')
        if cva is not None and f.get('va') is not None:
            out.append((cva + f['size'], f['va'] + f['size'], f['name']))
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

    def piece(off):
        if off >= len(free) or not free[off] or free[off - 1]:
            return None
        j = bisect_right(ostarts, off) - 1
        if j < 0 or not reads[j][0] <= off < reads[j][1]:
            return None
        b = off
        while b < reads[j][1] and free[b]:
            b += 1
        if (b + delta) % 4 or blocked(off + delta, b - off):
            return None
        return off, b

    installed = legacy.layers(plan, manifest)
    pieces = {}  # (lo, hi) -> [(key, compiled end, function)]
    for key in sorted(installed):
        for cend, nend, fname in anchors(installed[key][1]):
            if not code['va'] <= nend < code['va'] + code['raw_size']:
                continue
            span = piece(nend - delta)
            if span:
                pieces.setdefault(span, []).append((key, cend, fname))
    needed = sorted({key for readers in pieces.values() for key, _, _ in readers})
    scratch = Path('C:/Temp/cbt/c')
    scratch.mkdir(parents=True, exist_ok=True)

    def image(key):
        path = Path(cache) / (key.replace('/', '_').replace('#', '_') + '.dll') if cache else None
        if path and path.exists():
            return path.read_bytes()
        try:
            data = legacy.compile_layer(plan, installed[key][0], installed[key][1], scratch)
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
                row = [lo, 'trailer@%08x.%s' % (lo + delta, fname), 'trailer', hi - lo, ['raw', value.hex()], key,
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
