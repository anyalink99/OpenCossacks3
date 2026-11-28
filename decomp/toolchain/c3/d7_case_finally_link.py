"""Version 1 guarded case tables inside a finally frame whose body holds the table: d7-guarded-two-level-case-v2 with
the frame discovery made table-aware.

d7_case_link (and its two-level versions) admit one Delphi finally frame through recovery_seh.finally_layout, which
calls seh_supplement.finally_tail. finally_tail requires the bytes between the entry and the handler thunk to decode
linearly into instructions that end with `ret`. A body with a jump table between its registration and its handler
(a `case` inside an implicit string/Variant/interface finally) holds data there, so the frame is never found and
the case walk refuses every `fs:` instruction (`case_unregistered_segment`).

This module loads the SHA-pinned seh_supplement and recovery_seh sources and changes exactly that linear decode: a
`jmp dword ptr [r32*4 + T]` whose table T starts right after it (or right after a byte index table read by the
preceding `mov r8, byte ptr [r32 + B]`, B right after the jmp) is followed by its tables, sized by the guarding
`cmp r32, N` (and for the byte table by its largest entry), and decoding continues after them. Everything else of the
frame discovery (registration, unlink, cleanup, thunk, epilogue, single frame) is the pinned code. The case walk, the
strict proof and the replay are those of d7_case_byte_link_v2 (SHA-pinned v1 text with its edits and the dead-jmp
edit), with the profile named `d7-guarded-case-finally-v1`; the case walk still checks every table strictly.
"""
import hashlib
from pathlib import Path
import types

import d7_case_byte_link_v2 as V2

PROFILE = 'd7-guarded-case-finally-v1'
HERE = Path(__file__).resolve().parent
SEH = HERE / 'seh_supplement.py'
SEH_SHA256 = 'c4e61452a1966523c83586aebddb215190d389c92258e62e32fc48bd8c7acdb4'
LAYOUT = HERE / 'recovery_seh.py'
LAYOUT_SHA256 = '7b086aee1324f9ba46634ff3ef4341fb8c22cd0dea2829544391ecc706291aa4'

_LINEAR = '''
def _table_linear(decoder, data, start, owned):
    """Linear decode of data[:owned] that steps over guarded jump tables (and a byte index table) placed after
    `jmp dword ptr [r32*4 + T]`; any other undecodable byte ends the decode as before."""
    from capstone.x86_const import X86_OP_MEM, X86_OP_REG, X86_OP_IMM
    out = []
    o = 0
    while o < owned:
        i = next(decoder.disasm(data[o:owned], start + o, 1), None)
        if i is None:
            break
        out.append(i)
        o += i.size
        if i.mnemonic != 'jmp' or len(i.operands) != 1:
            continue
        op = i.operands[0]
        if op.type != X86_OP_MEM or op.mem.base or not op.mem.index or op.mem.scale != 4 or op.mem.segment:
            continue
        table = op.mem.disp & 0xffffffff
        prev = out[-2] if len(out) > 1 else None
        nbytes = 0
        cmp_at = -3
        if (prev is not None and prev.mnemonic == 'mov' and len(prev.operands) == 2
                and prev.operands[1].type == X86_OP_MEM and prev.operands[1].size == 1
                and (prev.operands[1].mem.disp & 0xffffffff) == start + o):
            cmp_at = -4
        if len(out) < -cmp_at:
            break
        guard, cmp = out[cmp_at + 1], out[cmp_at]
        if (guard.mnemonic != 'ja' or cmp.mnemonic != 'cmp' or len(cmp.operands) != 2
                or cmp.operands[1].type != X86_OP_IMM):
            break
        count = cmp.operands[1].imm + 1
        if cmp_at == -4:
            nbytes = count
            if o + nbytes > owned:
                break
            count = max(data[o:o + nbytes]) + 1
        if table != start + o + nbytes or o + nbytes + 4 * count > owned:
            break
        out.append(None)  # table marker (kept out of the instruction list below)
        o += nbytes + 4 * count
    return [i for i in out if i is not None], o
'''
_SEH_EDITS = (("    prefix = list(decoder.disasm(data[:owned],start))\n"
               "    if not prefix or sum(i.size for i in prefix) != owned or prefix[-1].mnemonic != 'ret':\n",
               "    prefix, decoded = _table_linear(decoder, data, start, owned)\n"
               "    if not prefix or decoded != owned or prefix[-1].mnemonic != 'ret':\n"),
              # the result restore before the epilogue: also a Byte result from its frame slot (mov al,[ebp-x]) or
              # an Integer result kept in a callee-saved register (mov eax,ebx/esi/edi)
              ("            if len(epilogue)==1 and len(raw)==3 and raw[:2]==b'\\x8b\\x45' and raw[2]>=0x80:\n",
               "            if len(epilogue)==1 and ((len(raw)==3 and raw[:2] in (b'\\x8b\\x45',b'\\x8a\\x45') and raw[2]>=0x80)\n"
               "                                     or raw in (b'\\x8b\\xc3',b'\\x8b\\xc6',b'\\x8b\\xc7')):\n"))
_LAYOUT_EDITS = (("from seh_supplement import finally_tail\n", ""),)


def _text(path, digest, edits):
    raw = path.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == digest, f'{path.name} source changed'
    text = raw.decode('utf-8')
    for old, new in edits:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    return text


def _frames():
    seh = types.ModuleType('seh_supplement_tables')
    seh.__file__ = str(SEH)
    exec(compile(_text(SEH, SEH_SHA256, _SEH_EDITS) + _LINEAR, str(SEH) + ' [tables]', 'exec'), seh.__dict__)
    layout = types.ModuleType('recovery_seh_tables')
    layout.__file__ = str(LAYOUT)
    layout.finally_tail = seh.finally_tail
    exec(compile(_text(LAYOUT, LAYOUT_SHA256, _LAYOUT_EDITS), str(LAYOUT) + ' [tables]', 'exec'), layout.__dict__)
    return layout.finally_layout


def _load():
    raw = V2.V1.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == V2.V1_SHA256, 'd7_case_byte_link (v1) source changed'
    v1 = types.ModuleType('d7_case_byte_v1_text_f')
    v1.__file__ = str(V2.V1)
    exec(compile(raw.decode('utf-8').split('\ndef _load():', 1)[0], str(V2.V1) + ' [v1 edits]', 'exec'), v1.__dict__)
    edits = [(o, n.replace("PROFILE='d7-guarded-two-level-case-v1'", f"PROFILE='{PROFILE}'")) for o, n in v1.EDITS]
    edits.append((V2._DEAD_OLD, V2._DEAD_NEW))
    src = v1.SOURCE.read_bytes()
    assert hashlib.sha256(src).hexdigest() == v1.SOURCE_SHA256, 'd7_case_link source changed'
    text = src.decode('utf-8')
    for old, new in edits:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType('d7_case_finally_impl')
    module.__file__ = str(v1.SOURCE)
    exec(compile(text, str(v1.SOURCE) + ' [case finally]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    module.finally_layout = _frames()  # the walk calls the module-global name
    return module


_impl = _load()
bounded, prove, replay = _impl.bounded, _impl.prove, _impl.replay
