# Template round 358: XDMScript stdcall call helpers 0x7059A8 / 0x7059F0 (delphi70)

Routines written by hand in wave 14 (EDX, 2026-12-07): the two helpers of the game's script manager (native unit
XDMScript) that call a native stdcall routine with a variable argument list. Pascal cannot push a variable number of
arguments, so each argument is pushed by an asm statement, right to left, and the routine is called from asm.

* 007059A8 `CallArgs(Proc: Pointer; const Args: array of Pointer)` (unit GB007059A8_X1, 47 B, IDR
  `XDMScript.sub_007059A8`): pushes Args[High..0] and calls Proc (the callers: TXDMScript.InitializeValue/FinalizeValue
  0x70D704/0x70D8D4, the type initializer/finalizer call).
* 007059F0 `CallArgs0(Proc: Pointer; const Args: array of Pointer)` (unit GB007059F0_X1, 49 B, IDR
  `XDMScript.sub_007059F0`): the same with a nil first argument (`push 0`) before the call (the six serialization hooks
  0x70CDF0..0x70D160, XDScriptSteamAPP 0x70444C and other script calls).

Compile-order context (wave 14 EDX, DCC32 7.0 addresses; 7.1 has the same routines). Before each instruction the inline
assembler resets only the kind byte of its operand descriptors (0x475A68: 0x4AFAA4, 0x4AFAD4, 0x4AFB04); the size word
at +8 of the second descriptor keeps the size of the last second operand assembled. For a one-operand `push <memory>`
the ModRM encoder 0x475F40 takes that stale word as the other operand's size ([ebp-50h]) and records the ModRM digit
(6) as a written register; when the stale size is 8 (an 8-bit register) it maps the digit like a byte register
(0x476617: 6 and not 4 = 2) and records EDX (0x476621). 0x4297B1 adds the bit to the asm statement's mask, the asm node
gets the EDX kill 0800h (0x4292D4), the precolouring 0x45CCC9 then refuses EDX for Args, and Args moves to EBX: the
native code. With any other stale size (none, an immediate, a memory or a 16/32-bit register operand) the same source
compiles to 45/47 B (Args stays in EDX). Image order is the compile order of the unit bodies (also across an
implementation-uses cycle such as XDMScript/XDScriptSteamAPP, measured), and the last BASM routine before XDMScript in the
native image is RotateLeft (0x6BCEBC, `mov cl, dl; rol eax, cl`, round 220; no other BASM row lies between them): its
CL operand left the 8-bit size when the original build assembled the helpers. The carrier therefore compiles round
220's RotateLeft unit first (GB006BCEBC_P2, an unchanged copy, sha256 b8676d92..., companion of the first item, no row
of this round, its code not referenced), as the original build did. Without it the helpers' bodies differ; with it
both are byte-identical under DCC32 7.0 and 7.1. The helpers' source is the plain natural form: no lever, dummy or
extra statement.

`build.py` is round 246's. The bodies are compiled fresh and proved by the strict checkers and exact replay (BASM
walk where applicable, no rules profile). Source edits and runtime behavior are pending.
