# Initialized DATA globals, batch 32 (batch 31 code): the collision dispatch tables of SpatialPairs100

Code: [initialized-globals-31-20261208](../initialized-globals-31-20261208/README.md) (batch 2 code + `slot`) unchanged
except names (unit `InitializedGlobals32`, chunk prefix `initialized_globals_32_33/globals_`, witness
`InitializedGlobals32Witness`) and one more demonstration edit variant in verify.py `edit_unit` (a pointer array whose
first two cells differ swaps them; the mixed-build challenge still requires that only that object's bytes change).
Wave 14 POOL17, COORDINATOR 2026-12-08 (DATA14W blocked cells, agreed with DATA14W).

Stacked on the source revision [game-template-bodies-SpatialPairs-20261208](../game-template-bodies-SpatialPairs-20261208/README.md),
which makes the 16 targets plain interface routines of one unit; batch 2's unchanged rules then hold: every dword is a
relocated cell (`relocation` type source) whose target is the entry of an accepted installed plain interface routine
(`code_entries`). The native code reads the 64 B as four 2x2 tables (four `lea edx, [edx*8 + table]` readers), so the
census cuts it into four objects.

Selection (inventory C:/Temp/integ15/inv-pack-6, worktree of main 4b5486b73 + the SpatialPairs revision frozen in the
clone, bd4ed38bb): 4 objects, 64 B.

| Object | Value |
| --- | --- |
| G008FA6B4: array[0..3] of Pointer | RectanglesOverlapNoMargin, RectangleCircleOverlapNoMargin, CircleRectangleOverlapNoMargin, CirclesOverlapNoMargin |
| G008FA6C4: array[0..3] of Pointer | BoxesOverlapNoMargin, BoxSphereOverlapNoMargin, SphereBoxOverlap, SpheresOverlapNoMargin |
| G008FA6D4: array[0..3] of Pointer | RectanglesOverlap, RectangleCircleOverlap, CircleRectangleOverlap, CirclesOverlap |
| G008FA6E4: array[0..3] of Pointer | BoxesOverlap, BoxSphereOverlap, SphereBoxOverlapMargin, SpheresOverlap |

Demonstration edit: G008FA6B4's first two entries swapped. excluded-reservations.json: `reservations.py` on
`recovery.py status` plus the five intervals DATA14W keeps. Claim 3199dfb3 (0x8FA6B4..0x8FA6F4). Install as batch 29
(`verify.py --install`, inputs-sha256.json from the proof, `verify.py`, pm check, register
`.local/wave13/POOL17/registration-ig32.py.txt`), after the SpatialPairs revision is frozen in main. Follow-up: the 16
HIGHLOW words (next RELOC round). Pending: source-edit/runtime stages; full-EXE checkpoint.
