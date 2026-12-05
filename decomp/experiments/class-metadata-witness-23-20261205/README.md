# Class metadata from compiled class witnesses, twenty-third route (V3b cells, selectable accepted layers, XTile)

Versioned follow-up of [class-metadata-witness-22-20261205](../class-metadata-witness-22-20261205/README.md): the same
witness compile, provenance kinds, natural() gate, ancestor rule, property gate, V2/V4 gates, memberless type-stub rule,
detached-TypeInfo unit and field evidence (Q-META10-1, Q-META11-1), segment TypeInfo unit (Q-META12-1), fork rule of
every group (Q-META12-2), sibling-build unit (sixteenth route), PACKAGEINFO unit (Q-META14-1), bindings, emitter and
replay; chunk prefix `class_metadata_witness_31t/`, measurement variables `CW23_*`. Skeleton:
`.local/wave13/META17/tools/mkw23.py`; rules: `mkrule23.py` (V3b), `mkrule23b.py` (L1); declarations: `mkdecl23a.py`,
`mkdecl23b.py` (same directory; `mk23.sh` rebuilds the directory; shared helpers `m17lib.py` and
`.local/wave13/META13/tools/m13lib.py`).

Every gate, rule and test of the twenty-second route is kept. Two rule extensions (coordinator decisions, standing rule
for extensions of approved rules) add one binding kind and one selectable group kind:

* **V3b** (Q-META17-1, extension of owner decision V3): the PPTypeInfo cell of an anonymous dynamic-array InitTable
  entry is selected when the unchanged V3 comparison holds (element type name/kind, element size, varType, unit name,
  managed flag, relocated self cell of the native TypeInfo) and the entries of the class InitTable that share the cell
  are the same entries in the native and in the compiled witness InitTable (binding `shared`, e.g. TOSWLensFlare's
  CC/D0 and D4/D8 pairs). `witness.fields` re-checks the compiled side (`witness.anonymous_witness`), verify the native
  side (`evidence.anonymous_binding`); every V3 row without `shared` stays unselected as before. Seven tests.
