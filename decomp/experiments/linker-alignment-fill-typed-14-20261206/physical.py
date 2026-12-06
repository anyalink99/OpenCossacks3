"""Ownership of the alignment fill before type-information records (declared struct neighbours, checked by verify.py --inventory).

`prior_manifest` removes this batch's rows from `source_alignment_fill` and restores the
chunk rows of the first batch (checked by hash). `owners` re-applies the fill rule from the
declared following item and checks the native bytes. verify.py checks every declared
neighbour against the physical inventory.
"""
from hashlib import sha256
import json

MODULE = 'linker-alignment-fill-typed-14-20261206'
BASE = f'decomp/experiments/{MODULE}/'
ADDITIONS = BASE + 'additions.json'
REPORT = BASE + 'proof.json'
INSTALLER = 'decomp/toolchain/c3/alignment_fill_install.py'
TAG = 'alignment_fill_typed14_proof'
KEY = 'source_alignment_fill'
CODE_PADDING = (b'', b'\x90', b'\x8b\xc0', b'\x8d\x40\x00')
KINDS = ('code', 'string', 'struct')


def require(test, message):
    if not test:
        raise ValueError(message)


def digest(data):
    return sha256(data).hexdigest()


def row_hash(row):
    return digest(json.dumps(row, sort_keys=True, separators=(',', ':')).encode())


def prior_manifest(read, manifest):
    entries = {e['file_offset']: e for e in json.loads(read(ADDITIONS))['chunks']}
    rows, seen = [], set()
    for row in manifest['chunks']:
        if row.get(TAG) == MODULE:
            entry = entries[row['file_offset']]
            before = {k: v for k, v in row.items() if k != TAG}
            kept = [f for f in row[KEY] if f not in entry['fills']]
            require(len(kept) + len(entry['fills']) == len(row[KEY]), 'Added fills missing from the row')
            if kept:
                before[KEY] = kept
            else:
                del before[KEY]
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
    require(digest(read(INSTALLER)) == proof['installer_sha256'], 'Different alignment fill installer')
    entries = {e['file_offset']: e for e in json.loads(read(ADDITIONS))['chunks']}
    active = {r['file_offset']: r for r in manifest['chunks'] if r.get(TAG) == MODULE}
    require(set(active) == set(entries), 'Composed rows differ from the additions')
    output = []
    for start, entry in sorted(entries.items()):
        row = active[start]
        require(row.get('source_strings'), 'Fill outside a checked opaque emission route')
        for fill in entry['fills']:
            require(fill in row[KEY], 'Fill not installed')
            size = fill['size']
            require(type(size) is int and 1 <= size <= 3, 'Fill size')
            require(fill['prev'] in KINDS and fill['next'] in KINDS, 'Declared neighbours')
            require(fill['next'] == 'struct' and fill['fill'] == 'code', 'This batch declares type-information records only')
            expected = 'zero' if fill['next'] == 'string' else 'code'
            require(fill['fill'] == expected, 'Fill kind differs from the rule')
            data = bytes(size) if expected == 'zero' else CODE_PADDING[size]
            at = start + fill['offset']
            require((row['va'] + fill['offset'] + size) % 4 == 0, 'Fill does not reach a four-byte boundary')
            require(blob[at:at + size] == data, 'Native bytes differ from the alignment rule')
            output.append(dict(kind='source_owned_data', va=row['va'] + fill['offset'], file_offset=at, size=size,
                               symbol=f"Delphi alignment fill between {fill['prev']} and type information ({fill['next']})",
                               source=INSTALLER, route='mixed build', evidence=REPORT))
    require(sum(r['size'] for r in output) == proof['physical_bytes'], 'Owned byte count')
    return output
