# Game routines from shape templates, round 9: globals, factories and accessors

157 routines (2,088 bytes, all indexed) from the pools that remained after rounds 7 and 8:
unowned single-chunk 6–96 byte routines outside the stock RTL/VCL units and outside other
contributors' claims, with or without relocations.

| Shape | Source form |
|---|---|
| global reads and writes | `Result := G`, `Result := G^`, `G := V`, `G^ := V` (`stdcall`), `Result := G <> nil` |
| globals reached through a pointer | `Result := PBoolean(G)^`, `PSingle(G)^`, `S := PAnsiString(G)^` |
| lazy singletons | `if G = nil then G := TItem.Create(nil); Result := G` |
| factories | `Result := TItem.Create`, `Result := TItem.Create(A)` through a class-reference cell |
| lazy fields | `if FX = nil then FX := TItem.Create` |
| release helpers | `if G <> nil then begin Release(G); G := nil end`, `if FX <> nil then begin FX.Free; FX := nil end` |
| small methods | `if V <> FV then begin FV := V; FB := False end`, `Result := 5 in FS`, `if FX <> nil then FX.M` |
| empty `stdcall` stubs | `procedure X(P0, P1: Pointer); stdcall; begin end` |
| literal arguments | `M('text')` with the literal written in the source |

Globals are `dep_<VA>` unit variables bound to the native cells (declared boundaries, no
credit). String literals are text in the source and are bound only after both literal records
are checked byte for byte (`build.py`, as in [round 8](../game-template-bodies-8-20261123/README.md)).
Every body is compiled fresh and proved by the strict `prove_body` and exact replay.

    python decomp/experiments/game-template-bodies-9-20261123/verify.py

Source edits and runtime behavior are pending.
