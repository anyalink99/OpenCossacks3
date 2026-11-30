"""Version 1 profile of the assembler's dead end-RET after a BASM tail transfer: d7-basm-dead-end-ret-v1, the
d7-basm-bounds-v1 walk (SHA-pinned d7_basm_bounds over the frozen regex-62 walk) with exactly one more owned byte.

The `end` of an `asm` routine always emits `ret` (C3). When the routine's last instruction already leaves it (a tail
`jmp` into another routine, or its own `ret`), that RET is unreachable: System.WStrError (00405B18) is
`MOV AL, reOutOfMemory; JMP Error` and compiles, like the native image, to `b0 01 e9 rel32 c3` (8 bytes), but the walk
ends the body after the JMP (7 bytes) and `address_link.closed_cfg`, used by the strict proof and the whole-image
replay, refuses the RET as unreachable (`unreachable_body_bytes`). 58 such RETs (with code fill, 156 B) follow
accepted BASM bodies (the SMALL survey's M5 class).

This profile is selected explicitly by the item (`profile`), never tried on a refusal: it changes no accepted
result. It admits exactly one byte past the walk's end when all of these hold:

* the walk's last instruction (highest end) is `ret`/`ret n` or an unconditional `jmp` (it does not fall through);
* the next byte is C3, lies inside the item extent (`upper`), no relocation touches it and no walked branch targets it;
* (prove) the compiled body ends with the same dead RET at the same offset.

The RET owns its byte but is no CFG node: `closed_cfg` runs on the body without it, so every other instruction must
still be reached. `address_link` is loaded by its SHA-256 with only its three `closed_cfg` calls given the list without
a dead end-RET (the last instruction, a C3 after a non-falling instruction that no branch targets). Rows carry
`cfg_profile = 'd7-basm-dead-end-ret-v1'` and replay through `replay`. Installing such a RET after an accepted body
needs the accepted-row extension of INTEGRATION.md (RULES3), not this module.
"""
import hashlib
from pathlib import Path
import types

import capstone
from capstone.x86_const import X86_OP_IMM

import d7_basm_bounds as BASM
from address_link import LinkFailure, decode

PROFILE = 'd7-basm-dead-end-ret-v1'
BOUNDS_PROFILE = 'd7-basm-dead-end-ret-bounds-v1'
HERE = Path(__file__).resolve().parent
PINS = {'d7_basm_bounds.py': '91b07cf215c8d939dd58116a16a55a1a8f54d39143e64401123b0ef8453363dc'}
for _name, _digest in PINS.items():
    assert hashlib.sha256((HERE / _name).read_bytes()).hexdigest() == _digest, _name + ' changed'
LINK = HERE / 'address_link.py'
LINK_SHA256 = 'b403f64cc13eb3e5304a6797694cb50235a7c20ad7f0bcaa6f64cb9d5fdced65'
RET = 0xC3

_LINK_EDITS = (
    ("    closed_cfg(old, compiled_va, old_fields, compiled_handlers)\n",
     "    closed_cfg(without_dead_ret(old), compiled_va, old_fields, compiled_handlers)\n"),
    ("    closed_cfg(new, native_va, new_fields, finally_handlers)\n",
     "    closed_cfg(without_dead_ret(new), native_va, new_fields, finally_handlers)\n"),
    ("    closed_cfg(instructions, va, fields, proof.get('compiled_finally_handlers', []))\n",
     "    closed_cfg(without_dead_ret(instructions), va, fields, proof.get('compiled_finally_handlers', []))\n"))
_WALK_EDITS = (
    ("    instructions = [q for at, q in sorted(seen.items())]; end =",
     "    dead_ret = admit_dead_ret(seen, raw, start, upper, md, relocs)\n"
     "    instructions = [q for at, q in sorted(seen.items())]; end ="),
    ("    fields = address_fields(instructions, start, pe)\n",
     "    require(dead_ret is not None, 'no_dead_end_ret')\n    fields = address_fields(instructions, start, pe)\n"),
    ("    closed_cfg(instructions, start, fields, [handler] if frames else [])\n",
     "    closed_cfg([q for q in instructions if q.address != dead_ret], start, fields, [handler] if frames else [])\n"),
    ("fields=[vars(f) for f in fields])", "fields=[vars(f) for f in fields], dead_ret=dead_ret - start)"),
)


