"""Literal-pool tail rule v2: the pool end may be a literal bound by a pinned symbol (owner decision 2026-12-03, Q-EXECB-2).

Version 1 (decomp/experiments/literal-pool-zero-fill-20261130/rule.py, SHA-pinned below and used unchanged: shape,
following routine, reader immediately before, emitted bytes, field emission) accepts the gap [a, b) only when the
reader B's link-proof patch reaches the preceding literal [prev, a) at the round-DLL distance
(native_target - B.va == compiled_target - compiled_va). When the round binds that literal by a pinned symbol (the
compiled literal sits elsewhere in the round DLL, e.g. a typed constant or a literal of another round unit), the
distance differs although the native layout is the same pool. Version 2 also accepts exactly that patch:

* absolute (not relative), at the declared offset, with evidence `pinned_symbol_binding`;
* its native target lies inside the declared preceding literal [prev, a), and B ends at or before prev.

The native pool layout (B, its literal, zero tail to the next procedure) is the one witness.py shows for the pinned
DCC32 (unchanged witness); verify.py --inventory still requires [prev, a) to be one source-owned item ending at the gap
and the installed routine at b. Nothing else changes.
"""
import hashlib
import importlib.util
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
V1 = HERE.parent / 'literal-pool-zero-fill-20261130' / 'rule.py'
V1_SHA256 = 'e3a1dcd06a8c3850fca6dacb03b1bec04fe1cb2cef707556022e8bae82a0860c'
if hashlib.sha256(V1.read_bytes()).hexdigest() != V1_SHA256:
    raise ValueError('Pinned literal-pool rule v1 changed')
_spec = importlib.util.spec_from_file_location('_literal_pool_rule_v1', V1)
v1 = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(v1)

MANIFEST, SELECTION = v1.MANIFEST, v1.SELECTION
require, functions = v1.require, v1.functions
_v1_patch_evidence = v1.patch_evidence
_CACHE = {}


def pinned_evidence(rows, offset, prev, end):
    for row in rows:
        proof = row.get('link_proof') or {}
        if isinstance(proof, str):
            proof = json.loads(proof)
        for patch in proof.get('patches', ()):
            target = patch.get('native_target')
            if (patch.get('offset') == offset and not patch.get('relative')
                    and patch.get('evidence') == 'pinned_symbol_binding'
                    and type(target) is int and prev <= target < end and row['va'] + row['size'] <= prev):
                return True
    return False


def patch_evidence(rows, offset, prev, end):
    return _v1_patch_evidence(rows, offset, prev, end) or pinned_evidence(rows, offset, prev, end)


def gaps(selection, manifest):
    """v1's gaps with the v2 pool binding."""
    v1.patch_evidence = patch_evidence
    try:
        return v1.gaps(selection, manifest)
    finally:
        v1.patch_evidence = _v1_patch_evidence


def fields(reader, manifest=None):
    """v1's fields over this batch's selection.json (emitted bytes = bytes(size), as v1)."""
    exp = 'decomp/experiments/%s/' % HERE.name
    selection = json.loads(reader(exp + SELECTION))
    if manifest is None:
        data = reader(MANIFEST)
        key = hashlib.sha256(data).hexdigest()
        if key not in _CACHE:
            _CACHE.clear()
            _CACHE[key] = json.loads(data)
        manifest = _CACHE[key]
    out = []
    for off, size, va, symbol in gaps(selection, manifest):
        out.append((off, symbol, 'pool_tail_zero', bytes(size), 'db ' + ', '.join(['0x00'] * size)))
    out.sort()
    return out
