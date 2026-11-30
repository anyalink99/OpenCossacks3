"""Version 1 profile of BASM routines with alignment padding between code chunks (`d7-basm-align-pad-v1`).

Hand-written assembler (FastMM4's medium-block routines and others) aligns a branch target that follows a `ret` or
`jmp` with explicit filler instructions in the source (`nop`, `mov eax,eax`, ...): no path executes them, so every
accepted walk leaves their bytes unowned (`regex62_unowned_bytes`), and `address_link.closed_cfg`, used by the strict
proof and by the whole-image replay, refuses them as unreachable (`unreachable_body_bytes`).

This profile admits a gap of unreached bytes as padding only when all of these hold:

* it follows a walked instruction that does not fall through (`ret`/`ret n` or an unconditional `jmp`);
* it ends at a walked instruction whose address is a multiple of four and that is the direct target of a walked branch
  (jump, conditional jump, `jecxz`, `loop*`) of the body: an aligned branch target;
* it is 1..15 bytes long and decodes, exactly, into recognised filler instructions only: `nop` (90),
  `mov eax,eax` (8B C0 / 89 C0), `lea eax,[eax+0]` (8D 40 00) and `lea esi,[esi+0]` (8D 76 00 / 8D 74 26 00) -
  the code fill of the alignment-fill batches plus the `lea esi,[esi]` forms;
* (prove) the compiled routine is an `asm` routine in its Pascal source, and the compiled and native bodies have the
  same padding at the same offsets with identical bytes.

Padding instructions own their bytes (no unowned gap) but are no CFG nodes: `closed_cfg` runs on the body without them,
so every other instruction must still be reached and no edge may enter the padding. The byte proof still compares
every padding byte as a non-address byte. The walk is the `d7-plain-imm-basm-bounds-v1` walk of d7_plain_imm_bounds
(the SHA-pinned d7_basm_bounds walk with plain immediates and `loop*` as a branch); `address_link` is loaded by its
SHA-256 with only its three `closed_cfg` calls (two in prove_body, one in replay_link) given the unpadded list. Rows
carry `cfg_profile` d7-basm-align-pad-v1 and replay through this module's `replay`.
"""
import hashlib
from pathlib import Path
import re
import types

import capstone
from capstone.x86_const import X86_OP_IMM

from address_link import LinkFailure, decode
import d7_plain_imm_bounds as PI

PROFILE = 'd7-basm-align-pad-v1'
BOUNDS_PROFILE = 'd7-basm-align-pad-bounds-v1'
ERRORS = ('regex62_unowned_bytes',)
PI_FILE = Path(PI.__file__).resolve()
LINK = Path(__file__).resolve().with_name('address_link.py')
LINK_SHA256 = 'b403f64cc13eb3e5304a6797694cb50235a7c20ad7f0bcaa6f64cb9d5fdced65'
FILLERS = frozenset(bytes.fromhex(h) for h in ('90', '8bc0', '89c0', '8d4000', '8d7600', '8d742600'))
MAX_RUN = 15
ALIGN = 4

_LINK_EDITS = (
    ("    closed_cfg(old, compiled_va, old_fields, compiled_handlers)\n",
     "    closed_cfg(unpadded(old, compiled_va), compiled_va, old_fields, compiled_handlers)\n"),
    ("    closed_cfg(new, native_va, new_fields, finally_handlers)\n",
     "    closed_cfg(unpadded(new, native_va), native_va, new_fields, finally_handlers)\n"),
    ("    closed_cfg(instructions, va, fields, proof.get('compiled_finally_handlers', []))\n",
     "    closed_cfg(unpadded(instructions, va), va, fields, proof.get('compiled_finally_handlers', []))\n"))
# the walk: admit padding gaps before the owned-bytes check, keep them out of the walk's closed_cfg, report them
_PAD_OLD = "    instructions = [q for at, q in sorted(seen.items())]; end ="
_PAD_NEW = ("    padding = admit_padding(seen, raw, start, md)\n"
            "    instructions = [q for at, q in sorted(seen.items())]; end =")
_NONE_OLD = "    fields = address_fields(instructions, start, pe)\n"
_NONE_NEW = "    require(bool(padding), 'no_alignment_padding')\n    fields = address_fields(instructions, start, pe)\n"
_CFG_OLD = "    closed_cfg(instructions, start, fields, [handler] if frames else [])\n"
_CFG_NEW = "    closed_cfg([q for q in instructions if q.address not in padding], start, fields, [handler] if frames else [])\n"
_SHAPE_OLD = "plain_immediates=plain)"
_SHAPE_NEW = "plain_immediates=plain, padding=[[a - start, seen[a].size] for a in sorted(padding)])"


def _falls_through(q):
    return not (q.group(capstone.CS_GRP_RET) or q.mnemonic == 'jmp')


def _branch_targets(instructions):
    targets = set()
    for q in instructions:
        if (q.group(capstone.CS_GRP_JUMP) or q.mnemonic in PI.LOOPS) and len(q.operands) == 1 \
                and q.operands[0].type == X86_OP_IMM:
            targets.add(q.operands[0].imm & 0xffffffff)
    return targets


def _run_ok(before, after_address, run, targets):
    return (not _falls_through(before) and after_address % ALIGN == 0 and after_address in targets
            and 1 <= sum(p.size for p in run) <= MAX_RUN and all(bytes(p.bytes) in FILLERS for p in run))


def admit_padding(seen, raw, start, md):
    """Walk step: add the admitted padding runs of the gaps between walked instructions to `seen`; returns their
    addresses. A gap in any other shape stays unowned (the walk then refuses it as `unowned_bytes`)."""
    order = sorted(seen.items())
    targets = _branch_targets(q for _, q in order)
    admitted = {}
    for (a, q), (b, _) in zip(order, order[1:]):
        gap = a + q.size
        if gap >= b:
            continue
        run = list(md.disasm(raw[gap - start:b - start], gap))
        if sum(p.size for p in run) == b - gap and _run_ok(q, b, run, targets):
            admitted.update((p.address, p) for p in run)
    seen.update(admitted)
    return set(admitted)


