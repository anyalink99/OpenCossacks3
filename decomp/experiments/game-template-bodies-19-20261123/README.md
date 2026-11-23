# Constructors and branches from the lifter, round 19

81 game and OSW routines (6,400 bytes, all indexed):

- 64 constructors whose bodies need the branch-aware lifter. `gen_ctor2.py` recognizes the
  four Delphi 7 constructor frames (`ClassCreate` ... `AfterConstruction`, Self in `esi` or
  `edi`, the first parameter in `ecx`) and lifts the body with the lifter of
  [round 16](../game-template-bodies-16-20261123/README.md). The first call on Self with
  `edx = 0` becomes `inherited Create(...)` bound to the parent's native constructor;
  constructors without one derive from `TObject` directly. Objects created through a
  class-reference cell become `TItem.Create(...)` on a `class of` variable at that cell.
- 17 more routines with forward branches, after the lifter learned that arguments pushed
  while fewer than two registers carry arguments are `Single` values (Delphi passes
  `Single` parameters on the stack).

Every body is compiled fresh and proved by the strict `prove_body` and exact replay.

    python decomp/experiments/game-template-bodies-19-20261123/verify.py

Source edits and runtime behavior are pending.
