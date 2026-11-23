# Game routines from shape templates, round 3

63 short game routines (870 bytes, all indexed) from the same candidate list as
[round 1](../game-template-bodies-20261123/README.md) and
[round 2](../game-template-bodies-2-20261123/README.md). These shapes mostly occur once,
so `generator.py` lists hand-written source variants per shape or address (up to three);
the first variant that proves is kept. Every body is compiled fresh and proved by the
strict `prove_body` and exact replay in `build.py`.

| Shape | Source form |
|---|---|
| flag and field tests | `Result := FX <> nil`, `Result := 0 in FS`, `Result := FA and FB` |
| guarded stores | `if V >= 0 then FV := V`, `if FA then FB := False`, `if V <> FB then FB := V` |
| stores and clears | `FB := B; FC := C`, `FA := -1; FB := 0` (`Single`), `V[0..3] := 0.5, 0.5, 0.5, 0` |
| field chains | `FX.FY.Method`, `FX.FL^[I]`, `FX.FY := V` through second borrowed views |
| argument shuffles | `Dep(B)`, `Dep(A, C)`, `Dep(A, B, True)`, `Dep(A, False)` |
| constant results | `Result := True/False/0` with `Single` or `stdcall` stack parameters |
| string clears | `Result := ''` for `AnsiString` results passed in `edx`/`ecx` |
| others | `High(FA) + 1`, `FA * FB` (byte by integer), an empty overriding destructor, `Dec(P.FR); if P.FR <= 0 then P.Free`, `FreeAndNil(FX)` behind a nil check, a recursive call through a field |

Not covered: three setters copy the argument to `ecx` before storing it
(`mov ecx, edx`); none of the tried source forms reproduces the copy.

Names, prototypes and field types are hypotheses that reproduce the code, not original
declarations. Calls into unrecovered code are 30 declared boundaries; they get no credit
and are not installed. Class and record views are borrowed: never allocate or free
through them.

    python decomp/experiments/game-template-bodies-3-20261123/verify.py

Source edits and runtime behavior are pending.
