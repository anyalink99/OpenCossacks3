# Template round 66: byte results, Int64 clears and saved arguments

19 bodies (982 bytes; 14 entries of the fixed index), lifted by `tools/d7_lifter` on 2026-11-24 and
compiled fresh and proved by this round's `build.py`, round 65's unchanged apart from names.

- Byte functions that return a byte global or a byte array element (`mov al, [G]` without the
  `xor eax, eax` an Integer result needs).
- `Int64` fields set to 0: two immediate zero stores to adjacent dwords.
- Functions with an `ebp` frame that return Boolean (`mov al, 1` / `xor eax, eax`), and calls that
  read no register while an argument of a later call is saved on the stack (`push eax ...
  pop edx`): the saved value is no argument of the call in between.

    python decomp/experiments/game-template-bodies-66-20261123/verify.py

Source edits and runtime behavior are pending.
