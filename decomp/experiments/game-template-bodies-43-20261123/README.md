# Template round 43: arrays, branch locals and declaration order

37 entries of the fixed index (2,106 bytes), lifted by `tools/d7_lifter` on 2026-11-24 and compiled
fresh and proved by this round's `build.py`, round 42's unchanged apart from names.

- **Array elements**: `[base + index*w]` with the scale equal to the element width is `P^[I]`
  through a pointer-to-array cast (`PA4(F10)^[I]`); `[obj + index*w + disp]` is a static array
  field of the object (`F10[I]`, declared as one element so the layout keeps the following fields).
- **Branch locals**: a callee-saved register that holds a value before an `if` and is reassigned
  inside it is a local: `L := old; if c then L := new`.
- **Declaration order** (`permute.py`): Delphi 7 assigns callee-saved registers to locals partly by
  declaration order; units whose code matched but whose registers were swapped prove with the same
  locals declared in another order.

    python decomp/experiments/game-template-bodies-43-20261123/verify.py

Source edits and runtime behavior are pending.
