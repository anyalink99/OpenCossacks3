# Template round 41: unit finalization routines

225 compiler-generated unit `Finalization` routines (12,421 bytes) of game units, lifted by
`tools/d7_lifter/gen_fin.py` on 2026-11-24 and compiled fresh and proved by this round's `build.py`.

A unit with an `initialization` section gets a `<Unit>.Finalization` that counts initializations
(`inc [InitCount]`) inside an implicit try/finally and, on the last one, clears the unit's AnsiString
globals in reverse declaration order: `@LStrClr` for one string, `@FinalizeArray` with
`TypeInfo(AnsiString)` and a count for an array of them. The source is a unit declaring those
globals with empty `initialization` and `finalization` sections (round 10's shape, now with
arrays). The counter is bound as in round 10 (counter_binding); `System.@FinalizeArray` is bound to
0x406270 as in ds-debug-bridges-20261117.

`build.py` is round 40's plus one checked rule, `typeinfo_bindings`: the operand of
`mov edx, [cell]` is bound to the native operand of the same instruction only when both cells lie
in an executable section, hold their own address + 4 and precede the AnsiString type-info record
(kind 0Ah, name 'String'), as save-replay-38 binds System's import closure to 0x401118.

Out-of-index routines are the working index's deferred candidates that IDR names as unit
finalizations; the exactly reproduced compiled body fixes the extent.

    python decomp/experiments/game-template-bodies-41-20261123/verify.py

Source edits and runtime behavior are pending.
