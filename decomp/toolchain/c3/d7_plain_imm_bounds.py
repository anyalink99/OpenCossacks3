"""Version 1 bounds that admit plain constants inside the image address range and treat `loop` as the branch it is.

Two constructs compile byte-identically but are refused by every accepted bounds walk:

* a 32-bit immediate that is a plain number but happens to lie inside the image address range, e.g. the colour
  `clNavy` = $800000 (`mov edx, $800000`) or a field initialised with `$500000`. The frozen walks (regex-62
  `bitset_finally`, its large/cmc/btr/basm edits, and the frame-aware `d7_frames_bounds_v2/v3`) refuse every image-range
  immediate that is not relocated (`[graph_|regex62_]unrelocated_image_immediate`), because an unrelocated *address*
  would escape the address proof. A real address is always relocated: the linker emits a HIGHLOW base relocation for
  every absolute address operand, in the game image and in the compiled probe/round DLL alike.
* `loop`/`loope`/`loopne` (BASM: `__lldiv`, `__llmod`). Capstone puts them in the relative-branch group, not the jump
  group, so the walk neither follows them nor exempts their rel8 operand from the immediate check: the branch target
  is counted as an unrelocated image immediate.

This module loads the SHA-pinned sources and applies exact, asserted edits:

* plain immediate: an instruction whose only image-range operand is a 4-byte immediate is admitted when no base
  relocation covers any byte of the instruction (`has_relocation` over the whole instruction, so neither the
  immediate nor any other field). It is recorded in the shape (`plain_immediates`: offset, width, value). `prove`
  recomputes the list on both sides and requires the same offsets, widths and values, no relocation in either image,
  and then runs the unchanged strict `address_link.prove_body`, which compares the immediate as an ordinary
  non-address byte field (it never becomes a link field and can never be patched).
* loop (basm variant only): `loop*` with a direct target is walked as a conditional jump: its target must lie inside
  the body (an external target stays `regex62_external_jump`) and is walked; it is not an immediate. `prove` requires
  each loop target to be the same instruction boundary in both bodies.

Profiles (bounds steps only; installed rows replay as ordinary relocation-replayed bodies, `replay` is
`address_link.replay_link` plus the same plain-immediate check on the replayed bytes):

* `d7-plain-imm-bounds-v1`        the frozen regex-62 walk with the d7_btr_bounds edits (limits, movsb, cmc, btr);
* `d7-plain-imm-frames-bounds-v1` d7_frames_bounds_v2 with the d7_frames_bounds_v3 edit (constructor flag window);
* `d7-plain-imm-basm-bounds-v1`   the d7_basm_bounds walk, plus `loop*` as a branch.
"""
import hashlib
from pathlib import Path
import types

import capstone
from capstone.x86_const import X86_OP_IMM

import address_link
from address_link import LinkFailure, decode, has_relocation, image_contains

HERE = Path(__file__).resolve().parent
PINS = {
    'd7_btr_bounds.py': '1e437f479f0c5941ee8ffbd5a227d236362627bae924d24746195aebd2071f81',
    'd7_basm_bounds.py': '91b07cf215c8d939dd58116a16a55a1a8f54d39143e64401123b0ef8453363dc',
    'd7_frames_bounds_v3.py': '8fc17ac8ea9d1b452f06f5ede14c2ab25df413ea5fbcecd022a8d40e9329a042',
    'd7_frames_bounds_v2.py': 'a23e3585fd0b235995f82dc29a23cd5cd076fdb547a1d1d61f1afea4fc8e08cf',
}
for _name, _digest in PINS.items():
    assert hashlib.sha256((HERE / _name).read_bytes()).hexdigest() == _digest, _name + ' changed'

import d7_btr_bounds as BTR  # noqa: E402  (after the pins)
import d7_basm_bounds as BASM  # noqa: E402
import d7_frames_bounds_v3 as FV3  # noqa: E402

