"""Select the interface thunk bytes bound by the V1 witness classes (witness.py, dynamic dispatch clause Q-THUNK2-3).

Usage: python discover.py INVENTORY_DIR [--check] [--report FILE]

A row is selected when all its bytes are unowned in the guarded inventory (physical-ranges.csv, no_accepted_pascal)
and lie inside one opaque read of the installed NASM chunks (the emitter replaces opaque reads only), and its encoded
model equals the native bytes. Rows of the earlier interface thunk witness batches (EARLIER selection.json) are
never selected here, whatever the inventory (this batch installs after them). Writes selection.json, placements.json
and recovery-targets.json (--check compares).
"""
import argparse
from bisect import bisect_right
import csv
import json
from pathlib import Path
import re
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))
import witness as wt  # noqa: E402

PREFIX = 'interface_thunk_witness_4_32/'
EARLIER = ('interface-thunk-witness-20261204', 'interface-thunk-witness-2-20261204',
           'interface-thunk-witness-3-20261204')
OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$', re.M)


def read(path):
    return (ROOT / path).read_bytes()


def dumps(value):
    return (json.dumps(value, indent=1, sort_keys=True) + '\n').encode()


def manifest_view():
    manifest = json.loads(read('decomp/recovered/project.json'))
    if any(c['source'].startswith(PREFIX) for c in manifest['chunks']):
        import physical
        manifest = physical.prior_manifest(read, manifest)
    return manifest


def selection_of(records, place, native_bytes, usable):
    out = []
    for nvmt in sorted(records):
        cls, unit, rows = records[nvmt]
        for role, va, width, m in rows:
            off = native.off(va, width)
            data, asm = wt.dsc.encode(m, {k: v['cell'] for k, v in place.items()}, width)
            wt.require(native_bytes[off:off + width] == data, 'Model differs from native: %s %s' % (cls, role))
            if usable(off, width):
                out.append([off, 'VMT.%s@%08x.%s' % (cls, nvmt, role), role, width, m, unit])
    return sorted(out)


def main(directory, check, report=None):
    global native
    directory = Path(directory)
    exe = read('decomp/game/cossacks.exe')
    native = wt.dsc.Image(exe)
    manifest = manifest_view()
    code = [s for s in manifest['sections'] if s['name'] == 'CODE'][0]
    delta = code['va'] - code['raw_offset']
    free = bytearray(len(exe))
    for r in csv.DictReader(open(directory / 'physical-ranges.csv', encoding='utf-8-sig')):
        if r['source_availability'] == 'no_accepted_pascal':
            a, b = int(r['file_start'], 16), int(r['file_end'], 16)
            free[a:b] = b'\1' * (b - a)
    reads = sorted((int(m.group(2), 16), int(m.group(2), 16) + int(m.group(3), 16))
                   for c in manifest['chunks'] for m in OPAQUE.finditer(read('decomp/recovered/' + c['source'])))
    ostarts = [a for a, _ in reads]

    for name in EARLIER:
        for row in json.loads(read('decomp/experiments/%s/selection.json' % name)):
            free[row[0]:row[0] + row[3]] = bytes(row[3])

    def usable(off, size):
        if not all(free[off:off + size]):
            return False
        j = bisect_right(ostarts, off) - 1
        return j >= 0 and reads[j][0] <= off and off + size <= reads[j][1]

    records, place, witness, refused = wt.derive(read)
    selection = selection_of(records, place, exe, usable)
    used = {r[4][1] for r in selection if r[4][0] in ('branch', 'rel')} | {r[4][2] for r in selection if r[4][0] == 'branch'}
    placements = {k: place[k] for k in sorted(used)}
    spans = []
    for off, symbol, role, width, m, unit in selection:
        a = off + delta
        if spans and spans[-1][1] == a:
            spans[-1][1] = a + width
        else:
            spans.append([a, a + width])
    outputs = {HERE / 'selection.json': (json.dumps(selection, indent=0) + '\n').encode(),
               HERE / 'placements.json': dumps(placements),
               HERE / 'recovery-targets.json': (json.dumps(dict(targets=[dict(va=spans[0][0], ranges=spans)]),
                                                           separators=(',', ':')) + '\n').encode()}
    for path, data in outputs.items():
        if check:
            if path.read_bytes() != data:
                raise SystemExit('Different ' + path.name)
        else:
            path.write_bytes(data)
    owned = []
    for nvmt, (cls, unit, rows) in sorted(records.items()):
        for role, va, width, m in rows:
            off = native.off(va, width)
            if not any(r[0] == off for r in selection):
                owned.append('%s.%s %s' % (cls, role, 'owned' if not any(free[off:off + width]) else 'partly owned/outside reads'))
    if report:
        Path(report).write_text(json.dumps(dict(not_selected=owned, layout_refused=refused), indent=0))
    by = {}
    for row in selection:
        by[row[1].split('@')[0][4:]] = by.get(row[1].split('@')[0][4:], 0) + row[3]
    print(json.dumps(dict(classes=len(records), fields=len(selection), bytes=sum(r[3] for r in selection), by_class=by,
                          not_selected=len(owned))))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('inventory')
    ap.add_argument('--check', action='store_true')
    ap.add_argument('--report')
    a = ap.parse_args()
    main(a.inventory, a.check, a.report)
