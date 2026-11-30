"""Version 1 profile of an unreachable statement after an infinite loop in a plain body: d7-dead-statement-v1.

Delphi 7 compiles the statements after `while True do ... end` (or `repeat ... until False`) although no path reaches
them: the loop's back-edge `jmp` is followed by their code and then by the routine's exit label. TXTerrain.
RayCastIntersect (00810B70) ends with `while True do begin ... end; Result := False;`:

    0081116E  e9 8cfbffff        jmp 00810CFF          back edge of the loop
    00811173  c6 45 f7 00        mov byte ptr [ebp-9], 0   Result := False (unreachable)
    00811177  8a 45 f7           mov al, [ebp-9]        exit label (target of every Exit jump)

Every byte compiles identically, but the plain walk leaves the four bytes unowned (`regex62_unowned_bytes`) and
`address_link.closed_cfg`, used by the strict proof and by the whole-image replay, refuses them as unreachable
(`unreachable_body_bytes`).

This profile admits a gap of unreached bytes as a dead statement only when all of these hold:

* it follows a walked unconditional direct `jmp` whose target lies inside the body at or before the jmp (a loop back
  edge);
* it ends at a walked instruction that is the direct target of a walked branch of the body (the exit label);
* it is 1..16 bytes long and decodes exactly into instructions of the recovery integer/x87 set with no branch, call,
  return, segment operand, immediate operand inside an image and no relocation (no address field at all);
* (prove) the compiled and native bodies have the same dead runs at the same offsets with identical bytes.

Dead instructions own their bytes (no unowned gap) but are no CFG nodes: `closed_cfg` runs on the body without them,
so every other instruction must still be reached and no edge or relocated entry may enter a dead run. The byte proof
compares every dead byte as a non-address byte. The walk is the SHA-pinned regex-62 walk (bitset_finally); `address_link`
is loaded by its SHA-256 with only its three `closed_cfg` calls (two in prove_body, one in replay_link) given the list
without the dead runs. Rows carry `cfg_profile` d7-dead-statement-v1 and replay through this module's `replay`.
"""
import hashlib
from pathlib import Path
import types

import capstone
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM

from address_link import LinkFailure, decode, address_fields, image_contains
from graph_link import RECOVERY_INTEGER_OPS, RECOVERY_X87_OPS

PROFILE = 'd7-dead-statement-v1'
BOUNDS_PROFILE = 'd7-dead-statement-bounds-v1'
ERRORS = ('regex62_unowned_bytes',)
HERE = Path(__file__).resolve().parent
SOURCE = HERE.parents[1] / 'experiments/regex-62/bitset_finally.py'
SOURCE_SHA256 = '7a48c5e74e18f8b85d52842f22c3366e5fd8674ae655117adac005e0d19b8987'
LINK = HERE / 'address_link.py'
LINK_SHA256 = 'b403f64cc13eb3e5304a6797694cb50235a7c20ad7f0bcaa6f64cb9d5fdced65'
MAX_RUN = 16

_LINK_EDITS = (
    ("    closed_cfg(old, compiled_va, old_fields, compiled_handlers)\n",
     "    closed_cfg(undead(old, compiled_va), compiled_va, old_fields, compiled_handlers)\n"),
    ("    closed_cfg(new, native_va, new_fields, finally_handlers)\n",
     "    closed_cfg(undead(new, native_va), native_va, new_fields, finally_handlers)\n"),
    ("    closed_cfg(instructions, va, fields, proof.get('compiled_finally_handlers', []))\n",
     "    closed_cfg(undead(instructions, va), va, fields, proof.get('compiled_finally_handlers', []))\n"))
_WALK_EDITS = (
    ("PROFILE = 'd7-regex-bitset-finally62-v1'\n", f"PROFILE = '{BOUNDS_PROFILE}'\n"),
    ("    instructions = [q for at, q in sorted(seen.items())]; end =",
     "    dead = admit_dead(seen, raw, start, md, pe, relocs)\n"
     "    instructions = [q for at, q in sorted(seen.items())]; end ="),
    ("    fields = address_fields(instructions, start, pe)\n",
     "    require(bool(dead), 'no_dead_statement')\n    fields = address_fields(instructions, start, pe)\n"),
    ("    closed_cfg(instructions, start, fields, [handler] if frames else [])\n",
     "    closed_cfg([q for q in instructions if q.address not in dead], start, fields, [handler] if frames else [])\n"),
    ("fields=[vars(f) for f in fields])", "fields=[vars(f) for f in fields], dead=[[a - start, seen[a].size] for a in sorted(dead)])"),
)


def _back_edge(q):
    if q.mnemonic != 'jmp' or len(q.operands) != 1 or q.operands[0].type != X86_OP_IMM:
        return False
    return (q.operands[0].imm & 0xffffffff) <= q.address


def _branch_targets(instructions):
    return {q.operands[0].imm & 0xffffffff for q in instructions
            if q.group(capstone.CS_GRP_JUMP) and len(q.operands) == 1 and q.operands[0].type == X86_OP_IMM}