PROFILE = 'd7-plain-imm-bounds-v1'
FRAMES_PROFILE = 'd7-plain-imm-frames-bounds-v1'
BASM_PROFILE = 'd7-plain-imm-basm-bounds-v1'
PROFILES = (PROFILE, FRAMES_PROFILE, BASM_PROFILE)
ERRORS = ('unrelocated_image_immediate',)
SOURCE, SOURCE_SHA256 = BTR.SOURCE, BTR.SOURCE_SHA256
FRAMES, FRAMES_SHA256 = FV3.V2, FV3.V2_SHA256
LOOPS = frozenset({'loop', 'loope', 'loopne'})

# regex-62: the immediate check (exact block) and the result shape
_R_IMM_OLD = (
    "    for q in instructions:\n"
    "        if not (q.group(capstone.CS_GRP_CALL) or q.group(capstone.CS_GRP_JUMP)):\n"
    "            relocated = any(not f.relative and f.offset == q.address-start+q.imm_offset and f.kind == 'image_immediate' for f in fields)\n"
    "            require(relocated or not any(o.type == X86_OP_IMM and image_contains(pe, o.imm & 0xffffffff) for o in q.operands), 'unrelocated_image_immediate')\n")
_R_IMM_NEW = (
    "    plain = []\n"
    "    for q in instructions:\n"
    "        if not (q.group(capstone.CS_GRP_CALL) or q.group(capstone.CS_GRP_JUMP) or q.mnemonic in LOOP_BRANCHES):\n"
    "            relocated = any(not f.relative and f.offset == q.address-start+q.imm_offset and f.kind == 'image_immediate' for f in fields)\n"
    "            if not relocated and any(o.type == X86_OP_IMM and image_contains(pe, o.imm & 0xffffffff) for o in q.operands):\n"
    "                require(plain_immediate(q, pe), 'unrelocated_image_immediate')\n"
    "                plain.append([q.address-start+q.imm_offset, q.imm_size, q.operands[-1].imm & 0xffffffff])\n")
_R_SHAPE_OLD = "fields=[vars(f) for f in fields])"
_R_SHAPE_NEW = "fields=[vars(f) for f in fields], plain_immediates=plain)"
# regex-62: loop* walked as a conditional jump (basm variant only)
_R_LOOP_OLD = "        jump, call = q.group(capstone.CS_GRP_JUMP), q.group(capstone.CS_GRP_CALL)\n"
_R_LOOP_NEW = "        jump, call = q.group(capstone.CS_GRP_JUMP) or q.mnemonic in LOOP_BRANCHES, q.group(capstone.CS_GRP_CALL)\n"
# frames v2: the immediate check and the result shape
_F_IMM_OLD = (
    "    for ins in instructions:\n"
    "        if not (ins.group(capstone.CS_GRP_CALL) or ins.group(capstone.CS_GRP_JUMP)):\n"
    "            relocated = any(not f.relative and f.offset == ins.address - address + ins.imm_offset\n"
    "                            and f.kind == 'image_immediate' for f in fields)\n"
    "            if not relocated and any(op.type == X86_OP_IMM and image_contains(pe, op.imm & 0xFFFFFFFF) for op in ins.operands):\n"
    "                raise LinkFailure('graph_unrelocated_image_immediate')\n")
_F_IMM_NEW = (
    "    plain = []\n"
    "    for ins in instructions:\n"
    "        if not (ins.group(capstone.CS_GRP_CALL) or ins.group(capstone.CS_GRP_JUMP)):\n"
    "            relocated = any(not f.relative and f.offset == ins.address - address + ins.imm_offset\n"
    "                            and f.kind == 'image_immediate' for f in fields)\n"
    "            if not relocated and any(op.type == X86_OP_IMM and image_contains(pe, op.imm & 0xFFFFFFFF) for op in ins.operands):\n"
    "                if not plain_immediate(ins, pe):\n"
    "                    raise LinkFailure('graph_unrelocated_image_immediate')\n"
    "                plain.append([ins.address - address + ins.imm_offset, ins.imm_size, ins.operands[-1].imm & 0xFFFFFFFF])\n")
_F_SHAPE_OLD = "constructor_pops=sorted(a - address for a in seen_fs - set(allowed)), size=len(code))"
_F_SHAPE_NEW = ("constructor_pops=sorted(a - address for a in seen_fs - set(allowed)), size=len(code),\n"
                "                 plain_immediates=plain)")


