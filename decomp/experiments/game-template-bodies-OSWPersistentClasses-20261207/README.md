# Source revision: TPersistentObjectList.Create in its real unit OSWPersistentClasses

No byte credit. One accepted row moves into a revision layer whose unit is the real OSWPersistentClasses (the RTTI unit
name of TPersistentObject/TPersistentObjectList), see
[the unit README](../../recovered/pascal-game-template-bodies-OSWPersistentClasses-20261207/README.md):

| VA | Bytes | Revised layer (rows kept) | Old symbol | New symbol |
| --- | ---: | --- | --- | --- |
| 0x89DD0C | 64 | game-template-bodies-12-20261123 (its other rows kept) | GB0089DD0C.TV0089DD0C.Create | OSWPersistentClasses.TPersistentObjectList.Create |

IDR name `OSWPersistentClasses.TPersistentObjectList.Create`. The builder is the x64_InstrStream revision's (XCollisionMask
/ XCliff v2 / round 315's) with the names changed; verify.py is that revision's with COUNT/BYTES 1/64. The earlier
layer keeps its other rows (partial revision); its own verify.py describes the layer as first installed.

Purpose: the layer compiles the whole unit, so TPersistentObject's interface block (thunk padding, IMT, IntfTable) lies
at the native distances from its VMT (DCC32 7.1/7.0 oracle: run 2, IMT 3 mod 4, VMT at unit offset $1BC). A
compiled-typeinfo batch by the version 1 rule, paired by the TPersistentObject VMT, then owns those bytes (coordinator
decision 2026-12-07 05:10). The only change beyond the legacy unit that touches the layout is natural: GLScene's
`TVirtualWriter.WriteBoolean` replaces the placeholder MatchReservedSlotC in the same slot.

Bindings (targets.json): TPersistentObject.Create 0x89D73C (inherited call, native boundary, not installed here) and
the file-stream factory `OSWApplicationFileIO.dep_004C32FC` (0x4C32FC; eliminated from the selected body's bindings).
Dry build: 1 fn / 64 B full_pascal_exact.

Owner/coordinator decisions used: source revision route, B2-style boundaries (dep_<VA> for unevidenced names), the
coordinator decision of 2026-12-07 05:10 (WriteBoolean is natural). Behavior and source-edit tests: pending.
