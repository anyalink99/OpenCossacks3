# Object locals around try/finally, round 26

33 game and OSW routines (4,073 bytes, all indexed), mostly routines that create a helper object,
use it and free it in `finally`, lifted by `generator.py`. Changes:

- `xor eax, eax; mov [ebp-4], eax` before the try block clears an object local that the
  `finally` part uses (`L := nil; try L := Create...; finally Free(L) end`); it is a source
  statement, unlike the automatic clearing of string locals.
- `eax` is zero after the try entry sequence, so the first call inside the block has no
  `Self` argument unless the body loads one.
- A stack local used as an object takes the class view of the call result stored in it, and
  `L := 0` is written `L := nil`.
- A string value in `eax` is an argument of a plain routine, never a method receiver.

Every body is compiled fresh and proved by the strict `prove_body` and exact replay.

    python decomp/experiments/game-template-bodies-26-20261123/verify.py

Source edits and runtime behavior are pending.