def plain_immediate(q, pe):
    """True when instruction `q` carries a plain 4-byte constant that lies in the image address range: exactly one
    immediate operand, the last one, 4 bytes wide, not a control transfer, and no base relocation in any byte of the
    instruction (a real address operand is always relocated)."""
    if q.group(capstone.CS_GRP_CALL) or q.group(capstone.CS_GRP_JUMP) or q.group(capstone.CS_GRP_RET):
        return False
    if q.group(capstone.CS_GRP_BRANCH_RELATIVE) or q.mnemonic in LOOPS:
        return False
    imms = [o for o in q.operands if o.type == X86_OP_IMM]
    if len(imms) != 1 or q.operands[-1].type != X86_OP_IMM or q.imm_size != 4 or not q.imm_offset:
        return False
    if q.imm_offset + 4 != q.size:
        return False
    return not has_relocation(pe, q.address, q.size)


def _edited(path, digest, edits, name):
    raw = path.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == digest, f'{path.name} source changed'
    text = raw.decode('utf-8')
    for old, new in edits:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType(name)
    module.__file__ = str(path)
    module.plain_immediate = plain_immediate
    module.LOOP_BRANCHES = frozenset()
    module.BASM_EXTRA, module.BASM_STRING = BASM.BASM, frozenset(BASM._STRING)
    return module, text


