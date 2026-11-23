# Compiler string temporaries in try/finally routines, round 25

38 game and OSW routines (4,155 bytes, all indexed) with string locals finalized by an implicit
try/finally, lifted by `generator.py` (the try/finally lifter of rounds 18 and 20). Changes:

- A string slot that is written once by a call result and read once is a compiler temporary of a
  nested call, not a source variable. `F(G(a), G(b))` compiles to two hidden string slots,
  `push` of the first result and `pop edx` before `F`; the lifter now puts the calls
  back into the expression and lets the compiler allocate the slots.
- An argument pushed before a call whose only argument is the address of a string slot belongs to
  a later call: Delphi evaluates the stack argument of `F(var X; S1, S2: string)` first, then
  `S1` through a temporary. The push is kept for that later call.
- Pushed string literals are not `Single` arguments.

Every body is compiled fresh and proved by the strict `prove_body` and exact replay.

    python decomp/experiments/game-template-bodies-25-20261123/verify.py

Source edits and runtime behavior are pending.
