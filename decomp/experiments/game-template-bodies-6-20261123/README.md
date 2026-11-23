# Game routines from shape templates, round 6: mid-size methods

10 game methods of 32-69 bytes (432 bytes, all indexed) in `XQueryMachine`,
`XBehaviours`, `XAIRegion`, `XPlayer`, `XCamera`, `XGameObject`, `XViewFrustum` and the
state-machine form. Each was written by hand as one source form in `generator.py`
after [round 5](../game-template-bodies-5-20261123/README.md) showed that fields compared
in memory and read again are `AnsiString`. Every body is compiled fresh and proved by
the strict `prove_body` and exact replay in `build.py`.

| Routine | Source form (placeholder names) |
|---|---|
| `XQueryMachine` 0x5E16F4 | `X := Find; if X <> nil then X.Add(P, Self, K)` (the callee of the round-5 guards) |
| `XQueryMachine` 0x5E364C | `FX.M2(FX.M1(P))` |
| `XBehaviours` 0x61A8A8 | `if (FS <> '') and (Owner <> nil) then Owner.M(FS)` |
| `XBehaviours` 0x625080 | `I := FL.IndexOf(P); if I <> -1 then begin FL.Delete(I); FM.M(I) end; FN := -1` |
| `XAIRegion` 0x768460 | `if FS <> '' then if not FB then P.M1(FS) else P.FA.M2(FS)` |
| `XPlayer` 0x78D890 | `if P <> nil then FX := Global.M(P) else FX := nil` |
| `XCamera` 0x7A8E94 | `if (FI = 0) and (Length(FB) > 0) and (Length(FA) > 0) then M(FB, FA); Result := FI` |
| `XGameObject` 0x7CE3FC | cached lookup: `if FI < 0 then FI := FX.FA.FB.M(FX.FC.FD); Result := FI` |
| `XViewFrustum` 0x82B4D0 | `M1; M2; FX.M3(P)` |
| state-machine form 0x8C1A34 | `if FX <> nil then Global.M(FX.FY.FZ, nil)` |

Names, prototypes and field types are hypotheses that reproduce the code, not original
declarations. Calls into unrecovered code are declared boundaries in `targets.json`; they
get no credit and are not installed. Class views are borrowed: never allocate or free
through them.

    python decomp/experiments/game-template-bodies-6-20261123/verify.py

Source edits and runtime behavior are pending.
