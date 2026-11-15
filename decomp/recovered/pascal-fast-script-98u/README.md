# Selection bounds and screen query adapters

SelectBounds and SelectScreen replace 216 indexed bytes. Both require a spatial
manager and nonzero mode, clear the existing result list, populate it through the
native spatial query, and pass the result list and mode to native selection policy.
The bounds adapter preserves its 48-byte by-value array of four 3D corners and
selects one of two query services using the native manager flag at +10. The screen
adapter forwards four Integer coordinates and the borrowed player filter unchanged.

Stage 98t's actual selection manager and stage 81 list/world/spatial/vector/player
types are reused. The hidden bounds copy lives on the current stack; all object
and player pointers are borrowed. No allocation, ownership transfer or source VMT
installation is performed. Empty compiler anchors are never installed or credited.

The Spatial call resolves stage 98t's proved source at 0075E50C without duplicate
credit. Native selection policy 0075E104 and spatial queries 00824778, 00824A18,
008242A8 remain external, as do native result-list lifetime and virtual Clear.
Recovering the shared selection policy and query algorithms is the next dependency
step; this increment does not complete editor selection or rendering.

Edit SelectionQueries98.pas and reproduce exact baseline source/MAP/full-CFG/replay
through shared claim/run with
`python decomp/experiments/fast-script-98u/verify.py`. No full-image edited behavior,
interactive selection, natural game frame or ownership-lifetime test was performed.
The parent owns aggregate main integration and publication.
