# Class metadata from compiled class witnesses, sixtieth route (TXEditManager, ANON17)

Versioned follow-up of [class-metadata-witness-36-20261207](../class-metadata-witness-36-20261207/README.md) (installed in
main): the same witness compile, gates, rules (Q-CORE14-1, the Q-CORE14-2 alternative "accepted layer", the route-35
parser fix, the route-36 filler kind), bindings, emitter and replay; chunk prefix `class_metadata_witness_60a/`,
measurement variables `CW60_*`. CORE14's thirty-seventh route (queued) is a sibling copy of route 36, not a parent: this
route adds no evidence form. Skeleton and declarations: `.local/wave13/ANON17` lab scripts `w60/mkw60.py`,
`w60/mkdecl60a.py`, `w60/fields.py` (C:/Temp/w14-ANON17-lab). Coordinator order 2026-12-08: ANON17 takes
TXEditManager's InstanceSize from META16 (class list agreed in META16/claims.md: TXEditManager only).

## Declarations

* **XManager.TXEditManager** ($2F0, parent TObject; unit from the detached class TypeInfo 0x73BC30, fourteenth-route
  kind `detached TypeInfo unit`), the layout of the accepted
  [XManager source revision](../game-template-bodies-XManager-20261208/README.md) (queued with this line; selectable
  accepted layer L1, `accepted_layers`):
  * 63 fields by code items: only instructions whose base register holds Self by the lab's data-flow scan of the
    class's 47 installed routines (Create 0x73C290 as method, the others as unit routines of the XManager segment,
    fifteenth-route Q-META12-1); width-typed members per coordinator decision 2026-12-08 (A) ("type from access width;
    no stronger evidence" in each type_evidence);
  * 14 fields by the accepted layer kind (records TXEventGameObject, TXTerrainCellInfo x2, TXEventDecalPaint,
    TXEventPatternPaint, TXEditPoint x2, TXBrushDecalPaint, TXBrushPatternPaint, TXBrushPickInfo; the method pointers
    FOnEdit / FOnModeEnd; the lea-only vectors FSelStartPos / FLastPlacePos): their offsets are fixed by the neighbouring code-evidenced fields;
  * FUnknownD6 (Word): filler (owner decision 2026-12-07 (a)), no access in the class's routines or the unit's.
* Record units XBrush (IDR _Unit334; name attribution, audit list), XTerrain, OSWGeometryBB: copies of the revision's
  companions (no classes).

  * Field names: descriptive role names from the code (coordinator decision Q-ANON17-W60, 2026-12-08), each with
    "identifier not evidenced; role from code" and its role in name_evidence (the command queue FCommands run by the
    executor 0x73C330, the mouse handler 0x73DC30, Reset 0x73D864, the script API names of the XTerrain height
    routines). The naturalness gate is unchanged.

## Naturalness-audit list (new)

* Width-typed members, role names and the plain access names FVector20 / FVector2C / FSelectAlt / FCellOption /
  FMaskOption (list in ANON17/QUESTIONS.md); FUnknownD6 filler; FSelection / FOwner typed TObject (B2-style, classes
  not declared); XBrush unit name attribution; record members with offset names.

## Selection

4 bytes in 1 class, measured on INTEG15's guarded inventory C:/Temp/integ15/inv-pack-3 (main 6179a4113, 5,617,794)
from the clone with the amended XManager revision frozen:

| Class | Bytes | Rows |
| --- | --- | --- |
| XManager.TXEditManager | 4 | InstanceSize 0x73BBC4 |

The class's TypeInfo-less header rows other than InstanceSize are already owned; the records' TypeInfo tails are
compiled-typeinfo-tails-83's. discover: 976 witnessed classes, 836 accepted; --check passed; tests 186/186.

## Install order

After ANON17's XManager source revision (game-template-bodies-XManager-20261208) is installed: the `accepted_layers`
entry pins that layer's manifest bundle file (`decomp/recovered/project-manifest/layers/1586-pascal-game-template-bodies-XManager-20261208.json` in the clone). If
main numbers the bundle differently, update the pin in declarations.json and rerun discover --check.

Full EXE checkpoint, source-edit and runtime stages are pending (as for every class witness route).
