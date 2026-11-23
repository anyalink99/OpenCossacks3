# Game routines from shape templates, round 7: typed accessors and a wider pool

375 routines (5,760 bytes, all indexed). Two sources of candidates:

- **Property accessors.** `tools/recovery_class_oracle.py` reads each class's VMT metadata
  from the EXE: the managed-field init table and the published property RTTI. That gives
  field offsets and types, property names and getter/setter addresses. Accessors therefore
  come with their receiver class, the property they implement and its type.
- **A wider pool.** Unowned single-chunk routines of 6–96 bytes without relocations in
  every unit except the stock RTL/VCL ones (those should come from real Delphi sources).
  This mostly means the OSW GLScene fork (`OSWScene`, `OSWTexture`, `OSWSound`, …) and
  IDR's unnamed units. Routines claimed by other contributors were excluded.

`drive.py` runs every earlier generator (`gen1.py` = round 1 … `gen6.py` = round 6) and the
two new ones over the candidates, and keeps the first source variant that proves at each
address. Every body is compiled fresh and proved by the strict `prove_body` and exact
replay in `build.py`.

New source forms:

| Shape | Source form |
|---|---|
| `Single` getters (`push ecx; …; fld dword ptr [esp]; pop edx`) | `Result := FX.FY.FV` with `FV: Single`, also behind a global getter or a Boolean choice |
| Setters that copy the argument (`mov ecx, edx`) | `FClipCursor := Value; Update(FClipCursor)`: the field is read back after the assignment |
| Color setters (`add edx, 18h`) | `FX.SetColor(Value.FColor)` passing a record field by reference (`const C: TV4`) |
| Change guards and clamps | `if FB <> Value then FB := Value`, `if Value < Lim then FV := Value else FV := Lim` |
| String setters | `FS := Value; FI := -2` |
| Destructors | `FA.Free; …; inherited Destroy` with the parent destructor bound to its native address |
| Empty or pass-through `stdcall` stubs | `procedure X(V: Pointer); stdcall; begin end`, `Result := V` |

Names, prototypes and field types are hypotheses that reproduce the code, except where
the oracle supplies them. Calls into unrecovered code are declared boundaries in
`targets.json`; they get no credit and are not installed. Class views are borrowed: never
allocate or free through them.

    python decomp/experiments/game-template-bodies-7-20261123/verify.py

Source edits and runtime behavior are pending.
