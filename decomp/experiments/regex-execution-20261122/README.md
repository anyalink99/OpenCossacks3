# TRegExpr Match Execution

Installed two Delphi bodies totaling 461 bytes. `TRegExpr.ExecPrim` selects the
search position and calls `TRegExpr.RegMatch` from three proven sites. `RegMatch`
updates match-boundary arrays in the existing instance. Instance type, parameters,
MAP, full CFG, and source operands are verified for both bodies.
The code follows the historical source loop that checked end-of-string before
each attempt on the general branch.

The external caller entry remains `TRegExpr.Exec`. String pointers are borrowed
for the duration of the call. `MatchPrim`, virtual error reporting, and
`AnsiString` management use the preserved native ABI.

`python decomp/experiments/regex-execution-20261122/verify.py` recompiles
[RegExpr.pas](../../recovered/pascal-regex-execution/RegExpr.pas)
and verifies exact placement. To edit, start from that file, update affected
proofs, and run `python decomp/decomp.py mixed build`.
End-to-end edit testing and live game scenarios remain pending.
