"""Version 1 profile of in-body asm labels used as immediates: d7-basm-label-entry-v1, the d7-basm-seh-bounds-v1 walk
(SHA-pinned: d7_basm_seh_bounds over d7_basm_bounds over the frozen regex-62 walk) with exactly two more constructs.

The RTL's hand-written exception routines register their own exception descriptor: System._ClassCreate (004048EC)
stores `MOV [ECX].TExcFrame.desc, offset @desc` and `@desc` starts with `JMP _HandleAnyException`, the handler thunk
convention of every Delphi except frame (the runtime enters the code right after that jmp). The label's address is an
ordinary relocated immediate, but no walk follows it: the accepted walk ends the body before `@desc` (41 of the routine's
77 bytes) and the immediate then names a target past the extent (`unresolved_address_identity`); `address_link.
closed_cfg` would also stop at the handler thunk's external jmp and refuse the handler code as unreachable.

This module admits, and nothing else:

* a label entry: an instruction other than a jump or call whose immediate operand is a HIGHLOW-relocated address
  inside (start, upper) adds that address as a walk entry (shape `labels`: offsets); the body needs at least one;
* a handler thunk at a label entry: when the instruction at a label entry is a direct `jmp` to one of the identified
  exception runtimes (native @HandleAnyException 00404A68, @HandleOnException 00404B94; the compiled addresses bound
  to them), the walk and the closed CFG continue right after it, as the runtime does.

The strict proof is the pinned address_link.prove_body (loaded by its SHA-256) with only the closed-CFG calls given
the exception runtimes; the label immediate binds as `same_internal_instruction` (the same offset from the body start
in both images, an instruction boundary), and the thunk's jmp binds to the same native runtime like every call. The
other checks of d7-basm-seh-bounds-v1 (asm routine in its source, the same admitted FS accesses) apply unchanged. Rows
carry `cfg_profile = 'd7-basm-label-entry-v1'` with `compiled_except_handlers` and replay through `replay`.
"""
import hashlib
from pathlib import Path
import types

import d7_basm_seh_bounds as SEH
from address_link import LinkFailure

PROFILE = 'd7-basm-label-entry-v1'
ERRORS = ('unresolved_address_identity',)
HERE = Path(__file__).resolve().parent
PINS = {'d7_basm_seh_bounds.py': '2476eedc7fcfa0ff1c26530e45b22889fa77d0902706ae2e59b117689febf087'}
for _name, _digest in PINS.items():
    assert hashlib.sha256((HERE / _name).read_bytes()).hexdigest() == _digest, _name + ' changed'
LINK = HERE / 'address_link.py'
LINK_SHA256 = 'b403f64cc13eb3e5304a6797694cb50235a7c20ad7f0bcaa6f64cb9d5fdced65'
EXCEPT_RUNTIMES = (0x404A68, 0x404B94)  # native @HandleAnyException, @HandleOnException

_LINK_EDITS = (
    ("def closed_cfg(instructions, start, fields, finally_handlers=()):\n",
     "def closed_cfg(instructions, start, fields, finally_handlers=(), except_handlers=()):\n"),
    ("                    pending.append(following.address)\n                continue\n",
     "                    pending.append(following.address)\n"
     "                # d7-basm-label-entry-v1: a handler thunk at a relocated label entry continues after its jmp\n"
     "                if target in except_handlers and at in entries and at != start and following is not None:\n"
     "                    pending.append(following.address)\n"
     "                continue\n"),
    ("    closed_cfg(old, compiled_va, old_fields, compiled_handlers)\n",
     "    closed_cfg(old, compiled_va, old_fields, compiled_handlers,\n"
     "               {a for a, b in bindings.items() if b in EXCEPT_RUNTIMES})\n"),
    ("    closed_cfg(new, native_va, new_fields, finally_handlers)\n",
     "    closed_cfg(new, native_va, new_fields, finally_handlers, EXCEPT_RUNTIMES)\n"),
    ("    closed_cfg(instructions, va, fields, proof.get('compiled_finally_handlers', []))\n",
     "    closed_cfg(instructions, va, fields, proof.get('compiled_finally_handlers', []),\n"
     "               proof.get('compiled_except_handlers', []))\n"))
_WALK_EDITS = (
    ("    seen = {}; actual_fs = set(); seh_fs = set(); handlers = {f['handler'] for f in frames}\n",
     "    seen = {}; actual_fs = set(); seh_fs = set(); handlers = {f['handler'] for f in frames}\n    labels = set()\n"),
    ("        seen[at] = q\n",
     "        seen[at] = q\n"
     "        if not (q.group(capstone.CS_GRP_JUMP) or q.group(capstone.CS_GRP_CALL)):\n"
     "            for o in q.operands:\n"
     "                if o.type == X86_OP_IMM and relocs.get(at + q.imm_offset) == 3 and start < (o.imm & 0xffffffff) < upper:\n"
     "                    labels.add(o.imm & 0xffffffff); pending.append(o.imm & 0xffffffff)\n"),
    ("                    if at in handlers: pending.append(at+5)\n",
     "                    if at in handlers or (at in labels and target in EXCEPT_HANDLERS): pending.append(at+q.size)\n"),
    ("    require(bool(seh_fs), 'no_seh_fs_access')\n",
     "    require(bool(seh_fs), 'no_seh_fs_access')\n    require(bool(labels), 'no_label_entry')\n"),
    ("    closed_cfg(instructions, start, fields, [handler] if frames else [])\n",
     "    closed_cfg(instructions, start, fields, [handler] if frames else [], EXCEPT_HANDLERS)\n"),
    ("seh_fs=[[a-start, bytes(seen[a].bytes).hex()] for a in sorted(seh_fs)], instructions=",
     "seh_fs=[[a-start, bytes(seen[a].bytes).hex()] for a in sorted(seh_fs)], labels=[a-start for a in sorted(labels)], "
     "instructions="),
)


