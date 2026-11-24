# Template round 61: fields passed by address

8 bodies (1,788 bytes; 3 entries of the fixed index), lifted by `tools/d7_lifter` on 2026-11-24 and
compiled fresh and proved by this round's `build.py`, round 60's unchanged apart from names.

Most of them stream fields: `Stream.Read(FValue, 1)` passes the address of a field
(`lea edx, [obj + N]`) to an untyped `var` parameter with its size. A field that is used only by
address is declared as long as the gap to the next field (`Byte`, `Word` or a byte array), so
neighbouring one-byte fields no longer overlap a dword.

    python decomp/experiments/game-template-bodies-61-20261123/verify.py

Source edits and runtime behavior are pending.
