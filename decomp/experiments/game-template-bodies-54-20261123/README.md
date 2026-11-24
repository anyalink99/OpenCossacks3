# Template round 54: typed constants in the code section

18 bodies (1,548 bytes; 15 entries of the fixed index), lifted by `tools/d7_lifter` on 2026-11-24 and
compiled fresh and proved by this round's `build.py`.

Fifteen of them read constants that Delphi kept in the code section. The lifter declares each as a
typed constant with the native value (`const dep_<VA>: Integer = <value>;`). `build.py` is round 53's
plus one checked rule, `tconst_bindings`: a compiled memory operand of a non-x87 instruction is bound to
the native operand of the same instruction only when the instructions agree apart from the address,
the native address lies in an executable section, the compiled one in an initialized section, and
both hold the same bytes over the operand width (as `float_bindings` does for x87 constants). The
bound constants are listed in `proof.json`; their bytes are not credited.

The others come from the current lifter (Boolean field results, the lifter variant matrix).

    python decomp/experiments/game-template-bodies-54-20261123/verify.py

Source edits and runtime behavior are pending.
