"""Own read-only literals that installed Pascal bodies read, from their compiled link proofs.

Usage: python generate.py INVENTORY_DIR [--dry]
Second batch: chunks that already carry first-batch literals stay with that batch.
Each accepted link proof records, for a `literal_read` patch, the native literal address and
the SHA-256 of the literal the compiler produced from the Pascal source. A literal whose
native bytes are unowned, lie in the opaque reads of a chunk with the checked emission route,
and hash to the compiled literal becomes a `source_literal_constants` row (Single/Double value
when it round-trips exactly, raw bytes otherwise) bound to that body and patch.
"""
from bisect import bisect_right
import csv
from hashlib import sha256
import json
import math
from pathlib import Path
import re
import struct
import sys

ROOT = Path(__file__).resolve().parents[3]
sys.path[:0] = [str(ROOT / 'tools'), str(ROOT / 'decomp/toolchain/c3')]
HERE = Path(__file__).resolve().parent
MODULE = HERE.name
TAG = 'literal_constants2_proof'
PROJECT = ROOT / 'decomp/recovered/project.json'
OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)$', re.M)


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


def typed(data):
    for kind, fmt in (('Single', '<f'), ('Double', '<d')):
        if len(data) == struct.calcsize(fmt):
            value, = struct.unpack(fmt, data)
            if math.isfinite(value) and struct.pack(fmt, float(repr(value))) == data:
                return kind, repr(value)
    return 'Bytes', data.hex()


def main(directory):
    import alignment_fill_install as rule
    directory = Path(directory)
    ranges = list(csv.DictReader(open(directory / 'physical-ranges.csv', encoding='utf-8-sig')))
    starts_r = [int(r['file_start'], 16) for r in ranges]
    manifest = json.loads(PROJECT.read_bytes())
    if any(c.get(TAG) for c in manifest['chunks']):
        raise SystemExit('project.json already carries the second literal batch')
    ledger = {row['va'] for row in json.loads((ROOT / 'recovery/accepted.json').read_bytes())['functions']}
    exe = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    sections = manifest['sections']
    chunks = sorted(manifest['chunks'], key=lambda c: c['file_offset'])
    starts = [c['file_offset'] for c in chunks]
    found = {}
    for layer in (manifest['pascal'], *manifest['pascal_layers']):
        if layer.get('origin') != 'recovered_pascal':
            continue
        for body in layer['functions']:
            if body['va'] not in ledger:
                continue
            for patch in body.get('link_proof', {}).get('patches', ()):
                dep = patch.get('dependency')
                literal = patch.get('literal_read') or str(patch.get('evidence', '')).startswith('immortal_ansi_string_')
                if not (literal and dep and 'va' in dep):
                    continue
                va = patch['native_target'] - (patch['compiled_target'] - dep['va'])
                if va not in found:
                    found[va] = (body['va'], patch['offset'], dep)
    cache, picked, skipped = {}, {}, {}
    for va, (owner, offset, dep) in sorted(found.items()):
        size = dep['size']
        place = [s['raw_offset'] + va - s['va'] for s in sections if s['va'] <= va and va + size <= s['va'] + s['virtual_size']]
        if len(place) != 1:
            skipped['section'] = skipped.get('section', 0) + size
            continue
        at = place[0]
        i = bisect_right(starts_r, at) - 1
        free = all(r['source_availability'] == 'no_accepted_pascal'
                   for r in ranges[i:bisect_right(starts_r, at + size - 1)])
        if not free:
            skipped['owned'] = skipped.get('owned', 0) + size
            continue
        data = exe[at:at + size]
        if sha256(data).hexdigest() != dep['sha256']:
            skipped['differs'] = skipped.get('differs', 0) + size
            continue
        j = bisect_right(starts, at) - 1
        chunk = chunks[j]
        lo = at - chunk['file_offset']
        if chunk.get(rule.LITERAL_KEY):
            skipped['first_batch_chunk'] = skipped.get('first_batch_chunk', 0) + size
            continue
        if not chunk.get('source_strings') or lo + size > chunk['size']:
            skipped['no_route'] = skipped.get('no_route', 0) + size
            continue
        if j not in cache:
            cache[j] = reads(chunk)
        if not any(x <= lo and lo + size <= y for x, y in cache[j]):
            skipped['not_opaque'] = skipped.get('not_opaque', 0) + size
            continue
        kind, value = typed(data)
        if any(r['offset'] < lo + size and lo < r['offset'] + r['size'] for r in picked.get(chunk['file_offset'], ())):
            skipped['overlap'] = skipped.get('overlap', 0) + size
            continue
        raw = data[8:-1]
        if len(data) >= 9 and data[:8] == struct.pack('<iI', -1, len(raw)) and data[-1:] == b'\0' and b'\0' not in raw:
            kind, value = 'AnsiString', raw.decode('latin-1')
        picked.setdefault(chunk['file_offset'], []).append(
            dict(offset=lo, size=size, va=va, type=kind, value=value, binding=[owner, offset]))
    by_offset = {c['file_offset']: c for c in manifest['chunks']}
    additions = []
    for start in sorted(picked):
        chunk = by_offset[start]
        rows = sorted(picked[start], key=lambda r: r['offset'])
        additions.append(dict(file_offset=start, prior_row_sha256=row_hash(chunk), rows=rows))
        chunk[rule.LITERAL_KEY] = rows
        chunk[TAG] = MODULE
    total = rule.check_literals(manifest)
    mine = sum(r['size'] for a in additions for r in a['rows'])
    if DRY:
        print(json.dumps(dict(chunks=len(additions), literals=sum(len(a['rows']) for a in additions), bytes=mine, skipped=skipped)))
        return
    (HERE / 'additions.json').write_bytes((json.dumps(dict(module=MODULE, chunks=additions), indent=1) + '\n').encode())
    from project_manifest import encode, pack
    native = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    report = dict(module=MODULE, image_sha256=sha256(native).hexdigest(),
                  additions_sha256=sha256((HERE / 'additions.json').read_bytes()).hexdigest(),
                  installer_sha256=sha256((ROOT / 'decomp/toolchain/c3/alignment_fill_install.py').read_bytes()).hexdigest(),
                  chunks=len(additions), literals=sum(len(a['rows']) for a in additions), physical_bytes=mine)
    (HERE / 'proof.json').write_bytes(encode(report))
    PROJECT.write_bytes(encode(manifest))
    pack(PROJECT.parent)
    spans = []
    for lo, hi in sorted((r['va'], r['va'] + r['size']) for a in additions for r in a['rows']):
        if spans and spans[-1][1] == lo:
            spans[-1][1] = hi
        else:
            spans.append([lo, hi])
    (HERE / 'recovery-targets.json').write_bytes((json.dumps(dict(targets=[dict(va=spans[0][0], ranges=spans)]), separators=(',', ':')) + '\n').encode())
    kinds = {}
    for a in additions:
        for r in a['rows']:
            kinds[r['type']] = kinds.get(r['type'], 0) + 1
    print(json.dumps(dict(chunks=len(additions), literals=sum(len(a['rows']) for a in additions), bytes=total,
                          kinds=kinds, skipped=skipped)))


if __name__ == '__main__':
    DRY = '--dry' in sys.argv
    main(sys.argv[1])
