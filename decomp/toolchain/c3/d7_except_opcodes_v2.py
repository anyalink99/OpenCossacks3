"""Version 2 of the d7_opcodes instructions in exception frames: d7-except-opcodes-v2, d7-except-opcodes-v1
(d7_opcodes_except, SHA-pinned with its bases) plus PUSHA/POPA (16- and 32-bit forms) and CPUID.

_Unit87's initialization (004A8784) runs a readable BASM CPUID probe inside a Pascal try/except
(`PUSHA; ... CPUID; ... POPA` in an `asm` block of the begin..end body; Delphi's assembler emits PUSHA/POPA as the
16-bit forms 66 60 / 66 61). Every byte compiles identically, but every exception walk refuses the instructions
(`d7_except_opcode_*`): the frozen integer set has none of them.

This module takes the configuration text of d7-except-opcodes-v1 and changes exactly two things:

* the profile name `d7-except-opcodes-v2`;
* the one opcode requirement of the exception walk admits, besides the v1 set, exactly the encodings 66 60 (PUSHA),
  66 61 (POPA), 60 (PUSHAD), 61 (POPAD) and 0F A2 (CPUID): the whole instruction is one of these byte strings (no other
  prefix, no segment override); none of them branches, calls or has an address operand.

Everything else (frames, handler shapes, frame-stack walk, catch envelopes, the strict paired proof and the replay) is
the pinned v1 code. Rows carry the exception receipt with `cfg_profile = 'd7-except-opcodes-v2'`.
"""
import hashlib
from pathlib import Path
import types

HERE = Path(__file__).resolve().parent
PINS = {'d7_opcodes_except.py': 'a02d93aaef3e2f5a5f8c624c0f1ab8936972a4755cc3b28131d30a9eb56de6b1',
        'd7_opcodes.py': 'c934fa58467bb93922b64edeb1fa788c6bdeaf0189fd95078bbdcfb7a12ce05f',
        'd7_except_procvar_link.py': 'b5e6083599d25f75bd85d33fb75b737b88a8ca4ec355eb153aba174ef910d92e',
        'd7_except_dead_tail_link.py': '33bcb3d6184f0205afa2b23eca854cdb514dc068eebe3fbbdab7bf300afb2b6a'}
for _name, _digest in PINS.items():
    assert hashlib.sha256((HERE / _name).read_bytes()).hexdigest() == _digest, _name + ' changed'

import d7_opcodes_except as V1  # noqa: E402  (after the pins)
import d7_except_procvar_link as PV  # noqa: E402
import d7_except_dead_tail_link as DT  # noqa: E402
import d7_opcodes as OPC  # noqa: E402

PROFILE = 'd7-except-opcodes-v2'
EXACT = frozenset({b'\x66\x60', b'\x66\x61', b'\x60', b'\x61', b'\x0f\xa2'})  # pusha, popa, pushad, popad, cpuid
_OPCODE_OLD = V1._OPCODE_NEW
_OPCODE_NEW = V1._OPCODE_NEW.replace("or bool(_OPC.admit(ins,rel)),\n",
                                     "or bool(_OPC.admit(ins,rel)) or bytes(ins.bytes) in _EXACT_V2,\n")
assert _OPCODE_NEW != _OPCODE_OLD
CFG_EDITS = V1.CFG_EDITS + ((_OPCODE_OLD, _OPCODE_NEW),)


def _load():
    cfg = types.ModuleType('d7_except_cfg_opcodes_v2')
    cfg.__file__ = str(PV.CFG)
    cfg._OPC, cfg._EXACT_V2 = OPC, EXACT
    exec(compile(PV._text(PV.CFG, PV.CFG_SHA256, CFG_EDITS) + DT._HELPER, str(PV.CFG) + ' [opcodes v2]', 'exec'),
         cfg.__dict__)
    link_edits = (PV._LINK_EDITS[0], ("PROFILE = 'd7-except-multiframe-stack-v2'", f"PROFILE = '{PROFILE}'"))
    link = types.ModuleType('d7_except_link_opcodes_v2')
    link.__file__ = str(PV.LINK)
    link.bounded, link.require = cfg.bounded, cfg.require
    exec(compile(PV._text(PV.LINK, PV.LINK_SHA256, link_edits), str(PV.LINK) + ' [opcodes v2]', 'exec'), link.__dict__)
    assert link.PROFILE == PROFILE
    return link


_impl = _load()
prove, replay, bounded = _impl.prove, _impl.replay, _impl.bounded
