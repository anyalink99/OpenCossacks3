# Template round 59: Single and Boolean fields written with plain moves

47 bodies (6,010 bytes; 33 entries of the fixed index), lifted by `tools/d7_lifter` on 2026-11-24 and
compiled fresh and proved by this round's `build.py`, round 58's unchanged apart from names.

- A field read or written as a Single in one place and moved as a dword elsewhere (cleared with
  `xor`, set to a constant, copied from a parameter) is one Single field; a constant stored into it is
  written as its float value (`F := 1.0` compiles to `mov dword ptr [...], $3F800000`). Fourteen
  bodies store such constants.
- Likewise a field used as a Boolean and as a byte is one Boolean field.
- A value loaded into `eax` only to be pushed as the stack argument of a later call is no argument
  of a call in between that reads no register (`push eax; call GetX; ...; call Set(X, ..., P)`).
- The rest come from the variant matrix and searches over the new lifts.

    python decomp/experiments/game-template-bodies-59-20261123/verify.py

Source edits and runtime behavior are pending.
