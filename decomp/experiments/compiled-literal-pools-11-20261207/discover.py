"""Select unowned CODE literal-pool bytes that a fresh compile of the installed reader layer reproduces.

Usage: python discover.py INVENTORY_DIR [--check] [--cache DIR] [--workers N] [--report FILE]

compiled-literal-pools-11-20261207: compiled-literal-pools-3-20261202's discover.py (versioned copy; producer,
adapter and verifier route unchanged) for one more kind of read, the AnsiString literal of a typed constant
(owner decision DATA7 Q2, 2026-12-03). No code reads such a literal; the DATA cell of the typed constant does.
initialized-globals-27-20261207 (which must be installed: its chunk rows in the manifest) binds each such cell to
its native literal T by content and records the `literal` placement (cell T, via [literal, layer, compiled cell
C, compiled literal v, length L]) in its SHA-pinned placements.json.

* **Reads**: every `literal` placement of initialized-globals-27-20261207 whose layer is installed with the same
  settings; the read is (compiled target v, native target T, the placement key).
* **Pieces**: [T - 8, T + L + 1) (refcount, length, text, NUL) plus the dword fill behind it up to the next
  multiple of 4 of T + L + 1, cut to the run of unowned bytes inside one opaque read that holds T - 8; the whole
  literal (header, text and NUL) must lie in that run, else the read is skipped.
* **Value**: the piece's bytes in a fresh compile of the layer (pinned layout, as batches 1-3), at the same
  distance from v as the native piece from T, provided the compiled cell C of that compile holds v (relocated).
  A piece is selected when the compiled bytes equal the native ones; otherwise it is reported and stays native.

Batch 11 (COORDINATOR Q-LIT14-1, extension of DATA7 Q2): also every `pchar` placement of initialized-globals-27
(a PChar field of a typed constant): piece [T, T + L + 1) plus the dword fill behind it, the same compiled-cell and
value checks (no header). Rows keep the role `literal` / `pchar` of their placement.

Writes selection.json, layers.json and recovery-targets.json in the format of compiled-literal-operands-20261130
(row: file offset, symbol, role, width, ['raw', hex], layer, function, compiled address of the piece).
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

PREFIX = 'compiled_literal_pools_11_31/'
IG10 = 'decomp/experiments/initialized-globals-27-20261207/'
IG10_PREFIX = 'initialized_globals_27_01/'
HEADS = {'literal': 8, 'pchar': 0}  # batch 11: bytes in front of the text (AnsiString refcount + length / PChar none)
OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$', re.M)
CALLS = (b'\xe8', b'\xe9')


def read(path):
    return (ROOT / path).read_bytes()


def dumps(value):
    return (json.dumps(value, indent=1, sort_keys=True) + '\n').encode()


def manifest_view():
    manifest = json.loads(read('decomp/recovered/project.json'))
    if any(c['source'].startswith(PREFIX) for c in manifest['chunks']):
        spec = spec_from_file_location('_compiled_literal4_31_physical', HERE / 'physical.py')
        physical = module_from_spec(spec)
        spec.loader.exec_module(physical)
        manifest = physical.prior_manifest(read, manifest)
    return manifest


def entries(manifest):
    out = set()
    for layer in (manifest.get('pascal'), *manifest.get('pascal_layers', ())):
        for row in (layer or {}).get('functions', ()):
            out.add(row['va'])
    return out


def address_reads(native, functions, starts):
    """[(compiled target, native target, function)] of the width-less absolute reads into native CODE."""
    start, size = native.sections[0][0], native.sections[0][1]
    out = []
    for f in functions:
        for p in (f.get('link_proof') or {}).get('patches', ()):
            nt, ct = p.get('native_target'), p.get('compiled_target')
            if nt is None or ct is None or p.get('access_width') or p.get('relative'):
                continue
            if not start <= nt < start + size or nt in starts:
                continue
            if native.is_cell(nt) or dsc.vmt_head(native, nt) or dsc.vmt_head(native, nt + 76):
                continue
            site = f['va'] + p['offset']
            if native.bytes(site - 1, 1) in CALLS:
                continue
            out.append((ct, nt, f['name']))
    return out


def main(directory, check, cache, workers, report):
    exe = read('decomp/game/cossacks.exe')
    native = dsc.Image(exe)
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

    def run(off):
        """Maximal unowned run around file offset `off` inside one opaque read, or None."""
        if not free[off]:
            return None
        j = bisect_right(ostarts, off) - 1
        if j < 0 or not reads[j][0] <= off < reads[j][1]:
            return None
        a = off
        while a > reads[j][0] and free[a - 1]:
            a -= 1
        b = off
        while b < reads[j][1] and free[b]:
            b += 1
        return a, b

    starts = entries(manifest)
    installed = plan.layers(manifest)
    ig10 = json.loads(read(IG10 + 'placements.json'))
    if not any(c['source'].startswith(IG10_PREFIX) for c in manifest['chunks']):
        raise SystemExit('initialized-globals-27-20261207 is not installed')
    pieces = []  # (start, end, target offset, [(key, ct, placement key)])
    for pkey, value in sorted(ig10.items()):
        via = value['via']
        if via[0] not in HEADS or via[1] not in installed:
            continue
        h = HEADS[via[0]]  # batch 11: `pchar` placements (Q-LIT14-1) have no header in front of the text
        layer, cref, v, n = via[1:5]
        t = native.off(value['cell'])
        span = run(t - h)
        if span is None or not span[0] <= t - h or t + n + 1 > span[1]:
            continue
        hi = min(span[1], t + n + 1 + (-(value['cell'] + n + 1)) % 4)
        if not blocked(t - h + delta, hi - t + h):
            pieces.append((t - h, hi, t, [(layer, v, pkey)]))
    cells = {pkey: value['via'][2] for pkey, value in ig10.items() if value['via'][0] in HEADS}
    needed = sorted({key for *_, readers in pieces for key, _, _ in readers})
    scratch = Path('C:/Temp/w14-LIT14-lab/clp11c')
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
    selection, mismatch, code_pieces = [], [], 0
    for lo, hi, t, readers in pieces:
        data = exe[lo:hi]
        if data[:3] == b'\x55\x8b\xec':
            code_pieces += hi - lo
            continue
        row = None
        for key, ct, fname in sorted(readers):
            if key not in compiled:
                continue
            cstart = ct + (lo - t)
            try:
                value = compiled[key].bytes(cstart, hi - lo)
                held = compiled[key].u(cells[fname])
            except ValueError:
                continue
            if held != ct:
                continue
            if value == data:
                row = [lo, 'literal@%08x.%s' % (lo + delta, fname), ig10[fname]['via'][0], hi - lo, ['raw', value.hex()], key,
                       fname, cstart]
                break
        if row:
            selection.append(row)
        else:
            mismatch.append([lo + delta, hi - lo, sorted({k for k, _, _ in readers})])
    selection.sort()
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
                          layers=len(used), mismatch_pieces=len(mismatch), mismatch_bytes=sum(m[1] for m in mismatch),
                          code_piece_bytes=code_pieces)))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('inventory')
    ap.add_argument('--check', action='store_true')
    ap.add_argument('--cache')
    ap.add_argument('--workers', type=int, default=2)
    ap.add_argument('--report')
    a = ap.parse_args()
    main(a.inventory, a.check, a.cache, a.workers, a.report)
