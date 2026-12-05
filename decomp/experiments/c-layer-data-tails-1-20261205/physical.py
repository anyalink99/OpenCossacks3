"""Physical inventory adapter: unowned bytes of the compiled DATA segment of accepted recovered_c layers
(c-layer-data-tails-1-20261205).

The accepted C layers c-zlib104-core-20261124 (zlib 1.0.4, Borland C++ 5.0) and c-jpeg6b-core-20261123 (IJG 6b,
Borland C++ 5.6) compile their whole _DATA segment from the recovered C sources and replay its fixups at the native
bases; their proofs compare that segment with the native image byte for byte, but install only _TEXT rows because
source data adapters already owned most of the data. This batch owns the remaining unowned bytes of those compiled
segments (alignment padding between C objects and C static objects such as zlib's static_tree_desc records).

`verify.py` compiles both layers afresh from the manifest's layer settings and requires: whole _DATA == native, every
absolute fixup of the segment == a native HIGHLOW relocation (and no other relocation inside it), every selected gap's
bytes == the compiled bytes recorded in selection.json. `chunks` regenerates each row's NASM text from selection.json
(the compiled bytes); `prior_manifest` removes exactly this batch's rows (prefix `c_layer_data_tails_01/`); `owners`
re-checks the pins (C sources, compilers' layer settings digests, tools), every installed row against its regenerated
assembly and the image, and yields one source-owned interval per gap.
"""
from hashlib import sha256
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.relative_to(ROOT).as_posix() + '/'
REC = 'decomp/recovered/'
PREFIX = 'c_layer_data_tails_01/'
LAYERS = ('c-zlib104-core-20261124', 'c-jpeg6b-core-20261123')


def digest(blob):
    return sha256(blob).hexdigest()


def require(test, message):
    if not test:
        raise ValueError(message)


def pins(reader):
    pinned = json.loads(reader(EXP + 'inputs-sha256.json'))
    for path, expected in pinned.items():
        require(digest(reader(path)) == expected, 'Changed pinned input: ' + path)


def layer_digest(layer):
    """Digest of a C layer's compile settings (everything but its rows and claim text)."""
    keep = {k: v for k, v in layer.items() if k not in ('functions', 'claim')}
    return digest(json.dumps(keep, sort_keys=True, separators=(',', ':')).encode())


def layers(manifest):
    found = {l['module']: l for l in manifest['pascal_layers'] if l.get('module') in LAYERS}
    require(sorted(found) == sorted(LAYERS) and all(l.get('origin') == 'recovered_c' for l in found.values()),
            'Missing accepted C layer')
    return found


def chunks(reader, manifest):
    """[(row, assembly, [(file offset, symbol, bytes)])] in file order, from selection.json (compiled C bytes)."""
    section = [s for s in manifest['sections'] if s['name'] == 'DATA'][0]
    delta = section['va'] - section['raw_offset']
    found = layers(manifest)
    out = []
    for g in json.loads(reader(EXP + 'selection.json')):
        layer = found[g['layer']]
        base, size = layer['bases']['_DATA'], layer['sizes']['_DATA']
        off, n, va = g['file_offset'], g['size'], g['va']
        payload = bytes.fromhex(g['hex'])
        require(va == off + delta and len(payload) == n and base <= va and va + n <= base + size,
                'C data gap outside its layer segment')
        symbol = '%s %s _DATA+0x%x@%08x' % (g['layer'], g['object'], g['object_offset'], va)
        assembly = ('bits 32\n; compiled _DATA bytes of %s (object %s.c, offset 0x%x; relocated fields %s)\n'
                    '    db %s\n' % (g['layer'], g['object'], g['object_offset'],
                                     ','.join('%08x' % f for f in g['absolute']) or 'none',
                                     ', '.join('0x%02x' % b for b in payload))).encode('ascii')
        chunk = dict(source='%s%08x.asm' % (PREFIX, va), va=va, file_offset=off, size=n,
                     source_sha256=digest(assembly), baseline_sha256=digest(payload), instructions=0,
                     reassembled_instructions=0, reassembled_bytes=0, opaque_instruction_bytes=0, fallbacks=[])
        out.append((chunk, assembly, [(off, symbol, payload)]))
    return sorted(out, key=lambda x: x[0]['file_offset'])


def mine(manifest):
    return [r for r in manifest['chunks'] if r['source'].startswith(PREFIX)]


def prior_manifest(read, manifest):
    proof = json.loads(read(EXP + 'proof.json'))
    require(mine(manifest) == proof['intervals'], 'Different c-layer-data-tails chunk rows')
    return dict(manifest, chunks=[r for r in manifest['chunks'] if not r['source'].startswith(PREFIX)])


def owners(read, manifest, blob):
    pins(read)
    proof = json.loads(read(EXP + 'proof.json'))
    require(digest(blob) == proof['native_sha256'], 'Wrong c-layer-data-tails proof image')
    found = layers(manifest)
    require({k: layer_digest(v) for k, v in found.items()} == proof['layer_settings_sha256'],
            'Changed C layer settings')
    generated = chunks(read, manifest)
    require([row for row, _, _ in generated] == mine(manifest) == proof['intervals'], 'Different c-layer-data-tails chunk rows')
    result = []
    for row, assembly, fields in generated:
        require(read(REC + row['source']) == assembly, 'Changed c-layer-data-tails assembly ' + row['source'])
        for off, symbol, payload in fields:
            require(blob[off:off + len(payload)] == payload, 'Different compiled C data ' + symbol)
            result.append(dict(kind='source_owned_data', file_offset=off, size=len(payload),
                               va=row['va'], symbol=symbol, source=REC + row['source'],
                               route='mixed build', evidence=EXP + 'proof.json'))
    require(sum(r['size'] for r in result) == proof['physical_bytes'], 'Different c-layer-data-tails total')
    return result
