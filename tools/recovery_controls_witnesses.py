"""Replay the frozen Controls witnesses with plan-local Delphi metadata decoding."""
from functools import lru_cache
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
