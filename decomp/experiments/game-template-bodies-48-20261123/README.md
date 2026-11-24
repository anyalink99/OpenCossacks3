# Template round 48: try/except rows with literal operands

3 routines (480 bytes) outside the fixed index whose bodies contain `try ... except` and load an
AnsiString literal. They are proved by the accepted `d7_except_link` profile and replayed by
`d7_except_install`, in a layer of their own (as round 38). `build.py` is round 47's plus one
change: the exception path now runs the same checked operand binders as ordinary rows before the
proof (literal records compared byte for byte, imported-data cells, float constants). Without them an
exception row that loads a literal could not pass the check that every native target is bound.

Out-of-index ownership: working-index deferred rows named by IDR; the strict exception profile proves
the whole extent to its terminal `ret`.

    python decomp/experiments/game-template-bodies-48-20261123/verify.py

Source edits and runtime behavior are pending.
