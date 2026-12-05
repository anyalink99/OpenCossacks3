"""Select declared-kind alignment gaps in chunks without a `source_strings` route (Q-EXECD-5).

Usage: python discover.py INVENTORY_DIR [--check]
A candidate is an unowned 1-3 byte CODE gap ending on a four-byte boundary, inside one opaque read of a chunk row
WITHOUT a `source_strings` route (the alignment batches cover the others), outside every active claim
(excluded-reservations.json), whose neighbours are owned with declared kinds (typed.kind: code / string / struct),
not code -> code (linker-alignment-fill-emitted) and not followed by a type-information record start
(typed.record_start: linker-alignment-fill-typed-emitted). When the following item is an alignment-installer item its
kind must agree. rule.py re-derives each gap from the manifest. Native bytes are compared with the rule's fill
(zero before `string`, code fill otherwise) only to report mismatches; mismatching gaps stay out.
Writes selection.json and recovery-targets.json (with --check: compares instead).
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
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
import rule  # noqa: E402
import typed  # noqa: E402

OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$', re.M)


def dump(value):
    return (json.dumps(value, indent=1) + '\n').encode()


def reads(chunk):
    text = (ROOT / 'decomp/recovered' / chunk['source']).read_bytes()
    return sorted((int(m.group(2), 16), int(m.group(2), 16) + int(m.group(3), 16)) for m in OPAQUE.finditer(text))


def main(directory, check):
    directory = Path(directory)
    ranges = list(csv.DictReader(open(directory / 'physical-ranges.csv', encoding='utf-8-sig')))
    owners = json.loads((directory / 'owners.json').read_bytes())
    exe = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    manifest = json.loads((ROOT / rule.MANIFEST).read_bytes())
    if any(c['source'].startswith('alignment_fill_declared_emitted_2_31/') for c in manifest['chunks']):
        import physical
        manifest = physical.prior_manifest(lambda p: (ROOT / p).read_bytes(), manifest)
    import alignment_fill_install
    beginnings = {start: item for start, end, item in alignment_fill_install.owners(manifest)}
    chunks = sorted(manifest['chunks'], key=lambda c: c['file_offset'])
    cstarts = [c['file_offset'] for c in chunks]
    reserved = sorted(tuple(r) for r in json.loads((HERE / 'excluded-reservations.json').read_bytes()))
    rstarts = [r[0] for r in reserved]
    cache, selection, mismatch = {}, [], 0
    for i in range(1, len(ranges) - 1):
        r = ranges[i]
        if r['section'] != 'CODE' or r['source_availability'] != 'no_accepted_pascal':
            continue
        a, b = int(r['file_start'], 16), int(r['file_end'], 16)
        va = int(r['va_start'], 16)
        if not 1 <= b - a <= 3 or (va + b - a) % 4:
            continue
        p, n = ranges[i - 1], ranges[i + 1]
        if 'no_accepted_pascal' in (p['source_availability'], n['source_availability']):
            continue
        before, after = owners[int(p['owner_id'])], owners[int(n['owner_id'])]
        if typed.record_start(after) or int(n['file_start'], 16) != b:
            continue
        prev, nxt = typed.kind(before), typed.kind(after)
        if prev is None or nxt is None or (prev, nxt) == ('code', 'code'):
            continue
        if b in beginnings and (beginnings[b] == 'string') != (nxt == 'string'):
            continue
        j = bisect_right(rstarts, va + b - a) - 1
        if any(x < va + b - a and va < y for x, y in reserved[max(0, j - 2):j + 1]):
            continue
        c = bisect_right(cstarts, a) - 1
        chunk = chunks[c]
        if not chunk['file_offset'] <= a < b <= chunk['file_offset'] + chunk['size'] or chunk.get('source_strings'):
            continue
        if c not in cache:
            cache[c] = reads(chunk)
        if not any(x <= a and b <= y for x, y in cache[c]):
            continue
        if exe[a:b] != rule.fill(b - a, nxt):
            mismatch += b - a
            continue
        selection.append(dict(file_offset=a, va=va, size=b - a, prev=prev, next=nxt,
                              next_symbol=after.get('symbol') or after.get('name', '')))
    rule.gaps(selection, manifest)
    spans = []
    for s in selection:
        if spans and spans[-1][1] == s['va']:
            spans[-1][1] = s['va'] + s['size']
        else:
            spans.append([s['va'], s['va'] + s['size']])
    targets = (json.dumps(dict(targets=[dict(va=spans[0][0], ranges=spans)]), separators=(',', ':')) + '\n').encode()
    outputs = {HERE / 'selection.json': dump(selection), HERE / 'recovery-targets.json': targets}
    if check:
        for path, data in outputs.items():
            if path.read_bytes() != data:
                raise SystemExit('Different ' + path.name)
    else:
        for path, data in outputs.items():
            path.write_bytes(data)
    print(json.dumps(dict(gaps=len(selection), bytes=sum(s['size'] for s in selection), native_mismatch=mismatch)))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('inventory')
    ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    main(a.inventory, a.check)
