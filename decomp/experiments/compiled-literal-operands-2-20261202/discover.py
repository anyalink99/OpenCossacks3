"""Select unowned CODE literals whose value a fresh compile of the installed reader layer reproduces.

Usage: python discover.py INVENTORY_DIR [--check] [--cache DIR] [--workers N] [--report FILE]
An installed body's pinned link_proof patch with an access width (a literal read: Single, Double, Extended,
sets, local typed constants placed after the body) binds the compiled operand address to the native one. The
literal is the `access_width` bytes at the compiled address, taken from a fresh compile of that layer
(compiled-typeinfo-tails-20261130's plan, pinned). TypeInfo self cells and VMT cells are left out (they are
references, not literals). A literal is selected when its bytes are unowned, inside one opaque read and outside
every excluded reservation, no earlier selected literal overlaps it, and its compiled bytes equal the image.
Writes selection.json, layers.json and recovery-targets.json.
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

PREFIX = 'compiled_literal_operands_2_30/'
OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$', re.M)


def read(path):
    return (ROOT / path).read_bytes()


def dumps(value):
    return (json.dumps(value, indent=1, sort_keys=True) + '\n').encode()


def manifest_view():
    manifest = json.loads(read('decomp/recovered/project.json'))
    if any(c['source'].startswith(PREFIX) for c in manifest['chunks']):
        spec = spec_from_file_location('_compiled_literal2_30_physical', HERE / 'physical.py')
        physical = module_from_spec(spec)
        spec.loader.exec_module(physical)
        manifest = physical.prior_manifest(read, manifest)
    return manifest


def literal_reads(native, functions):
    """[(compiled target, native target, width, function)] of the literal reads into native CODE."""
    start, size = native.sections[0][0], native.sections[0][1]
    out = []
    for f in functions:
        for p in (f.get('link_proof') or {}).get('patches', ()):
            nt, ct, w = p.get('native_target'), p.get('compiled_target'), p.get('access_width') or 0
            if nt is None or ct is None or not w or not (start <= nt and nt + w <= start + size):
                continue
            if native.is_cell(nt) or dsc.vmt_head(native, nt) or dsc.vmt_head(native, nt + 76):
                continue
            out.append((ct, nt, w, f['name']))
    return out


def literals(native, installed, keys, images):
    """{native target: (width, compiled bytes hex, layer, function, compiled target)} in layer order; a native
    target read with two widths or two values keeps the first (widest first per layer)."""
    out = {}
    for key in keys:
        if images.get(key) is None:
            continue
        compiled = dsc.Image(images[key])
        for ct, nt, w, fname in sorted(literal_reads(native, installed[key][1]), key=lambda r: (r[1], -r[2], r[3])):
            if nt in out:
                continue
            try:
                value = compiled.bytes(ct, w)
            except ValueError:
                continue
            out[nt] = (w, value.hex(), key, fname, ct)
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

    def usable(off, size):
        if not all(free[off:off + size]):
            return False
        j = bisect_right(ostarts, off) - 1
        if j < 0 or not (reads[j][0] <= off and off + size <= reads[j][1]):
            return False
        va = off + delta
        k = bisect_right(vstarts, va + size) - 1
        return not any(x < va + size and va < y for x, y in reserved[max(0, k - 3):k + 1])

    installed = plan.layers(manifest)
    cover = {}
    for key, (settings, functions) in installed.items():
        hit = {nt for ct, nt, w, f in literal_reads(native, functions) if usable(native.off(nt, w), w)}
        if hit:
            cover[key] = hit
    chosen, done = [], set()
    while True:
        best = max(cover, key=lambda k: (len(cover[k] - done), k), default=None)
        if best is None or not cover[best] - done:
            break
        chosen.append(best)
        done |= cover[best]
    scratch = Path('C:/Temp/d6/c')
    scratch.mkdir(parents=True, exist_ok=True)

    def image(key):
        path = Path(cache) / (key.replace('/', '_').replace('#', '_') + '.dll') if cache else None
        if path and path.exists():
            return path.read_bytes()
        try:
            data = plan.compile_layer(installed[key][0], scratch)
        except Exception as error:  # report and continue
            print('compile failed', key, repr(error)[:200], flush=True)
            return None
        if path:
            path.write_bytes(data)
        return data
    if cache:
        Path(cache).mkdir(parents=True, exist_ok=True)
    with ThreadPoolExecutor(workers) as pool:
        images = dict(zip(chosen, pool.map(image, chosen)))
    found = literals(native, installed, chosen, images)
    selection, mismatch, taken = [], [], set()
    for nt in sorted(found):
        w, value, key, fname, ct = found[nt]
        off = native.off(nt, w)
        if not usable(off, w) or any(x in taken for x in range(off, off + w)):
            continue
        row = [off, 'literal@%08x.%s' % (nt, fname), 'literal', w, ['raw', value], key, fname, ct]
        if exe[off:off + w] == bytes.fromhex(value):
            selection.append(row)
            taken.update(range(off, off + w))
        else:
            mismatch.append(row)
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
    widths = {}
    for r in selection:
        widths[r[3]] = widths.get(r[3], 0) + r[3]
    print(json.dumps(dict(layers_compiled=len(chosen), literals=len(selection), bytes=sum(r[3] for r in selection),
                          by_width=widths, layers=len(used), mismatch_bytes=sum(r[3] for r in mismatch))))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('inventory')
    ap.add_argument('--check', action='store_true')
    ap.add_argument('--cache')
    ap.add_argument('--workers', type=int, default=2)
    ap.add_argument('--report')
    a = ap.parse_args()
    main(a.inventory, a.check, a.cache, a.workers, a.report)
