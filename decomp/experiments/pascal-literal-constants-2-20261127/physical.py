"""Ownership of read-only literals bound to installed Pascal link proofs.

`prior_manifest` removes the `source_literal_constants` rows (earlier rows checked by hash).
`owners` re-checks each literal against its body's link-proof patch: literal read, native
target, and the SHA-256 of the compiled literal equal to the encoded value; then compares
with the native image.
"""
from hashlib import sha256
import json
import math
import struct

MODULE = 'pascal-literal-constants-2-20261127'
BASE = f'decomp/experiments/{MODULE}/'
ADDITIONS = BASE + 'additions.json'
REPORT = BASE + 'proof.json'
INSTALLER = 'decomp/toolchain/c3/alignment_fill_install.py'
TAG = 'literal_constants2_proof'
FIRST = ('literal_constants_proof', 'pascal-literal-constants-20261125')
KEY = 'source_literal_constants'


def require(test, message):
    if not test:
        raise ValueError(message)


def digest(data):
    return sha256(data).hexdigest()


def row_hash(row):
    return digest(json.dumps(row, sort_keys=True, separators=(',', ':')).encode())


def literal_bytes(row):
    if row['type'] == 'Single':
        data = struct.pack('<f', float(row['value']))
    elif row['type'] == 'Double':
        data = struct.pack('<d', float(row['value']))
    elif row['type'] == 'AnsiString':
        raw = row['value'].encode('latin-1')
        data = struct.pack('<iI', -1, len(raw)) + raw + bytes(1)
    else:
        require(row['type'] == 'Bytes', 'Literal type')
        data = bytes.fromhex(row['value'])
    require(len(data) == row['size'], 'Literal size')
    return data


def prior_manifest(read, manifest):
    entries = {e['file_offset']: e for e in json.loads(read(ADDITIONS))['chunks']}
    rows, seen = [], set()
    for row in manifest['chunks']:
        if row.get(TAG) == MODULE:
            entry = entries[row['file_offset']]
            require(row.get(KEY) == entry['rows'], 'Composed rows differ from the additions')
            before = {k: v for k, v in row.items() if k not in (TAG, KEY)}
            require(row_hash(before) == entry['prior_row_sha256'], 'Changed predecessor chunk row')
            seen.add(row['file_offset'])
            rows.append(before)
        else:
            # first-batch rows stay for that batch's adapter, which runs on this prior manifest
            require(KEY not in row or row.get(FIRST[0]) == FIRST[1], 'Literal outside the composed rows')
            rows.append(row)
    require(seen == set(entries), 'Missing composed chunk rows')
    return dict(manifest, chunks=rows)


def owners(read, manifest, blob):
    proof = json.loads(read(REPORT))
    require(proof['module'] == MODULE and digest(blob) == proof['image_sha256'], 'Different image')
    require(digest(read(ADDITIONS)) == proof['additions_sha256'], 'Different additions')
    require(digest(read(INSTALLER)) == proof['installer_sha256'], 'Different installer')
    ledger = {r['va'] for r in json.loads(read('recovery/accepted.json'))['functions']}
    bodies = {}
    for layer in (manifest['pascal'], *manifest['pascal_layers']):
        for body in layer['functions']:
            bodies[body['va']] = body
    entries = {e['file_offset']: e for e in json.loads(read(ADDITIONS))['chunks']}
    active = {r['file_offset']: r for r in manifest['chunks'] if r.get(TAG) == MODULE}
    require(set(active) == set(entries), 'Composed rows differ from the additions')
    output = []
    for start, entry in sorted(entries.items()):
        row = active[start]
        require(row.get('source_strings'), 'Literal outside a checked opaque emission route')
        for item in entry['rows']:
            data = literal_bytes(item)
            owner, offset = item['binding']
            require(owner in ledger and owner in bodies, 'Literal bound to a body outside the ledger')
            patch, = [p for p in bodies[owner]['link_proof']['patches'] if p['offset'] == offset]
            dep = patch['dependency']
            literal = patch.get('literal_read') or str(patch.get('evidence', '')).startswith('immortal_ansi_string_')
            require(literal and patch['native_target'] - (patch['compiled_target'] - dep['va']) == item['va']
                    and dep['size'] == len(data) and dep['sha256'] == digest(data), 'Literal differs from the compiled literal')
            at = start + item['offset']
            require(item['va'] == row['va'] + item['offset'] and blob[at:at + len(data)] == data, 'Native literal differs')
            output.append(dict(kind='source_owned_data', va=item['va'], file_offset=at, size=len(data),
                               symbol=f"literal {item['type']} {item['value']} read by Pascal {owner:#x}+{offset}",
                               source=bodies[owner].get('source', 'pascal'), route='mixed build', evidence=REPORT))
    require(sum(r['size'] for r in output) == proof['physical_bytes'], 'Owned byte count')
    return output
