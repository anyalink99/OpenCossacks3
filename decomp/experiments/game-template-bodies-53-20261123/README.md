# Template round 53: loops with ebp registers and without an index

12 bodies (1,224 bytes; 10 entries of the fixed index), lifted by `tools/d7_lifter` on 2026-11-24 and
compiled fresh and proved by this round's `build.py`, round 52's unchanged apart from names.

- `for` loops whose counter or index is kept in ebp (frameless routines use it as a register
  variable).
- `for I := .. do` loops whose index the body never reads: the compiler keeps only the counter,
  `dec C ; jne LOOP`.
- Further bodies from the variant searches (`permute.py --mode with|inline|order`).

    python decomp/experiments/game-template-bodies-53-20261123/verify.py

Source edits and runtime behavior are pending.
