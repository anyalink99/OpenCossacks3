"""Physical inventory adapter: a versioned data revision (initialized-globals-revision-1-20261207).

IG26's adapter (initialized-globals-26-20261205, IG25 code, own prefix `initialized_globals_rev_01/`) plus one versioned
addition, the supersession of a misdeclared frozen data owner (DATA14W, coordinator order 2026-12-07): superseded.json
names chunk rows of earlier batches (with their manifest index) and the owner records they produced. A typed constant
that a reader revision declares at its true extent replaces them; the frozen unit and its proof stay unchanged.

`chunks` regenerates the assembly of every row from selection.json and placements.json alone (data.encode);
`without_superseded` removes exactly the superseded rows (each installed exactly once) and gives their indices,
which the install records in proof.json;
`prior_manifest` removes exactly this batch's rows (equal to the proof's intervals) and puts the superseded rows back
at their indices, so the earlier adapters see the manifest they proved; `retain` drops exactly the superseded owner
records from the owners of the earlier adapter that produced them (each found once);
`owners` re-checks the pins, every installed row against its regenerated assembly and the image, and yields one
source-owned interval per field. verify.py proves the fields against a fresh compile of each reader layer.
"""
from hashlib import sha256
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.relative_to(ROOT).as_posix() + '/'
REC = 'decomp/recovered/'
PREFIX = 'initialized_globals_rev_01/'


def _load(name):
    spec = spec_from_file_location('initialized_globals_rev1_' + name, HERE / (name + '.py'))
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


data = _load('data')


def digest(blob):
    return sha256(blob).hexdigest()


def require(test, message):
    if not test:
        raise ValueError(message)


def pins(reader):
    pinned = json.loads(reader(EXP + 'inputs-sha256.json'))
    for path, expected in pinned.items():
        require(digest(reader(path)) == expected, 'Changed pinned input: ' + path)
    for key, value in json.loads(reader(EXP + 'placements.json')).items():
        if value['via'][0] in ('object', 'class'):
            require(value['via'][2][3] in pinned, 'Owner evidence not pinned: ' + key)
    for key, value in json.loads(reader(EXP + 'pairings.json')).items():
        if value['via'][0] == 'owned':  # IG25 (Q-MAP2-1): pointee owner of an owned-pointee indirection cell
            require(value['via'][5][3] in pinned, 'Pointee owner evidence not pinned: ' + key)
        if value['via'][0] in ('cell', 'owned') and value['via'][5]:
            require(value['via'][5][3] in pinned, 'Cell owner evidence not pinned: ' + key)


def chunks(reader, manifest):
    """[(row, assembly, [(file offset, symbol, bytes)])] in file order, from the frozen models only."""
    section = [s for s in manifest['sections'] if s['name'] == 'DATA'][0]
    delta = section['va'] - section['raw_offset']
    place = {k: v['cell'] for k, v in json.loads(reader(EXP + 'placements.json')).items()}
    groups = []
    for off, symbol, role, width, model, layer in json.loads(reader(EXP + 'selection.json')):
        payload, asm = data.encode(model, place, width)
        if not groups or groups[-1][-1][0] + len(groups[-1][-1][2]) != off:
            groups.append([])
        groups[-1].append((off, symbol, payload, asm))
    out = []
    for group in groups:
        start = group[0][0]
        text = ['bits 32'] + ['    %s ; %s' % (asm, symbol) for off, symbol, payload, asm in group]
        assembly = ('\n'.join(text) + '\n').encode('ascii')
        blob = b''.join(payload for _, _, payload, _ in group)
        va = start + delta
        row = dict(source='%s%08x.asm' % (PREFIX, va), va=va, file_offset=start, size=len(blob),
                   source_sha256=digest(assembly), baseline_sha256=digest(blob), instructions=0,
                   reassembled_instructions=0, reassembled_bytes=0, opaque_instruction_bytes=0, fallbacks=[])
        out.append((row, assembly, [(off, symbol, payload) for off, symbol, payload, _ in group]))
    return out


