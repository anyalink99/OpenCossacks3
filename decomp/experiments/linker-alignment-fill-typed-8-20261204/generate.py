"""Alignment fill before type-information records of typed-description producers.

Usage: python generate.py INVENTORY_DIR
A candidate is an unowned 1-3 byte CODE gap that ends on a four-byte boundary inside one opaque read of a
chunk with the checked emission route (source_strings), outside every active claim, whose following owned
item opens a Delphi type-information record built by a typed-description producer (typed.record_start:
the PPTypeInfo self cell of editor-type-declarations / detached-class-type-headers, or an
enum-typeinfo record) and whose preceding range is source-owned. The neighbour kind comes from the item
type (typed.kind), so the record is `struct` and the rule (witness.py) gives the Delphi code fill
90 / 8B C0 / 8D 40 00. Gaps whose native bytes differ stay native (reported).
Writes additions.json and recovery-targets.json; rows are declared {offset,size,fill,prev,next}.

Batch typed-8 (wave 13 TINFO2): generator of typed-7 with typed.py extended by the TINFO/TINFO2 TypeInfo producers, and
scoped to gaps whose preceding owned item comes from one of them (SCOPE), so it does not overlap other fill batches
generated on the same tree.
"""
from bisect import bisect_right
import csv
from hashlib import sha256
import json
from pathlib import Path
import re
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
sys.path.insert(0, str(HERE))
import typed  # noqa: E402

MODULE = HERE.name
SCOPE = typed.TYPED_EVIDENCE[-3:]
TAG = 'alignment_fill_typed8_proof'
KEY = 'source_alignment_fill'
PROJECT = ROOT / 'decomp/recovered/project.json'
OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)$', re.M)
PAD = (b'', b'\x90', b'\x8b\xc0', b'\x8d\x40\x00')


def row_hash(row):
    return sha256(json.dumps(row, sort_keys=True, separators=(',', ':')).encode()).hexdigest()


def reads(chunk):
    text = (ROOT / 'decomp/recovered' / chunk['source']).read_bytes().replace(b'\r\n', b'\n')
    spans = sorted((int(m.group(1), 16), int(m.group(1), 16) + int(m.group(3), 16)) for m in OPAQUE.finditer(text))
    merged = []
    for lo, hi in spans:
        if merged and merged[-1][1] == lo:
            merged[-1] = (merged[-1][0], hi)
        else:
            merged.append((lo, hi))
    return merged


def main(directory):
    directory = Path(directory)
    ranges = list(csv.DictReader(open(directory / 'physical-ranges.csv', encoding='utf-8-sig')))
    owners = json.loads((directory / 'owners.json').read_bytes())
    exe = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    manifest = json.loads(PROJECT.read_bytes())
    if any(c.get(TAG) for c in manifest['chunks']):
        raise SystemExit('project.json already carries this batch')
    chunks = sorted(manifest['chunks'], key=lambda c: c['file_offset'])
    starts = [c['file_offset'] for c in chunks]
    import alignment_fill_install as rule
    beginnings = {start: item for start, end, item in rule.owners(manifest)}
    reserved = sorted(tuple(r) for r in json.loads((HERE / 'excluded-reservations.json').read_bytes()))
    rstarts = [r[0] for r in reserved]
    cache, picked, skipped, unrouted = {}, {}, 0, 0
    for i in range(1, len(ranges) - 1):
        r = ranges[i]
        a, b = int(r['file_start'], 16), int(r['file_end'], 16)
        if r['source_availability'] != 'no_accepted_pascal' or r['section'] != 'CODE' or not 1 <= b - a <= 3:
            continue
        va = int(r['va_start'], 16)
        if (va + b - a) % 4:
            continue
        p, n = ranges[i - 1], ranges[i + 1]
        if 'no_accepted_pascal' in (p['source_availability'], n['source_availability']):
            continue
        before, after = owners[int(p['owner_id'])], owners[int(n['owner_id'])]
        if not typed.record_start(after) or int(n['file_start'], 16) != b or b in beginnings:
            continue
        prev = typed.kind(before)
        if before.get('evidence') not in SCOPE:
            continue
        if prev is None:
            continue
        k = bisect_right(rstarts, va + b - a) - 1
        if any(x < va + b - a and va < y for x, y in reserved[max(0, k - 2):k + 1]):
            continue
        j = bisect_right(starts, a) - 1
        chunk = chunks[j]
        if not chunk['file_offset'] <= a < b <= chunk['file_offset'] + chunk['size']:
            continue
        if not chunk.get('source_strings'):
            unrouted += b - a
            continue
        if j not in cache:
            cache[j] = reads(chunk)
        lo, hi = a - chunk['file_offset'], b - chunk['file_offset']
        if not any(x <= lo and hi <= y for x, y in cache[j]):
            continue
        if exe[a:b] != PAD[b - a]:
            skipped += b - a
            continue
        picked.setdefault(chunk['file_offset'], []).append(dict(offset=lo, size=b - a, fill='code', prev=prev, next='struct'))
    by_offset = {c['file_offset']: c for c in manifest['chunks']}
    additions = []
    for start in sorted(picked):
        chunk = by_offset[start]
        additions.append(dict(file_offset=start, prior_row_sha256=row_hash(chunk), fills=picked[start]))
        chunk[KEY] = sorted([*chunk.get(KEY, ()), *picked[start]], key=lambda row: row['offset'])
        chunk[TAG] = MODULE
    rule.check(manifest)
    (HERE / 'additions.json').write_bytes((json.dumps(dict(module=MODULE, chunks=additions), indent=1) + '\n').encode())
    spans = []
    for start, fills in sorted(picked.items()):
        for fill in fills:
            a = by_offset[start]['va'] + fill['offset']
            b = a + fill['size']
            if spans and spans[-1][1] == a:
                spans[-1][1] = b
            else:
                spans.append([a, b])
    (HERE / 'recovery-targets.json').write_bytes((json.dumps(dict(targets=[dict(va=spans[0][0], ranges=spans)]), separators=(',', ':')) + '\n').encode())
    total = sum(f['size'] for a in additions for f in a['fills'])
    print(json.dumps(dict(chunks=len(additions), fills=sum(len(a['fills']) for a in additions), bytes=total,
                          native_mismatch=skipped, unrouted=unrouted)))


if __name__ == '__main__':
    main(sys.argv[1])
