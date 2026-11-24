# Template round 64: set constants, `as` and framed constructors

27 bodies (2,465 bytes; 14 entries of the fixed index), lifted by `tools/d7_lifter` on 2026-11-24
and compiled fresh and proved by this round's `build.py`, round 63's unchanged apart from names.

- 17 constructors add flags from a typed set constant: `mov al, [Self + N]; or al, [const]` is a set
  union, `Byte(TS8(F) + TS8(Const))`. Written as a byte `or`, the compiler loads the constant
  first; a set operation loads the left operand first, as the native code does.
- 5 constructors take stack parameters (e.g. `Single`), so they have an `ebp` frame while the
  allocation flag stays in `bl`.
- 5 bodies call `System.@AsClass`: `TView(Obj as TC<VMT>)`, the class bound to the native one by
  the checked VMT self-pointer rule already used for `is`.

    python decomp/experiments/game-template-bodies-64-20261123/verify.py

Source edits and runtime behavior are pending.
