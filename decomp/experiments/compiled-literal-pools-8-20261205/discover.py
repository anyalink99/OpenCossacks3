"""Select unowned CODE literal-pool bytes that a fresh compile of the installed reader layer reproduces (CLP-8).

compiled-literal-pools-8-20261205: compiled-literal-pools-6-20261204 (versioned copy, own prefix; AnsiString headers
in front of an already owned literal text, owner decision Q-DATA9-3) plus literal tails behind an already owned
literal (see `tails` in main and `tail_reads`; COORDINATOR Q-LIT-1, extension of Q-DATA9-3): when another family
owns only the first bytes of a read literal (its access width: a 16-byte set read by `bt dword ptr [L]` owned as
4 bytes, an Extended read by `fadd qword ptr [L]` owned as 8 bytes), the unowned run that starts exactly where that
owned literal ends is a piece anchored by the same read; its value is the compiled bytes at the same distance from
the compiled target, and the owned literal bytes [t, piece start) must be reproduced by the same compile as well.

Usage: python discover.py INVENTORY_DIR [--check] [--cache DIR] [--workers N] [--report FILE]

compiled-literal-operands-20261130 owns literals read with an access width (Single, Double, sets). The other
literals of a routine's pool are read by address: `mov eax, offset L`, `push offset L`, `mov ecx, offset L`
(PChar and WideString literals, GUIDs, set and record constants passed by reference). Their link-proof patches
carry no access width, so the operand family left them out. This family takes them by the extent the reader's
round compile lays out:

* **Reads**: a pinned, non-relative link_proof patch of an installed body of a compilable layer (plan.py of
  compiled-typeinfo-tails-20261130) without an access width whose native target lies in CODE. TypeInfo self
  cells, VMT cells, installed body entries and targets read by call/jmp are left out.
* **Pieces**: every maximal unowned run inside one opaque read (outside every excluded reservation) that holds
  read targets is cut at those targets: [run start, t1), [t1, t2) ... [tk, run end). The first piece (the fill
  in front of the pool) belongs to the read of t1, every other piece to the read of its own start.
* **Value**: the piece's bytes in a fresh compile of the reading layer, at the same distance from the compiled
  target as the native piece from the native target. A piece is selected when one of its reads reproduces it
  byte for byte (first layer in key order); pieces whose bytes no read reproduces stay native. A piece that
  opens with `push ebp; mov ebp, esp` is code (a nested routine taken by address) and is skipped.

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

PREFIX = 'compiled_literal_pools_8_31/'
OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$', re.M)
CALLS = (b'\xe8', b'\xe9')


def read(path):
    return (ROOT / path).read_bytes()


def dumps(value):
    return (json.dumps(value, indent=1, sort_keys=True) + '\n').encode()


def manifest_view():
    manifest = json.loads(read('decomp/recovered/project.json'))
    if any(c['source'].startswith(PREFIX) for c in manifest['chunks']):
        spec = spec_from_file_location('_compiled_literal8_31_physical', HERE / 'physical.py')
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


def tail_reads(native, functions, starts):
    """address_reads plus the reads with an access width (the anchors of `tails`, CLP-8)."""
    start, size = native.sections[0][0], native.sections[0][1]
    out = []
    for f in functions:
        for p in (f.get('link_proof') or {}).get('patches', ()):
            nt, ct = p.get('native_target'), p.get('compiled_target')
            if nt is None or ct is None or p.get('relative'):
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


TAIL_MAX = 16  # an owned literal in front of a tail is at most 16 bytes (sets up to 16 B read by bt, Extended 10 B)


def tail_span(off, free, owner_rows, row_starts, run, hits):
    """CLP-8 tail of the literal read at file offset `off`, or None.

    `off` must be the start of one source-owned data item (contiguous `source_owned_data` rows of one owner id, at
    most TAIL_MAX bytes; owner_rows holds only such rows, never installed bodies) whose
    end e is followed by an unowned run that starts exactly at e (run(e) = maximal unowned run inside one opaque read)
    and holds no read target (`hits`: runs of the base rule)."""
    if free[off]:
        return None
    k = bisect_right(row_starts, off) - 1
    if k < 0 or owner_rows[k][0] != off:
        return None
    owner = owner_rows[k][2]
    e = off
    while k < len(owner_rows) and owner_rows[k][0] == e and owner_rows[k][2] == owner:
        e = owner_rows[k][1]
        k += 1
    if e - off > TAIL_MAX or e >= len(free) or not free[e]:
        return None
    span = run(e)
    if span is None or span[0] != e or span in hits:
        return None
    return span


def main(directory, check, cache, workers, report):
    exe = read('decomp/game/cossacks.exe')
    native = dsc.Image(exe)
    manifest = manifest_view()
    code = [s for s in manifest['sections'] if s['name'] == 'CODE'][0]
    delta = code['va'] - code['raw_offset']
    free = bytearray(len(exe))
    owner_rows = []  # (file start, file end, owner id) of source-owned DATA rows (tails: the owned literal in front;
    # installed bodies are never a tail's front item)
    for r in csv.DictReader(open(Path(directory) / 'physical-ranges.csv', encoding='utf-8-sig')):
        a, b = int(r['file_start'], 16), int(r['file_end'], 16)
        if r['source_availability'] == 'no_accepted_pascal':
            free[a:b] = b'\1' * (b - a)
        elif r['source_availability'] == 'source_owned_data':
            owner_rows.append((a, b, r['owner_id']))
    owner_rows.sort()
    row_starts = [a for a, _, _ in owner_rows]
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
    hits = {}  # run -> {target offset: [(key, ct, function)]}
    for key in sorted(installed):
        for ct, nt, fname in address_reads(native, installed[key][1], starts):
            off = native.off(nt)
            span = run(off)
            if span is None:
                continue
            hits.setdefault(span, {}).setdefault(off, []).append((key, ct, fname))
    # compiled-literal-pools-6 (owner decision Q-DATA9-3, coordinator relay 2026-12-04): the 8-byte AnsiString header
    # (refcount -1, length) in front of a literal whose text another family already owns (e.g. a round's pchar
    # binding) is a piece that ENDS at the read's native target; its value is the 8 bytes in front of the compiled
    # target of the same read (verify.py already accepts a native target at the piece end). The text itself is not
    # selected again (no double credit: only unowned bytes are pieces).
    headers = {}
    for key in sorted(installed):
        for ct, nt, fname in address_reads(native, installed[key][1], starts):
            off = native.off(nt)
            a = off - 8
            if free[off] or a < 0 or not all(free[a:off]):
                continue
            span = run(a)
            if span is None or span[1] != off or span[0] > a:
                continue
            nul = exe.find(b'\0', off)
            if exe[a:a + 4] != b'\xff' * 4 or int.from_bytes(exe[a + 4:off], 'little') != nul - off:
                continue
            headers.setdefault((a, off), []).append((key, ct, fname))
    # compiled-literal-pools-8 (COORDINATOR Q-LIT-1, extension of Q-DATA9-3): a literal read at t whose first bytes
    # [t, e) are owned by ONE owned item that starts at t (another family's width-sized binding) and whose rest is the
    # unowned run starting at e. The run [e, run end) is a piece anchored by that read (target in front of the piece,
    # same distance in both images); it is selected only when the compiled bytes of the whole literal from the
    # compiled target to the piece end equal the native bytes (checked again by verify.py). Runs that already hold a
    # read target belong to the base rule and are skipped here.
    tails = {}
    for key in sorted(installed):
        for ct, nt, fname in tail_reads(native, installed[key][1], starts):
            off = native.off(nt)
            span = tail_span(off, free, owner_rows, row_starts, run, hits)
            if span is not None:
                tails.setdefault(span, []).append((key, ct, fname, off))
    pieces = []  # (start, end, target offset, [(key, ct, function)])
    for (a, b), readers in sorted(tails.items()):
        offs = {o for *_, o in readers}
        if len(offs) == 1 and not blocked(a + delta, b - a):
            pieces.append((a, b, offs.pop(), [r[:3] for r in readers]))
    for (a, off), readers in sorted(headers.items()):
        if not blocked(a + delta, 8):
            pieces.append((a, off, off, readers))
    for (a, b), targets in sorted(hits.items()):
        cuts = sorted(targets)
        bounds = [a] + cuts[1:] + [b] if cuts[0] != a else cuts + [b]
        for i, lo in enumerate(bounds[:-1]):
            hi = bounds[i + 1]
            t = lo if lo in targets else cuts[0]
            if hi > lo and not blocked(lo + delta, hi - lo):
                pieces.append((lo, hi, t, targets[t]))
    needed = sorted({key for *_, readers in pieces for key, _, _ in readers})
    scratch = Path('C:/Temp/clp/c')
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
    tail_bytes = sum(hi - lo for lo, hi, t, _ in pieces if t < lo)
    tail_selected = []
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
            except ValueError:
                continue
            if value == data and t < lo and compiled[key].bytes(ct, lo - t) != exe[t:lo]:
                continue  # tail: the owned literal in front must be reproduced too
            if value == data:
                row = [lo, 'literal@%08x.%s' % (lo + delta, fname), 'literal', hi - lo, ['raw', value.hex()], key,
                       fname, cstart]
                break
        if row:
            selection.append(row)
            if t < lo:
                tail_selected.append(hi - lo)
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
    if report:
        Path(report).write_text(json.dumps(dict(mismatches=mismatch, selection=[[r[0] + delta, r[3], r[5], r[6]] for r in selection]), indent=0))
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
    print(json.dumps(dict(layers_compiled=len(compiled), pieces=len(selection), bytes=sum(r[3] for r in selection),
                          layers=len(used), mismatch_pieces=len(mismatch), mismatch_bytes=sum(m[1] for m in mismatch),
                          code_piece_bytes=code_pieces, tail_candidate_bytes=tail_bytes,
                          tail_bytes=sum(tail_selected))))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('inventory')
    ap.add_argument('--check', action='store_true')
    ap.add_argument('--cache')
    ap.add_argument('--workers', type=int, default=2)
    ap.add_argument('--report')
    a = ap.parse_args()
    main(a.inventory, a.check, a.cache, a.workers, a.report)
