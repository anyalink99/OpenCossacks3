# Template round 49: var string parameters and registers set in both arms
n72 bodies (4,343 bytes; 39 entries of the fixed index, 33 outside it).

Bodies lifted by `tools/d7_lifter` on 2026-11-24 and compiled fresh and proved by this round's
`build.py`, round 48's unchanged apart from names.

- **var AnsiString parameters** (`VARSTR`): a string assignment (`@LStrAsg`, `@LStrClr`) whose target
  address is a parameter assigns to a `var S: AnsiString` parameter.
- **Registers set in both arms** (`BRMERGE`): a callee-saved register not live before an `if/else` but
  set in both arms is one local, stored in each arm (`if A <> nil then L := TX.Create(..) else
  L := nil; Result := L`).
- Variant searches over the new lifts (`permute.py --mode with|inline|order`).

    python decomp/experiments/game-template-bodies-49-20261123/verify.py

Source edits and runtime behavior are pending.
