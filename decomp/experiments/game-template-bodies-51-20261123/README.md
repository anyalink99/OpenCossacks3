# Template round 51: event handler calls

38 bodies (1,832 bytes), lifted by `tools/d7_lifter` on 2026-11-24 and compiled fresh and proved by
this round's `build.py`, round 50's unchanged apart from names.

A method pointer (`procedure(...) of object`, e.g. an `OnChange` event) is called as
`mov eax, [obj + N + 4] ; call dword ptr [obj + N]`: the data (the handler's Self) at +4, the code at
+0, the arguments in edx and ecx. The lifter (`MPTR`) writes a field `F<N>: TMP.. = procedure(...) of
object` and calls it; Delphi's `Assigned(FOnX)` test, `cmp word ptr [obj + N + 2], 0` (the high word
of the code pointer), is written as `Assigned(F<N>)`. Two bodies come from the lifter variant matrix.

    python decomp/experiments/game-template-bodies-51-20261123/verify.py

Source edits and runtime behavior are pending.
