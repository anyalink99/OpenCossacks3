"""Physical inventory adapter: DATA fields emitted as new fixed-address chunk rows from compiled values (IG25).

initialized-globals-35-20261208 (versioned copy of compiled-data-values-20261130's adapter, own prefix
`initialized_globals_35_01/`); the owner records of `object`/`class` placements, of `cell` pairings (DATA7 Q1) and of
`owned` placements (IG25, Q-MAP2-1) are evidence proofs pinned in inputs-sha256.json.

`chunks` regenerates the assembly of every row from selection.json and placements.json alone (data.encode);
`prior_manifest` removes exactly this batch's rows (`compiled_data_values_30/`, equal to the proof's intervals);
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
PREFIX = 'initialized_globals_35_01/'


def _load(name):
    spec = spec_from_file_location('initialized_globals9_' + name, HERE / (name + '.py'))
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
        if value['via'][0] == 'owned':  # IG25 (Q-MAP2-1): pointee owner of an owned-pointee indirection cell
            require(value['via'][5][3] in pinned, 'Pointee owner evidence not pinned: ' + key)
    for key, value in json.loads(reader(EXP + 'pairings.json')).items():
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


def prior_manifest(read, manifest):
    proof = json.loads(read(EXP + 'proof.json'))
    require(mine(manifest) == proof['intervals'], 'Different initialized-globals-35 DATA chunk rows')
    return dict(manifest, chunks=[r for r in manifest['chunks'] if not r['source'].startswith(PREFIX)])


def owners(read, manifest, blob):
    pins(read)
    proof = json.loads(read(EXP + 'proof.json'))
    require(digest(blob) == proof['native_sha256'], 'Wrong initialized-globals-35 DATA proof image')
    generated = chunks(read, manifest)
    require([row for row, _, _ in generated] == mine(manifest) == proof['intervals'], 'Different initialized-globals-35 DATA chunk rows')
    routes = route_producers(read, manifest)
    result = []
    for row, assembly, fields in generated:
        require(read(REC + row['source']) == assembly, 'Changed initialized-globals-35 DATA assembly ' + row['source'])
        require(not any(x < row['va'] + row['size'] and row['va'] < x + n for x, n, _ in routes),
                'Initialized-globals-13 DATA row over a build-route producer: ' + row['source'])
        for off, symbol, payload in fields:
            require(blob[off:off + len(payload)] == payload, 'Different initialized-globals-35 DATA field ' + symbol)
            result.append(dict(kind='source_owned_data', file_offset=off, size=len(payload),
                               va=row['va'] + off - row['file_offset'], symbol=symbol, source=REC + row['source'],
                               route='mixed build', evidence=EXP + 'proof.json'))
    require(sum(r['size'] for r in result) == proof['physical_bytes'], 'Different initialized-globals-35 DATA total')
    return result
