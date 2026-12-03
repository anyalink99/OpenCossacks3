# Template round 349: wave12 ordinary__rendr (delphi70)

Routines proved by wave 12 workers (2026-12-03): natural hand-written Pascal for game code with real class shapes;
callees and globals are dep_<VA>.

007644CC `TOSWFOWRender.PrepareLOS` (XFOWRender, 181 B; RENDR from the wave 8 REGA draft l4/LRbase.pas, itself from the
P5/P12 drafts): one-time setup of the line-of-sight cells and their lerp records. The `TOSWBaseSceneObject` view keeps
its virtual methods as `dep_<VA>` slots (V2, owner decision 2026-12-03 04:28). The guard is written
`if FLOSPrepared or (FLOSData.FCount = 0) then Exit;` and the loop body ends with `Lerp := nil;`, a dead nil store of the
pointer local after its last use (compiler hint H2077; dcc32 deletes the store). Its reference ranks Lerp above Self, so
Self is esi and Lerp is ebx, as in the native body. Owner decision 2026-12-03 13:52 (Q1) admits such a store narrowly:
a dead `X := nil` of a reference variable after its last use, only when it is the only form found and the
alternatives are documented. Alternatives tried, all keep Self in ebx and Lerp in esi (21 instruction differences in
the base form) unless noted:
- guard forms (wave 8 REGA margins, rules.md 8): `if not FLOSPrepared and (FLOSData.FCount <> 0) then begin .. end`
  (Self leads by 4), the Exit form (by 2), nested ifs (by 7), two Exits, an empty if branch (A1);
- code-identical spellings (REGA, wave 10 IDXC, wave 11 CODEX): `with` on the cell vs a cell local, Lerp local vs
  `with Lerp do` vs a with-temp on `FLerpData.FLerps^[I]`, `with FLOSData, FCells^[I] do`; `with FLOSData do` around the
  loop flips Lerp to ebx but adds an FLOSData temp in ebp (not native); Assert ($C-) references do not count;
- a standalone procedure with the render object as a parameter (wave 12 RENDR);
- unused leftover locals (A3), 1..40 of them at 3 positions (wave 11 CODEX l4v.py): no change up to 26, frame slots
  beyond;
- FMapX/FMapY and the cell's X/Y as TPoint fields copied by `FPos := FMapPos` (wave 12 RENDR): flips Self/Lerp, but any
  record copy (even 8 bytes) takes ebp out of the allocatable set and spills the loop counter (push ecx), which the
  native body does not do;
- the same dead store directly before `Lerp := FLerpData.FLerps^[I];` also gives 0 differences; the end-of-body form
  (clearing the pointer after its last use) is used. Delphi 7.1: body_size_differs, so the round compiles with 7.0.

`build.py` is round 246's. Every body is compiled fresh and
proved by the strict checkers and exact replay. Source edits and runtime behavior are pending.