def _plain(q):
    return (q.mnemonic in RECOVERY_INTEGER_OPS | RECOVERY_X87_OPS
            and not (q.group(capstone.CS_GRP_JUMP) or q.group(capstone.CS_GRP_CALL) or q.group(capstone.CS_GRP_RET))
            and not any(op.type == X86_OP_MEM and op.mem.segment for op in q.operands))


def _run_ok(before, after_address, run, targets, start):
    return (_back_edge(before) and start <= (before.operands[0].imm & 0xffffffff) and after_address in targets
            and 1 <= sum(p.size for p in run) <= MAX_RUN and all(_plain(p) for p in run))


def _no_address(run, pe, relocs=None):
    if address_fields(run, run[0].address, pe):
        return False
    if relocs is not None and any(a in relocs for p in run for a in range(p.address, p.address + p.size)):
        return False
    return not any(op.type == X86_OP_IMM and image_contains(pe, op.imm & 0xffffffff) for p in run for op in p.operands)


def admit_dead(seen, raw, start, md, pe, relocs):
    """Walk step: add the admitted dead runs of the gaps between walked instructions to `seen`; returns their addresses.
    A gap in any other shape stays unowned (the walk then refuses it as `unowned_bytes`)."""
    order = sorted(seen.items())
    targets = _branch_targets(q for _, q in order)
    admitted = {}
    for (a, q), (b, _) in zip(order, order[1:]):
        gap = a + q.size
        if gap >= b:
            continue
        run = list(md.disasm(raw[gap - start:b - start], gap))
        if sum(p.size for p in run) == b - gap and _run_ok(q, b, run, targets, start) and _no_address(run, pe, relocs):
            admitted.update((p.address, p) for p in run)
    seen.update(admitted)
    return set(admitted)


def dead_runs(instructions, start):
    """Addresses of the dead-statement instructions of a decoded body (the walk's rule, from the instruction list):
    each maximal run of plain instructions right after a back-edge jmp that ends at a branch target."""
    order = list(instructions)
    targets = _branch_targets(order)
    found = set()
    for i in range(1, len(order)):
        if not _back_edge(order[i - 1]):
            continue
        j = i
        while j < len(order) and _plain(order[j]) and order[j].address not in targets:
            j += 1
        if j > i and j < len(order) and _run_ok(order[i - 1], order[j].address, order[i:j], targets, start):
            found.update(p.address for p in order[i:j])
    return found


def undead(instructions, va):
    dead = dead_runs(instructions, va)
    return [q for q in instructions if q.address not in dead]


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
    exec(compile(text, str(path) + ' [dead statement]', 'exec'), module.__dict__)
    return module


link = _load(LINK, LINK_SHA256, _LINK_EDITS, 'address_link_dead_statement', {'undead': undead})
_walk = _load(SOURCE, SOURCE_SHA256, _WALK_EDITS, 'd7_dead_statement_bounds_impl', {'admit_dead': admit_dead})
assert _walk.PROFILE == BOUNDS_PROFILE


def bounded(pe, start, upper, handler):
    """The regex-62 walk with dead statements admitted: (code, shape); shape['dead'] lists the dead instructions."""
    return _walk.bounded(pe, start, upper, handler)


def dead_offsets(code, va, pe):
    """[[offset, bytes hex]] of the dead instructions of a body; each run must carry no address field."""
    instructions = decode(code, va)
    dead = dead_runs(instructions, va)
    rows = [q for q in instructions if q.address in dead]
    if rows and not all(_no_address([q], pe) for q in rows):
        raise LinkFailure('dead_statement_address_field')
    return [[q.address - va, bytes(q.bytes).hex()] for q in rows]


def prove(code, at, cpe, raw, va, npe, bindings, spans=(), finally_handlers=()):
    """The rule's check (the same dead runs, offsets and bytes, in both bodies), then the pinned strict prove_body with
    the closed CFG without the dead runs."""
    cd, nd = dead_offsets(code, at, cpe), dead_offsets(raw, va, npe)
    if not cd or cd != nd:
        raise LinkFailure('dead_statement_differs')
    return link.prove_body(code, at, cpe, raw, va, npe, bindings, spans=spans, finally_handlers=finally_handlers)


def replay(code, va, pe, native_va, proof, allow_changes=False):
    """Whole-image replay of a d7-dead-statement-v1 row: the pinned replay_link with the closed CFG without the dead
    runs; the dead bytes are no patch field and stay byte for byte as compiled."""
    if proof.get('cfg_profile') != PROFILE:
        raise LinkFailure('dead_statement_profile_changed')
    rows = dead_offsets(code, va, pe)
    result = link.replay_link(code, va, pe, native_va, proof, allow_changes)
    if not rows or any(result[o:o + len(h) // 2].hex() != h for o, h in rows):
        raise LinkFailure('dead_statement_replay_changed')
    return result