def _text(path, digest, edits):
    raw = path.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == digest, f'{path.name} source changed'
    text = raw.decode('utf-8')
    for old, new in edits:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    return text


link = types.ModuleType('address_link_label_entry')
link.__file__ = str(LINK)
link.EXCEPT_RUNTIMES = frozenset(EXCEPT_RUNTIMES)
exec(compile(_text(LINK, LINK_SHA256, _LINK_EDITS), str(LINK) + ' [label entry]', 'exec'), link.__dict__)


def _load_walk():
    basm = SEH.BASM_FILE.read_bytes()
    assert hashlib.sha256(basm).hexdigest() == SEH.BASM_SHA256, 'pinned d7_basm_bounds source changed'
    edits = tuple((o, n.replace(repr(SEH.BASM.PROFILE), repr(PROFILE))) for o, n in SEH.BASM.EDITS)
    edits += ((SEH._SEGMENT_OLD, SEH._SEGMENT_NEW), (SEH._SEEN_OLD, SEH._SEEN_NEW), (SEH._RESULT_OLD, SEH._RESULT_NEW),
              (SEH._CHECK_OLD, SEH._CHECK_NEW)) + _WALK_EDITS
    module = types.ModuleType('d7_basm_label_entry_impl')
    module.__file__ = str(SEH.SOURCE)
    module.BASM_EXTRA, module.BASM_STRING = SEH.BASM.BASM, frozenset(SEH.BASM._STRING)
    module.seh_fs_access = SEH.seh_fs_access
    text = _text(SEH.SOURCE, SEH.SOURCE_SHA256, edits)
    # the walk's closed_cfg is the label-entry closed_cfg (handler thunks at label entries continue)
    text = text.replace('from address_link import (LinkFailure, image_bytes, relocation_types, decode,\n'
                        '                          address_fields, closed_cfg, image_contains)\n',
                        'from address_link import (LinkFailure, image_bytes, relocation_types, decode,\n'
                        '                          address_fields, image_contains)\n', 1)
    module.closed_cfg = link.closed_cfg
    exec(compile(text, str(SEH.SOURCE) + ' [basm label entry]', 'exec'), module.__dict__)
    module.closed_cfg = link.closed_cfg
    assert module.PROFILE == PROFILE
    return module


_walk = _load_walk()


def bounded(pe, start, upper, handler, except_handlers):
    """The BASM SEH walk with label entries: (code, shape); `except_handlers` are this image's exception runtimes (the
    native EXCEPT_RUNTIMES, or the compiled addresses bound to them)."""
    _walk.EXCEPT_HANDLERS = frozenset(except_handlers)
    return _walk.bounded(pe, start, upper, handler)


def compiled_except_handlers(bindings, code=None, va=None):
    """The compiled addresses bound to the native exception runtimes; with a body, only those it jumps to."""
    found = sorted(a for a, b in bindings.items() if b in EXCEPT_RUNTIMES)
    if code is None:
        return found
    from address_link import decode
    used = {i.operands[0].imm & 0xffffffff for i in decode(code, va)
            if i.mnemonic == 'jmp' and len(i.operands) == 1 and i.operands[0].type == 2}  # X86_OP_IMM
    return [a for a in found if a in used]


def prove(code, at, cpe, raw, va, npe, bindings, spans=(), finally_handlers=(), source=None, routine=None,
          compiled_finally=0):
    """The d7-basm-seh-bounds-v1 checks (asm routine in its source, the same FS accesses), the same label entries in both
    walks, then the pinned strict prove_body with the exception runtimes in the closed CFG."""
    if source is None or routine is None or not SEH.basm_routine(source, routine):
        raise LinkFailure('label_entry_not_basm_routine', str(routine))
    cfs, nfs = SEH.seh_instructions(code, at, cpe), SEH.seh_instructions(raw, va, npe)
    if not cfs or cfs != nfs:
        raise LinkFailure('seh_fs_accesses_differ')
    ccode, cshape = bounded(cpe, at, at + len(code), compiled_finally, compiled_except_handlers(bindings))
    ncode, nshape = bounded(npe, va, va + len(raw), finally_handlers[0] if finally_handlers else 0, EXCEPT_RUNTIMES)
    if ccode != code or ncode != raw or cshape['labels'] != nshape['labels'] or not cshape['labels']:
        raise LinkFailure('label_entry_walks_differ')
    return link.prove_body(code, at, cpe, raw, va, npe, bindings, spans=spans, finally_handlers=finally_handlers)


def replay(code, va, pe, native_va, proof, allow_changes=False):
    """Whole-image replay: the pinned replay_link whose closed CFG continues after a handler thunk at a label entry (the
    receipt's compiled_except_handlers); the compiled FS accesses stay byte for byte."""
    if proof.get('cfg_profile') != PROFILE:
        raise LinkFailure('label_entry_profile_changed')
    result = link.replay_link(code, va, pe, native_va, proof, allow_changes)
    cfs = SEH.seh_instructions(code, va, pe)
    if not cfs or any(result[o:o + len(h) // 2].hex() != h for o, h in cfs):
        raise LinkFailure('seh_fs_replay_changed')
    return result