def _load_regex():
    edits = tuple((o, n.replace(repr(BTR.PROFILE), repr(PROFILE))) for o, n in BTR.EDITS)
    assert sum(repr(PROFILE) in n for _, n in edits) == 1
    module, text = _edited(SOURCE, SOURCE_SHA256, edits + ((_R_IMM_OLD, _R_IMM_NEW), (_R_SHAPE_OLD, _R_SHAPE_NEW)),
                           'd7_plain_imm_bounds_impl')
    exec(compile(text, str(SOURCE) + ' [plain imm]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


def _load_basm():
    edits = tuple((o, n.replace(repr(BASM.PROFILE), repr(BASM_PROFILE))) for o, n in BASM.EDITS)
    assert sum(repr(BASM_PROFILE) in n for _, n in edits) == 1
    module, text = _edited(SOURCE, SOURCE_SHA256, edits + ((_R_IMM_OLD, _R_IMM_NEW), (_R_SHAPE_OLD, _R_SHAPE_NEW),
                                                           (_R_LOOP_OLD, _R_LOOP_NEW)), 'd7_plain_imm_basm_bounds_impl')
    module.LOOP_BRANCHES = LOOPS
    exec(compile(text, str(SOURCE) + ' [plain imm basm]', 'exec'), module.__dict__)
    assert module.PROFILE == BASM_PROFILE
    return module


def _load_frames():
    edits = tuple((o, n.replace(repr(FV3.PROFILE), repr(FRAMES_PROFILE))) for o, n in FV3.EDITS)
    assert sum(repr(FRAMES_PROFILE) in n for _, n in edits) == 1
    module, text = _edited(FRAMES, FRAMES_SHA256, edits + ((_F_IMM_OLD, _F_IMM_NEW), (_F_SHAPE_OLD, _F_SHAPE_NEW)),
                           'd7_plain_imm_frames_bounds_impl')
    exec(compile(text, str(FRAMES) + ' [plain imm frames]', 'exec'), module.__dict__)
    assert module.PROFILE == FRAMES_PROFILE
    return module


_impl = {}


def _get(kind):
    if kind not in _impl:
        _impl[kind] = {'regex': _load_regex, 'basm': _load_basm, 'frames': _load_frames}[kind]()
    return _impl[kind]


def bounded(pe, start, upper, handler):
    """regex-62 (btr edits) with plain immediates: (code, shape)."""
    return _get('regex').bounded(pe, start, upper, handler)


def bounded_basm(pe, start, upper, handler):
    """d7-basm-bounds-v1 walk with plain immediates and loop* as a branch: (code, shape)."""
    return _get('basm').bounded(pe, start, upper, handler)


def bounded_frames(pe, address, upper, runtimes):
    """d7_frames_bounds_v3 with plain immediates: (code, fields, shape)."""
    return _get('frames').bounded(pe, address, upper, runtimes)


def bounded_any(pe, start, upper, handler):
    """The three walks in order (ordinary, frame-aware, BASM); the first that closes the body. Returns
    (code, profile, shape). Each is strict on its own; the failure of the last one is raised."""
    errors = []
    for kind, call in (('regex', lambda: bounded(pe, start, upper, handler)),
                       ('frames', lambda: bounded_frames(pe, start, upper, (handler,))),
                       ('basm', lambda: bounded_basm(pe, start, upper, handler))):
        try:
            result = call()
        except LinkFailure as error:
            errors.append(error)
            continue
        code, shape = result[0], result[-1]
        return code, shape['profile'], shape
    raise errors[-1]


def plain_immediates(code, va, pe, other=None):
    """[[offset, width, value]] of the admitted plain immediates of a decoded body: unrelocated immediates inside the
    address range of this image or of `other` (the paired image, whose range may differ); an unrelocated image-range
    immediate in any other shape is refused."""
    found = []
    images = (pe,) if other is None else (pe, other)
    for q in decode(code, va):
        if q.group(capstone.CS_GRP_CALL) or q.group(capstone.CS_GRP_JUMP) or q.mnemonic in LOOPS:
            continue
        if not any(o.type == X86_OP_IMM and any(image_contains(i, o.imm & 0xffffffff) for i in images)
                   for o in q.operands):
            continue
        if has_relocation(pe, q.address + q.imm_offset, q.imm_size):
            continue  # an ordinary relocated address field of the proof
        if not plain_immediate(q, pe):
            raise LinkFailure('plain_imm_unadmitted_immediate', hex(q.address))
        found.append([q.address - va + q.imm_offset, q.imm_size, q.operands[-1].imm & 0xffffffff])
    return found


def loop_targets(code, va):
    """[[offset, target offset]] of loop* instructions; each target must be an instruction boundary of the body."""
    instructions = decode(code, va)
    starts = {q.address - va for q in instructions}
    found = []
    for q in instructions:
        if q.mnemonic in LOOPS:
            if len(q.operands) != 1 or q.operands[0].type != X86_OP_IMM:
                raise LinkFailure('plain_imm_loop_operand', hex(q.address))
            target = (q.operands[0].imm & 0xffffffff) - va
            if target not in starts:
                raise LinkFailure('plain_imm_loop_target', hex(q.address))
            found.append([q.address - va, target])
    return found


def prove(code, at, cpe, raw, va, npe, bindings, spans=(), finally_handlers=()):
    """The rule's pair checks, then the unchanged strict prove_body: the same plain immediates (offset, width, value) in
    both bodies, none covered by a relocation in either image, at least one plain immediate or loop, and the same
    loop targets."""
    cp, np_ = plain_immediates(code, at, cpe, npe), plain_immediates(raw, va, npe, cpe)
    if cp != np_:
        raise LinkFailure('plain_imm_immediates_differ')
    cl, nl = loop_targets(code, at), loop_targets(raw, va)
    if cl != nl:
        raise LinkFailure('plain_imm_loops_differ')
    if not cp and not cl:
        raise LinkFailure('plain_imm_nothing_admitted')
    for offset, width, _ in cp:
        if code[offset:offset + width] != raw[offset:offset + width]:
            raise LinkFailure('plain_imm_bytes_differ', hex(offset))
    return address_link.prove_body(code, at, cpe, raw, va, npe, bindings, spans=spans, finally_handlers=finally_handlers)


def replay(code, va, pe, native_va, proof, allow_changes=False):
    """address_link.replay_link; the plain immediates are no patch fields and stay byte for byte as compiled."""
    result = address_link.replay_link(code, va, pe, native_va, proof, allow_changes=allow_changes)
    for offset, width, value in plain_immediates(code, va, pe):
        if int.from_bytes(result[offset:offset + width], 'little') != value:
            raise LinkFailure('plain_imm_replay_changed', hex(offset))
    return result
