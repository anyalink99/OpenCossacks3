# Template round 354: wave13 System exception helpers _RaiseAgain and _DoneExcept (d7-rtl-except-handler-v2, delphi71)

The last two hand-written exception helpers of System (Delphi 7.1 RTL), proved by a wave 13 worker (2026-12-04) with
the versioned profile d7-rtl-except-handler-v2 (decomp/toolchain/c3/d7_rtl_except_handler_v2.py, owner decision
Q-EXECC-2: the SHA-pinned v1 of round 340 with exactly two scope edits: a label entry or a computed jump instead of
both, and the dead end-RET after the final computed jump). The text of both bodies is System.pas's `{$IFDEF
MSWINDOWS}` branch verbatim; as in round 340 (_HandleAnyException/_HandleOnException) the System-private names are
`dep_<VA>` boundaries: the threadvar RaiseListPtr `dep_0090D000` (native TLS offset 0, bound through the threadvar
witness), TObject.Free `dep_00404574`, NotifyReRaise `dep_00404964`, NotifyTerminate `dep_00404A2C`; the record and
constant declarations are round 340's (System.pas's TExceptionRecord, TExcDesc, TExcFrame, TRaiseFrame, cUnwinding,
cDelphiException).

00404D7C `_RaiseAgain` (unit GB00404D7C_W13, 81 B, out of the fixed index): the frame's descriptor is pointed at the
in-body label @@exit (`mov [eax].TExcFrame.desc, offset @@exit`, a label entry), the raise list is popped through
`call @GetTls` (two accesses), objects of non-Delphi exceptions are freed, the SEH chain is unlinked (`mov edx,
fs:[eax]`) and the routine returns 1. Source absorption v1 (tools/recovery_source_absorption.py, owner decision
Q-EXECC-1): this body contains the accepted fragment row GB00404DC7.sub_00404DC7 (round 168, 0x404DC7, 6 B,
`Result := 1`), which is not a routine but the @@exit label (`mov eax, 1; ret`); absorbs.json records it as installed,
the install drops it from round 168's layer after checking that its baseline hash is the SHA-256 of bytes 4Bh..50h of
this body, and the ledger retires its entry into 00404D7C's (credit only for the 75 new bytes).

00404DD0 `_DoneExcept` (unit GB00404DD0_W13, 48 B, out of the fixed index): pops the raise list (`call @GetTls`, two
accesses), frees the exception object, restores ESP and the SEH chain (`mov fs:[eax], ecx`), calls NotifyTerminate and
leaves through `jmp edx`; the assembler's end-RET after that jump (0x404DFF, dead) is owned by the row (v2 scope
edit 2).

Left over: the dead end-RET of _RaiseExcept (0x404D7B, 1 B) and the code fill 0x404DCD (3 B) are left to the trailer
and alignment-fill families.

`build.py` is round 246's with the rules wave and the RTL exception-dispatcher branch (rules_wave RTLX_EDITS + RTLX2_EDITS,
applied by tools/d7_lifter/pack_v3.py); `verify.py` is round 246's with pack v3's absorption edits. Every body is
compiled fresh (Delphi 7.1 Update compiler set) and proved by the strict checkers and exact replay. Source edits and
runtime behavior are pending.
