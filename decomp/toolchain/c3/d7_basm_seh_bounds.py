"""Version 1 bounds of BASM bodies that manipulate the Windows SEH chain through explicit `fs:` operands: the
d7-basm-bounds-v1 walk (SHA-pinned, itself the frozen regex-62 walk with the assembler instruction set) with exactly
one more admitted construct.

The RTL's hand-written exception and thread routines (System.SetExceptionHandler, UnsetExceptionHandler,
ThreadWrapper, _TryFinallyExit, _ClassCreate, SysInit._GetTls, ...) read and write the thread information block
directly: `mov ecx, fs:[edx]`, `mov fs:[edx], eax`, `push dword ptr fs:[eax]`, `pop dword ptr fs:[0]`,
`mov edx, fs:[0x2c]`. The frozen walk admits an FS operand only at the three positions of a registered Pascal finally
frame and refuses every other one (`regex62_unregistered_segment`; the frame-aware walk:
`frames_unrecognized_segment_reference`). This module admits such an instruction, outside registered frames, only when

* the instruction is `mov`, `push` or `pop` (no control transfer, no arithmetic), all its other operands are registers;
* its single memory operand uses the FS segment (GS and every other override stay refused), it is encoded with exactly
  one prefix byte 0x64 (no second segment, operand-size, address-size, lock or rep prefix);
* the address is a register base and/or a displacement below 0x1000 (a TIB offset such as 0 or 0x2c), with no index
  register; the displacement is not an image address and no relocation starts in any byte of the instruction, so the
  operand never names an image object and the byte proof compares every one of its bytes as a non-address byte.

The walk records every admitted instruction (`seh_fs`: offset and bytes). `prove` additionally requires that the
compiled routine is an `asm` routine in its Pascal source (only BASM bodies), that the compiled and native walks admit
the same FS instructions at the same offsets with identical bytes, and then runs the unchanged strict prove_body.
Rows replay as ordinary relocation-replayed bodies (`replay` is address_link.replay_link plus the same FS check). The
profile is `d7-basm-seh-bounds-v1`.
"""
import hashlib
from pathlib import Path
import re
import types

import capstone
from capstone.x86_const import X86_OP_MEM, X86_OP_REG, X86_REG_FS

import address_link
from address_link import LinkFailure, decode, relocation_types, image_contains
import d7_basm_bounds as BASM

PROFILE = 'd7-basm-seh-bounds-v1'
ERRORS = ('regex62_unregistered_segment', 'unrecognized_segment')
BASM_FILE = Path(BASM.__file__).resolve()
BASM_SHA256 = '91b07cf215c8d939dd58116a16a55a1a8f54d39143e64401123b0ef8453363dc'
SOURCE, SOURCE_SHA256 = BASM.SOURCE, BASM.SOURCE_SHA256
MNEMONICS = frozenset({'mov', 'push', 'pop'})
TIB_LIMIT = 0x1000
_OTHER_PREFIXES = frozenset({0x26, 0x2e, 0x36, 0x3e, 0x64, 0x65, 0x66, 0x67, 0xf0, 0xf2, 0xf3})

_SEGMENT_OLD = ("        if any(o.type == X86_OP_MEM and o.mem.segment for o in q.operands) and not copy:\n"
                "            require(at in allowed_fs, 'unregistered_segment'); actual_fs.add(at)\n")
_SEGMENT_NEW = ("        if any(o.type == X86_OP_MEM and o.mem.segment for o in q.operands) and not copy:\n"
                "            if at in allowed_fs: actual_fs.add(at)\n"
                "            else: require(seh_fs_access(q, pe, relocs), 'unregistered_segment'); seh_fs.add(at)\n")
_SEEN_OLD = "    seen = {}; actual_fs = set(); handlers = {f['handler'] for f in frames}\n"
_SEEN_NEW = "    seen = {}; actual_fs = set(); seh_fs = set(); handlers = {f['handler'] for f in frames}\n"
_RESULT_OLD = "MAP_upper=upper, size=len(code), frames=frames, instructions="
_RESULT_NEW = ("MAP_upper=upper, size=len(code), frames=frames, "
               "seh_fs=[[a-start, bytes(seen[a].bytes).hex()] for a in sorted(seh_fs)], instructions=")
_CHECK_OLD = "    instructions = [q for at, q in sorted(seen.items())]; end ="
_CHECK_NEW = ("    require(bool(seh_fs), 'no_seh_fs_access')\n"
              "    instructions = [q for at, q in sorted(seen.items())]; end =")


