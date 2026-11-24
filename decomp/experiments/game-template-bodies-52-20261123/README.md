# Template round 52: Single call results as arguments, movsd record copies

14 bodies (3,137 bytes; 11 entries of the fixed index), lifted by `tools/d7_lifter` on 2026-11-24 and compiled fresh and proved by
this round's `build.py`, round 51's unchanged apart from names.

- **Single arguments from the previous call**: `add esp, -4 ; fstp dword ptr [esp]` pushes a Single
  argument; when the x87 stack is empty there, the value is the Single result the previous call left
  in st(0).
- **movsd record copies**: `[push esi ; push edi ;] lea esi, [S + a] ; lea edi, [D + b] ; movsd * k`
  copies a record of 4k bytes from one field to another; it is written as one record assignment.
- Further bodies from the variant searches (`permute.py --mode with|inline`) over these lifts.

    python decomp/experiments/game-template-bodies-52-20261123/verify.py

Source edits and runtime behavior are pending.
