# Template round 45: Result in the frame, record copies, constructors

29 bodies (3,493 bytes; 28 entries of the fixed index), lifted by `tools/d7_lifter` on 2026-11-24 and
compiled fresh and proved by this round's `build.py`, round 44's unchanged apart from names.

- **Result in the frame**: in a function with an implicit try/finally the result lives in a frame slot
  and is loaded into eax after the finally; that slot is `Result` itself, so every store to it is
  `Result := value` (`gen_try.py`, `TRYRES`).
- **Record copies** (`RECCOPY=1`, a search variant): adjacent dword copies through one register are
  one record assignment of a `TR<size>` field.
- **Locals the original did not have** (`permute.py --mode inline`) and constructors from the current
  lifter.

    python decomp/experiments/game-template-bodies-45-20261123/verify.py

Source edits and runtime behavior are pending.
