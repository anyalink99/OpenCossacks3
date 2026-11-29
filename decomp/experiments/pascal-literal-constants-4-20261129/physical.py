"""Ownership of read-only literal objects attested by accepted round proofs (fourth literal batch).

`prior_manifest` removes exactly this batch's rows from `source_attested_literals` (batch-3 rows of the same chunk
stay) and its tag, and checks each predecessor chunk row by hash. `owners` re-checks every literal: the attesting
proof.json is an accepted experiment with the recorded SHA-256 and lists the literal (spans.py fixes its extent and
checks the recorded bytes or hash); an installed ledger body reads it through a link-proof patch with that native
target; the encoded value equals the native bytes at the row's place.
"""
import importlib.util
import json
from pathlib import Path
import struct

MODULE = 'pascal-literal-constants-4-20261129'
BASE = f'decomp/experiments/{MODULE}/'
ADDITIONS = BASE + 'additions.json'
REPORT = BASE + 'proof.json'
TAG = 'attested_literals4_proof'
KEY = 'source_attested_literals'
_spec = importlib.util.spec_from_file_location('_lit4_spans', Path(__file__).resolve().with_name('spans.py'))
spans = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(spans)
digest = spans.digest


def require(test, message):
    if not test:
        raise ValueError(message)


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
            mine = entry['rows']
            require(all(r in row.get(KEY, ()) for r in mine), 'Composed rows differ from the additions')
            before = {k: v for k, v in row.items() if k != TAG}
            rest = [r for r in row[KEY] if r not in mine]
            if rest:
                before[KEY] = rest
            else:
                before.pop(KEY)
            require(row_hash(before) == entry['prior_row_sha256'], 'Changed predecessor chunk row')
            seen.add(row['file_offset'])
            rows.append(before)
        else:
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
    sections = manifest['sections']

    def read_at(va, size):
        place = [s['raw_offset'] + va - s['va'] for s in sections
                 if s['executable'] and s['va'] <= va and va + size <= s['va'] + s['virtual_size']]
        return blob[place[0]:place[0] + size] if len(place) == 1 else None

    cache = {}

    def records(path, expected, kind):
        if (path, kind) not in cache:
            require(path in experiments, 'Attesting proof is not an accepted experiment')
            raw = read(path)
            require(digest(raw) == expected, 'Attesting proof changed')
            cache[path, kind] = [r for r in json.loads(raw).get(kind) or () if isinstance(r, dict)]
        return cache[path, kind]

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
            hits = [spans.extent(att['list'], r, read_at) for r in records(att['proof'], att['proof_sha256'], att['list'])
                    if r.get('native_va') == item['target']]
            require(any(h and h[0] == item['va'] and h[1] == len(data) and h[2] == data for h in hits),
                    'Literal not attested by its proof')
            owner, offset = item['binding']
            require(owner in ledger and owner in bodies, 'Literal bound to a body outside the ledger')
            patch, = [p for p in bodies[owner]['link_proof']['patches'] if p['offset'] == offset]
            require(patch['native_target'] == item['target'] and not patch.get('relative'), 'Reading patch differs')
            at = start + item['offset']
            require(item['va'] == row['va'] + item['offset'] and blob[at:at + len(data)] == data, 'Native literal differs')
            output.append(dict(kind='source_owned_data', va=item['va'], file_offset=at, size=len(data),
                               symbol=f"literal {att['list']} read by Pascal {owner:#x}+{offset}",
                               source=bodies[owner].get('source', 'pascal'), route='mixed build', evidence=att['proof']))
    spans_ = sorted((r['file_offset'], r['file_offset'] + r['size']) for r in output)
    require(all(a[1] <= b[0] for a, b in zip(spans_, spans_[1:])), 'Overlapping attested literals')
    require(sum(r['size'] for r in output) == proof['physical_bytes'], 'Owned byte count')
    return output
