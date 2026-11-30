"""Version 1 bounds of BASM bodies with a conditional jump into another routine: d7-basm-bounds-v1 (the frozen regex-62
walk with the btr and BASM edits) with a direct conditional jump to a routine outside the body admitted.

Hand-written Delphi assembler leaves a routine through a conditional jump to another routine's entry (System
`JE _LStrAsg`, `JE _LStrClr`, Classes `JL TBits.Error`, FastMM `JNB InsertMediumBlockIntoBin`, FastMove
`JL Backwards_IA32`): the taken edge is a tail call, the fall-through continues in the body. d7-basm-bounds-v1 admits
only an unconditional tail `jmp`, so these bodies fail with `regex62_external_jump` although every byte is compiled.

This module loads the frozen source (SHA-256 checked) and d7_basm_bounds (SHA-256 pinned), applies exactly the edits
of d7_basm_bounds and replaces its tail-jump admission by one that also admits a conditional jump (ja/jae/jb/jbe/je/jne/
jg/jge/jl/jle/jo/jno/js/jns/jp/jnp, rel8 or rel32; never loop/jecxz/jcxz, never at a finally handler) whose target lies
outside the body, only when that target lies in an executable section of the image. The target is not walked (it is
another routine); the fall-through is walked like that of every conditional jump. The rel8/rel32 is an ordinary
relative branch field of the strict proof: prove_body requires the compiled target to be bound to the native target by
a pinned symbol binding, exactly like the target of a tail `jmp` or a `call` (an unbound or differently bound target
refuses with `unresolved_address_identity`, an out-of-range rel8 with `branch_out_of_range`), and
address_link.closed_cfg already treats external direct branches as explicit native dependencies.

The profile is `d7-basm-condjump-bounds-v1`. Every other requirement and the byte proof are the frozen code; only the
bounds step uses it, installed rows replay as ordinary bodies (replay_link).
"""
import hashlib
from pathlib import Path
import types

from address_link import LinkFailure, replay_link
import d7_basm_bounds as BASM

PROFILE = 'd7-basm-condjump-bounds-v1'
ERRORS = ('regex62_external_jump',)
SOURCE, SOURCE_SHA256 = BASM.SOURCE, BASM.SOURCE_SHA256
BASM_FILE = Path(BASM.__file__).resolve()
BASM_SHA256 = '91b07cf215c8d939dd58116a16a55a1a8f54d39143e64401123b0ef8453363dc'
CONDITIONAL = frozenset({'ja', 'jae', 'jb', 'jbe', 'je', 'jne', 'jg', 'jge', 'jl', 'jle',
                         'jo', 'jno', 'js', 'jns', 'jp', 'jnp'})
EXECUTE = 0x20000000  # IMAGE_SCN_MEM_EXECUTE
assert hashlib.sha256(BASM_FILE.read_bytes()).hexdigest() == BASM_SHA256, 'pinned d7_basm_bounds changed'
_TAIL_OLD, _TAIL_BASM = BASM.EDITS[-1]
_TAIL_NEW = ("                elif jump: require(q.mnemonic == 'jmp' and (at not in handlers or target == handler) or "
             "q.mnemonic in CONDJUMP and at not in handlers and _executable(pe, target), 'external_jump')\n")
EDITS = tuple((o, n.replace(repr(BASM.PROFILE), repr(PROFILE))) for o, n in BASM.EDITS[:-1]) + ((_TAIL_OLD, _TAIL_NEW),)


def _executable(pe, target):
    """The external conditional target lies in an executable section of the same image (a routine, not data)."""
    section = pe.get_section_by_rva(target - pe.OPTIONAL_HEADER.ImageBase)
    return section is not None and bool(section.Characteristics & EXECUTE)


def source_text(edits=EDITS):
    """The frozen regex-62 source with the given edits applied (each must match exactly once)."""
    assert hashlib.sha256(BASM_FILE.read_bytes()).hexdigest() == BASM_SHA256, 'pinned d7_basm_bounds changed'
    assert _TAIL_BASM.startswith("                elif jump: require(q.mnemonic == 'jmp' and (at not in handlers")
    raw = SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SOURCE_SHA256, 'frozen regex-62 source changed'
    text = raw.decode('utf-8')
    for old, new in edits:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    return text


def namespace(name):
    module = types.ModuleType(name)
    module.__file__ = str(SOURCE)
    module.BASM_EXTRA, module.BASM_STRING = BASM.BASM, frozenset(BASM._STRING)
    module.CONDJUMP, module._executable = CONDITIONAL, _executable
    return module


def _load():
    module = namespace('d7_basm_condjump_bounds_impl')
    exec(compile(source_text(), str(SOURCE) + ' [basm condjump bounds]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = None


def bounded(pe, start, upper, handler):
    """Same result shape as bitset_finally.bounded: (code, shape)."""
    global _impl
    if _impl is None:
        _impl = _load()
    return _impl.bounded(pe, start, upper, handler)


def replay(code, compiled_va, compiled_pe, native_va, proof, allow_changes=False):
    """Rows of this bounds profile are ordinary relocation-replayed bodies (address_link.replay_link: closed CFG with
    external direct branches as native dependencies, recorded fields, patches). A dedicated layer may name the profile in
    link_proof.cfg_profile; any other profile name is refused."""
    if proof.get('cfg_profile', PROFILE) != PROFILE:
        raise LinkFailure('condjump_profile_version')
    return replay_link(code, compiled_va, compiled_pe, native_va, proof, allow_changes)
