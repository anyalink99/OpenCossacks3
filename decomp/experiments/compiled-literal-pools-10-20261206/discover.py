"""Select the unowned per-chunk pieces of AnsiString literals that cross an assembly chunk row (CLP-10).

Usage: python discover.py INVENTORY_DIR [--check] [--cache DIR] [--workers N] [--report FILE]

compiled-literal-pools-10-20261206: compiled-literal-pools-3-20261202's discover.py (versioned copy; producer,
adapter and replay route unchanged) with one more piece rule (COORDINATOR, extension of the chunk-split decision
Q-DATA14-1 to the literal-pool family). The base rule cuts pieces only inside one `opaque` read; an AnsiString literal
read by address whose object straddles two chunk rows therefore kept its other-row part native (e.g. the tail
'dia.' of 'Read from Media.' behind the row end 0x571010, the head byte of 'AtmosphereRadius' before the row start
0x80102D).

* **Reads**: as batch 3 (width-less absolute link-proof reads of installed bodies of compilable layers).
* **Literal extent**: the read target t opens a native AnsiString object (refcount -1 at t - 8, length L at t - 4,
  L non-zero text bytes, NUL at t + L); its extent is [t - 8, t + L + 1) plus the dword fill behind it up to the
  next multiple of 4. Only extents that do NOT lie inside one opaque read are considered.
* **Pieces**: every maximal unowned run inside one opaque read that lies wholly inside such an extent, does not hold
  t and touches the chunk row boundary that the extent crosses (the run starts at a row start or ends at a row end).
* **Value**: as batch 3: the piece's bytes in a fresh compile of the reading layer at the same distance from the
  compiled target; the compiled target must open the same AnsiString object (refcount -1, length L). Selected only
  when the compiled bytes equal the native bytes.

Writes selection.json, layers.json and recovery-targets.json in the format of compiled-literal-operands-20261130.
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

PREFIX = 'compiled_literal_pools_10_31/'
OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$', re.M)
CALLS = (b'\xe8', b'\xe9')


def read(path):
    return (ROOT / path).read_bytes()


def dumps(value):
    return (json.dumps(value, indent=1, sort_keys=True) + '\n').encode()


def manifest_view():
    manifest = json.loads(read('decomp/recovered/project.json'))
    if any(c['source'].startswith(PREFIX) for c in manifest['chunks']):
        spec = spec_from_file_location('_compiled_literal10_31_physical', HERE / 'physical.py')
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
    rows = sorted((c['file_offset'], c['file_offset'] + c['size']) for c in manifest['chunks'])
    row_starts = {a for a, _ in rows}
    row_ends = {b for _, b in rows}

    def u32(off):
        return int.from_bytes(exe[off:off + 4], 'little')

    def extent(off):
        """[t - 8, end) of the native AnsiString object opened at t (file offset), dword fill included, or None."""
        if off < 8 or exe[off - 8:off - 4] != b'\xff\xff\xff\xff':
            return None
        n = u32(off - 4)
        if not 0 < n < 4096 or exe[off + n] != 0 or 0 in exe[off:off + n]:
            return None
        end = off + n + 1
        return off - 8, end + (-(end + delta)) % 4

    def inside_one_read(lo, hi):
        j = bisect_right(ostarts, lo) - 1
        return j >= 0 and reads[j][0] <= lo and hi <= reads[j][1]

    found = {}  # (lo, hi) -> [(key, ct, function)], target offset
    for key in sorted(installed):
        for ct, nt, fname in address_reads(native, installed[key][1], starts):
            off = native.off(nt)
            span = extent(off)
            if span is None or inside_one_read(*span):
                continue
            x = span[0]
            while x < span[1]:
                r = run(x) if free[x] else None
                if r is None:
                    x += 1
                    continue
                lo, hi = r
                if span[0] <= lo and hi <= span[1] and not lo <= off < hi and (lo in row_starts or hi in row_ends) \
                        and not blocked(lo + delta, hi - lo):
                    found.setdefault((lo, hi, off), []).append((key, ct, fname))
                x = max(hi, x + 1)
    pieces = [(lo, hi, t, readers) for (lo, hi, t), readers in sorted(found.items())]
    needed = sorted({key for *_, readers in pieces for key, _, _ in readers})
    scratch = Path('C:/Temp/clp10/c')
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
                header = compiled[key].bytes(ct - 8, 8)
            except ValueError:
                continue
            if header != exe[t - 8:t] or ct - cstart != t - lo:
                continue
            if value == data:
                row = [lo, 'literal@%08x.%s' % (lo + delta, fname), 'literal', hi - lo, ['raw', value.hex()], key,
                       fname, cstart]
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
