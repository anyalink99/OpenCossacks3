"""Ownership of the initialized DATA globals installed from InitializedGlobals16.pas (inventory adapter, batch 6).

`prior_manifest` removes exactly this batch's chunk rows (`initialized_globals_16_01/globals_*`, equal to the proof's
intervals). `owners` re-checks the frozen proof against the image and its pinned inputs, every installed
row against its assembly and the image bytes, and yields one source-owned interval per declared object
(`InitializedGlobals16.G<VA>`, contiguous inside its chunk).
"""
import hashlib
import json

MODULE = 'initialized-globals-16-20261205'
BASE = f'decomp/experiments/{MODULE}/'
REPORT = BASE + 'proof.json'
PREFIX = 'initialized_globals_16_01/globals_'
REC = 'decomp/recovered/'


def digest(data):
    return hashlib.sha256(data).hexdigest()


def require(test, message):
    if not test:
        raise ValueError(message)


def route_producers(read, manifest):
    """DATA bytes the mixed build produces through routes that are not chunk rows: [(va, size, route)].
    EPSILON2 (decomp/recovered/source-data.json) and ComCtrls.DownMessage, which the build takes from the
    vcl-setdown layer DLL (fixed-map-bindings-127/setdown_data.py) whenever that layer is installed.
    Same rule as compiled-data-values-20261130/physical.py and census.route_producers."""
    import re
    eps = json.loads(read(REC + 'source-data.json'))
    out = [(eps['va'], eps['size'], 'source-data.json')]
    text = read('decomp/experiments/fixed-map-bindings-127/setdown_data.py').decode('latin1')
    module, = re.findall(r"^MODULE = '([^']+)'", text, re.M)
    va, = re.findall(r'^VA = (0x[0-9A-Fa-f]+)', text, re.M)
    size, = re.findall(r'^SIZE = (\d+)', text, re.M)
    if any(layer.get('module') == module for layer in manifest['pascal_layers']):
        out.append((int(va, 16), int(size), 'setdown_data.py ' + module))
    return out


def mine(manifest):
    return [r for r in manifest['chunks'] if r['source'].startswith(PREFIX)]


def prior_manifest(read, manifest):
    proof = json.loads(read(REPORT))
    require(mine(manifest) == proof['intervals'], 'Different initialized-globals-16 chunk rows')
    return dict(manifest, chunks=[r for r in manifest['chunks'] if not r['source'].startswith(PREFIX)])


def owners(read, manifest, blob):
    proof = json.loads(read(REPORT))
    require(proof['module'] == MODULE and digest(blob) == proof['image_sha256'], 'Different image')
    for path, expected in proof['inputs'].items():
        require(digest(read(path)) == expected, 'Changed input ' + path)
    rows = mine(manifest)
    require(rows == proof['intervals'], 'Different initialized-globals-16 chunk rows')
    routes = route_producers(read, manifest)
    for r in rows:
        require(not any(x < r['va'] + r['size'] and r['va'] < x + n for x, n, _ in routes),
                'Initialized-globals-16 row over a build-route producer: ' + r['source'])
    objects = iter(sorted(proof['objects_list'], key=lambda o: o['va']))
    result = []
    for r in rows:
        a, b, va = r['file_offset'], r['file_offset'] + r['size'], r['va']
        require(digest(blob[a:b]) == r['baseline_sha256'] and digest(read(REC + r['source'])) == r['source_sha256'],
                'Changed initialized-globals-16 range ' + r['source'])
        while a < b:
            o = next(objects)
            require(o['va'] == va and 0 < o['size'] <= b - a, 'Different declared extent at %08X' % va)
            result.append(dict(kind='source_owned_data', va=va, file_offset=a, size=o['size'],
                               symbol='InitializedGlobals16.' + o['name'], source=proof['unit'],
                               route='mixed build', evidence=REPORT))
            a += o['size']
            va += o['size']
    require(next(objects, None) is None and sum(x['size'] for x in result) == proof['physical_bytes'],
            'Different initialized-globals-16 total')
    return result
