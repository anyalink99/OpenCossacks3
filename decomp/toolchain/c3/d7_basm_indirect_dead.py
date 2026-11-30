"""Version 1 profile of dead code in hand-written BASM bodies with jump tables: d7-basm-indirect-dead-v1, on
d7-basm-indirect-v1 (d7_basm_indirect_link on the SHA-pinned d7_case_link). Three exact shapes, nothing else:

(a) NOP alignment runs of any length up to 64 bytes. FastCode FillChar_SSE2 (00416DE8) aligns its entry points with
    explicit NOP runs (5 bytes at 0041722D after the last ladder RET, 12 bytes at 0041728C before its 32-cell DD jump
    table); d7-basm-indirect-v1 admits only 1..3 single-byte nops there (`case_unowned_gap`). The padding rule of
    d7-basm-indirect-v1 is otherwise unchanged: only in a body with a jump table; only 0x90 bytes, no relocation, right
    after an unconditional transfer (ret or jmp) and right before a reached instruction or a table start.
(b) The assembler's dead end-RET after a trailing table: when the body's last owned bytes are a jump table, one byte
    0xC3 right after it, unrelocated, reached by no edge and inside the extent (`upper`) is owned as `dead_ret`
    (FillChar_SSE2 00417318: the RET the `end` of an asm routine emits after its last table).
(c) Unreachable instructions right after an unconditional computed jump: Pos_JOH_SSE2 (00415244) leaves through
    `jmp dword ptr [ecx*4 + table]` and the source continues with `xor eax, eax; ret` that nothing reaches. In a body
    with a jump table, a gap of at most 16 bytes that starts right after a reached `jmp` whose operand is not an
    immediate (a table dispatch or a computed jump), ends at a reached instruction or a table start, holds no
    relocation and decodes exactly into the integer/x87/BASM instruction set with no branch, call or segment operand
    except a final `ret`, is owned as `dead` (shape key: offset and length). Its bytes have no address fields, so the
    strict proof compares every one of them (`non_address_bytes_differ`).

Everything else (closed walk, table extents of every dispatch base, cells as internal fields, coverage of every byte,
the strict field-by-field proof, the shape-checked replay; the shapes compared also on `dead_ret` and `dead`) is the
pinned code. Rows carry the case-style receipt with `cfg_profile = 'd7-basm-indirect-dead-v1'` and replay through
`replay`.
"""
import hashlib
from pathlib import Path
import types

HERE = Path(__file__).resolve().parent
PINS = {'d7_basm_indirect_link.py': 'a73cb80d3813a47290c818471d3e00177f9be28d79a8bb30798df2cac866f054'}
for _name, _digest in PINS.items():
    assert hashlib.sha256((HERE / _name).read_bytes()).hexdigest() == _digest, _name + ' changed'

import d7_basm_indirect_link as BI  # noqa: E402  (after the pin)

PROFILE = 'd7-basm-indirect-dead-v1'
MAX_NOP_RUN = 64
MAX_DEAD = 16
EDITS = BI.EDITS + (
    (f"PROFILE='{BI.PROFILE}'\n", f"PROFILE='{PROFILE}'\n"),
    # (c) dead code after a computed jump, then (b) the dead end-RET after a trailing table, before the coverage check
    (" padding=_padding(start,end,raw,relocs,seen,covered,tables)\n",
     " padding=_padding(start,end,raw,relocs,seen,covered,tables)\n"
     " dead=_dead(start,end,raw,relocs,seen,covered,tables)\n"
     " dead_ret=None\n"
     " if any(t['table']+4*t['count']==end for t in tables.values()) and end<upper and raw[end-start]==0xc3"
     " and end not in relocs and not any(dst==end for src,dst in edges):\n"
     "  covered[end]='dead_ret';dead_ret=end-start;end+=1\n"),
    ("'padding':padding,'seh':seh,", "'padding':padding,'dead':dead,'dead_ret':dead_ret,'seh':seh,"),
    ("('instructions','tables','opaque','padding','size')", "('instructions','tables','opaque','padding','dead','dead_ret','size')"),
)
_HELPER_OLD = "        if (tables and hi - at <= 3 and raw[at - start:hi - start] == b'\\x90' * (hi - at)\n"
_HELPER_NEW = "        if (tables and hi - at <= MAX_NOP_RUN and raw[at - start:hi - start] == b'\\x90' * (hi - at)\n"
_DEAD = '''


def _dead(start, end, raw, relocs, seen, covered, tables):
    """d7-basm-indirect-dead-v1 (c): unreachable instructions right after a computed jump (see the module text)."""
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    md.detail = True
    rows, at = [], start
    starts = {t['table'] for t in tables.values()}
    while at < end:
        if at in covered:
            at += 1
            continue
        hi = at
        while hi < end and hi not in covered:
            hi += 1
        prev = next((q for q in seen.values() if q.address + q.size == at), None)
        if (tables and hi - at <= MAX_DEAD and prev is not None and prev.mnemonic == 'jmp' and len(prev.operands) == 1
                and prev.operands[0].type != X86_OP_IMM and (hi in seen or hi in starts)
                and not any(r in relocs for r in range(at, hi))):
            ins = list(md.disasm(raw[at - start:hi - start], at))
            ok = bool(ins) and sum(i.size for i in ins) == hi - at and ins[-1].group(capstone.CS_GRP_RET)
            for i in ins[:-1] if ok else ():
                if (i.group(capstone.CS_GRP_JUMP) or i.group(capstone.CS_GRP_CALL) or i.group(capstone.CS_GRP_RET)
                        or i.mnemonic not in RECOVERY_INTEGER_OPS | RECOVERY_X87_OPS | BASM_OPCODES):
                    ok = False
            if ok and not any(op.type == X86_OP_MEM and op.mem.segment for i in ins for op in i.operands):
                for b in range(at, hi):
                    covered[b] = 'dead'
                rows.append([at - start, hi - at])
        at = hi
    return rows
'''


def _load():
    raw = BI.SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == BI.SOURCE_SHA256, 'd7_case_link source changed'
    text = raw.decode('utf-8')
    for old, new in EDITS:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    helper = BI._HELPER
    assert helper.count(_HELPER_OLD) == 1, _HELPER_OLD
    helper = helper.replace(_HELPER_OLD, _HELPER_NEW)
    module = types.ModuleType('d7_basm_indirect_dead_impl')
    module.__file__ = str(BI.SOURCE)
    module.BASM_OPCODES, module.BASM_STRING = BI.OPCODES, BI.STRING
    module.MAX_NOP_RUN, module.MAX_DEAD = MAX_NOP_RUN, MAX_DEAD
    exec(compile(text + helper + _DEAD, str(BI.SOURCE) + ' [basm indirect dead]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = _load()
bounded, prove, replay = _impl.bounded, _impl.prove, _impl.replay
