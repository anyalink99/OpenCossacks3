# TRegExpr Message Dispatcher

Installed 870 bytes of Pascal for `TRegExpr.ErrorMsg`. Slot 1 of the self-verifying
VMT, instance size, and detailed Delphi 7 MAP link the source implementation to
the binary entry. Both jump tables' CFGs, the default path, and all address
operands are verified. Result assignment uses the original `System.@LStrAsg`
ABI. Ownership of the `TRegExpr` instance remains with the caller.

A separate carrier preserves 37 original message texts, including two original
spellings, and leaves error code 2000 on the shared unknown-error branch.
The earlier `regex-62` carrier retains its own inputs and proofs.

From the clone root, `python decomp/experiments/regex-error-dispatch-20261122/verify.py`
recompiles the carrier, compares MAP and full CFG, and replays exact
placement. Edit the dispatcher in [RegExpr.pas](../../recovered/pascal-regex-error-dispatch/RegExpr.pas).
After edits, re-verify table bindings, values, and ABI, then run standard
`python decomp/decomp.py mixed build` to build the full EXE, where branches can
be tested by calling `ErrorMsg` with known and unknown codes.
Full-EXE edit testing and in-game execution remain pending.
