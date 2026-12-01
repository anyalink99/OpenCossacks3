"""Version 1 profile of the assembler's dead end-RET after a BASM computed tail jump: d7-basm-indirect-dead-end-ret-v1,
the d7-basm-indirect-v1 walk (d7_basm_indirect_link on the SHA-pinned d7_case_link) with exactly one more owned byte.

The `end` of an `asm` routine always emits `ret` (C3). When the routine leaves through a computed jump, that RET is
unreachable: Indy 9 IdWinSock2's 112 stubs are `procedure WS2Stub_X; asm mov eax, N; call WS2Call; jmp eax; end;` and
compile, like the native image, to `b8 <N> e8 <rel32> ff e0 c3` (13 bytes, then the linker's `8d 40 00` code fill).
d7-basm-indirect-v1 ends the body at `jmp eax` (12 bytes, accepted in round 326) and leaves the C3 unowned;
d7-basm-dead-end-ret-v1 (RULES3) owns such a RET only after the regex-62 walk, which refuses `jmp reg`
(`regex62_indirect_jump_or_call`); d7-basm-indirect-dead-v1 owns a dead end-RET only after a trailing jump table.

This profile is selected explicitly by the item (`profile`), never tried on a refusal: it changes no accepted result.
It admits exactly one byte past the walk's end when all of these hold:

* the body has no jump table (`tables` empty) and the walk's last instruction (highest end, which is also the end of
  the walked extent) is an unconditional `jmp` whose operand is not an immediate (a computed jump that leaves the
  routine: it is in the walk's `opaque` list);
* the next byte is C3, lies inside the item extent (`upper`), no relocation touches it (no relocated dword overlaps
  it) and no walked edge targets it;
* (prove) the compiled body has the same dead RET at the same offset (the shapes are compared with `dead_ret`), and
  the strict field-by-field proof compares it as a non-address byte (`non_address_bytes_differ`).

The RET owns its byte but is no instruction of the walk (no CFG node, no field); the coverage check of every byte of
the extent, the strict proof and the shape-checked replay are the pinned code. Rows carry the case-style receipt with
`cfg_profile = 'd7-basm-indirect-dead-end-ret-v1'` and replay through `replay`. Installing the RET after an accepted
12-byte stub row needs the accepted-row extension (tools/recovery_source_extension.py, RULES4).
"""
import hashlib
from pathlib import Path
import types

HERE = Path(__file__).resolve().parent
PINS = {'d7_basm_indirect_link.py': 'a73cb80d3813a47290c818471d3e00177f9be28d79a8bb30798df2cac866f054'}
for _name, _digest in PINS.items():
    assert hashlib.sha256((HERE / _name).read_bytes()).hexdigest() == _digest, _name + ' changed'

import d7_basm_indirect_link as BI  # noqa: E402  (after the pin)

PROFILE = 'd7-basm-indirect-dead-end-ret-v1'
EDITS = BI.EDITS + (
    (f"PROFILE='{BI.PROFILE}'\n", f"PROFILE='{PROFILE}'\n"),
    # the dead end-RET right after a final computed jmp, before the coverage check of every byte of the extent
    (" padding=_padding(start,end,raw,relocs,seen,covered,tables)\n",
     " padding=_padding(start,end,raw,relocs,seen,covered,tables)\n"
     " last=max(seen.values(),key=lambda q:q.address+q.size);dead_ret=None\n"
     " if (not tables and last.address in opaque and last.mnemonic=='jmp' and last.address+last.size==end and end<upper"
     " and raw[end-start]==0xc3 and not any(r in relocs for r in range(end-3,end+1))"
     " and not any(dst==end for src,dst in edges)):\n"
     "  covered[end]='dead_ret';dead_ret=end-start;end+=1\n"
     " if dead_ret is None:raise a.LinkFailure('basm_no_dead_end_ret')\n"),
    ("'padding':padding,'seh':seh,", "'padding':padding,'dead_ret':dead_ret,'seh':seh,"),
    ("('instructions','tables','opaque','padding','size')", "('instructions','tables','opaque','padding','dead_ret','size')"),
)


def _load():
    raw = BI.SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == BI.SOURCE_SHA256, 'd7_case_link source changed'
    text = raw.decode('utf-8')
    for old, new in EDITS:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType('d7_basm_indirect_dead_end_ret_impl')
    module.__file__ = str(BI.SOURCE)
    module.BASM_OPCODES, module.BASM_STRING = BI.OPCODES, BI.STRING
    exec(compile(text + BI._HELPER, str(BI.SOURCE) + ' [basm indirect dead end-ret]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = _load()
bounded, prove, replay = _impl.bounded, _impl.prove, _impl.replay
