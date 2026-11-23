# Routines with string locals and try/finally from the lifter, round 18

16 game and OSW routines (1,829 bytes, all indexed) whose frame holds `AnsiString` locals
finalized by the compiler-generated try/finally. `gen_try.py` strips the frame and the
try/finally scaffolding, recognizes the local slots (`push 0`, `push ecx`, `add esp,-N`),
treats every slot cleared in the finally block as an `AnsiString` local, treats spilled and
`@LStrAddRef`-ed parameters as value `AnsiString` parameters, and lifts the body with the
branch-aware lifter of [round 16](../game-template-bodies-16-20261123/README.md). A call that
receives the address of a string local as its last argument is a string function:
`L4 := GetName;`. Functions whose Result lives in a callee-saved register return it.

Explicit `try ... finally ... end` blocks are supported by the lifter but did not produce
proved bodies in this batch. 365 further routines have their handler tail outside their
index entry; proving them needs rows that combine indexed and outside-index bytes.

Every body is compiled fresh and proved by the strict `prove_body` and exact replay.

    python decomp/experiments/game-template-bodies-18-20261123/verify.py

Source edits and runtime behavior are pending.
