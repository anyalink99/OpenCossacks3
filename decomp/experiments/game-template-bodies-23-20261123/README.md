# Store-consumed registers, Byte arguments and object casts, round 23

28 game and OSW routines (3,262 bytes, all indexed), from the same pools and lifters as
[round 22](../game-template-bodies-22-20261123/README.md). Emitter and lifter changes:

- A scratch register loaded only to be stored (`xor ecx, ecx; mov [edx+0x10], ecx`) is not an
  argument of the next call any more.
- A `Byte` parameter passed on to a call gets a `Byte` parameter in the declaration. Delphi then
  moves the whole register (`mov ecx, ebx`) as the native code does, instead of zero-extending.
- Negative immediates are written as they are (a `-1` was printed as `-4294967297`).
- Object comparisons whose class views cannot be merged, including comparisons with `Self`, use
  `TObject(...)` casts. Unlike `Pointer(...)`, a `TObject` cast costs no register copies.

Every body is compiled fresh and proved by the strict `prove_body` and exact replay.

    python decomp/experiments/game-template-bodies-23-20261123/verify.py

Source edits and runtime behavior are pending.
