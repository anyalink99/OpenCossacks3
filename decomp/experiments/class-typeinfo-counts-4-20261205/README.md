# TypeInfo PropInfo NameIndex of redeclaring chains (version 4, wave 13 PROP)

Version 4 of [class-typeinfo-counts-3-20261204](../class-typeinfo-counts-3-20261204/README.md). It reads version 3's
declaration list in place (editor-type-declarations and detached-class-type-headers lists, types-v2.json TObject,
types-v3.json TControl/TScrollingWinControl/TCustomForm/TGraphic checked against the pinned official Delphi 7 units) and
declares nothing new. The model, producer, adapter and NASM replay are the accepted editor-type-declarations ones
(as in versions 2 and 3); chunk prefix `class_typeinfo_counts_33/`.

## Rule

Each published property's TPropInfo ends with NameIndex (Smallint) before its name. DCC32 7 numbers the published
properties of a chain from the root down in declaration order: a new name takes the next distinct number of the chain,
a redeclared inherited published name keeps the ancestor's number ([declare.py](declare.py) `name_indices`). Without a
redeclaration this is the parent's count + own position, the rule of the accepted editor-published-schema model, which
therefore left these words to their prior owner wherever a chain redeclares a published name (the same chains whose
PropCount version 3 added, owner question Q-TINFO-2). The word's placement is computed from the declaration as well:
placed TypeInfo self cell + 4 + 15 + name and unit lengths + 27 + len(name) per earlier own property + 24
(`name_index_offsets`); verify.py requires the selection offset to equal it.

Compiler oracle (verify.py `oracle()`): the pinned DCC32 compiles TA ($M+, publishes X, Y), TB = class(TA) publishing
Z, redeclaring `X default 5`, then W, and TC = class(TB) redeclaring W and Y and adding V. The compiled PropData lists
must be TA X 0, Y 1; TB Z 2, X 0, W 3; TC W 3, Y 1, V 4 (declaration order kept, redeclaration keeps the number).
Consistency (lab, not a gate): over all 2,860 PropInfos of declared chains the rule equals the native NameIndex with no
exception.

This extends Q-TINFO-2 (distinct-names PropCount of redeclaring chains, DCC32 oracle) to the PropInfo NameIndex of the
same chains (COORDINATOR item Q-PROP-1, standing rule: versioned route, no check removed, bytes compared to native).

## Selection (inventory C:/Temp/integ11/inv-pack-B-w18): 58 words, 116 B

| Class | Words | Properties |
| --- | ---: | --- |
| OSWScene.TOSWSceneObject | 16 | Material (new, 17) and the 15 redeclared GLScene properties ObjectsSorting .. Hint (2..16) |
| OSWWin32Viewer.TOSWSceneViewer | 19 | Camera .. Enabled (11..27), HelpContext (10, TControl), Hint (7, TControl) |
| XDecal.TXDecal | 13 | HeightField .. Selected (2..13), Name (0, TComponent) |
| OSWObjects.TOSWLineBase | 5 | AntiAliased, LineColor, LinePattern, LineWidth (17..20), Visible (12) |
| OSWParticleFX.TOSWParticleFXManager | 3 | Renderer 3, OnCreateParticle 4, Cadencer 2 |
| XSedimentInterface.TXParticleCube | 1 | Name 0 |
| XSkyDome.TXSkyDome | 1 | Visible 12 |

Every value is computed from the declarations before the native comparison (0 mismatches). 3 declared classes with
published properties have an undeclared root and are not selected.

## Commands

```
python decomp/experiments/class-typeinfo-counts-4-20261205/discover.py INVENTORY_DIR [--check]
python decomp/experiments/class-typeinfo-counts-4-20261205/tests.py        # 9 tests, no compiler
python decomp/experiments/class-typeinfo-counts-4-20261205/verify.py [--install]
```

Full EXE checkpoint, source-edit and runtime stages are pending.
