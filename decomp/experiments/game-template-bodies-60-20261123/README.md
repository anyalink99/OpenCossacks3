# Template round 60: plain routines, object results and addresses inside objects

46 bodies (2,227 bytes; 37 entries of the fixed index), lifted by `tools/d7_lifter` on 2026-11-24 and
compiled fresh and proved by this round's `build.py`, round 59's unchanged apart from names.

- 28 are plain procedures and functions without `Self`: `eax`, `edx` and `ecx` are their first three
  parameters (lifter variants 11 and 12). A parameter that points to a record is declared as a
  pointer to a record view.
- 12 functions return an object kept in a local (`Result := Integer(L0)` compiles to the native
  `mov eax, esi` after the last call).
- 3 compute an address inside an object (`Integer(Obj) + N`); the address of an embedded field
  passed by reference is written as the field itself for an untyped `var` parameter.

- 2 are routines whose index entry ends at the `ret` of their finally block: the code after the try
  statement (an x87 result read from `Result` in the frame, then the epilogue) is owned by the
  routine under a new checked rule in this round's `build.py` (TRYCONT): the entry pushes the
  address right after the handler stub as its continuation, the tail decodes contiguously to its
  `ret`, every jump stays inside the row and no index entry starts inside it.

    python decomp/experiments/game-template-bodies-60-20261123/verify.py

Source edits and runtime behavior are pending.
