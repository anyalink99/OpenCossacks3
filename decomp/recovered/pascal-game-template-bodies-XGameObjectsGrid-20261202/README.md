# XGameObjectsGrid: the grid's Normalize in its real unit (source revision)

TXGameObjectsGrid (VMT 0x7C03E0, size 0x64, parent TObject) keeps the game objects of a group in a two-level cell map
`TXGridGameObjectMap = array of array of TXGameObject` (TypeInfo 0x7C0358). The map is the unit's first declaration,
so its inner level is the unit's anonymous type `.1` (0x7C032C), as in the native image.

This layer installs one routine, `Normalize` (0x7C3004, 291 B, from round 190): it moves the occupied cells to the
origin, stores each object's packed cell in its Tag and shrinks the map.

Field layout: round 257's declaration (Rebuild, 0x7C0850) with the names of the accepted view TGridLayout91
(script-services-91): map 0x04, dirty/force flags 0x08/0x09, count 0x0C, columns 0x10, column bound 0x14, rows 0x18,
requested/layout mode 0x1C/0x1D, owner group 0x20, OnChange 0x28, defrag flags 0x3A, the occupied bounds 0x3C..0x48,
the changed range 0x4C..0x58, the item list 0x5C; Create (0x7C0448) sets the Integers at 0x30/0x34 and the Booleans at
0x38, 0x39 and 0x60. The owner group (XGroup.TXGroup) and the item list (the OSW fork's TPersistentObjectList) are typed
as TObject and TPersistent (owner decision B2). The dword at 0x24 is layout-only (V5): no instruction of the unit's
code (0x7C0438..0x7C3158) addresses offset 0x24.

TXGameObject (unit XGameObject) and its ancestors TOSWBaseSceneObject (OSWScene), TOSWUpdateAbleComponent and
TOSWCadenceAbleComponent (OSWMisc) are declared without members in their own units; only TComponent.Tag is used.
Native boundaries: dep_007C0438 (the packed cell of a position, this unit) and dep_008CE250 (debug assertion).
Source edits and runtime behavior are pending.
