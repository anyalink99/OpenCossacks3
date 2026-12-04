# Template round 355: wave13 source absorption (DS script engine _Unit176.sub_00518410, delphi70)

One whole routine proved by a wave 13 worker (2026-12-04), replacing four fragment rows of earlier template rounds
through source absorption v1 (tools/recovery_source_absorption.py, owner decision Q-EXECC-1 of 2026-12-04).

00518410 `sub_00518410` (unit GB00518410, 92 B, out of the fixed index, profile d7-guarded-dense-case-v1): the DS script
engine's alignment-code -> byte-size helper (IDR `_Unit176.sub_00518410`; the DS units dsCommon, dsBase, dsProgram,
dsCompiler and dsDebugger occupy `_Unit176`..`_Unit186` and exist only in the Cossacks 3 builds; `_Unit176` has no unit
RTTI, so the unit name is the round's). Code n in 1..7 gives 1 shl (n-1), anything else 0, bit 7 masked; the inverse
is round 82's `sub_0051846C`. The code is TDSTypeClass's byte at +60h (stored by TDSTypeClass.Create 0x51D888; the
dsCompiler parser 0x536C4C passes 3, 1 for `packed`, the code of N for `packed(N)`); the only caller is TDSTypeClass's
layout routine 0x51D900 (round 88), which passes the byte in AL (`mov al, [ebx+60h]`) and rounds the instance size up
with the result.

Source form: `function sub_00518410(A: Byte): Integer` with `case Integer(A) and $7F of` (owner decision Q-EXECC-1b of
2026-12-04, YES after the XGLENUM measurements): the one-byte parameter is fixed by the caller (an Integer or
Cardinal parameter gets movzx at the call site), and the native entry `and eax, 7Fh` without a prior extension comes
only from a 32-bit widening value cast of it; the 17 spellings without such a cast (bare A, Ord(A), Byte(A), Word(A),
with Byte, enumeration, AnsiChar and Boolean parameters) all add movzx, movsx or `and eax, 0FFh` under DCC32 7.0 and
7.1 (lab evidence `.local/wave13/XGLENUM/lab-b/`). The cast is therefore part of the original source, not a codegen
lever; the unit text carries this note.

Absorbed: round 179's `0x51843F` and round 151's `0x51844B`, `0x518457`, `0x518463` (6 B each), which are not routines
but case branches of this routine (`mov eax, 1`, `4`, `$10`, `$40`, each with its `ret`), written as stand-alone
functions (`Result := 4;` etc.). absorbs.json records the rows exactly as installed; the install drops them from their
layers (each layer keeps its slot and its other rows) after checking that each baseline hash is the SHA-256 of the
same slice of this body; the ledger retires their entries into 00518410's (credit only for the 68 new bytes).

`build.py` is round 246's; `verify.py` is round 246's with pack v3's absorption edits (tools/d7_lifter/pack_v3.py).
Every body is compiled fresh and proved by the strict checkers and exact replay. Source edits and runtime behavior are
pending.
