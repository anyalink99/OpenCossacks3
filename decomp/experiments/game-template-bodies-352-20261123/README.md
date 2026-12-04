# Template round 352: wave13 ordinary__fc (delphi70)

Routines proved by a wave 13 worker (2026-12-03/04): hand-written BASM for a routine whose original is assembler
(FastCode library, as the neighbouring FastCode rounds 295, 307 and 315) and stock Delphi 7 text copied verbatim
(jpeg.pas); the global is a dep_<VA>.

00416C38 `StrIComp_IA32` (unit GB00416C38_FC, 43 B, out of the fixed index): FastCode StrIComp, IA32 version. Every one
of the ten target slots of its dispatch table (DATA 0x8F2DD4..0x8F2DFB, the same layout as the StrCopy table before it
at 0x8F2DAC, which InitializedGlobals2 owns) points to this routine. It compares two null-terminated strings without
regard to case: EBX holds Str1 - Str2, so EDX walks both strings; equal raw characters continue unless they are the
terminating #0, different ones are compared again through the 256-byte upper-case table dep_008F2DFC (DATA 0x8F2DFC,
an initialized data block that is already owned). The table operand is an ordinary absolute address binding.

The byte after the routine (0x416C63, 0x90) is the linker's alignment fill before 0x416C64; it is not part of the row
and can be claimed by a later alignment fill batch now that both neighbours are owned. The ten dispatch slots
(40 B at 0x8F2DD4) can be bound as code-entry pointers of an installed routine by a later initialized-data batch.

004D30A4 `EmitMessage` (unit GB004D30A4_JPG, 1 B, out of the fixed index): jpeg.pas's empty `emit_message` callback,
text unchanged (`begin //!! end`, an empty register procedure: one RET). The unit's `jpeg_std_error` record (DATA
0x8F4E2C) holds JpegError 0x4D3030, EmitMessage 0x4D30A4, OutputMessage 0x4D30A8, FormatMessage 0x4D30AC and the
accepted jpeg.ResetErrorMgr 0x4D30B0 in jpeg.pas order. The parameter type j_common_ptr is declared as a plain pointer
(the body does not use it). The code fill around it (0x4D30A1 and 0x4D30A5, 3 B each) is left to alignment batches.

`build.py` is round 246's. Every body is compiled fresh and proved by the strict checkers and exact replay
(ordinary walk, no rules profile). Source edits and runtime behavior are pending.