def seh_fs_access(q, pe, relocs):
    """True when instruction `q` is an admitted explicit FS access (see the module docstring)."""
    raw = bytes(q.bytes)
    if q.mnemonic not in MNEMONICS or q.group(capstone.CS_GRP_JUMP) or q.group(capstone.CS_GRP_CALL):
        return False
    if len(raw) < 2 or raw[0] != 0x64 or raw[1] in _OTHER_PREFIXES:
        return False
    memory = [o for o in q.operands if o.type == X86_OP_MEM]
    if len(memory) != 1 or any(o.type not in (X86_OP_MEM, X86_OP_REG) for o in q.operands):
        return False
    if len(q.operands) != (2 if q.mnemonic == 'mov' else 1):
        return False
    mem = memory[0].mem
    if mem.segment != X86_REG_FS or mem.index or memory[0].size != 4:
        return False
    if not 0 <= mem.disp < TIB_LIMIT or image_contains(pe, mem.disp & 0xffffffff):
        return False
    return not any(a in relocs for a in range(q.address - 3, q.address + q.size))


def _load():
    basm = BASM_FILE.read_bytes()
    assert hashlib.sha256(basm).hexdigest() == BASM_SHA256, 'pinned d7_basm_bounds source changed'
    raw = SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SOURCE_SHA256, 'frozen regex-62 source changed'
    edits = tuple((o, n.replace(repr(BASM.PROFILE), repr(PROFILE))) for o, n in BASM.EDITS)
    assert sum(repr(PROFILE) in n for _, n in edits) == 1
    edits += ((_SEGMENT_OLD, _SEGMENT_NEW), (_SEEN_OLD, _SEEN_NEW), (_RESULT_OLD, _RESULT_NEW), (_CHECK_OLD, _CHECK_NEW))
    text = raw.decode('utf-8')
    for old, new in edits:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType('d7_basm_seh_bounds_impl')
    module.__file__ = str(SOURCE)
    module.BASM_EXTRA, module.BASM_STRING = BASM.BASM, frozenset(BASM._STRING)
    module.seh_fs_access = seh_fs_access
    exec(compile(text, str(SOURCE) + ' [basm seh bounds]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = None


def bounded(pe, start, upper, handler):
    """Same result shape as bitset_finally.bounded: (code, shape); shape['seh_fs'] lists the admitted FS accesses."""
    global _impl
    if _impl is None:
        _impl = _load()
    return _impl.bounded(pe, start, upper, handler)


def seh_instructions(code, va, pe):
    """[[offset, bytes hex]] of the admitted FS accesses in a decoded body; any other segment-override memory operand
    (outside the string copies the walk admits) is refused."""
    relocs, found = relocation_types(pe), []
    for q in decode(code, va):
        if not any(o.type == X86_OP_MEM and o.mem.segment for o in q.operands):
            continue
        if q.mnemonic.split()[-1] in BASM._STRING and not set(bytes(q.bytes)[:4]) & {0x64, 0x65}:
            continue
        if not seh_fs_access(q, pe, relocs):
            raise LinkFailure('seh_fs_unadmitted_segment_access', hex(q.address))
        found.append([q.address - va, bytes(q.bytes).hex()])
    return found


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
        at, depth = head.end(), 0
        for token in re.finditer(r'[A-Za-z_]\w*|[()]', body[at:]):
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


def prove(code, at, cpe, raw, va, npe, bindings, spans=(), finally_handlers=(), source=None, routine=None):
    """The strict prove_body after the rule's own checks: an `asm` routine in its source, and the same admitted FS
    accesses (offsets and bytes) in the compiled and the native walk."""
    if source is None or routine is None or not basm_routine(source, routine):
        raise LinkFailure('seh_fs_not_basm_routine', str(routine))
    cfs, nfs = seh_instructions(code, at, cpe), seh_instructions(raw, va, npe)
    if not cfs or cfs != nfs:
        raise LinkFailure('seh_fs_accesses_differ')
    return address_link.prove_body(code, at, cpe, raw, va, npe, bindings, spans=spans, finally_handlers=finally_handlers)


def replay(code, va, pe, native_va, proof, allow_changes=False):
    """address_link.replay_link; the replayed body keeps the compiled FS accesses byte for byte (no patch touches them)."""
    result = address_link.replay_link(code, va, pe, native_va, proof, allow_changes=allow_changes)
    cfs = seh_instructions(code, va, pe)
    if not cfs or any(result[o:o + len(h) // 2].hex() != h for o, h in cfs):
        raise LinkFailure('seh_fs_replay_changed')
    return result
