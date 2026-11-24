"""Ownership of game enumeration type information built from Pascal declarations.

`prior_manifest` removes the `source_enum_typeinfo` rows and restores the chunk rows of the
earlier producers (checked by hash). `owners` re-encodes each declaration with the installer's
Delphi 7 encoder, requires the declaration to be present in units/<Unit>.pas, and compares the
bytes with the native image.
"""
from hashlib import sha256
import importlib.util
import json
from pathlib import Path

MODULE = 'enum-typeinfo-20261125'
BASE = f'decomp/experiments/{MODULE}/'
ADDITIONS = BASE + 'additions.json'
REPORT = BASE + 'proof.json'
INSTALLER = 'decomp/toolchain/c3/alignment_fill_install.py'
TAG = 'enum_typeinfo_proof'
KEY = 'source_enum_typeinfo'
ROOT = Path(__file__).resolve().parents[3]


def require(test, message):
    if not test:
        raise ValueError(message)


def digest(data):
    return sha256(data).hexdigest()


def row_hash(row):
    return digest(json.dumps(row, sort_keys=True, separators=(',', ':')).encode())


def encoder(read):
    """Load only the encoder functions of the installer (no build chain imports)."""
    import re
    import struct
    text = read(INSTALLER).decode('ascii')
    start = text.index("ENUM_KEY = 'source_enum_typeinfo'")
    end = text.index('def owners(manifest):')
    namespace = dict(re=re, struct=struct)
    exec(compile(text[start:end], INSTALLER, 'exec'), namespace)
    return namespace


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
            require(KEY not in row, 'Type information outside the composed rows')
            rows.append(row)
    require(seen == set(entries), 'Missing composed chunk rows')
    return dict(manifest, chunks=rows)


def owners(read, manifest, blob):
    proof = json.loads(read(REPORT))
    require(proof['module'] == MODULE and digest(blob) == proof['image_sha256'], 'Different image')
    require(digest(read(ADDITIONS)) == proof['additions_sha256'], 'Different additions')
    require(digest(read(INSTALLER)) == proof['installer_sha256'], 'Different installer')
    encode = encoder(read)['enum_typeinfo']
    entries = {e['file_offset']: e for e in json.loads(read(ADDITIONS))['chunks']}
    active = {r['file_offset']: r for r in manifest['chunks'] if r.get(TAG) == MODULE}
    require(set(active) == set(entries), 'Composed rows differ from the additions')
    units = {}
    output = []
    for start, entry in sorted(entries.items()):
        row = active[start]
        require(row.get('source_strings'), 'Type information outside a checked opaque emission route')
        for item in entry['rows']:
            if item['unit'] not in units:
                units[item['unit']] = read(BASE + f"units/{item['unit']}.pas").decode('ascii')
            require(f"  {item['decl']};\n" in units[item['unit']].replace('\r\n', '\n'), 'Declaration missing from its unit')
            data = encode(item)
            at = start + item['offset']
            require(item['va'] == row['va'] + item['offset'], 'Type information address')
            require(blob[at:at + len(data)] == data, 'Native bytes differ from the declaration')
            output.append(dict(kind='source_owned_data', va=item['va'], file_offset=at, size=len(data),
                               symbol=f"{item['unit']}.{item['decl'].split(' =')[0]} type information",
                               source=BASE + f"units/{item['unit']}.pas", route='mixed build', evidence=REPORT))
    require(sum(r['size'] for r in output) == proof['physical_bytes'], 'Owned byte count')
    return output
