"""Physical inventory adapter: the accepted type emitter fed by translated pool pointer tables (selection.json).

Builds on the SHA-pinned editor-type-declarations-20261126 producer and adapter, like
compiled-literal-operands-20261130. `prior_manifest` peels this batch's chunk rewrites
(`compiled_pool_pointers_3_33/chunk_*`); `owners` re-encodes every row from selection.json (the compiled bytes,
pointer cells translated through the bindings of bindings.json) and replays the chunk plan. verify.py proves the
values against a fresh compile (with MAP) of each reader layer and re-derives every binding.

Batch 3: a row that crosses a manifest chunk row (the Dialogs table at the 0x441002 storage boundary) is stored in
per-chunk pieces by decomp/toolchain/c3/chunk_split_fields.py (version 1, pinned; COORDINATOR 2026-12-05: a field may
be emitted split across a 64 KiB chunk boundary, storage detail, bytes compared). The row stays whole in
selection.json and in verify.py's witness; `join` re-checks that the pieces restore the whole row. The chunk rows
are the manifest's (`owners` passes the current manifest, whose rows have the same file offsets and sizes as the
prior manifest's; verify.py reads the materialized project.json).
"""
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PREVIOUS = HERE.parent / 'editor-type-declarations-20261126'
EXP = HERE.relative_to(ROOT).as_posix() + '/'
PREFIX = 'compiled_pool_pointers_3_33/chunk_'


def load(name, directory=PREVIOUS):
    spec = spec_from_file_location('compiled_pool_pointers3_33_' + name, directory / (name + '.py'))
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


producer = load('producer')
producer.ROOT = ROOT
producer.HERE = HERE
producer.EXP = EXP
producer.PREFIX = PREFIX


split = load('chunk_split_fields', ROOT / 'decomp/toolchain/c3')
CHUNKS = []  # chunk rows of the manifest being checked (set by owners); empty: the materialized project.json


def fields(reader):
    chunks = CHUNKS[-1] if CHUNKS else json.loads(reader('decomp/recovered/project.json'))['chunks']
    out = []
    for off, symbol, role, width, model, layer, function, compiled in json.loads(reader(EXP + 'selection.json')):
        producer.require(model[0] == 'raw' and len(model[1]) == 2 * width, 'Literal model ' + symbol)
        data = bytes.fromhex(model[1])
        cut = split.pieces(off, data, symbol, role, chunks)
        producer.require(split.join(cut, off, data) >= 1, 'Row pieces do not restore the row: ' + symbol)
        out.extend(cut)
    return sorted(out)


producer.fields = fields
adapter = load('physical')
adapter.producer = producer
prior_manifest = producer.prior_manifest
adapter.prior_manifest = prior_manifest


def owners(reader, current, native):
    CHUNKS.append(current['chunks'])
    try:
        yield from adapter.owners(reader, current, native)
    finally:
        CHUNKS.pop()
