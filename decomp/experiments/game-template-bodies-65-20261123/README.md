# Template round 65: Double fields cleared, Result as a branch variable

25 bodies (2,556 bytes; 19 entries of the fixed index), lifted by `tools/d7_lifter` on 2026-11-24
and compiled fresh and proved by this round's `build.py`, round 64's unchanged apart from names.

- 19 clear `Double` fields: `F := 0` for a Double compiles to one `xor ecx, ecx` and two dword
  stores (`mov [F], ecx; mov [F + 4], ecx`), unlike two Integer fields (one `xor` each) or an
  `Int64` (two immediate stores). 11 of them are constructors.
- 7 functions set `Result := 0` first and assign `Result` again inside a branch: the lift used to
  write a branch local, initialised where the branch began, and copy it into `Result` at the end.
  The initialisation now stays where the register is zeroed, and a branch local that is only
  assigned and returned is `Result` itself.

    python decomp/experiments/game-template-bodies-65-20261123/verify.py

Source edits and runtime behavior are pending.