def padding_runs(instructions):
    """Addresses of the padding instructions of a decoded body (same rule as the walk, from the instruction list)."""
    order = list(instructions)
    targets = _branch_targets(order)
    found, i = set(), 0
    while i < len(order):
        j = i
        while j < len(order) and bytes(order[j].bytes) in FILLERS:
            j += 1
        if j > i:
            if i > 0 and j < len(order) and _run_ok(order[i - 1], order[j].address, order[i:j], targets):
                found.update(p.address for p in order[i:j])
            i = j
        else:
            i += 1
    return found


def unpadded(instructions, va):
    padding = padding_runs(instructions)
    return [q for q in instructions if q.address not in padding]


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
    exec(compile(text, str(path) + ' [align pad]', 'exec'), module.__dict__)
    return module


link = _load(LINK, LINK_SHA256, _LINK_EDITS, 'address_link_align_pad', {'unpadded': unpadded})
_bounds = None


def bounded(pe, start, upper, handler):
    """The plain-imm BASM walk with alignment padding admitted: (code, shape); shape['padding'] lists the runs."""
    global _bounds
    if _bounds is None:
        edits = tuple((o, n.replace(repr(PI.BASM.PROFILE), repr(BOUNDS_PROFILE))) for o, n in PI.BASM.EDITS)
        edits += ((PI._R_IMM_OLD, PI._R_IMM_NEW), (PI._R_SHAPE_OLD, PI._R_SHAPE_NEW), (PI._R_LOOP_OLD, PI._R_LOOP_NEW),
                  (_PAD_OLD, _PAD_NEW), (_NONE_OLD, _NONE_NEW), (_CFG_OLD, _CFG_NEW), (_SHAPE_OLD, _SHAPE_NEW))
        _bounds = _load(PI.SOURCE, PI.SOURCE_SHA256, edits, 'd7_align_pad_bounds_impl',
                        {'plain_immediate': PI.plain_immediate, 'LOOP_BRANCHES': PI.LOOPS,
                         'BASM_EXTRA': PI.BASM.BASM, 'BASM_STRING': frozenset(PI.BASM._STRING),
                         'admit_padding': admit_padding})
        assert _bounds.PROFILE == BOUNDS_PROFILE
    return _bounds.bounded(pe, start, upper, handler)


_COMMENTS = re.compile(r'\{[^}]*\}|\(\*.*?\*\)|//[^\n]*', re.S)
_STOP = {'begin', 'var', 'const', 'type', 'label', 'procedure', 'function', 'constructor', 'destructor', 'end'}


def basm_routine(unit_text, routine):
    """True when every implementation of `routine` (a name, or Class.Method) in the unit is an `asm` routine."""
    text = _COMMENTS.sub(' ', unit_text)
    split = re.search(r'\bimplementation\b', text, re.I)
    if not split:
        return False
    body = text[split.end():]
    name = r'\s*\.\s*'.join(re.escape(p) for p in routine.split('.'))
    heads = list(re.finditer(r'\b(?:procedure|function|constructor|destructor)\s+' + name + r'\b', body, re.I))
    if not heads:
        return False
    for head in heads:
        depth = 0
        for token in re.finditer(r'[A-Za-z_]\w*|[()]', body[head.end():]):
            word = token.group(0).lower()
            if word == '(':
                depth += 1
            elif word == ')':
                depth -= 1
            elif depth == 0 and word == 'asm':
                break
            elif depth == 0 and word in _STOP:
                return False
        else:
            return False
    return True


def padding_offsets(code, va):
    """[[offset, bytes hex]] of the padding instructions of a body."""
    instructions = decode(code, va)
    pads = padding_runs(instructions)
    return [[q.address - va, bytes(q.bytes).hex()] for q in instructions if q.address in pads]


def prove(code, at, cpe, raw, va, npe, bindings, spans=(), finally_handlers=(), source=None, routine=None):
    """The rule's checks, then the pinned strict prove_body with the unpadded closed CFG: an `asm` routine in its source,
    the same padding (offsets and bytes) in both bodies, and the same plain immediates / loop targets when present."""
    if source is None or routine is None or not basm_routine(source, routine):
        raise LinkFailure('align_pad_not_basm_routine', str(routine))
    cp, np_ = padding_offsets(code, at), padding_offsets(raw, va)
    if not cp or cp != np_:
        raise LinkFailure('align_pad_padding_differs')
    if PI.plain_immediates(code, at, cpe, npe) != PI.plain_immediates(raw, va, npe, cpe):
        raise LinkFailure('plain_imm_immediates_differ')
    if PI.loop_targets(code, at) != PI.loop_targets(raw, va):
        raise LinkFailure('plain_imm_loops_differ')
    return link.prove_body(code, at, cpe, raw, va, npe, bindings, spans=spans, finally_handlers=finally_handlers)


def replay(code, va, pe, native_va, proof, allow_changes=False):
    """Whole-image replay of a d7-basm-align-pad-v1 row: the pinned replay_link with the unpadded closed CFG; the
    padding is no patch field and stays byte for byte as compiled."""
    if proof.get('cfg_profile') != PROFILE:
        raise LinkFailure('align_pad_profile_changed')
    result = link.replay_link(code, va, pe, native_va, proof, allow_changes)
    pads = padding_offsets(code, va)
    if not pads or any(result[o:o + len(h) // 2].hex() != h for o, h in pads):
        raise LinkFailure('align_pad_replay_changed')
    return result
