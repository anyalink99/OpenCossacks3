# RegExpr error reporting and cleanup

`TRegExpr.Error` is now available from the [original Pascal unit](../../recovered/pascal-regex/RegExpr.pas). It calls the existing `ErrorMsg` slot and raises an `ERegExpr` with the error code and compiler position. Delphi manages the four temporary strings in the registered finally frame. The dedicated checker covers the nonreturning `RaiseExcept` transfer, the exceptional cleanup, and the compiler's detached normal cleanup. The separate four-byte lexical `ReturnAddr` helper stays native with zero credit.

The [proof](proof.json) covers 215 bytes across the complete callable scope, including 41 compiler-emitted bytes outside the historical index. The report records the named runtime bindings, exception class layout, VMT slots, and literal and instruction relocations for exact replay.

Use `verify.py` under the active batch claim to reproduce the full proof. Use `check_installation.py` under the same claim to check fresh placement into a poisoned slot. For an edit, update the Pascal error routine, regenerate its proof, [build the mixed executable](../../recovered/README.md), and exercise compile-time and execution-time error paths in an owned process. Source-edit and runtime stages are pending.
