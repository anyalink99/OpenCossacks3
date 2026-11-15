# Terrain editing across eight neighboring height tiles

Five exact Pascal methods replace3224 indexed bytes. RaiseHeight, LowerHeight,
Plateau, Smooth and RandomHeight translate the central terrain edit into each of
the eight neighboring tile coordinate spaces, preserving original call order,
vertical-axis inversion, signed half-size arithmetic and per-call border rounding.
Each returns immediately when Terrain is nil. The main terrain is handled by the
retained caller; this layer dispatches only the eight neighbors.

The borrowed terrain view exposes tile references+A8..C4, dimensions object+114
and Single border+118. Dimensions provide Integer width+D4 and height+D8. These
views do not allocate, copy or free native objects. Native tile editing retains
height storage and lifetime policies. Radius is the original narrowed byte;
round-shape and reproduce remain byte Boolean parameters, delta remains Single.
Caller evidence includes published RaiseTerrain/LowerTerrain/PlateauTerrain/
SmoothTerrain/RandomHeightTerrain DWS declarations and their native forwarders.

No helpers or source VMTs are installed. Retained boundaries are border rounding
004A698C and per-tile services0059BAB0/0059BAD0/0059BAF8/0059BD88/0059C000. Their
recovery and native terrain ownership are next dependencies. Reproduce exact
source/MAP/complete-CFG/replay proof with
`python decomp/experiments/fast-script-98l/verify.py` through shared claim/run.

No owned terrain editing/render test or full-image source-edit demonstration ran
in this increment. Proof flags remain false; the parent integrates the common EXE.
This makes neighbor dispatch editable but does not complete terrain editing or
eliminate retained native heightfield implementation dependencies.
