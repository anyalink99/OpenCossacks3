"""Source-owned string and set fields of work/niotid/rtl-vcl-scan-20261124, composed on top of the
published chunk rows.

The branch added Pascal-derived fields (`source_strings`, `source_typed_fields`,
`source_operand_fields`) to chunk rows of its own base. The build emits every such field from its
text, so the same fields added to the current rows make the mixed build produce those bytes from
source. `additions.json` lists, per chunk, the exact current row (by hash) and the added fields;
`prior_manifest` removes them again (restoring rows that the earlier producers check by hash), and
`owners` claims each added field after checking that the native image holds exactly its payload.
"""
from hashlib import sha256
import json
import struct

MODULE = 'niotid-chunk-fields-20261124'
ADDITIONS = f'decomp/experiments/{MODULE}/additions.json'
REPORT = f'decomp/experiments/{MODULE}/proof.json'
TAG = 'niotid_fields_proof'
KEYS = ('source_strings', 'source_typed_fields', 'source_operand_fields')


def digest(data):
    return sha256(data).hexdigest()


def row_hash(row):
    return digest(json.dumps(row, sort_keys=True, separators=(',', ':')).encode())


def text_bytes(field):
    return field['text'].encode('latin-1')


def payload(field):
    kind = field['type']
    if kind == 'PAnsiChar':
        return text_bytes(field) + b'\0'
    if kind == 'AnsiString':
        raw = text_bytes(field)
        return struct.pack('<iI', -1, len(raw)) + raw + b'\0'
    if kind == 'ShortString':
        raw = text_bytes(field)
        return bytes([len(raw)]) + raw
    if kind == 'ByteCharSet':
        result = bytearray(32)
        for low, high in field['ranges']:
            for value in range(low, high):
                result[value // 8] |= 1 << (value % 8)
        return bytes(result)
    raise ValueError('Unsupported field type ' + kind)


def strip(row, entry):
    before = {k: v for k, v in row.items() if k != TAG}
    for key in KEYS:
        added = entry['added'].get(key, [])
        if not added:
            continue
        kept = [f for f in before.get(key, []) if f not in added]
        if len(kept) + len(added) != len(before.get(key, [])):
            raise ValueError('Added fields missing from the composed row')
        if kept:
            before[key] = kept
        else:
            del before[key]
    return before


def prior_manifest(read, manifest):
    entries = {e['file_offset']: e for e in json.loads(read(ADDITIONS))['chunks']}
    rows, seen = [], set()
    for row in manifest['chunks']:
        if row.get(TAG) == MODULE:
            entry = entries[row['file_offset']]
            before = strip(row, entry)
            if row_hash(before) != entry['prior_row_sha256']:
                raise ValueError('Changed predecessor chunk row')
            seen.add(row['file_offset'])
            rows.append(before)
        else:
            rows.append(row)
    if seen != set(entries):
        raise ValueError('Missing composed chunk rows')
    return dict(manifest, chunks=rows)


def owners(read, manifest, blob):
    proof = json.loads(read(REPORT))
    if proof['module'] != MODULE or digest(blob) != proof['image_sha256']:
        raise ValueError('Different image')
    if digest(read(ADDITIONS)) != proof['additions_sha256']:
        raise ValueError('Different additions')
    entries = {e['file_offset']: e for e in json.loads(read(ADDITIONS))['chunks']}
    active = {r['file_offset']: r for r in manifest['chunks'] if r.get(TAG) == MODULE}
    if set(active) != set(entries):
        raise ValueError('Composed rows differ from the additions')
    output = []
    for start, entry in sorted(entries.items()):
        row = active[start]
        for key in KEYS:
            for field in entry['added'].get(key, []):
                if field not in row.get(key, []):
                    raise ValueError('Field not installed')
                data = payload(field)
                if len(data) != field['size']:
                    raise ValueError('Field size')
                at = start + field['offset']
                if blob[at:at + len(data)] != data:
                    raise ValueError('Native bytes differ from the source field')
                output.append(dict(kind='source_owned_data', va=row['va'] + field['offset'], file_offset=at,
                                   size=len(data), symbol=f"{key}:{field['type']}:{field['text'] if 'text' in field else 'set'}",
                                   source=entry['evidence'], route='mixed build', evidence=REPORT))
    spans = sorted((r['file_offset'], r['file_offset'] + r['size']) for r in output)
    if any(a[1] > b[0] for a, b in zip(spans, spans[1:])):
        raise ValueError('Overlapping composed fields')
    if sum(r['size'] for r in output) != proof['physical_bytes']:
        raise ValueError('Owned byte count')
    return output
