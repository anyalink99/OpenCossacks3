"""Ownership of the initialized DATA globals installed from InitializedGlobals32.pas (inventory adapter, batch 2).

`prior_manifest` removes exactly this batch's chunk rows (`initialized_globals_32_33/globals_*`, equal to the proof's
intervals). `owners` re-checks the frozen proof against the image and its pinned inputs, every installed
row against its assembly and the image bytes, and yields one source-owned interval per declared object
(`InitializedGlobals32.G<VA>`, contiguous inside its chunk).
"""
import hashlib
import json

MODULE = 'initialized-globals-32-20261208'
BASE = f'decomp/experiments/{MODULE}/'
REPORT = BASE + 'proof.json'
PREFIX = 'initialized_globals_32_33/globals_'
REC = 'decomp/recovered/'


def digest(data):
    return hashlib.sha256(data).hexdigest()


def require(test, message):
    if not test:
        raise ValueError(message)


def mine(manifest):
    return [r for r in manifest['chunks'] if r['source'].startswith(PREFIX)]


def prior_manifest(read, manifest):
    proof = json.loads(read(REPORT))
    require(mine(manifest) == proof['intervals'], 'Different initialized-globals-2 chunk rows')
    return dict(manifest, chunks=[r for r in manifest['chunks'] if not r['source'].startswith(PREFIX)])


def owners(read, manifest, blob):
    proof = json.loads(read(REPORT))
    require(proof['module'] == MODULE and digest(blob) == proof['image_sha256'], 'Different image')
    for path, expected in proof['inputs'].items():
        require(digest(read(path)) == expected, 'Changed input ' + path)
    rows = mine(manifest)
    require(rows == proof['intervals'], 'Different initialized-globals-2 chunk rows')
    objects = iter(sorted(proof['objects_list'], key=lambda o: o['va']))
    result = []
    for r in rows:
        a, b, va = r['file_offset'], r['file_offset'] + r['size'], r['va']
        require(digest(blob[a:b]) == r['baseline_sha256'] and digest(read(REC + r['source'])) == r['source_sha256'],
                'Changed initialized-globals-2 range ' + r['source'])
        while a < b:
            o = next(objects)
            require(o['va'] == va and 0 < o['size'] <= b - a, 'Different declared extent at %08X' % va)
            result.append(dict(kind='source_owned_data', va=va, file_offset=a, size=o['size'],
                               symbol='InitializedGlobals32.' + o['name'], source=proof['unit'],
                               route='mixed build', evidence=REPORT))
            a += o['size']
            va += o['size']
    require(next(objects, None) is None and sum(x['size'] for x in result) == proof['physical_bytes'],
            'Different initialized-globals-2 total')
    return result
