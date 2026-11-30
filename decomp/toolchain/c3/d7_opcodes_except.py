"""Version 1 Delphi exception frames with the d7_opcodes instructions: the d7-except-dead-tail-v1 graph
(d7_except_cfg_v2 + d7_except_link_v2, both SHA-pinned, with the procvar and dead-tail edits) plus the exact instruction
rule of d7_opcodes.

d7_except_cfg_v2 admits the recovery integer/x87 set and six string encodings (A5, F3 A5, A4, F3 A4, AB, F3 AB). Delphi
also emits, inside try/except and try/finally bodies, `bt`/`bts`/`btr` (`in`/Include/Exclude on a set; TReader.ReadSet
sets bits in an except body), `fnclex` (SafeLoadLibrary resets the FPU in its finally), `movsw` (a record copy whose
size is 2 mod 4) and, in a Pascal routine's asm statement, SSE logic operations (FastCode's
VerifyOSSupportForXMMRegisters executes `andps` under try/except). The pinned graph refuses them (`d7_except_opcode_*`)
although both images carry the same bytes. This module applies, beside the dead-tail edits, exactly two more:

* an instruction outside the frozen set is admitted only when d7_opcodes.admit accepts it (exact encodings, no branch,
  only the prefixes its encoding needs, no segment override, absolute memory operands with a HIGHLOW relocation);
* the exact string moves d7_opcodes.STRING (adds 66 A5, `movsw`) count as string operations, so their implicit es:/ds:
  operands are the flat data segment; any other segment access is still only the recognized FS frame instructions.

The profile is `d7-except-opcodes-v1`; frames, runtimes, handler shapes, tables, the strict paired proof (every field
bound, every other byte equal) and the replay (which re-runs this graph on the compiled image) are the pinned code.
"""
import types

import d7_except_procvar_link as PV
import d7_except_dead_tail_link as DT
import d7_opcodes as OPC

PROFILE = 'd7-except-opcodes-v1'
_STRING_OLD = "        string_op=bytes(ins.bytes) in (b'\\xa5',b'\\xf3\\xa5',b'\\xa4',b'\\xf3\\xa4',b'\\xab',b'\\xf3\\xab')\n"
_STRING_NEW = _STRING_OLD[:-1] + " or _OPC.string_move(ins)\n"
_OPCODE_OLD = "        require(ins.mnemonic in RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS or string_op,\n"
_OPCODE_NEW = "        require(ins.mnemonic in RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS or string_op or bool(_OPC.admit(ins,rel)),\n"
CFG_EDITS = PV._CFG_EDITS + ((DT._DEAD_OLD, DT._DEAD_NEW), (_STRING_OLD, _STRING_NEW), (_OPCODE_OLD, _OPCODE_NEW))


def _load():
    cfg = types.ModuleType('d7_except_cfg_opcodes')
    cfg.__file__ = str(PV.CFG)
    cfg._OPC = OPC
    exec(compile(PV._text(PV.CFG, PV.CFG_SHA256, CFG_EDITS) + DT._HELPER, str(PV.CFG) + ' [opcodes]', 'exec'),
         cfg.__dict__)
    link_edits = (PV._LINK_EDITS[0], ("PROFILE = 'd7-except-multiframe-stack-v2'", f"PROFILE = '{PROFILE}'"))
    link = types.ModuleType('d7_except_link_opcodes')
    link.__file__ = str(PV.LINK)
    link.bounded, link.require = cfg.bounded, cfg.require
    exec(compile(PV._text(PV.LINK, PV.LINK_SHA256, link_edits), str(PV.LINK) + ' [opcodes]', 'exec'), link.__dict__)
    assert link.PROFILE == PROFILE
    return link


_impl = _load()
prove, replay, bounded = _impl.prove, _impl.replay, _impl.bounded