* **L1** (Q-META17-2, extension of the fifth-route rule and the first three routes' layer-group selection):
  declarations.json `accepted_layers` names accepted game code layers (a `pascal-game-template-bodies-*` source
  directory and its manifest bundle pin, each once; `evidence.selectable_layers`). Their own witness groups, which every
  route since the fifth compiles and compares but only the first three selected (for the layers accepted until then),
  are selectable like `declarations`, for classes read from the layer's accepted-layer units; every other gate is the
  same. verify requires each selected non-`declarations` group to be such a layer at its own directory, its
  accepted-layer files to carry that pin and no declared file, and each selected class to come from an accepted-layer
  unit. Four tests.

## Declarations

| Unit / layer | Classes |
| --- | --- |
| [XTile](declarations/XTile.pas) (new; RTTI unit of TXTileBlockLibrary, detached TypeInfo unit of TXTileBlock, EnumUnitName of the two enumerations) | TXTileScheme, TXTileType (names and EnumUnitName of their native TypeInfo 0x543AEC / 0x543B40, PropTypes of TXTileBlock's TileScheme / TileType); TXTileBlock (InstanceSize 0x3C; every own field except 10 is the field accessor of one published property of its detached TypeInfo record; 10 FMaterialLibrary: PropType TOSWMaterialLibrary, B2 TOSWCadenceAbleComponent, evidenced by the unit's reset routine sub_0054428C and the library copy routine sub_005443A4); TXTileBlockLibrary (1C, 20, 24: published field accessors NULLTileBlock, MaterialLibContainer, TileBlocksLibMatFileName) |
| [XTerrainData](declarations/XTerrainData.pas), [XResource](declarations/XResource.pas) (amended) | TXTerrainSet.FNULLTileBlock: TXTileBlock and TXResource.FTileBlockLibrary: TXTileBlockLibrary (their real PropTypes; the earlier routes typed them with the nearest declarable ancestor, B2, which the ancestor rule refuses once the group declares the class) |
| `accepted_layers` (L1) | XGlobalMap-20261203 (TXGlobalMapGenerator), XCameraTrack-20261204 (TXCameraTrack, TXCameraTrackPoint), OSWAtmosphere-20261203 (TOSWCustomAtmosphere), XCliff-20261204 (TXCliffBlockSet), XCastleGenerator-20261204 (TXCastleGenerator), XPatternMask-20261204 (TXPatternMask), XTileSmooth-20261204 (TXTileSmooth), OSWWin32Context-20261202 (TOSWContext): the accepted revisions' own declarations, unchanged |

## Selection

Measured selection (stacked on class-metadata-witness-22, installed in main): INTEG13's guarded pack E inventory
C:/Temp/integ12/inv-pack-E (main e50791db9, 5,613,378): **260 B** in 36 ranges (65 fields, 19 classes):

* InstanceSize cells (44 B): TXTileBlock, TXTileBlockLibrary (declarations); TXGlobalMapGenerator, TXCameraTrack,
  TXCameraTrackPoint, TOSWCustomAtmosphere, TXCastleGenerator, TXCliffBlockSet, TXPatternMask, TXTileSmooth,
  TOSWContext (L1 layer groups);
* InitTable entries (216 B): 34 anonymous dynamic-array PPTypeInfo cells (V3b, 136 B: TXGlobalMapGenerator 36,
  TXCameraTrack 16, TOSWCustomAtmosphere 8, TXCastleGenerator, TXTileSmooth, TXPatternMask 4 each from the L1 layers;
  TXPattern 20, TXTopology 16, TXPath 8, TOSWWAVFile / TOSWMP3File / TOSWOGGFile 12, TXCollisionMask 4, TOSWPak 4 from
  the declarations group, whose offset dwords the earlier routes own) and 20 offset dwords (80 B: TXGlobalMapGenerator
  36, TXCameraTrack 16, TOSWCustomAtmosphere 8, TXCliffBlockSet 8, TXCastleGenerator, TXTileSmooth, TXPatternMask 4
  each).

Provenance: accepted-layer 240 B, declared 20 B. Witness classes 897 (witness-22: 895), accepted 764 (762); mismatches
(11), unit forks (122) and the three accepted-layer compile failures are those of the twenty-second route. No overlap
with the pack F claims (ofr16, rbl8, daf3, ig25). Install after class-metadata-witness-22; the final selection is
re-measured on the integrator's inventory of that main revision (expected numerator +260).

## V2 / V4 / dead nil uses

B2 field: TXTileBlock.FMaterialLibrary (TOSWMaterialLibrary, declared as TOSWCadenceAbleComponent). No V2 items, no V4
items and no dead nil uses. Full EXE checkpoint, source-edit and runtime stages are pending.

## Notes for later routes

* The XCameraTrack revision names most track fields itself (they do not reach the game image). The sibling editors'
  RTTI (Cossacks 3, Real Warfare and XIII Century editor.exe) publish real names for several of them, e.g.
  TXCameraTrackPoint RotationMode (08), LerpModeMove / LerpModeLocalMove (09 / 0A), AccelerationModeMove /
  AccelerationModeLocalMove (0B / 0C), TargetCoord (10), LocalEyeCoord (14), MoveStepInterval (18), MoveStep (1C),
  LocalMoveStepInterval (20), LocalMoveStep (24) and TXCameraTrack SmoothStartPoint / SmoothEndPoint (34 / 38); a
  naming revision of that layer is possible. The selected bytes do not depend on the names.
* Accepted layers whose classes fail only on published properties (the revisions declare no published section):
  OSWLensFlare (TOSWLensFlare), XClouds (TXCloudsBlock), XDecal (TXDecal), XCameraTrack (TXCameraTrackList), XCliff
  (TXCliffBlock). Layers whose class declarations are not natural(): XMapGenerator (TXMapGenerator F20 .. F78; the
  sibling editors publish RandKey, FinalWidth, FinalHeight, Delta, BorderEnabled, MinHeightOnMap, MPatternCount,
  BPatternCount, MapPatFactor, BorderPatFactor, ..., ConnectedIndices, UnconnectedIndices), OSWWin32Context
  (TOSWWin32Context F44, F64), XHeightField (TXHeightField), the XProgressBar revision's OSWGui (FTag180 blocks the
  OSWGui family), RealUnits XWideTable (TXWideStack.F4) and XStateMachine (TXStateMachineStack F4, F8).
