"""Physical inventory adapter of linked-resource-descriptors-4-20261208: resourcestring import cells as appended
fixed-address DATA chunk rows (`dd <descriptor>`), placed by linked-resource-descriptors-20261128's append_chunks.py
(SHA-pinned). `prior_manifest` removes exactly this batch's appended rows (the proof's added_chunks); `owners` re-checks
the pins, regenerates every row from selection.json and yields one source-owned interval per cell. The relocation
words of the cells stay with their owners (.reloc families)."""
from hashlib import sha256
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.relative_to(ROOT).as_posix() + '/'
REC = 'decomp/recovered/'
PREFIX = 'resource_import_cells_4/chunk_'


def _load(name, path):
    spec = spec_from_file_location('lrd4_physical_' + name, path)
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


append_chunks = _load('append_chunks', ROOT / 'decomp/experiments/linked-resource-descriptors-20261128/append_chunks.py')


def digest(blob):
    return sha256(blob).hexdigest()


def require(test, message):
    if not test:
        raise ValueError(message)


def pins(reader):
    for path, expected in json.loads(reader(EXP + 'inputs-sha256.json')).items():
        require(digest(reader(path)) == expected, 'Changed pinned input: ' + path)


def fields(reader):
    out = []
    for r in json.loads(reader(EXP + 'selection.json')):
        label = 'Resource %d %s import_cell' % (r['identifier'], r['label'])
        out.append((r['file_offset'], label, 'import_cell', r['descriptor'].to_bytes(4, 'little'), 'dd %#x' % r['descriptor']))
    return sorted(out)


def prior_manifest(reader, current):
    proof = json.loads(reader(EXP + 'proof.json'))
    return append_chunks.remove(current, proof['added_chunks'])


def plan(reader, before):
    return append_chunks.plan(before, fields(reader), PREFIX)


def owners(reader, current, native):
    pins(reader)
    proof = json.loads(reader(EXP + 'proof.json'))
    require(digest(native) == proof['native_sha256'], 'Changed reference image')
    before = prior_manifest(reader, current)
    added = plan(reader, before)
    require([row for row, _, _ in added] == proof['added_chunks'], 'Import cell placement changed')
    for row, source, data in added:
        require(reader(REC + row['source']) == source, 'Import cell source changed: ' + row['source'])
        require(native[row['file_offset']:row['file_offset'] + row['size']] == data, 'Import cell bytes differ')
    for off, label, role, data, asm in fields(reader):
        row = next(r for r, _, _ in added if r['file_offset'] <= off < r['file_offset'] + r['size'])
        yield dict(kind='source_owned_data', file_offset=off, va=row['va'] + off - row['file_offset'], size=len(data),
                   symbol=label, source=REC + row['source'], route='mixed build', evidence=EXP + 'proof.json')
