# Template round 67: Result and Exit

15 bodies (987 bytes; 11 entries of the fixed index), lifted by `tools/d7_lifter` on 2026-11-24 and
compiled fresh and proved by this round's `build.py`, round 66's unchanged apart from names.

All are functions that leave early with a value: a jump to the epilogue with the result already in
`eax` is `Result := X; Exit`. A then-branch that ends that way is not the start of an else part,
unless that else part ends at the same epilogue. One function assigns `Result` first and tests it
(`Result := FX; if Result <> nil then Exit; ...`).

    python decomp/experiments/game-template-bodies-67-20261123/verify.py

Source edits and runtime behavior are pending.
