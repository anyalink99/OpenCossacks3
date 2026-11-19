"""Replay frozen witnesses with content-keyed JSON decoding scoped to one Controls plan."""
from functools import lru_cache
import json
from types import FunctionType, SimpleNamespace


def with_metadata_snapshot(extra):
    # Both archived functions are pinned. Give only these calls a private set of imports.
    # The original function bodies, file reads, image hashes and metadata checks still run.
    verifier = extra.__globals__['v']
    cell = verifier.scene.class_cell
    decode = lru_cache(maxsize=1)(cell.__globals__['json'].loads)
    local_cell = FunctionType(cell.__code__, dict(cell.__globals__, json=SimpleNamespace(loads=decode)))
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
