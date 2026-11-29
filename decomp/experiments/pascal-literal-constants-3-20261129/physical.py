"""Ownership of read-only literals that an accepted round's fresh-compile proof attests (third literal batch).

`prior_manifest` removes this batch's `source_attested_literals` rows and tag (each predecessor chunk row checked by
hash). `owners` re-checks every literal: its attesting proof.json is an accepted experiment with the recorded SHA-256
and lists the literal (native address, width, native bytes or their SHA-256) in float_bindings/tconst_bindings; an
installed ledger body reads it through a `literal_read` patch with that native target; the encoded value is the
attested bytes and the native image holds them at the row's place.
"""
from hashlib import sha256
import json
import struct

MODULE = 'pascal-literal-constants-3-20261129'
BASE = f'decomp/experiments/{MODULE}/'
ADDITIONS = BASE + 'additions.json'
REPORT = BASE + 'proof.json'
TAG = 'attested_literals3_proof'
KEY = 'source_attested_literals'
KINDS = {'float_bindings': ('size', 'sha256'), 'tconst_bindings': ('width', 'native_bytes')}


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
            require(KEY not in row, 'Attested literal outside the composed rows')
            rows.append(row)
    require(seen == set(entries), 'Missing composed chunk rows')
    return dict(manifest, chunks=rows)


def owners(read, manifest, blob):
    proof = json.loads(read(REPORT))
    require(proof['module'] == MODULE and digest(blob) == proof['image_sha256'], 'Different image')
    require(digest(read(ADDITIONS)) == proof['additions_sha256'], 'Different additions')
    ledger_doc = json.loads(read('recovery/accepted.json'))
    ledger = {r['va'] for r in ledger_doc['functions']}
    experiments = {p.replace('\\', '/') for p in ledger_doc['experiments']}
    bodies = {}
    for layer in (manifest['pascal'], *manifest['pascal_layers']):
        for body in layer['functions']:
            bodies[body['va']] = body
    attest_cache = {}

    def attestation(path, expected):
        if path not in attest_cache:
            require(path in experiments, 'Attesting proof is not an accepted experiment')
            raw = read(path)
            require(digest(raw) == expected, 'Attesting proof changed')
            doc = json.loads(raw)
            table = {}
            for kind, (width_key, value_key) in KINDS.items():
                for b in doc.get(kind) or ():
                    table.setdefault((kind, b['native_va']), []).append((b[width_key], b[value_key], value_key))
            attest_cache[path] = table
        return attest_cache[path]

    entries = {e['file_offset']: e for e in json.loads(read(ADDITIONS))['chunks']}
    active = {r['file_offset']: r for r in manifest['chunks'] if r.get(TAG) == MODULE}
    require(set(active) == set(entries), 'Composed rows differ from the additions')
    output = []
    for start, entry in sorted(entries.items()):
        row = active[start]
        require(row.get('source_strings'), 'Literal outside a checked opaque emission route')
        for item in entry['rows']:
            data = literal_bytes(item)
            att = item['attestation']
            table = attestation(att['proof'], att['proof_sha256'])
            listed = table.get((att['list'], item['va']), ())
            require(any(w == len(data) and (digest(data) if k == 'sha256' else data.hex()) == v for w, v, k in listed),
                    'Literal not attested by its proof')
            owner, offset = item['binding']
            require(owner in ledger and owner in bodies, 'Literal bound to a body outside the ledger')
            patch, = [p for p in bodies[owner]['link_proof']['patches'] if p['offset'] == offset]
            require(patch.get('literal_read') and patch['native_target'] == item['va'], 'Reading patch differs')
            at = start + item['offset']
            require(item['va'] == row['va'] + item['offset'] and blob[at:at + len(data)] == data, 'Native literal differs')
            output.append(dict(kind='source_owned_data', va=item['va'], file_offset=at, size=len(data),
                               symbol=f"literal {item['type']} {item['value']} read by Pascal {owner:#x}+{offset}",
                               source=bodies[owner].get('source', 'pascal'), route='mixed build', evidence=att['proof']))
    spans = sorted((r['file_offset'], r['file_offset'] + r['size']) for r in output)
    require(all(a[1] <= b[0] for a, b in zip(spans, spans[1:])), 'Overlapping attested literals')
    require(sum(r['size'] for r in output) == proof['physical_bytes'], 'Owned byte count')
    return output