def route_producers(read, manifest):
    """DATA bytes the mixed build produces through routes that are not chunk rows: [(va, size, route)].
    EPSILON2 (decomp/recovered/source-data.json) and ComCtrls.DownMessage, which the build takes from the
    vcl-setdown layer DLL (fixed-map-bindings-127/setdown_data.py, its template check refuses any chunk row
    over it) whenever that layer is installed. Same rule as initialized-globals-20261130/census.py."""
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


def superseded(read):
    return json.loads(read(EXP + 'superseded.json'))


def without_superseded(read, manifest):
    """(manifest without the superseded rows, their indices): each row must occur exactly once."""
    chunks = list(manifest['chunks'])
    found = []
    for row in superseded(read)['rows']:
        at = [i for i, r in enumerate(chunks) if r == row]
        require(len(at) == 1, 'Superseded row not installed once: ' + row['source'])
        found.append(at[0])
    keep = [r for i, r in enumerate(chunks) if i not in found]
    return dict(manifest, chunks=keep), sorted(found)


def prior_manifest(read, manifest):
    """This batch's rows removed and the superseded rows put back at the indices recorded by the install."""
    proof = json.loads(read(EXP + 'proof.json'))
    require(mine(manifest) == proof['intervals'], 'Different initialized-globals-revision-1 DATA chunk rows')
    chunks = [r for r in manifest['chunks'] if not r['source'].startswith(PREFIX)]
    rows = superseded(read)['rows']
    require(len(proof['superseded_indices']) == len(rows), 'Different superseded rows')
    for index, row in sorted(zip(proof['superseded_indices'], rows), key=lambda x: x[0]):
        require(row not in chunks, 'Superseded row still installed: ' + row['source'])
        chunks.insert(index, row)
    return dict(manifest, chunks=chunks)


def retain(read, experiment, items):
    """The earlier adapter's owner records without exactly the superseded ones (each found exactly once)."""
    drop = [o for o in superseded(read)['owners'] if o['experiment'] == experiment]
    keys = [(o['va'], o['size'], o['symbol'], o['evidence']) for o in drop]
    items = list(items)
    out = [x for x in items if (x['va'], x['size'], x['symbol'], x['evidence']) not in keys]
    require(len(items) - len(out) == len(keys) and len(set(keys)) == len(keys),
            'Superseded owners not found exactly once in ' + experiment)
    return out


def owners(read, manifest, blob):
    pins(read)
    proof = json.loads(read(EXP + 'proof.json'))
    require(digest(blob) == proof['native_sha256'], 'Wrong initialized-globals-revision-1 DATA proof image')
    require(not any(e['row'] in manifest['chunks'] for e in superseded(read)['rows']), 'Superseded row installed')
    generated = chunks(read, manifest)
    require([row for row, _, _ in generated] == mine(manifest) == proof['intervals'], 'Different initialized-globals-revision-1 DATA chunk rows')
    routes = route_producers(read, manifest)
    result = []
    for row, assembly, fields in generated:
        require(read(REC + row['source']) == assembly, 'Changed initialized-globals-revision-1 DATA assembly ' + row['source'])
        require(not any(x < row['va'] + row['size'] and row['va'] < x + n for x, n, _ in routes),
                'Initialized-globals-revision-1 DATA row over a build-route producer: ' + row['source'])
        for off, symbol, payload in fields:
            require(blob[off:off + len(payload)] == payload, 'Different initialized-globals-revision-1 DATA field ' + symbol)
            result.append(dict(kind='source_owned_data', file_offset=off, size=len(payload),
                               va=row['va'] + off - row['file_offset'], symbol=symbol, source=REC + row['source'],
                               route='mixed build', evidence=EXP + 'proof.json'))
    require(sum(r['size'] for r in result) == proof['physical_bytes'], 'Different initialized-globals-revision-1 DATA total')
    return result