def _leaves(q):
    return q.group(capstone.CS_GRP_RET) or q.mnemonic == 'jmp'


def _targets(instructions):
    return {q.operands[0].imm & 0xffffffff for q in instructions
            if (q.group(capstone.CS_GRP_JUMP) or q.group(capstone.CS_GRP_CALL)) and len(q.operands) == 1
            and q.operands[0].type == X86_OP_IMM}


def admit_dead_ret(seen, raw, start, upper, md, relocs):
    """Walk step: the dead end-RET right after the walk's last instruction, added to `seen`; its address or None."""
    last = max(seen.values(), key=lambda q: q.address + q.size)
    end = last.address + last.size
    if (not _leaves(last) or end >= upper or raw[end - start] != RET or end in _targets(seen.values())
            or any(a in relocs for a in range(end - 3, end + 1))):
        return None
    seen[end] = next(md.disasm(raw[end - start:end - start + 1], end))
    return end


def dead_ret(instructions):
    """Address of the dead end-RET of a decoded body (its last instruction: C3 after a non-falling instruction that no
    branch targets), or None."""
    rows = list(instructions)
    if len(rows) < 2 or bytes(rows[-1].bytes) != bytes([RET]) or not _leaves(rows[-2]):
        return None
    return None if rows[-1].address in _targets(rows) else rows[-1].address


def without_dead_ret(instructions):
    rows = list(instructions)
    d = dead_ret(rows)
    return [q for q in rows if q.address != d]


def _load(path, digest, edits, name, extra):
    raw = path.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == digest, f'{path.name} source changed'
    text = raw.decode('utf-8')
    for old, new in edits:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType(name)
    module.__file__ = str(path)
    module.__dict__.update(extra)
    exec(compile(text, str(path) + ' [dead end-ret]', 'exec'), module.__dict__)
    return module


link = _load(LINK, LINK_SHA256, _LINK_EDITS, 'address_link_dead_end_ret', {'without_dead_ret': without_dead_ret})
_walk = _load(BASM.SOURCE, BASM.SOURCE_SHA256,
              tuple((o, n.replace(repr(BASM.PROFILE), repr(BOUNDS_PROFILE))) for o, n in BASM.EDITS) + _WALK_EDITS,
              'd7_basm_dead_end_ret_impl',
              {'BASM_EXTRA': BASM.BASM, 'BASM_STRING': frozenset(BASM._STRING), 'admit_dead_ret': admit_dead_ret})
assert _walk.PROFILE == BOUNDS_PROFILE


def bounded(pe, start, upper, handler):
    """The BASM walk with the dead end-RET owned: (code, shape); shape['dead_ret'] is its offset."""
    return _walk.bounded(pe, start, upper, handler)


def prove(code, at, cpe, raw, va, npe, bindings, spans=(), finally_handlers=()):
    """The same dead end-RET (offset) in both bodies, then the pinned strict prove_body without it in the closed CFG."""
    c, n = dead_ret(decode(code, at)), dead_ret(decode(raw, va))
    if c is None or n is None or c - at != n - va or c - at != len(code) - 1:
        raise LinkFailure('dead_end_ret_differs')
    return link.prove_body(code, at, cpe, raw, va, npe, bindings, spans=spans, finally_handlers=finally_handlers)


def replay(code, va, pe, native_va, proof, allow_changes=False):
    """Whole-image replay: the pinned replay_link with the closed CFG without the dead end-RET; the RET stays as compiled."""
    if proof.get('cfg_profile') != PROFILE:
        raise LinkFailure('dead_end_ret_profile_changed')
    if dead_ret(decode(code, va)) != va + len(code) - 1:
        raise LinkFailure('dead_end_ret_replay_changed')
    return link.replay_link(code, va, pe, native_va, proof, allow_changes)
