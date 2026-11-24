"""Ownership of Delphi linker alignment fill emitted by the mixed build.

`additions.json` lists, per chunk row, the hash of the row before composition and the
`source_alignment_fill` rows added to it. `prior_manifest` removes them again, so the
earlier producers keep checking their own rows by hash. `owners` claims each fill
after re-checking the rule independently of the builder: the gap lies between two
source-built items, ends on a four-byte boundary, its kind matches the following
item, and the native image holds exactly the rule's bytes.

`historic_reader` gives the earlier adapters the router `decomp/decomp.py` without the
two lines that put `alignment_fill_install` on top of the zlib chain; the result must
hash to the router pinned by those proofs.
"""
from hashlib import sha256
import json

MODULE = 'linker-alignment-fill-20261125'
BASE = f'decomp/experiments/{MODULE}/'
ADDITIONS = BASE + 'additions.json'
REPORT = BASE + 'proof.json'
INSTALLER = 'decomp/toolchain/c3/alignment_fill_install.py'
ROUTER = 'decomp/decomp.py'
ROUTER_LINES = (b"            # Delphi linker alignment fill on top of the zlib chain (delegates everything else).\n"
                b"            from alignment_fill_install import mixed_main as build_mixed\n")
TAG = 'alignment_fill_proof'
KEY = 'source_alignment_fill'
CODE_PADDING = (b'', b'\x90', b'\x8b\xc0', b'\x8d\x40\x00')
STRING_KEYS = ('source_strings', 'source_typed_fields', 'source_operand_fields')
STRING_TYPES = ('AnsiString', 'PAnsiChar', 'ShortString')


def require(test, message):
    if not test:
        raise ValueError(message)


def digest(data):
    return sha256(data).hexdigest()


def row_hash(row):
    return digest(json.dumps(row, sort_keys=True, separators=(',', ':')).encode())


def fill_bytes(row):
    require(type(row['size']) is int and 1 <= row['size'] <= 3, 'Alignment fill size')
    require(row['fill'] in ('code', 'zero'), 'Alignment fill kind')
    return CODE_PADDING[row['size']] if row['fill'] == 'code' else bytes(row['size'])


def historic_reader(read):
    proof = json.loads(read(REPORT))
    current = read(ROUTER)
    require(digest(current) == proof['router_sha256'], 'Different router')
    require(current.replace(b'\r\n', b'\n').count(ROUTER_LINES) == 1, 'Router without the alignment fill entry')
    old = current.replace(b'\r\n', b'\n').replace(ROUTER_LINES, b'')
    require(digest(old) == proof['previous_router_sha256'], 'Different previous router')
    return lambda path: old if path == ROUTER else read(path)


def prior_manifest(read, manifest):
    entries = {e['file_offset']: e for e in json.loads(read(ADDITIONS))['chunks']}
    rows, seen = [], set()
    for row in manifest['chunks']:
        if row.get(TAG) == MODULE:
            entry = entries[row['file_offset']]
            require(row.get(KEY) == entry['fills'], 'Composed fill rows differ from the additions')
            before = {k: v for k, v in row.items() if k not in (TAG, KEY)}
            require(row_hash(before) == entry['prior_row_sha256'], 'Changed predecessor chunk row')
            seen.add(row['file_offset'])
            rows.append(before)
        else:
            require(KEY not in row, 'Alignment fill outside the composed rows')
            rows.append(row)
    require(seen == set(entries), 'Missing composed chunk rows')
    return dict(manifest, chunks=rows)


def items(manifest):
    found = []
    for layer in (manifest.get('pascal'), *manifest.get('pascal_layers', ())):
        if layer:
            found.extend((r['file_offset'], r['file_offset'] + r['size'], 'code') for r in layer['functions'])
    for chunk in manifest['chunks']:
        for key in STRING_KEYS:
            for field in chunk.get(key, ()):
                if field.get('type') in STRING_TYPES:
                    start = chunk['file_offset'] + field['offset']
                    found.append((start, start + field['size'], 'string'))
    return sorted(found)


def owners(read, manifest, blob):
    proof = json.loads(read(REPORT))
    require(proof['module'] == MODULE and digest(blob) == proof['image_sha256'], 'Different image')
    require(digest(read(ADDITIONS)) == proof['additions_sha256'], 'Different additions')
    require(digest(read(INSTALLER)) == proof['installer_sha256'], 'Different alignment fill installer')
    entries = {e['file_offset']: e for e in json.loads(read(ADDITIONS))['chunks']}
    active = {r['file_offset']: r for r in manifest['chunks'] if r.get(TAG) == MODULE}
    require(set(active) == set(entries), 'Composed rows differ from the additions')
    found = items(manifest)
    ends = {e for _, e, _ in found}
    begins = {s: k for s, _, k in found}
    output = []
    for start, entry in sorted(entries.items()):
        row = active[start]
        require(row.get('source_strings'), 'Fill outside a checked opaque emission route')
        for fill in entry['fills']:
            data = fill_bytes(fill)
            at = start + fill['offset']
            require(0 <= fill['offset'] and fill['offset'] + len(data) <= row['size'], 'Fill outside its chunk')
            require((row['va'] + fill['offset'] + len(data)) % 4 == 0, 'Fill does not reach a four-byte boundary')
            require(at in ends and at + len(data) in begins, 'Fill is not between two source-built items')
            require((begins[at + len(data)] == 'code') == (fill['fill'] == 'code'), 'Fill kind differs from the next item')
            require(blob[at:at + len(data)] == data, 'Native bytes differ from the alignment rule')
            output.append(dict(kind='source_owned_data', va=row['va'] + fill['offset'], file_offset=at, size=len(data),
                               symbol=f"Delphi alignment fill before {begins[at + len(data)]} at {row['va'] + fill['offset'] + len(data):#x}",
                               source=INSTALLER, route='mixed build', evidence=REPORT))
    spans = sorted((r['file_offset'], r['file_offset'] + r['size']) for r in output)
    require(all(a[1] <= b[0] for a, b in zip(spans, spans[1:])), 'Overlapping alignment fills')
    require(sum(r['size'] for r in output) == proof['physical_bytes'], 'Owned byte count')
    return output
