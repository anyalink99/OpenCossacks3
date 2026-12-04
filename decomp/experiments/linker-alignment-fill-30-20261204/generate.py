"""Thirtieth alignment fill batch (wave 13 TINFO2): the declared-neighbour rule of batches 2-5 (generator of batch 29,
unchanged except for the scope below) on the TypeInfo tails installed by class-propdata-witness-20261204 (TINFO-1),
method-typeinfo-tails-2-20261204 and enum-subrange-typeinfo-20261204.

Scope: only gaps whose preceding owned item comes from one of SCOPE (the proof.json of those three families), so this
batch does not overlap other fill batches generated on the same tree.

Usage: python generate.py INVENTORY_DIR
Candidates come from a physical inventory of the tree: a 1-3 byte unowned CODE gap that ends
on a four-byte boundary between two source-owned items, inside the opaque reads of a chunk
with the checked emission route. Neighbour kinds: `code` (installed Pascal), `struct`
(assembly producers: class/VMT structures), `string` (other source data: strings and
constants). The fill follows the same rule as the first batch, from the following item:
zero bytes before a string, the Delphi code fill otherwise. Gaps whose native bytes differ
stay native.
"""
from bisect import bisect_right
import csv
from hashlib import sha256
import json
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
HERE = Path(__file__).resolve().parent
MODULE = HERE.name
TAG = 'alignment_fill30_proof'
KEY = 'source_alignment_fill'
PROJECT = ROOT / 'decomp/recovered/project.json'
SCOPE = ('decomp/experiments/class-propdata-witness-20261204/proof.json',
         'decomp/experiments/method-typeinfo-tails-2-20261204/proof.json',
         'decomp/experiments/enum-subrange-typeinfo-20261204/proof.json')
OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)$', re.M)
PAD = (b'', b'\x90', b'\x8b\xc0', b'\x8d\x40\x00')


def row_hash(row):
    return sha256(json.dumps(row, sort_keys=True, separators=(',', ':')).encode()).hexdigest()


def kind(owner):
    if owner.get('kind') == 'installed_pascal':
        return 'code'
    source = owner.get('source') or ''
    return 'struct' if '/asm/' in source or source.startswith('asm/') else 'string'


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
        raise SystemExit('project.json already carries the thirtieth batch')
    chunks = sorted(manifest['chunks'], key=lambda c: c['file_offset'])
    starts = [c['file_offset'] for c in chunks]
    import alignment_fill_install as rule
    beginnings = {start: item for start, end, item in rule.owners(manifest)}
    cache, picked, skipped = {}, {}, 0
    reserved = {tuple(span) for span in json.loads((HERE/'excluded-reservations.json').read_bytes())}
    for i in range(1, len(ranges) - 1):
        r = ranges[i]
        a, b = int(r['file_start'], 16), int(r['file_end'], 16)
        if (a,b) in reserved:
            continue
        if r['source_availability'] != 'no_accepted_pascal' or r['section'] != 'CODE' or not 1 <= b - a <= 3:
            continue
        if (int(r['va_start'], 16) + b - a) % 4:
            continue
        p, n = ranges[i - 1], ranges[i + 1]
        if 'no_accepted_pascal' in (p['source_availability'], n['source_availability']):
            continue
        if owners[int(p['owner_id'])].get('evidence') not in SCOPE:
            continue
        j = bisect_right(starts, a) - 1
        chunk = chunks[j]
        if not chunk.get('source_strings') or not chunk['file_offset'] <= a < b <= chunk['file_offset'] + chunk['size']:
            continue
        if j not in cache:
            cache[j] = reads(chunk)
        lo, hi = a - chunk['file_offset'], b - chunk['file_offset']
        if not any(x <= lo and hi <= y for x, y in cache[j]):
            continue
        prev, nxt = kind(owners[int(p['owner_id'])]), kind(owners[int(n['owner_id'])])
        # batch 21: a following installed body must be a manifest procedure start; a following manifest item
        # must have the declared kind; other following items are declared (struct or string, batches 2-5 and 20)
        next_item = beginnings.get(b)
        if (n['source_availability'] == 'installed_pascal') != (next_item == 'code'):
            continue
        if next_item is not None and next_item != nxt:
            continue
        if owners[int(p['owner_id'])].get('source','').endswith('alignment_fill_install.py'):
            continue
        fill = 'zero' if nxt == 'string' else 'code'
        if exe[a:b] != (bytes(b - a) if fill == 'zero' else PAD[b - a]):
            skipped += b - a
            continue
        picked.setdefault(chunk['file_offset'], []).append(dict(offset=lo, size=b - a, fill=fill, prev=prev, next=nxt))
    import alignment_fill_install as rule
    by_offset = {c['file_offset']: c for c in manifest['chunks']}
    additions = []
    for start in sorted(picked):
        chunk = by_offset[start]
        additions.append(dict(file_offset=start, prior_row_sha256=row_hash(chunk), fills=picked[start]))
        chunk[KEY] = sorted([*chunk.get(KEY, ()), *picked[start]], key=lambda row: row['offset'])
        chunk[TAG] = MODULE
    rule.check(manifest)
    (HERE / 'additions.json').write_bytes((json.dumps(dict(module=MODULE, chunks=additions), indent=1) + '\n').encode())
    spans=[]
    for start, fills in sorted(picked.items()):
        for fill in fills:
            a=by_offset[start]['va']+fill['offset']
            b=a+fill['size']
            if spans and spans[-1][1]==a:spans[-1][1]=b
            else:spans.append([a,b])
    (HERE/'recovery-targets.json').write_bytes((json.dumps(dict(targets=[dict(va=spans[0][0],ranges=spans)]),separators=(',',':'))+'\n').encode())
    total = sum(f['size'] for a in additions for f in a['fills'])
    print(json.dumps(dict(chunks=len(additions), fills=sum(len(a['fills']) for a in additions), bytes=total,
                          skipped=skipped)))


if __name__ == '__main__':
    main(sys.argv[1])
