# Class metadata from compiled class witnesses, twenty-eighth route (terrain data classes)

Versioned follow-up of [class-metadata-witness-27-20261205](../class-metadata-witness-27-20261205/README.md): the same
witness compile, provenance kinds, natural() gate, ancestor rule, property gate, V2/V3/V3b/V3c/V4/V5 gates, memberless
type-stub rule, unit-evidence kinds, dword-pair items, selectable accepted layers (L1), Q-META19-1 pairing, bindings,
emitter and replay; chunk prefix `class_metadata_witness_31y/`, measurement variables `CW28_*`. Skeleton:
`.local/wave13/META19/tools/mkw28.py`; declarations: `mkdecl28a.py`, `mkdecl28b.py`; `mk28.sh` rebuilds the
directory; shared helpers `m19lib28.py` and `.local/wave13/META13/tools/m13lib.py`.

Every gate, rule and test of the twenty-seventh route is kept unchanged (its 160 tests keep their expectations). The
route adds declarations only (TERRAIN follow-up, COORDINATOR Q-META19-2, BRIEF 2026-12-05 22:21):

* **XTerrainData.TXTerrainData** (declared unit XTerrainData, unit evidence: IDR method prefix; InstanceSize $68):
  FWidth, FHeight, FBlockSize and the six grids FTiles, FHeights, FBlocks, FCells, FCliffs, FWaters with the names of
  the accepted XTerrainData revision (pascal-game-template-bodies-XTerrainData-20261205); the revision's offset-named
  members carry descriptive names after their evidenced roles: FMinHeight / FMaxHeight / FHeightRangeValid (the height
  range cache that the installed routines 0x82F060 / 0x82F114 recompute), FOnReset (TNotifyEvent, fired by
  sub_00832758 before the grids are released or reallocated), FOnChange (TXTerrainDataChangeEvent = procedure(Sender:
  TObject; X, Y: Integer) of object, fired by sub_0083276C), the terrain texture FTextureData / FTextureChanged /
  FTextureTarget / FTextureMode / FTextureHandle (TOSWTextureHandle) / FTextureWidth / FTextureHeight /
  FTextureDataSize (upload routine 0x82F5CC). Code items cite Create_0082E998 and the IDR-named unit routines.
  +$10 is the class's one layout-only field (owner decision V5; COORDINATOR Q-META19-2 (c)): no installed routine
  reads or writes it; the accepted layers name it `F10`, which natural() refuses, so it is declared as `FTag`
  (identifier not evidenced, honest comment; D-META19-1).
  Grid elements (Q-META19-2 (a)): TTile and TCell are the element records of the accepted revision, members not
  witnessed; TBlock carries its evidenced roles (MinHeight, MaxHeight: Single; Valid: Boolean - sub_0082EF4C), same
  layout. FCliffs / FWaters hold TXCliffProxy / TXWaterProxy natively; these classes are not declarable (TXCliffProxy's
  own +$AC is never accessed, TXWaterProxy's WaterManager property needs TXWaterManager), so the grids are declared with
  the nearest declared ancestors TOSWProxyObject / TOSWBaseSceneObject (B2 applied to the grid element, D-META19-1).
  The V3 row compares the outer grid's innermost element type (elType2), so these two cells are not selected.
* **XTerrainDataLite.TXTerrainDataLite** (new declared unit XTerrainDataLite, segment _Unit266, unit evidence: IDR
  segment TypeInfo unit; InstanceSize $28): the light terrain data of the same design - FWidth, FHeight, FTiles (24-byte
  element records of the accepted XTerrainDataLite revision, members not witnessed), FHeights, FOnReset (TNotifyEvent,
  sub_0059CA0C), FOnChange (TXTerrainDataLiteChangeEvent = procedure(Sender: TObject; X, Y: Integer; TileChanged:
  Boolean) of object, sub_0059CA20). The accepted revision declares +$18 / +$20 as Double; the installed code uses
  them as method pointers. +$0C is the class's one layout-only field (V5), declared as `FTag` like TXTerrainData's
  +$10 (the revision's `FC` is refused by natural(); D-META19-1).

The anonymous grid TypeInfo records of the declared units are numbered differently from the native unit (XTerrainData:
.3/.4 .. .31/.41 instead of .5/.6 .. .51/.61, the native unit has a typed constant and TXTerrainSetLibrary before the
class); the V3 rows compare element size, elType2, varType, unit and management, not the `.N` names (DCC32 oracle,
lab m19oracle28.py).

## Selection

64 bytes in 2 classes (16 fields / 6 ranges), all declared, measured on C:/Temp/w13-META19-inv/inv-m19d = INTEG13
inv-pack-F (5,614,793) with the READY witness-25 (155 B), witness-26 (65 B), witness-30 (62 B) and witness-27 (20 B)
claims marked owned; no overlap with the batches installed in main after inv-pack-F (daf4, chain15, ctt72, fill41,
ldae2, ofr18, rbl9).

| Class | Bytes | Rows |
| --- | --- | --- |
| XTerrainData.TXTerrainData (VMT 0x82DA18) | 44 | InstanceSize 0x82D9F0; InitTable entries 0..3 (FTiles .6, FHeights .8, FBlocks .01, FCells .21: cell and offset) 0x82DA22..0x82DA42; offsets of entries 4 (FCliffs, 0x82DA46) and 5 (FWaters, 0x82DA4E) |
| XTerrainDataLite.TXTerrainDataLite (VMT 0x59B6BC) | 20 | InstanceSize 0x59B694; InitTable entries 0 (FTiles .3) and 1 (FHeights .5): cells and offsets 0x59B6C6..0x59B6D6 |

## Not taken

* TXTerrainData FCliffs (0x82DA42) and FWaters (0x82DA4A) InitTable cells (8 B): element types TXCliffProxy /
  TXWaterProxy not declarable (see above).
* TXTerrainSetLibrary (InstanceSize 4 B): its published CliffBlockSetLibrary needs TXCliffBlockSetLibrary declared in
  this group (only selectable through the L1 layer XCliff2-20261205) and its DefaultSet a static read accessor.

Full EXE checkpoint, source-edit and runtime stages are pending.
