# Template round 58: Byte functions, var parameters and Length

33 bodies (1,581 bytes; 22 entries of the fixed index), lifted by `tools/d7_lifter` on 2026-11-24 and
compiled fresh and proved by this round's `build.py`, round 57's unchanged apart from names.

- Thirteen are Byte functions: a byte field (or a small constant) is returned on every path.
- Three take `var` parameters: a parameter read and written only as a dword at offset 0 is a
  `var X: Integer` (or Single) out value, not an object with one field.
- Four call `System.@LStrLen`, written as `Length(S)`; the compiled call reaches the System routine,
  which the prover binds by its name like the other System helpers.
- The rest come from the variant matrix and searches over the new lifts (temporaries for path
  objects, declaration order, inlined locals).

    python decomp/experiments/game-template-bodies-58-20261123/verify.py

Source edits and runtime behavior are pending.
