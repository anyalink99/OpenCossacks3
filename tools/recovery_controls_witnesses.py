"""Replay frozen witnesses with content-keyed JSON decoding scoped to one Controls plan."""
from functools import lru_cache
import json
from types import FunctionType, SimpleNamespace


BOUNDARY_PROOFS = ('official-vcl-124', 'fast-vcl-109', 'fast-classes-103', 'official-vcl-110')
BODY_FIELDS = ('symbol', 'va', 'size', 'native_sha256')


def boundary_proof(raw):
    """Keep the row order and the same missing keys as the frozen any() predicate."""
    document = json.loads(raw)
    if not isinstance(document, dict) or not isinstance(document.get('functions'), list):
        return document
    rows = [{k: row[k] for k in BODY_FIELDS if k in row} if isinstance(row, dict) else row
            for row in document['functions']]
    return {'functions': rows}


def class_boundaries(raw, wanted):
    """Select the original rows observable by extra() in this plan, in file order."""
    document = json.loads(raw)
    if not isinstance(document, dict) or not isinstance(document.get('native_boundaries'), list):
        return document
    rows = document['native_boundaries']
    native_targets = {va for _, va in wanted}
    cells = {}
    keep = []
    for i, row in enumerate(rows):
        # Leave malformed inputs to the original short-circuiting checker.
        if not isinstance(row, dict):
            return document
        kind = row.get('kind')
        if kind == 'native_class_reference_cell':
            ca, va = row.get('compiled_cell'), row.get('native_cell')
            if type(ca) is not int or type(va) is not int:
                return document
            cells.setdefault((ca, va), []).append(i)
        symbol, va = row.get('symbol'), row.get('va')
        if symbol and va and (not isinstance(symbol, str) or type(va) is not int or 'kind' not in row):
            return document
        # Named code boundaries, the explicit constructor and all initializer checks
        # still run in the frozen function. The plan only requests native_targets.
        if (symbol == 'System.TObject.Create' or kind == 'retained_native_initialized_object_reference'
                or (symbol and va and va in native_targets)):
            keep.append(i)
    for pair in wanted:
        keep.extend(cells.get(pair, ()))
    view = {'native_boundaries': [rows[i] for i in sorted(set(keep))]}
    if 'zero_credit_dependencies' in document:
        view['zero_credit_dependencies'] = document['zero_credit_dependencies']
    return view


def with_boundary_inputs(extra, wanted, *, proofs=True, classes=True):
    """Scope both content-keyed views to the requested binding pairs of one plan."""
    original_read = extra.__globals__['read']
    experiments = extra.__globals__['v'].EXP.parent
    readers = {}
    if proofs:
        readers.update({experiments / name / 'proof.json': lru_cache(maxsize=1)(boundary_proof)
                        for name in BOUNDARY_PROOFS})
    if classes:
        readers[extra.__globals__['forms'].FROZEN] = lru_cache(maxsize=1)(
            lambda raw: class_boundaries(raw, wanted))

    def read(path):
        decode = readers.get(path)
        return original_read(path) if decode is None else decode(path.read_bytes())

    return FunctionType(extra.__code__, dict(extra.__globals__, read=read))


def metadata_cell(cell):
    decode = lru_cache(maxsize=1)(cell.__globals__['json'].loads)
    return FunctionType(cell.__code__, dict(cell.__globals__, json=SimpleNamespace(loads=decode)))


def with_metadata_snapshot(extra, class_cell=None):
    # Both archived functions are pinned. Give only these calls a private set of imports.
    # The original function bodies, file reads, image hashes and metadata checks still run.
    verifier = extra.__globals__['v']
    local_cell = class_cell or metadata_cell(verifier.scene.class_cell)
    local_verifier = SimpleNamespace(**vars(verifier))
    local_verifier.scene = SimpleNamespace(**dict(vars(verifier.scene), class_cell=local_cell))
    return FunctionType(extra.__code__, dict(extra.__globals__, v=local_verifier))


def with_proof_snapshots(extra):
    """Keep one decoded file per hot archive. The verifier still searches and hashes each body."""
    experiments = extra.__globals__['v'].EXP.parent
    original_read = extra.__globals__['read']
    decoders = {experiments / archive / 'proof.json': lru_cache(maxsize=1)(json.loads)
                for archive in ('official-vcl-121', 'official-vcl-107')}

    def read(path):
        decode = decoders.get(path)
        if decode is None:
            return original_read(path)
        return decode(path.read_bytes())

    return FunctionType(extra.__code__, dict(extra.__globals__, read=read))
