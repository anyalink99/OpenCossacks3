# Game routines from shape templates, round 4

25 game routines (680 bytes, all indexed), continuing
[round 3](../game-template-bodies-3-20261123/README.md) with the same method:
hand-written source variants per shape or address in `generator.py`, the first variant
that proves is kept, and every body is compiled fresh and proved by the strict
`prove_body` and exact replay in `build.py`.

| Shape | Source form |
|---|---|
| set bits | `if V then Include(FS, N) else Exclude(FS, N)` (four setters of one flag byte) |
| call sequences | `FA.M; FB.M; FC.M`, `FX.M(3); FX.M(2)`, `M1(nil); M2(nil)`, `if FB then begin M1; M2 end` |
| owner links | `FX.FO := Self; M; FX.N` |
| guarded updates | `if P <> FX then begin M; FX := P end`, `I := Find; if (I >= 0) and (I < FC) then FS := I` |
| clears | `if FX <> nil then FX.Done; FX := nil; Result := 0`, `FreeAndNil(FX); FY := nil` |
| others | `FS := S; FX := 0` (string field), `Result := FL.IndexOf(P) >= 0` (`setge`), `Single` parameters forwarded to a field's method, `stdcall` forwarders |

Not covered: seven guarded calls that re-read a field and keep Self in `ebx`
(`cmp [ebx+N],0; ...; mov edx,[ebx+N]`), and several forwarders that keep arguments in
`ebx`/`esi` although they are used once. `Assigned(FX)` and a `TObject` result did not
reproduce them.

Names, prototypes and field types are hypotheses that reproduce the code, not original
declarations. Calls into unrecovered code are declared boundaries in `targets.json`; they
get no credit and are not installed. Class and record views are borrowed: never allocate
or free through them.

    python decomp/experiments/game-template-bodies-4-20261123/verify.py

Source edits and runtime behavior are pending.
