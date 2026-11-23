# Methods with forward branches from the lifter, round 16

93 game and OSW routines (5,248 bytes, all indexed) with forward branches only. `gen_br.py`
extends the symbolic lifter of [round 14](../game-template-bodies-14-20261123/README.md)
(`gen_meth.py` emits the Pascal) with structured control flow:

- a compare or test followed by a forward conditional jump becomes `if <condition> then`,
  with the condition negated from the jump (the then-part runs when the jump is not taken);
- several tests jumping to the same target become `if C1 and C2 ... then`;
- a `jmp` over the following block becomes `else`;
- a jump to the epilogue becomes `if <condition> then Exit;`.

Conditions are comparisons with fields, parameters, globals and constants, `Boolean` call
results (`test al, al`), `Boolean` fields and single-bit tests. Callee-saved registers must
be unchanged across branches; scratch registers are forgotten at join points. Objects are
compared through `Pointer(...)` and with `nil`; fields tested as conditions are `Boolean`.

Names and types are placeholders inferred from use. Calls into unrecovered code are
declared boundaries without credit. Every body is compiled fresh and proved by the strict
`prove_body` and exact replay; lifted routines that do not compile or reproduce are left out.

    python decomp/experiments/game-template-bodies-16-20261123/verify.py

Source edits and runtime behavior are pending.
