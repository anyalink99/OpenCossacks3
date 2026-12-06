# Real unit XDScriptProject: two script functions with local dynamic arrays (source revision, no byte credit)

`XDScriptProject.pas` implements, in native order, the accepted bodies

* `sub_006A9744` (0x6A9744, 1,424 B, round 117 `GB006A9744.sub_006A9744`; stdcall script function; round 117's text
  unchanged, its nested routines dep_006A94E0/dep_006A9644/dep_006A96BC/dep_006A9360 stay native boundaries) and
* `GetMapMostFrequentTile` (0x6AFEF4, 884 B, script-map-81 `ScriptMap81.GetMapMostFrequentTile`; script-map-81's
  text, except that the tile counters are declared as the anonymous `array of Integer` instead of the named
  TMapIntegerArray: native `.4` is anonymous, and the code is the same).

Anonymous TypeInfo (DCC32 numbering; lab oracle DCC32 7.0 and 7.1 identical): the unit declares no class (no class
TypeInfo in the image names XDScriptProject), so the implementation section is `.1`; sub_006A9744's local
`array of array of Byte` is `.2` (element Byte, 0x6A9310) and `.3` (element `.2`, 0x6A9338); the tile counters are
`.4` (element Integer, 0x6AFECC), each with unit name XDScriptProject. No other anonymous type is declared in the unit
(each would take a number).

Companion units: GB006A9744 (round 117's borrowed views TVec3, TMap, TObjA..TObjE, TN and dep_00705944, unchanged
except that the body moved out), ScriptMapNative81, ScriptMapTypes81 and ScriptMapGlobals81 (byte copies of
script-map-81's units; V1). Boundaries (targets.json): round 117's dep_<VA> targets (the nested routines now named in
XDScriptProject) and script-map-81's eight pinned targets of the second body (MapContext 0x705944, MapFloatInRange
0x4A6B30, MapCeil 0x439FBC, TMapGridView.Terrain 0x739BF8, TMapHeightValuesView.Cell 0x82EC5C,
TMapTileLibraryView.Tiles 0x576E34, TMapTilesView.Count 0x82E3DC, TMapTilesView.Item 0x82E2F4). Eliminated
dependencies: none beyond the moved rows. Remaining: the unit's other routines (their layers). Behavior and
source-edit tests: pending.
