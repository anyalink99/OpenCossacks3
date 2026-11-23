# Unit initializations and finalizations, round 11

312 compiler-generated unit routines (2,886 bytes):

- 304 `Initialization` routines of game and OSW units with nothing to initialize
  (`sub dword ptr [counter], 1; ret`, 8 bytes each). They lie outside the fixed index and are
  counted as outside-index bytes. Their boundaries come from IDR's unit names, the exact
  8-byte decode and the unit's init counter.
- 8 `Finalization` routines with explicit finalization statements: `Release;`,
  `Release(G);`, `G.Free; G := nil;`, followed by the automatic clearing of the unit's
  `AnsiString` globals.

The source is a unit with `initialization`/`finalization` sections; Delphi 7 names the
initialization routine after the unit in the MAP (`GBxxxxxxxx.GBxxxxxxxx`), so its compiled
extent is bounded by the native size. The unit's private init counter is bound by the same
narrow rule as in [round 10](../game-template-bodies-10-20261123/README.md), now also for
`sub dword ptr [counter], 1` in initialization routines. Globals are `dep_<VA>` declared
boundaries. Nothing here gets credit for the counters or globals.

    python decomp/experiments/game-template-bodies-11-20261123/verify.py

Source edits and runtime behavior are pending.
