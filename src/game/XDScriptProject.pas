unit XDScriptProject;

// Registration strings preserve the spelling and parameter names exposed to game scripts.
interface

uses OSWGraph, OSWSerializer, dsUnit, XAIRegion, XDMScript, XDecal, XLODActor, XManager, XPlayer, XRenderer, XResource, XTerrain, Math, OSWGeometry, OSWScene, XHeightField, XMap, XProject, XRecordManager, XTopology, XWorld, XSeason, XTerrainData, XTile, OSWTexture, XClouds, XDateTimeManager, XObjectCollection, XPHDR, XRace, XSkyDome, Classes, XLocaleTable, XPattern, XTerrainBorders, DDS, OSWContext, OSWSound, SysUtils, XLightShader, XParticleFX, XShadowMap, XTypes, XViewer, XWater, OSWApplicationFileIO, OSWMod, XStretchBrush, OSWImposter, OSWMisc, XGameObject, XLODActorLibrary, XShaderLOD;

function RegisterUnit(ScriptUnit: TDSUnit): Boolean; // @addr $69A70C

function DScriptGetYear: Integer; stdcall; // @addr $6A903C
procedure DScriptSetYear(year: Integer); stdcall; // @addr $6A9060
function DScriptGetMonth: Integer; stdcall; // @addr $6A9088
procedure DScriptSetMonth(month: Integer); stdcall; // @addr $6A90AC
function DScriptGetDay: Integer; stdcall; // @addr $6A90D4
procedure DScriptSetDay(day: Integer); stdcall; // @addr $6A90F8
function DScriptGetHour: Integer; stdcall; // @addr $6A9120
procedure DScriptSetHour(hour: Integer); stdcall; // @addr $6A9144
function DScriptGetMinute: Integer; stdcall; // @addr $6A916C
procedure DScriptSetMinute(minute: Integer); stdcall; // @addr $6A9190
function DScriptGetSecond: Integer; stdcall; // @addr $6A91B8
procedure DScriptSetSecond(second: Integer); stdcall; // @addr $6A91DC
procedure DScriptClearEditManagerPickedObjects; stdcall; // @addr $6A9204
function DScriptGetMapWidth: Integer; stdcall; // @addr $6A9228
function DScriptGetMapHeight: Integer; stdcall; // @addr $6A9248
function DScriptGetAIRegionManagerEnabled: Boolean; stdcall; // @addr $6A9268
procedure DScriptSetAIRegionManager(enabled: Boolean); stdcall; // @addr $6A9288
function DScriptGetCurrentAIRegionName: AnsiString; stdcall; // @addr $6A92B0 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetCurrentAIRegionIncludeEvent: Boolean; stdcall; // @addr $6A92EC
function DScriptAutoScanAIRegionEvadePortal(const sonnotify: AnsiString): Integer; stdcall; // @addr $6A9744
function DScriptCountOfAIRegions: Integer; stdcall; // @addr $6A9D60
function DScriptGetAIRegionNameByIndex(index: Integer): AnsiString; stdcall; // @addr $6A9D84 @ida "void __stdcall $name(char **a_Result, int a_index);"
function DScriptGetAIRegionEnabled(const name: AnsiString): Boolean; stdcall; // @addr $6A9DD4
procedure DScriptSetAIRegionEnabled(const name: AnsiString; enabled: Boolean); stdcall; // @addr $6A9E10
function DScriptGetAIRegionCountOfGameObjects(const name: AnsiString): Integer; stdcall; // @addr $6A9E48
function DScriptGetAIRegionPlayerNameByIndex(const name: AnsiString; index: Integer): AnsiString; stdcall; // @addr $6A9E84 @ida "void __stdcall $name(char **a_Result, char * a_name, int a_index);"
function DScriptGetAIRegionCustomNameByIndex(const name: AnsiString; index: Integer): AnsiString; stdcall; // @addr $6A9EE4 @ida "void __stdcall $name(char **a_Result, char * a_name, int a_index);"
function DScriptAIRegionDoScanObjects(const name: AnsiString): Integer; stdcall; // @addr $6A9F44
procedure DScriptAIRegionDoClearObjects(const name: AnsiString); stdcall; // @addr $6A9F90
function DScriptGetArrowAngle(startpositionx: Single; startpositiony: Single; startpositionz: Single; targetcoordsx: Single; targetcoordsy: Single; targetcoordsz: Single; speed: Single): Single; stdcall; // @addr $6A9FC8
function DScriptGetAIRegionCountOfGroups(const name: AnsiString): Integer; stdcall; // @addr $6AA014
function DScriptGetAIRegionPlayerNameByGroupIndex(const name: AnsiString; groupindex: Integer): AnsiString; stdcall; // @addr $6AA050 @ida "void __stdcall $name(char **a_Result, char * a_name, int a_groupindex);"
function DScriptGetAIRegionGroupNameByGroupIndex(const name: AnsiString; groupindex: Integer): AnsiString; stdcall; // @addr $6AA0B0 @ida "void __stdcall $name(char **a_Result, char * a_name, int a_groupindex);"
function DScriptGetAIRegionGRHandleByGroupIndex(const name: AnsiString; groupindex: Integer): Integer; stdcall; // @addr $6AA110
function DScriptGetAIRegionObjectExists(const name: AnsiString; const playername: AnsiString): Boolean; stdcall; // @addr $6AA15C
function DScriptGetAIRegionObjectExists2(const name: AnsiString; const playername: AnsiString; const basename: AnsiString): Boolean; stdcall; // @addr $6AA19C
function DScriptGetAIRegionObjectIndex(const name: AnsiString; const playername: AnsiString; const basename: AnsiString): Integer; stdcall; // @addr $6AA1E0
function DScriptGetAIRegionGroupExists(const name: AnsiString; const playername: AnsiString): Boolean; stdcall; // @addr $6AA224
function DScriptGetAIRegionGroupExists2(const name: AnsiString; const playername: AnsiString; const groupname: AnsiString): Boolean; stdcall; // @addr $6AA264
function DScriptGetAIRegionGroupIndex(const name: AnsiString; const playername: AnsiString; const groupname: AnsiString): Integer; stdcall; // @addr $6AA2A8
function DScriptGetAIRegionNotifyStateName(const name: AnsiString): AnsiString; stdcall; // @addr $6AA2EC @ida "void __stdcall $name(char **a_Result, char * a_name);"
procedure DScriptGetAIRegionExtends(const name: AnsiString; var minx, miny, maxx, maxy: Single); stdcall; // @addr $6AA33C
function DScriptGetViewerWidth: Integer; stdcall; // @addr $6AA3AC
function DScriptGetViewerHeight: Integer; stdcall; // @addr $6AA3CC
function DScriptGetProjectMode: AnsiString; stdcall; // @addr $6AA3EC @ida "void __stdcall $name(char **a_Result);"
function DScriptGetProjectModeInt: Integer; stdcall; // @addr $6AA420
procedure DScriptSetProjectMode(const mode: AnsiString); stdcall; // @addr $6AA43C
procedure DScriptSetProjectModeInt(const mode: Integer); stdcall; // @addr $6AA528
procedure DScriptMapWorldUpdateTerrainData(tag: Integer; deltaheight: Single); stdcall; // @addr $6AA5CC
function DScriptGetCountOfRaces: Integer; stdcall; // @addr $6AA600
function DScriptGetRaceNameByIndex(index: Integer): AnsiString; stdcall; // @addr $6AA624 @ida "void __stdcall $name(char **a_Result, int a_index);"
function DScriptGetCountOfObjectsByRaceName(const racename: AnsiString): Integer; stdcall; // @addr $6AA660
function DScriptGetBaseNameOfObjectByIndex(const racename: AnsiString; index: Integer): AnsiString; stdcall; // @addr $6AA68C @ida "void __stdcall $name(char **a_Result, char * a_racename, int a_index);"
function DScriptGetRadiusBoxOfObjectByIndex(const racename: AnsiString; index: Integer): Single; stdcall; // @addr $6AA6CC
function DScriptGetCountMeshesOfObjectByIndex(const racename: AnsiString; index: Integer): Integer; stdcall; // @addr $6AA7BC
function DScriptGetIndexOfObjectByBaseName(const racename: AnsiString; const basename: AnsiString): Integer; stdcall; // @addr $6AA814
function DScriptGetMeshNameOfObjectByIndex(const racename: AnsiString; index: Integer; indexmesh: Integer): AnsiString; stdcall; // @addr $6AA844 @ida "void __stdcall $name(char **a_Result, char * a_racename, int a_index, int a_indexmesh);"
function DScriptGetMeshUseableOfObjectByIndex(const racename: AnsiString; index: Integer; indexmesh: Integer): Boolean; stdcall; // @addr $6AA8B4
function DScriptGetCountUseableMaterialsOfObjectByIndex(const racename: AnsiString; index: Integer; indexmesh: Integer): Integer; stdcall; // @addr $6AA914
function DScriptGetUseableMaterialNameOfObjectByIndex(const racename: AnsiString; index: Integer; indexmesh: Integer; indexmaterial: Integer): AnsiString; stdcall; // @addr $6AA994 @ida "void __stdcall $name(char **a_Result, char * a_racename, int a_index, int a_indexmesh, int a_indexmaterial);"
function DScriptGetVisibleAtDesignTimeOfObjectByIndex(const racename: AnsiString; index: Integer): Boolean; stdcall; // @addr $6AAA48
function DScriptGameObjectRayCast(x: Single; z: Single): Integer; stdcall; // @addr $6AAAA8
function DScriptGameObjectRayCastByRadius(x, y, radius: Single): Integer; stdcall; // @addr $6AAAEC
function DScriptGameObjectRayCastMouseRay: Integer; stdcall; // @addr $6AAB30
procedure DScriptScreenToWorldRayCast(ascreenx, ascreeny: Integer; var arayx, arayy, arayz: Single); stdcall; // @addr $6AABD4
procedure DScriptGameObjectSortRayCastList; stdcall; // @addr $6AAD2C
function DScriptGetGameObjectRayCastByIndex(index: Integer): Integer; stdcall; // @addr $6AAD74
function DScriptGetGameObjectRayCastCount: Integer; stdcall; // @addr $6AADA4
procedure DScriptClearGameManagerPickedObjects; stdcall; // @addr $6AADB0
function DScriptGetRayCastIntersectGameObjectFromMouseRay: Integer; stdcall; // @addr $6AADD4
function DScriptGetRayCastIntersectGameObject(start_x, start_y, start_z: Single; end_x, end_y, end_z: Single; var int_x, int_y, int_z: Single): Integer; stdcall; // @addr $6AAED8
function DScriptGetStretchGameObject: Integer; stdcall; // @addr $6AAF80
procedure DScriptGetStretchCoord(var x: Single; var y: Single; var z: Single); stdcall; // @addr $6AAFAC
function DScriptGetStretchBrushFadeIn: Boolean; stdcall; // @addr $6AAFF8
procedure DScriptSetStretchBrushFadeIn(value: Boolean); stdcall; // @addr $6AB010
function DScriptGetStretchBrushFadeTime: Single; stdcall; // @addr $6AB030
procedure DScriptSetStretchBrushFadeTime(value: Single); stdcall; // @addr $6AB050
function DScriptGetStretchBrushFadeInTime: Single; stdcall; // @addr $6AB070
procedure DScriptSetStretchBrushFadeInTime(value: Single); stdcall; // @addr $6AB090
function DScriptGetStretchBrushUseGrid: Boolean; stdcall; // @addr $6AB0B0
procedure DScriptSetStretchBrushUseGrid(value: Boolean); stdcall; // @addr $6AB0C8
procedure DScriptGetStretchBrushDirection(var dirx: Single; var diry: Single; var dirz: Single); stdcall; // @addr $6AB0E8
function DScriptGetStretchBrushAngleByDir(dirx, diry: Single): Single; stdcall; // @addr $6AB12C
procedure DScriptGetStretchBrushDirByAngle(angle: Single; var dirx: Single; var diry: Single); stdcall; // @addr $6AB184
function DScriptGetStretchBrushCollisionPriority: Integer; stdcall; // @addr $6AB1E0
procedure DScriptSetStretchBrushCollisionPriority(val: Integer); stdcall; // @addr $6AB210
function DScriptGetStretchBrushTestPriorityOption: AnsiString; stdcall; // @addr $6AB248 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetStretchBrushTestPriorityOption(val: AnsiString); stdcall; // @addr $6AB2A0
function DScriptGetStretchGridValueByGroupHandle(grhandle, row, col: Integer): Boolean; stdcall; // @addr $6AB320
procedure DScriptSetStretchGridValueByGroupHandle(grhandle, row, col: Integer; val: Boolean); stdcall; // @addr $6AB3FC
function DScriptGetUserStretchGroupsCount: Integer; stdcall; // @addr $6AB5E4
function DScriptGetUserStretchGroupByIndex(index: Integer): Integer; stdcall; // @addr $6AB5FC
function DScriptGetUserStretchIntGameObjectHandleByIndex(index: Integer): Integer; stdcall; // @addr $6AB650
procedure DScriptGetUserStretchIntCoordByIndex(index: Integer; var x, y, z: Single); stdcall; // @addr $6AB69C
procedure DScriptDeleteUserStretchGroupByGroupHandle(grhandle: Integer); stdcall; // @addr $6AB734
procedure DScriptUserStretchGroupsCopyToTemporary; stdcall; // @addr $6AB7B0
function DScriptGetStretchBrushLocked: Boolean; stdcall; // @addr $6AB4CC
procedure DScriptSetStretchBrushLocked(value: Boolean); stdcall; // @addr $6AB4E0
procedure DScriptSetStretchBrushLockedStart(startx, starty, startz: Single); stdcall; // @addr $6AB4FC
procedure DScriptSetStretchBrushLockedEnd(endx, endy, endz: Single); stdcall; // @addr $6AB540
procedure DScriptSetStretchBrushLockedOffset(value: Single); stdcall; // @addr $6AB584
procedure DScriptSetStretchBrushLockedOffsetDir(dirx, diry, dirz: Single); stdcall; // @addr $6AB5A0
procedure DScriptSetPickedObjectsTargetPosition(x: Single; y: Single; z: Single); stdcall; // @addr $6AB7C8
procedure DScriptLoadMapNeeded(const filename: AnsiString); stdcall; // @addr $6AB810
procedure DScriptGenerateMapNeeded(const filename, zonename, presetname: AnsiString; const w, h, c, k0, k1, seasind, watind: Integer; const mapinffile, trigfile, sndvolfile, ambsndfile, inimachfile, inimachstate, guifile, guistate, lightname: AnsiString); stdcall; // @addr $6AB83C
procedure DScriptGenerateMapNeededExt(const filename, zonename, presetname: AnsiString; const w, h, c, k0, k1, setind, seasind, watind: Integer; const mapinffile, trigfile, sndvolfile, ambsndfile, inimachfile, inimachstate, guifile, guistate, lightname, casttype: AnsiString); stdcall; // @addr $6ABA18
procedure DScriptGenerateMapNeededExtBorder(const filename, zonename, presetname: AnsiString; w, h, c, k0, k1, setind, seasind, watind: Integer; const mapinffile, trigfile, sndvolfile, ambsndfile, inimachfile, inimachstate, guifile, guistate, lightname, casttype, poststate: AnsiString; border: Boolean); stdcall; // @addr $6ABBE8
procedure DScriptGetMapNeeded(var filen, zonen, presetn: AnsiString; var w, h, c, k0, k1, setind, seasind, watind: Integer; var mapinffile, trigfile, sndvolfile, ambsndfile, inimachfile, inimachstate, guifile, guistate, lightname, casttype, poststate: AnsiString; var border, needed: Boolean); stdcall; // @addr $6ABDBC
procedure DScriptSetMapNeeded(filen, zonen, presetn: AnsiString; w, h, c, k0, k1, setind, seasind, watind: Integer; mapinffile, trigfile, sndvolfile, ambsndfile, inimachfile, inimachstate, guifile, guistate, lightname, casttype, poststate: AnsiString; border, needed: Boolean); stdcall; // @addr $6ABFB0
procedure DScriptRegenerateMapNeeded; stdcall; // @addr $6AC234
procedure DScriptGenerateMapRandKey(var randkey0: Integer; var randkey1: Integer); stdcall; // @addr $6AC244
procedure DScriptGetMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer); stdcall; // @addr $6AC264
procedure DScriptSetMapGeneratorRandomKey(const randkey0, randkey1: Integer); stdcall; // @addr $6AC28C
procedure DScriptGetGlobalMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer); stdcall; // @addr $6AC2B4
procedure DScriptSetGlobalMapGeneratorRandomKey(const randkey0, randkey1: Integer); stdcall; // @addr $6AC2E0
procedure DScriptCloseQuery; stdcall; // @addr $6AC310
procedure DScriptSwitchApplication(const app: AnsiString; const params: AnsiString); stdcall; // @addr $6AC320
procedure DScriptRestartApplication; stdcall; // @addr $6AC360
procedure DScriptRestartApplicationParam(const param: AnsiString); stdcall; // @addr $6AC378
function DScriptGetCurrentMapFileName: AnsiString; stdcall; // @addr $6AC3A4 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetShadowEnabled: Boolean; stdcall; // @addr $6AC400
procedure DScriptSetShadowEnabled(enabled: Boolean); stdcall; // @addr $6AC424
function DScriptGetShadowMapSize: Integer; stdcall; // @addr $6AC44C
procedure DScriptSetShadowMapSize(size: Integer); stdcall; // @addr $6AC468
function DScriptGetShadowMapScaleHeight: Single; stdcall; // @addr $6AC4A8
procedure DScriptSetShadowMapScaleHeight(val: Single); stdcall; // @addr $6AC4CC
function DScriptGetShadowMapAddHeight: Single; stdcall; // @addr $6AC4F0
procedure DScriptSetShadowMapAddHeight(val: Single); stdcall; // @addr $6AC514
function DScriptGetShadowMapLightDepth: Single; stdcall; // @addr $6AC538
procedure DScriptSetShadowMapLightDepth(val: Single); stdcall; // @addr $6AC55C
procedure DScriptGetShadowMapPolygonOffset(var scale, bias: Single); stdcall; // @addr $6AC580
procedure DScriptSetShadowMapPolygonOffset(scale, bias: Single); stdcall; // @addr $6AC5C4
procedure DScriptSetTimeSpeedFactor(factor: Single); stdcall; // @addr $6AC604
function DScriptGetTimeSpeedFactor: Single; stdcall; // @addr $6AC638
procedure DScriptGetPickPosition(var x: Single; var y: Single; var z: Single); stdcall; // @addr $6AC65C
function DScriptIsPositionInMapWorld(x: Single; y: Single; z: Single): Boolean; stdcall; // @addr $6AC6A0
function DScriptGetCurrentTime: Single; stdcall; // @addr $6AC754
function DScriptGetTotalTime: Single; stdcall; // @addr $6AC778
function DScriptGetGameTime: Single; stdcall; // @addr $6AC7F4
procedure DScriptSetGameTime(val: Single); stdcall; // @addr $6AC830
function DScriptGetRealTime: Single; stdcall; // @addr $6AC864
function DScriptGetSeasonType: Integer; stdcall; // @addr $6AC874
procedure DScriptSetSeasonType(index: Integer); stdcall; // @addr $6AC89C
procedure DScriptPlayerSwitchToByHandle(plhandle: Integer; const state: AnsiString); stdcall; // @addr $6AC904
procedure DScriptProjectLoadLodActor(const lodactorname: AnsiString); stdcall; // @addr $6AC924
procedure DScriptProjectLoadLodActorsAndMaterials(const race, base: AnsiString); stdcall; // @addr $6AC950
procedure DScriptProjectLoadDecalMaterial(const libmat: AnsiString); stdcall; // @addr $6ACA88
procedure DScriptProjectLoadPFXMaterial(const libmat: AnsiString); stdcall; // @addr $6ACAB4
procedure DScriptSetCurrentScenarioName(const name: AnsiString); stdcall; // @addr $6ACB34
procedure DScriptSetCurrentScenarioIndex(index: Integer); stdcall; // @addr $6ACB60
procedure DScriptBeginPlayingCurrentScenario; stdcall; // @addr $6ACB8C
procedure DScriptEndPlayingCurrentScenario; stdcall; // @addr $6ACBC8
procedure DScriptPlayCurrentScenarioImmediately; stdcall; // @addr $6ACC04
function DScriptIsPlayingCurrentScenarioImmediately: Boolean; stdcall; // @addr $6ACC54
procedure DScriptDestroyEditManagerPickedObjects; stdcall; // @addr $6ACC60
procedure DScriptDestroyGameManagerPickedObjects; stdcall; // @addr $6ACC78
procedure DScriptSetProgressingPauseMode(value: Boolean); stdcall; // @addr $6ACC90
function DScriptGetProgressingPauseMode: Boolean; stdcall; // @addr $6ACCA8
function DScriptSetProjectOptionAsString(const aoption: AnsiString; const avalue: AnsiString): Boolean; stdcall; // @addr $6ACECC
function DScriptSetProjectOptionAsInteger(const aoption: AnsiString; const avalue: Integer): Boolean; stdcall; // @addr $6ACCB8
function DScriptSetProjectOptionAsBoolean(const aoption: AnsiString; const avalue: Boolean): Boolean; stdcall; // @addr $6ACD0C
function DScriptSetProjectOptionAsFloat(const aoption: AnsiString; const avalue: Single): Boolean; stdcall; // @addr $6ACD64
function DScriptGetProjectOptionAsString(const aoption: AnsiString): AnsiString; stdcall; // @addr $6ADA80 @ida "void __stdcall $name(char **a_Result, char * a_aoption);"
function DScriptGetProjectOptionAsInteger(const aoption: AnsiString): Integer; stdcall; // @addr $6ACDC0
function DScriptGetProjectOptionAsBoolean(const aoption: AnsiString): Boolean; stdcall; // @addr $6ACE14
function DScriptGetProjectOptionAsFloat(const aoption: AnsiString): Single; stdcall; // @addr $6ACE68
procedure DScriptProjectSaveOptions; stdcall; // @addr $6AE450
procedure DScriptGameManagerStartBrush; stdcall; // @addr $6AE4F8
procedure DScriptSetGameManagerStretchTargetMode(btargetmode: Boolean); stdcall; // @addr $6AE51C
procedure DScriptGameManagerCancelBrush; stdcall; // @addr $6AE460
function DScriptGameManagerIsBrushMode: Boolean; stdcall; // @addr $6AE4C4
function DScriptGameManagerIsStretchBrushMode: Boolean; stdcall; // @addr $6AE494
procedure DScriptGameManagerStartSelection(const smode: AnsiString); stdcall; // @addr $6AE538
procedure DScriptGameManagerCancelSelection; stdcall; // @addr $6AE55C
function DScriptGameManagerIsSelectionMode: Boolean; stdcall; // @addr $6AE570
procedure DScriptGameManagerBeginSelection; stdcall; // @addr $6AE584
procedure DScriptGameManagerEndSelection; stdcall; // @addr $6AE598
function DScriptGetGameManagerPickingMode: AnsiString; stdcall; // @addr $6AE5AC @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGameManagerRestrictSelection: Boolean; stdcall; // @addr $6AE5CC
procedure DScriptSetGameManagerRestrictSelection(value: Boolean); stdcall; // @addr $6AE5E0
function DScriptGetGameManagerSelectionUseStep: Boolean; stdcall; // @addr $6AE5FC
procedure DScriptSetGameManagerSelectionUseStep(value: Boolean); stdcall; // @addr $6AE618
function DScriptGetLocaleTableFileName: AnsiString; stdcall; // @addr $6AE63C @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetLocaleTableFileName(const val: AnsiString); stdcall; // @addr $6AE658
function DScriptGetLocaleTableListFileName: AnsiString; stdcall; // @addr $6AE674 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetLocaleTableListFileName(const val: AnsiString); stdcall; // @addr $6AE690
function DScriptGetLocaleTableItem(const skey: AnsiString): AnsiString; stdcall; // @addr $6AE6AC @ida "void __stdcall $name(char **a_Result, char * a_skey);"
function DScriptGetLocaleTableListItemByIndex(const ind: Integer; const skey: AnsiString): AnsiString; stdcall; // @addr $6AE6D0 @ida "void __stdcall $name(char **a_Result, int a_ind, char * a_skey);"
function DScriptGetLocaleTableListItemByID(const sid, skey: AnsiString): AnsiString; stdcall; // @addr $6AE70C @ida "void __stdcall $name(char **a_Result, char * a_sid, char * a_skey);"
function DScriptGetLocaleTableListUseTags: Boolean; stdcall; // @addr $6AE748
procedure DScriptSetLocaleTableListUseTags(const val: Boolean); stdcall; // @addr $6AE760
function DScriptCountLocaleTableList: Integer; stdcall; // @addr $6AE780
function DScriptAddLocaleTableList(const id, filename: AnsiString): Integer; stdcall; // @addr $6AE798
procedure DScriptDeleteLocaleTableList(const ind: Integer); stdcall; // @addr $6AE7D8
function DScriptIndexOfLocaleTableList(const id: AnsiString): Integer; stdcall; // @addr $6AE81C
function DScriptIndexOfLocaleTableListByFile(const filename: AnsiString): Integer; stdcall; // @addr $6AE83C
procedure DScriptSaveLocaleTableList(const ind: Integer; const filename: AnsiString); stdcall; // @addr $6AE85C
function DScriptGetCurrentGameMapType: Integer; stdcall; // @addr $6AE9BC
procedure DScriptSetCurrentGameMapType(const val: Integer); stdcall; // @addr $6AE9CC
procedure DScriptImportSnapShotToCurrentMap(const sfile: AnsiString); stdcall; // @addr $6AE9E4
procedure DScriptExprotSnapShotFromCurrentMap(const sfile: AnsiString); stdcall; // @addr $6AEA38
function DScriptGetAvailableResolutionsToActiveParser(awide: Boolean; aminwidth, aminheight: Integer): Boolean; stdcall; // @addr $6AEAC0
procedure DScriptSetFullScreenMode(const amode: Integer); stdcall; // @addr $6AEDC4
function DScriptGetCurrentResolutionMode: Integer; stdcall; // @addr $6AEDE4
procedure DScriptSetDisplayMode(const mode: AnsiString); stdcall; // @addr $6AEDFC
function DScriptGetDisplayMode: AnsiString; stdcall; // @addr $6AEE3C @ida "void __stdcall $name(char **a_Result);"
procedure DScriptCleanRecordManager; stdcall; // @addr $6AEE68
procedure DScriptClearRecordManager; stdcall; // @addr $6AEE7C
procedure DScriptEnvironmentLoadLensFlareFromFile(const afile: AnsiString); stdcall; // @addr $6AEE94
procedure DScriptEnvironmentSetSkyDomeMaterial(const amatname: AnsiString); stdcall; // @addr $6AEEB0
function DScriptEnvironmentGetSkyDomeMaterial: AnsiString; stdcall; // @addr $6AEED8 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptEnvironmentSetFogDensity(avalue: Single); stdcall; // @addr $6AEF04
function DScriptGetCurrentAIRegionHandle: Integer; stdcall; // @addr $6AEF28
procedure DScriptSetAIRegionNameByHandle(const reghnd: Integer; name: AnsiString); stdcall; // @addr $6AEF4C
function DScriptGetAIRegionNameByHandle(const reghnd: Integer): AnsiString; stdcall; // @addr $6AEFA8 @ida "void __stdcall $name(char **a_Result, int a_reghnd);"
function DScriptGetAIRegionHandleByName(const name: AnsiString): Integer; stdcall; // @addr $6AEFDC
function DScriptGetAIRegionHandleByIndex(const index: Integer): Integer; stdcall; // @addr $6AEFF8
function DScriptGetAIRegionIndexByHandle(const reghnd: Integer): Integer; stdcall; // @addr $6AF014
function DScriptCreateAIRegion(const name: AnsiString): Integer; stdcall; // @addr $6AF038
function DScriptGetAIRegionEnabledByHandle(const reghnd: Integer): Boolean; stdcall; // @addr $6AF064
procedure DScriptSetAIRegionEnabledByHandle(const reghnd: Integer; enabled: Boolean); stdcall; // @addr $6AF084
function DScriptGetAIRegionCountOfGroupsByHandle(const reghnd: Integer): Integer; stdcall; // @addr $6AF0A4
function DScriptGetAIRegionGRHandleByGroupIndexByHandle(const reghnd: Integer; groupindex: Integer): Integer; stdcall; // @addr $6AF0C8
function DScriptGetAIRegionCountOfGameObjectsByHandle(const reghnd: Integer): Integer; stdcall; // @addr $6AF0FC
function DScriptGetAIRegionGOHandleByGOIndexByHandle(const reghnd, index: Integer): Integer; stdcall; // @addr $6AF120
function DScriptAIRegionDoScanObjectsByHandle(const reghnd: Integer): Integer; stdcall; // @addr $6AF14C
function DScriptAIRegionDoScanObjectsExtByHandle(const reghnd: Integer; const clear, notify: Boolean): Integer; stdcall; // @addr $6AF180
procedure DScriptAIRegionDoUpdateObject(const reghnd, gohnd: Integer; const notify: Boolean); stdcall; // @addr $6AF1B4
procedure DScriptAIRegionDoClearObjectsByHandle(const reghnd: Integer); stdcall; // @addr $6AF200
function DScriptGetAIRegionNotifyStateNameByHandle(const reghnd: Integer): AnsiString; stdcall; // @addr $6AF220 @ida "void __stdcall $name(char **a_Result, int a_reghnd);"
procedure DScriptSetAIRegionNotifyStateNameByHandle(const reghnd: Integer; state: AnsiString); stdcall; // @addr $6AF254
procedure DScriptGetAIRegionExtendsByHandle(const reghnd: Integer; var minx, miny, maxx, maxy: Single); stdcall; // @addr $6AF2B0
procedure DScriptSetAIRegionExtendsByHandle(const reghnd: Integer; minx, miny, maxx, maxy: Single); stdcall; // @addr $6AF304
procedure DScriptDeleteAIRegionByHandle(const reghnd: Integer); stdcall; // @addr $6AF348
procedure DScriptDeleteAIRegionByIndex(const airegind: Integer); stdcall; // @addr $6AF380
procedure DScriptAIRegionSaveToTextFile(const filename: AnsiString); stdcall; // @addr $6AF39C
procedure DScriptAIRegionLoadFromTextFile(const filename: AnsiString); stdcall; // @addr $6AF3B8
procedure DScriptAIRegionFromParserStruct(const parser: Integer); stdcall; // @addr $6AF3D4
procedure DScriptAIRegionToParserStruct(const parser: Integer); stdcall; // @addr $6AF3F0
function DScriptGetAIRegionStateMachineHandle(const reghnd: Integer): Integer; stdcall; // @addr $6AF40C
function DScriptGetAIRegionStateMachineHandleByName(const regname: AnsiString): Integer; stdcall; // @addr $6AF42C
function DScriptGetAIRegionScanObjectsByHandle(const reghnd: Integer): Boolean; stdcall; // @addr $6AF454
procedure DScriptSetAIRegionScanObjectsByHandle(const reghnd: Integer; const scanobj: Boolean); stdcall; // @addr $6AF474
function DScriptGetAIRegionOnProgressByHandle(const reghnd: Integer): AnsiString; stdcall; // @addr $6AF494 @ida "void __stdcall $name(char **a_Result, int a_reghnd);"
procedure DScriptSetAIRegionOnProgressByHandle(const reghnd: Integer; const onprogress: AnsiString); stdcall; // @addr $6AF4C8
function DScriptGetAIRegionIntervalByHandle(const reghnd: Integer): Integer; stdcall; // @addr $6AF4E8
procedure DScriptSetAIRegionIntervalByHandle(const reghnd, interval: Integer); stdcall; // @addr $6AF508
function DScriptGetAIRegionScanPlayerByHandle(const reghnd: Integer): Integer; stdcall; // @addr $6AF528
procedure DScriptSetAIRegionScanPlayerByHandle(const reghnd, plhnd: Integer); stdcall; // @addr $6AF548
function DScriptGetAIRegionScanModeByHandle(const reghnd: Integer): Integer; stdcall; // @addr $6AF57C
procedure DScriptSetAIRegionScanModeByHandle(const reghnd, scanmode: Integer); stdcall; // @addr $6AF59C
function DScriptGetAIRegionOnIncludeByHandle(const reghnd: Integer): AnsiString; stdcall; // @addr $6AF5BC @ida "void __stdcall $name(char **a_Result, int a_reghnd);"
procedure DScriptSetAIRegionOnIncludeByHandle(const reghnd: Integer; const oninclude: AnsiString); stdcall; // @addr $6AF5F0
function DScriptGetAIRegionOnDecludeByHandle(const reghnd: Integer): AnsiString; stdcall; // @addr $6AF610 @ida "void __stdcall $name(char **a_Result, int a_reghnd);"
procedure DScriptSetAIRegionOnDecludeByHandle(const reghnd: Integer; const ondeclude: AnsiString); stdcall; // @addr $6AF644
function DScriptGetAIRegionOnNotifyByHandle(const reghnd: Integer): AnsiString; stdcall; // @addr $6AF664 @ida "void __stdcall $name(char **a_Result, int a_reghnd);"
procedure DScriptSetAIRegionOnNotifyByHandle(const reghnd: Integer; const onnotify: AnsiString); stdcall; // @addr $6AF698
function DScriptGetAIRegionExecuteAsFuncByHandle(const reghnd: Integer): Boolean; stdcall; // @addr $6AF6C0
procedure DScriptSetAIRegionExecuteAsFuncByHandle(const reghnd: Integer; const execasfunc: Boolean); stdcall; // @addr $6AF6E0
function DScriptGetAIRegionUseCollisionByHandle(const reghnd: Integer): Boolean; stdcall; // @addr $6AF700
procedure DScriptSetAIRegionUseCollisionByHandle(const reghnd: Integer; const val: Boolean); stdcall; // @addr $6AF720
function DScriptGetAIRegionUseScanPlayerByHandle(const reghnd: Integer): Boolean; stdcall; // @addr $6AF740
procedure DScriptSetAIRegionUseScanPlayerByHandle(const reghnd: Integer; const val: Boolean); stdcall; // @addr $6AF760
function DScriptGetAIRegionUseInitializedByHandle(const reghnd: Integer): Boolean; stdcall; // @addr $6AF780
procedure DScriptSetAIRegionUseInitializedByHandle(const reghnd: Integer; const val: Boolean); stdcall; // @addr $6AF7A0
function DScriptGetAIRegionUsePlayableObjByHandle(const reghnd: Integer): Boolean; stdcall; // @addr $6AF7C0
procedure DScriptSetAIRegionUsePlayableObjByHandle(const reghnd: Integer; const val: Boolean); stdcall; // @addr $6AF7E0
function DScriptGetAIRegionUseVisibleByHandle(const reghnd: Integer): Boolean; stdcall; // @addr $6AF800
procedure DScriptSetAIRegionUseVisibleByHandle(const reghnd: Integer; const val: Boolean); stdcall; // @addr $6AF820
procedure DScriptSetTerrainBordersStep(step: Single); stdcall; // @addr $6AF840
function DScriptGetTerrainBordersStep: Single; stdcall; // @addr $6AF864
procedure DScriptTerrainBordersSmooth; stdcall; // @addr $6AF888
procedure DScriptTerrainBordersNormalize; stdcall; // @addr $6AF8BC
procedure DScriptSetTerrainBordersEnabled(enabled: Boolean); stdcall; // @addr $6AF8D8
function DScriptGetTerrainBordersEnabled: Boolean; stdcall; // @addr $6AF8FC
procedure DScriptSetCurrentHDRIndex(hdrindex: Integer); stdcall; // @addr $6AF918
function DScriptGetCurrentHDRIndex: Integer; stdcall; // @addr $6AF940
procedure DScriptSetCurrentPHDRIndex(phdrindex: Integer); stdcall; // @addr $6AF95C
function DScriptGetCurrentPHDRIndex: Integer; stdcall; // @addr $6AF984
procedure DScriptSetDateTimeManagerEnabled(enabled: Boolean); stdcall; // @addr $6AF9A0
function DScriptGetDateTimeManagerEnabled: Boolean; stdcall; // @addr $6AF9B4
procedure DScriptImportCameras(const filename: AnsiString; clear: Boolean); stdcall; // @addr $6AF9C0
procedure DScriptExportCameras(const filename: AnsiString); stdcall; // @addr $6AFA1C
procedure DScriptImportTextCameras(const filename: AnsiString; clear: Boolean); stdcall; // @addr $6AFA78
procedure DScriptExportTextCameras(const filename: AnsiString); stdcall; // @addr $6AFABC
function DScriptGetDOFEnable: Boolean; stdcall; // @addr $6AFAFC
procedure DScriptSetDOFEnable(const val: Boolean); stdcall; // @addr $6AFB20
function DScriptGetSSAOEnable: Boolean; stdcall; // @addr $6AFB48
procedure DScriptSetSSAOEnable(const val: Boolean); stdcall; // @addr $6AFB6C
function DScriptGetFXAAEnable: Boolean; stdcall; // @addr $6AFB94
procedure DScriptSetFXAAEnable(const val: Boolean); stdcall; // @addr $6AFBB8
procedure DScriptSetTextureFilteringQuality(const val: AnsiString); stdcall; // @addr $6AFBE0
procedure DScriptSetAntiAliasing(const val: AnsiString); stdcall; // @addr $6AFC54
function DScriptGetTextureFilteringQuality: AnsiString; stdcall; // @addr $6AFC8C @ida "void __stdcall $name(char **a_Result);"
function DScriptGetAntiAliasing: AnsiString; stdcall; // @addr $6AFCD8 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetVSyncMode(const val: AnsiString); stdcall; // @addr $6AFD20
function DScriptGetVSyncMode: AnsiString; stdcall; // @addr $6AFD58 @ida "void __stdcall $name(char **a_Result);"
function DScriptRayCastHeight(x, y: Single): Single; stdcall; // @addr $6AFDA4
function DScriptRayCastTerrain(x1, y1, z1, x2, y2, z2: Single; var xres, yres, zres: Single): Boolean; stdcall; // @addr $6AFDC8
function DScriptRayCastWater(x, y: Single; var h: Single): Boolean; stdcall; // @addr $6AFE80
function DScriptGetMapMostFrequentTile(const x, y: Integer; const rad: Single): AnsiString; stdcall; // @addr $6AFEF4 @ida "void __stdcall $name(char **a_Result, int a_x, int a_y, float a_rad);"
function DScriptGetMapAverageHeight(const x, y: Integer; const rad: Single): Single; stdcall; // @addr $6B0268
function DScriptGetMapMinHeight(const x, y: Integer; const rad: Single): Single; stdcall; // @addr $6B04CC
function DScriptGetMapMaxHeight(const x, y: Integer; const rad: Single): Single; stdcall; // @addr $6B0738
procedure DScriptGetMapMinMaxHeight(const x, y: Integer; const rad: Single; var minh, maxh: Single); stdcall; // @addr $6B09A4
function DScriptGetMapAverageAngle(const x, y: Integer; const rad: Single): Single; stdcall; // @addr $6B0C6C
function DScriptGetMapAverageHeightInRect(const minx, miny, maxx, maxy: Single): Single; stdcall; // @addr $6B10AC
function DScriptGetMapMinHeightInRect(const minx, miny, maxx, maxy: Single): Single; stdcall; // @addr $6B1254
function DScriptGetMapMaxHeightInRect(const minx, miny, maxx, maxy: Single): Single; stdcall; // @addr $6B1434
procedure DScriptGetMapMinMaxHeightInRect(const minx, miny, maxx, maxy: Single; var minh, maxh: Single); stdcall; // @addr $6B1614
function DScriptGetClimaticZoneIndexByParams(const tile: Integer): Integer; stdcall; // @addr $6B189C
procedure DScriptGetGameObjectsInArea(const x, y: Integer; const rad: Single; playername: AnsiString); stdcall; // @addr $6B18CC
procedure DScriptGetGameObjectsInAreaFloat(const x, y: Single; const rad: Single; playername: AnsiString); stdcall; // @addr $6B1980
procedure DScriptGetGameObjectsInAreaByHandle(const x, y, rad: Single; plhnd: Integer); stdcall; // @addr $6B1A0C
procedure DScriptGetGameObjectsInRadius(x, y, r: Single; justcollision, justvisible: Boolean; justplayerhnd, justracetag, justsrcplayerhnd: Integer; justenemy, justfriend, justneutral, justnotenemy, justnotfriend, justnotneutral: Boolean); stdcall; // @addr $6B1A60
function DScriptGetGameObjectListByIndex(index: Integer): Integer; stdcall; // @addr $6B1AE0
function DScriptGetGameObjectListCount: Integer; stdcall; // @addr $6B1B10
procedure DScriptGetDecalsInArea(const x, y: Integer; const rad: Single); stdcall; // @addr $6B1B1C
function DScriptIsChildInCircle(const centerx, centery, radius: Single; const playername, basename: AnsiString): Boolean; stdcall; // @addr $6B1BEC
function DScriptIsDecalInCircle(const centerx, centery, radius: Single; const materialname: AnsiString): Boolean; stdcall; // @addr $6B1C48
function DScriptGetPresetByParams(const zoneindex: Integer; const minheight, maxheight, angle: Single): Integer; stdcall; // @addr $6B1C8C
function DScriptGetDecalMaterialNameByHandle(const handle: Integer): AnsiString; stdcall; // @addr $6B1CD4 @ida "void __stdcall $name(char **a_Result, int a_handle);"
function DScriptGetTileIndex(const i, j: Integer): Integer; stdcall; // @addr $6B1D0C
procedure DScriptSetTileIndex(const i, j, tile: Integer); stdcall; // @addr $6B1D50
function DScriptGetTileName(const i, j: Integer): AnsiString; stdcall; // @addr $6B1D84 @ida "void __stdcall $name(char **a_Result, int a_i, int a_j);"
function DScriptGetWater(const i, j: Integer): Boolean; stdcall; // @addr $6B1DF8
function DScriptGetWaterExt(const x, y: Single; var woffset: Single): Boolean; stdcall; // @addr $6B2048
function DScriptGetRiverMapValue(const i, j: Integer): Boolean; stdcall; // @addr $6B2284
function DScriptGetPointDecalDistance(const dhandle: Integer; const x, y: Single): Single; stdcall; // @addr $6B22F0
procedure DScriptBreakWallByGOHandle(const gohandle: Integer); stdcall; // @addr $6B23EC
procedure DScriptPrepareSpaceChildren; stdcall; // @addr $6B2464
function DScriptGetWallCount: Integer; stdcall; // @addr $6B2484
function DScriptGetWallExtentsByIndex(wallindex: Integer; var leftx, leftz, rightx, rightz: Single): Boolean; stdcall; // @addr $6B24A8
function DScriptIsSegmentWallsIntersect(const x0, y0, x1, y1: Single; var xres, yres: Single): Boolean; stdcall; // @addr $6B2574
procedure DScriptGetWallNearestPoint(const posx, posy: Single; var resx, resy: Single); stdcall; // @addr $6B25E0
procedure DScriptGetWallNearestPointAndIndex(const posx, posy: Single; var resx, resy: Single; var index: Integer); stdcall; // @addr $6B26B8
function DScriptIsPointInsideCastle(const posx, posy: Single): Boolean; stdcall; // @addr $6B27A0
procedure DScriptLoadPatterns(const binload, objload: Boolean); stdcall; // @addr $6B27E4
procedure DScriptUnloadPatterns(const binunload, objunload: Boolean); stdcall; // @addr $6B2814
procedure DScriptMapGeneratorSmoothTiles; stdcall; // @addr $6B2844
procedure DScriptStandPatternWithAngle(const plhandle: Integer; const patternname: AnsiString; const standx, standz, rotangle, minangle, maxangle: Single); stdcall; // @addr $6B2878
procedure DScriptStandPattern(const plhandle: Integer; const patternname: AnsiString; const standx, standz, rotangle: Single); stdcall; // @addr $6B28D8
function DScriptStandPatternAdv(const plhandle: Integer; const patternname: AnsiString; const standx, standz, rotangle: Single; makegr, movetopar: Boolean; grname, parbase: AnsiString; parind: Integer): Integer; stdcall; // @addr $6B2930
function DScriptStandPatternWithAngleAdv(const plhandle: Integer; const patternname: AnsiString; const standx, standz, rotangle, minangle, maxangle: Single; makegr, movetopar: Boolean; grname, parbase: AnsiString; parind: Integer): Integer; stdcall; // @addr $6B2B60
function DScriptGetPatternMaskWidth(const patternname: AnsiString): Integer; stdcall; // @addr $6B2D98
function DScriptGetPatternMaskHeight(const patternname: AnsiString): Integer; stdcall; // @addr $6B2DD4
function DScriptGetPatternMaskValue(const patternname: AnsiString; i, j: Integer): Boolean; stdcall; // @addr $6B2E10
function DScriptGetPatternOffsetX(const patternname: AnsiString): Single; stdcall; // @addr $6B2E54
function DScriptGetPatternOffsetZ(const patternname: AnsiString): Single; stdcall; // @addr $6B2E9C
function DScriptGetPatternMaskStand(const patternname: AnsiString): Boolean; stdcall; // @addr $6B2EE4
function DScriptGetPatternInvMaskStand(const patternname: AnsiString): Boolean; stdcall; // @addr $6B2F24
function DScriptGetPatternMapValue(const i, j: Integer): Boolean; stdcall; // @addr $6B2F64
procedure DScriptResetPatternMap(const val: Boolean); stdcall; // @addr $6B2F9C
procedure DScriptMapGeneratorSmoothTerrain(const x, y, passes: Integer; const radius: Single); stdcall; // @addr $6B3010
procedure DScriptRaiseTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Single); stdcall; // @addr $6B3044
procedure DScriptLowerTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Single); stdcall; // @addr $6B307C
procedure DScriptPlateauTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const reproduce: Boolean); stdcall; // @addr $6B30B4
procedure DScriptSmoothTerrain(const x, y: Integer; const round: Boolean; const mb: Integer); stdcall; // @addr $6B30EC
procedure DScriptRandomHeightTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Single); stdcall; // @addr $6B3120
procedure DScriptPaintTerrain(const x, y: Single; const tilebrush, cliffbrush, waterbrush: Integer; const ramp: Boolean; const cliffapply, level, size: Integer; const round, reproduce: Boolean); stdcall; // @addr $6B3158
function DScriptGetHeightData(const x, y: Integer): Single; stdcall; // @addr $6B31C4
procedure DScriptSetHeightData(const x, y: Integer; const cheightvalue: Single); stdcall; // @addr $6B3300
function DScriptGetTerrainColorMode: Integer; stdcall; // @addr $6B3428
procedure DScriptSetTerrainColorMode(const mode: Integer); stdcall; // @addr $6B3454
procedure DScriptGetTerrainColorData(const x, y: Integer; var r: Single; var g: Single; var b: Single; var a: Single); stdcall; // @addr $6B3484
procedure DScriptSetTerrainColorData(const x, y: Integer; const r, g, b, a: Single); stdcall; // @addr $6B35D8
procedure DScriptTerrainUpdate(const ATerrainupdate, horizontexture: Boolean); stdcall; // @addr $6B3720
function DScriptFindUniqIdByGameObject(const gohnd: Integer): Integer; stdcall; // @addr $6B37AC
function DScriptFindGameObjectByUniqId(const id: Integer): Integer; stdcall; // @addr $6B37C8
function DScriptPutDecalByName(const x, y: Single; const decalname: AnsiString): Integer; stdcall; // @addr $6B37E4
procedure DScriptDestroyDecalByHandle(const dhandle: Integer); stdcall; // @addr $6B382C
procedure DScriptSetVisibilityCulling(const val: Boolean); stdcall; // @addr $6B384C
function DScriptGetVisibilityCulling: Boolean; stdcall; // @addr $6B3884
procedure DScriptSetObjectBasedVisibilityCulling(const val: Boolean); stdcall; // @addr $6B389C
function DScriptGetObjectBasedVisibilityCulling: Boolean; stdcall; // @addr $6B38D4
procedure DScriptSetTerrainBordersVisible(const val: Boolean); stdcall; // @addr $6B38EC
function DScriptGetTerrainBordersVisible: Boolean; stdcall; // @addr $6B3910
procedure DScriptSetTerrainVisible(const val: Boolean); stdcall; // @addr $6B3928
function DScriptGetTerrainVisible: Boolean; stdcall; // @addr $6B39BC
procedure DScriptSetTerrainRayCastPrecison(const val: Single); stdcall; // @addr $6B39D4
function DScriptGetTerrainRayCastPrecison: Single; stdcall; // @addr $6B39F4
procedure DScriptViewerBufferRender; stdcall; // @addr $6B3A10
procedure DScriptViewerBufferInvalidate; stdcall; // @addr $6B3A68
procedure DScriptViewerBufferUpdate; stdcall; // @addr $6B3AC0
procedure DScriptCadencerProgressDeltaTime; stdcall; // @addr $6B3B18
procedure DScriptCadencerReset; stdcall; // @addr $6B3B70
procedure DScriptCadencerProgress; stdcall; // @addr $6B3BC8
function DScriptGetCadencerSleepLength: Integer; stdcall; // @addr $6B3C20
procedure DScriptSetCadencerSleepLength(v: Integer); stdcall; // @addr $6B3C40
function DScriptGetCadencerTimeMultiplier: Single; stdcall; // @addr $6B3C64
procedure DScriptSetCadencerTimeMultiplier(v: Single); stdcall; // @addr $6B3C90
function DScriptGetCadencerMode: Integer; stdcall; // @addr $6B3CBC
procedure DScriptSetCadencerMode(v: Integer); stdcall; // @addr $6B3CE0
procedure DScriptCadencerRestart; stdcall; // @addr $6B3D08
function DScriptASAPCadencerCount: Integer; stdcall; // @addr $6B3D24
procedure DScriptUnlockUpdating; stdcall; // @addr $6B3D2C
function DScriptFramesPerSecond: Single; stdcall; // @addr $6B3D48
function DScriptFramesPerSecondText(decimals: Integer): AnsiString; stdcall; // @addr $6B3D74 @ida "void __stdcall $name(char **a_Result, int a_decimals);"
procedure DScriptGetPerformanceView(var atotal, arender, aprogress, alansend, alanrecv: Boolean); stdcall; // @addr $6B3DAC
procedure DScriptSetPerformanceView(atotal, arender, aprogress, alansend, alanrecv: Boolean); stdcall; // @addr $6B3E20
procedure DScriptDecalSetManagerBuildConnections(decalsetname: AnsiString; switched, modifypatternmap, updatehorizontexture: Boolean; randkey: Integer); stdcall; // @addr $6B3E48
procedure DScriptDecalSetManagerBuildConnections64(decalsetname: AnsiString; switched, modifypatternmap, updatehorizontexture: Boolean; randkey0, randkey1: Integer); stdcall; // @addr $6B3EFC
function DScriptAddNewDecalByLibName(const parenthnd: Integer; const x, z, texrollangle: Single; const libdecalname, decalname: AnsiString): Integer; stdcall; // @addr $6B3FC0
procedure DScriptGetDecalDataByHandle(dechnd: Integer; var w, h, x, z, texoff0, texoff1, scale0, scale1, texscale0, texscale1, texang, eps: Single; var texrot, texscale, texoff, texoffrot: Boolean; var libmat, decname: AnsiString); stdcall; // @addr $6B406C
procedure DScriptSetDecalDataByHandle(dechnd: Integer; w, h, x, z, texoff0, texoff1, scale0, scale1, texscale0, texscale1, texang, eps: Single; texrot, texscale, texoff, texoffrot: Boolean; libmat, decname: AnsiString); stdcall; // @addr $6B415C
function DScriptGetDecalNameByHandle(dechnd: Integer): AnsiString; stdcall; // @addr $6B42C4 @ida "void __stdcall $name(char **a_Result, int a_dechnd);"
procedure DScriptSetDecalNameByHandle(dechnd: Integer; decname: AnsiString); stdcall; // @addr $6B42FC
procedure DScriptGetDecalPositionByHandle(dechnd: Integer; var x, z: Single); stdcall; // @addr $6B435C
procedure DScriptSetDecalPositionByHandle(dechnd: Integer; x, z: Single); stdcall; // @addr $6B438C
function DScriptGetDecalTexRollAngleByHandle(dechnd: Integer): Single; stdcall; // @addr $6B43D0
procedure DScriptSetDecalTexRollAngleByHandle(dechnd: Integer; texrollangle: Single); stdcall; // @addr $6B4400
function DScriptGetDecalTexFlipVerticalByHandle(dechnd: Integer): Boolean; stdcall; // @addr $6B4420
procedure DScriptSetDecalTexFlipVerticalByHandle(dechnd: Integer; texflipvertical: Boolean); stdcall; // @addr $6B4444
function DScriptGetDecalParentHndByHandle(dechnd: Integer): Integer; stdcall; // @addr $6B4468
procedure DScriptSetDecalParentHndByHandle(dechnd, parenthnd: Integer); stdcall; // @addr $6B4488
procedure DScriptDoDecalPositionChangedByHandle(dechnd: Integer); stdcall; // @addr $6B44E0
procedure DScriptDoDecalSeasonChangedByHandle(dechnd: Integer); stdcall; // @addr $6B4504
function DScriptDecalManagerGetDecalIndexByHandle(dechnd: Integer): Integer; stdcall; // @addr $6B4524
function DScriptDecalManagerGetDecalHandleByName(decname: AnsiString): Integer; stdcall; // @addr $6B455C
function DScriptDecalManagerGetDecalHandleByNameExt(decname, libmatname: AnsiString): Integer; stdcall; // @addr $6B45B4
function DScriptDecalManagerGetDecalHandleByIndex(decindex: Integer): Integer; stdcall; // @addr $6B461C
function DScriptDecalManagerGetDecalCount: Integer; stdcall; // @addr $6B4638
procedure DScriptDecalManagerClear; stdcall; // @addr $6B464C
procedure DScriptAddObjectToDestroyList(handle: Integer); stdcall; // @addr $6B4660
function DScriptIsEditor: Boolean; stdcall; // @addr $6B467C
function DScriptIsEngine: Boolean; stdcall; // @addr $6B4680
function DScriptIsEditorAIX: Boolean; stdcall; // @addr $6B4684
function DScriptApplicationInvalidate(const framespersecond: Single): Boolean; stdcall; // @addr $6B4688
procedure DScriptApplicationProcessMessages; stdcall; // @addr $6B46E0
function DScriptFrameCount: Integer; stdcall; // @addr $6B46F0
function DScriptLastFrameTime: Single; stdcall; // @addr $6B4704
procedure DScriptResetPerformanceMonitor; stdcall; // @addr $6B4720
function DScriptGetAppSaveDirectoryPath: AnsiString; stdcall; // @addr $6B4734 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetFogEnable: Boolean; stdcall; // @addr $6B4744
procedure DScriptSetFogEnable(const val: Boolean); stdcall; // @addr $6B475C
procedure DScriptResourceLODActorLibraryFullRequestPools; stdcall; // @addr $6B477C
procedure DScriptResourceLODActorLibraryFullReload; stdcall; // @addr $6B4804
procedure DScriptResourceLODActorLibraryDestroyImposterHandles; stdcall; // @addr $6B4950
function DScriptGetResourceLODActorLibraryCount: Integer; stdcall; // @addr $6B4968
function DScriptGetResourceLODActorLibraryLibActorNameByIndex(index: Integer): AnsiString; stdcall; // @addr $6B4980 @ida "void __stdcall $name(char **a_Result, int a_index);"
function DScriptGetResourceLODActorLibraryLibActorHandleByIndex(index: Integer): Integer; stdcall; // @addr $6B49C0
procedure DScriptResourceTexturesReload; stdcall; // @addr $6B49EC
procedure DScriptGetResourceTexturesLODBias(matname, matlib: AnsiString; gohnd: Integer; var enabled: Boolean; var min, max: Single; var baselevel, maxlevel: Integer); stdcall; // @addr $6B4A00
procedure DScriptSetResourceTexturesLODBias(matname, matlib: AnsiString; gohnd: Integer; enabled: Boolean; min, max: Single; baselevel, maxlevel: Integer); stdcall; // @addr $6B4AEC
function DScriptGetOGLTextureLODBias: Single; stdcall; // @addr $6B4BE4
procedure DScriptSetOGLTextureLODBias(bias: Single); stdcall; // @addr $6B4BF4
function DScriptGetLibActorHandleByLibActorName(libactorname: AnsiString): Integer; stdcall; // @addr $6B4C08
procedure DScriptLibActorReloadByHandle(libactorhandle: Integer); stdcall; // @addr $6B4C6C
procedure DScriptLibActorRequestPoolsByHandle(libactorhandle: Integer); stdcall; // @addr $6B4D84
procedure DScriptLibActorLoadByHandle(libactorhandle: Integer; filename: AnsiString); stdcall; // @addr $6B4E80
procedure DScriptLibActorSaveByHandle(libactorhandle: Integer; filename: AnsiString); stdcall; // @addr $6B4FDC
procedure DScriptLibActorGetMeshPoolDistIMByHandle(libactorhandle: Integer); stdcall; // @addr $6B5034
procedure DScriptLibActorPrepareDistanceMaxByHandle(libactorhandle: Integer); stdcall; // @addr $6B5054
procedure DScriptLibActorDestroyImposterHandlesByHandle(libactorhandle: Integer); stdcall; // @addr $6B5074
procedure DScriptLibActorShaderLODListCalcMinMaxByHandle(libactorhandle: Integer; var min, max, minim, maxim: Single); stdcall; // @addr $6B5094
function DScriptGetLibActorDistanceMaxByHandle(libactorhandle: Integer): Single; stdcall; // @addr $6B50B8
procedure DScriptSetLibActorDistanceMaxByHandle(libactorhandle: Integer; distmax: Single); stdcall; // @addr $6B50E8
procedure DScriptGetLibActorMeshPoolDataByHandle(libactorhandle: Integer; var pooled: Boolean; var childpooled: Integer; var poolmindist: Single; var poolmaxdist: Single; var childpoolmaxdist: Single); stdcall; // @addr $6B5108
procedure DScriptSetLibActorMeshPoolDataByHandle(libactorhandle: Integer; pooled: Boolean; childpooled: Integer; poolmindist, poolmaxdist, childpoolmaxdist: Single); stdcall; // @addr $6B515C
procedure DScriptGetLibActorShaderLODListDataByHandle(libactorhandle: Integer; var enabled: Boolean; var childpooled: Integer; var childpoolmax: Single); stdcall; // @addr $6B5290
procedure DScriptSetLibActorShaderLODListDataByHandle(libactorhandle: Integer; enabled: Boolean; childpooled: Integer; childpoolmax: Single); stdcall; // @addr $6B52CC
procedure DScriptLibActorShaderLODListClearByHandle(libactorhandle: Integer); stdcall; // @addr $6B53E4
function DScriptLibActorShaderLODListAddByHandle(libactorhandle: Integer): Integer; stdcall; // @addr $6B5408
function DScriptGetLibActorShaderLODListCountByHandle(libactorhandle: Integer): Integer; stdcall; // @addr $6B5440
procedure DScriptGetLibActorShaderLODDataByHandleByIndex(libactorhnd, shaderlodlistind: Integer; var shaderid, shaderidnobones, shaderidim: Integer; var matdisableinimmode, norenderinimmode: Boolean; var mindist, maxdist, mindistim, maxdistim: Single); stdcall; // @addr $6B5468
procedure DScriptSetLibActorShaderLODDataByHandleByIndex(libactorhnd, shaderlodlistind: Integer; var shaderid, shaderidnobones, shaderidim: Integer; var matdisableinimmode, norenderinimmode: Boolean; var mindist, maxdist, mindistim, maxdistim: Single); stdcall; // @addr $6B54F4
procedure DScriptLibActorDynamicUniformsClearByHandle(libactorhandle: Integer); stdcall; // @addr $6B569C
function DScriptLibActorDynamicUniformsAddByHandle(libactorhandle: Integer): Integer; stdcall; // @addr $6B56C8
function DScriptGetLibActorDynamicUniformsCountByHandle(libactorhandle: Integer): Integer; stdcall; // @addr $6B570C
procedure DScriptGetLibActorDynamicUniformsDataByHandleByIndex(libactorhandle, dynuniind: Integer; var ui: Integer; var uv0x, uv0y, uv0z, uv0w, uv1x, uv1y, uv1z, uv1w, uv2x, uv2y, uv2z, uv2w, uv3x, uv3y, uv3z, uv3w: Single); stdcall; // @addr $6B573C
procedure DScriptSetLibActorDynamicUniformsDataByHandleByIndex(libactorhandle, dynuniind: Integer; ui: Integer; uv0x, uv0y, uv0z, uv0w, uv1x, uv1y, uv1z, uv1w, uv2x, uv2y, uv2z, uv2w, uv3x, uv3y, uv3z, uv3w: Single); stdcall; // @addr $6B5820
function DScriptGetLibActorLODActorCollectionCountByHandle(libactorhandle: Integer): Integer; stdcall; // @addr $6B58E4
function DScriptGetLibActorLODActorCollectionImpostoredByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Boolean; stdcall; // @addr $6B5908
procedure DScriptSetLibActorLODActorCollectionImpostoredByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer; impostored: Boolean); stdcall; // @addr $6B5948
procedure DScriptGetLibActorImpDataByHndByInd(hnd, ind: Integer; var fr, smpsz, light, ref, comp, magf, minf: Integer; var imblend, imalpha, impers, imrot: Boolean; var smpratbias, smpalpscale, bckr, bckg, bckb, bcka, boffx, boffy, boffz, alptresh, mindist: Single); stdcall; // @addr $6B5A70
procedure DScriptSetLibActorImpDataByHndByInd(hnd, ind: Integer; fr, smpsz, light, ref, comp, magf, minf: Integer; imblend, imalpha, impers, imrot: Boolean; smpratbias, smpalpscale, bckr, bckg, bckb, bcka, boffx, boffy, boffz, alptresh, mindist: Single); stdcall; // @addr $6B5BAC
function DScriptGetLibActorImpCoronasAddByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Integer; stdcall; // @addr $6B5EFC
function DScriptGetLibActorImpCoronasCountByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Integer; stdcall; // @addr $6B5F64
procedure DScriptGetLibActorImpCoronasDataByHandleByIndex(libactorhandle, lodactorcollectionindex, coronasindex: Integer; var elevation: Single; var samples: Integer); stdcall; // @addr $6B5FBC
procedure DScriptSetLibActorImpCoronasDataByHandleByIndex(libactorhandle, lodactorcollectionindex, coronasindex: Integer; elevation: Single; samples: Integer); stdcall; // @addr $6B6048
function DScriptGetLibActorLODActorCollectionImposterTextureFillRatioByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Single; stdcall; // @addr $6B60D4
procedure DScriptGetLibActorLODActorCollectionImposterTextureSizeByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer; var x: Integer; var y: Integer); stdcall; // @addr $6B6138
procedure DScriptGetLibActorLODActorCollectionImposterSamplesPerAxisByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer; var x: Integer; var y: Integer); stdcall; // @addr $6B6198
function DScriptGetLibActorLODActorCollectionCountLODByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Integer; stdcall; // @addr $6B61F8
function DScriptGetLibActorLODActorCollectionDistanceMinByHandleByIndex(libactorhandle, lodactorcollectionindex, lodindex: Integer): Single; stdcall; // @addr $6B623C
function DScriptGetLibActorLODActorCollectionDistanceMaxByHandleByIndex(libactorhandle, lodactorcollectionindex, lodindex: Integer): Single; stdcall; // @addr $6B62B0
procedure DScriptSetLibActorLODActorCollectionDistanceMinMaxByHandleByIndex(libactorhandle, lodactorcollectionindex, lodindex: Integer; min, max: Single); stdcall; // @addr $6B6324
function DScriptGetDecalVisibleByHandle(dechnd: Integer): Boolean; stdcall; // @addr $6B6398
procedure DScriptSetDecalVisibleByHandle(dechnd: Integer; visible: Boolean); stdcall; // @addr $6B63B8
function DScriptDecalManagerGetDecalMaxDist: Single; stdcall; // @addr $6B63D8
procedure DScriptDecalManagerSetDecalMaxDist(maxdist: Single); stdcall; // @addr $6B63F4
function DScriptGetUseZLib: Boolean; stdcall; // @addr $6B6410
procedure DScriptSetUseZLib(val: Boolean); stdcall; // @addr $6B6420
function DScriptGetFormatMap: Integer; stdcall; // @addr $6B6438
procedure DScriptSetFormatMap(val: Integer); stdcall; // @addr $6B6448
procedure DScriptTopologyCreate; stdcall; // @addr $6B6460
function DScriptIsTopologyExist: Boolean; stdcall; // @addr $6B64A8
procedure DScriptTopologyAddPathGameObjectByHandle(gohandle: Integer); stdcall; // @addr $6B64C0
procedure DScriptTopologyClearPathGameObjects; stdcall; // @addr $6B6508
procedure DScriptTopologyAddPathGroupByHandle(grhandle: Integer); stdcall; // @addr $6B6534
procedure DScriptTopologyClearPathGroups; stdcall; // @addr $6B657C
procedure DScriptTopologyGetPath; stdcall; // @addr $6B65A8
procedure DScriptTopologyGetPathExt(quadtree, prior: Integer; tpo: AnsiString); stdcall; // @addr $6B65D4
procedure DScriptTopologyBuild; stdcall; // @addr $6B6670
procedure DScriptTopologyRecalcAllQuadTrees; stdcall; // @addr $6B669C
procedure DScriptTopologyUpdate(minx, miny, maxx, maxy: Single); stdcall; // @addr $6B66D4
function DScriptTopologyGetZoneSize: Integer; stdcall; // @addr $6B67B8
procedure DScriptTopologySetZoneSize(val: Integer); stdcall; // @addr $6B67E4
function DScriptTopologyGetMaxZoneSize: Integer; stdcall; // @addr $6B6818
procedure DScriptTopologySetMaxZoneSize(val: Integer); stdcall; // @addr $6B6844
function DScriptTopologyGetTopologyQuadTree: Integer; stdcall; // @addr $6B6878
procedure DScriptTopologySetTopologyQuadTree(val: Integer); stdcall; // @addr $6B68A8
function DScriptTopologyGetPathQuadTree: Integer; stdcall; // @addr $6B68DC
procedure DScriptTopologySetPathQuadTree(val: Integer); stdcall; // @addr $6B690C
function DScriptTopologyGetTopologyPriority: Integer; stdcall; // @addr $6B6940
procedure DScriptTopologySetTopologyPriority(val: Integer); stdcall; // @addr $6B696C
function DScriptTopologyGetPathPriority: Integer; stdcall; // @addr $6B69A0
procedure DScriptTopologySetPathPriority(val: Integer); stdcall; // @addr $6B69D0
function DScriptTopologyGetPosSearchRadius: Integer; stdcall; // @addr $6B6A04
procedure DScriptTopologySetPosSearchRadius(val: Integer); stdcall; // @addr $6B6A34
procedure DScriptTopologyGetBypassMap(i, j: Integer; var index, val: Integer); stdcall; // @addr $6B6A68
function DScriptTopologyGetPathDistance(stx, sty, endx, endy: Single; birregular: Boolean): Single; stdcall; // @addr $6B6AE0
function DScriptTopologyGetBufferSize: Integer; stdcall; // @addr $6B6B34
procedure DScriptTopologySetBufferSize(val: Integer); stdcall; // @addr $6B6B60
function DScriptTopologyGetConnectionRadius: Integer; stdcall; // @addr $6B6B94
procedure DScriptTopologySetConnectionRadius(val: Integer); stdcall; // @addr $6B6BC0
function DScriptTopologyGetZoneIndex(x, y: Single): Integer; stdcall; // @addr $6B6BF4
function DScriptTopologyGetZoneIndexByArrayIndices(i, j: Integer): Integer; stdcall; // @addr $6B6C88
function DScriptTopologyGetZonesCount: Integer; stdcall; // @addr $6B6CE4
procedure DScriptTopologyGetZoneCenterByIndex(ind: Integer; var x, y: Single); stdcall; // @addr $6B6D18
function DScriptTopologyGetZoneTrackPointsCountByIndex(ind: Integer): Integer; stdcall; // @addr $6B6DC8
procedure DScriptTopologyGetZoneTrackPointCoordsByIndex(tzind, tpind: Integer; var x, y: Single); stdcall; // @addr $6B6E50
function DScriptTopologyGetZoneWeightByIndex(ind: Integer): Single; stdcall; // @addr $6B6F3C
procedure DScriptTopologySetZoneWeightByIndex(ind: Integer; val: Single); stdcall; // @addr $6B6FC8
function DScriptTopologyGetZoneBufferByIndex(ind: Integer): Pointer; stdcall; // @addr $6B7048
function DScriptTopologyGetZoneConnectionsCountByIndex(zone: Integer): Integer; stdcall; // @addr $6B70CC
function DScriptTopologyGetZoneConnectionByIndex(zone, ind: Integer): Integer; stdcall; // @addr $6B7154
function DScriptTopologyGetZoneConnectionDistByIndex(zone, ind: Integer): Integer; stdcall; // @addr $6B7228
function DScriptTopologyGetZoneNeighboursCountByIndex(zone: Integer): Integer; stdcall; // @addr $6B72FC
function DScriptTopologyGetZoneNeighbourByIndex(zone, ind: Integer): Integer; stdcall; // @addr $6B7384
function DScriptTopologyGetZoneNeedPathByIndex(zone: Integer): Boolean; stdcall; // @addr $6B7460
procedure DScriptTopologySetZoneNeedPathByIndex(zone: Integer; needpath: Boolean); stdcall; // @addr $6B74E4
procedure DScriptTopologyGetZoneExtents(zone: Integer; var imin, jmin, imax, jmax: Integer); stdcall; // @addr $6B7564
function DScriptTopologyGetZoneCheckedByIndex(ind: Integer): Boolean; stdcall; // @addr $6B7624
procedure DScriptTopologySetZoneCheckedByIndex(ind: Integer; val: Boolean); stdcall; // @addr $6B76A8
function DScriptTopologyGetZoneRegionByIndex(ind: Integer): Integer; stdcall; // @addr $6B7728
procedure DScriptTopologySetZoneRegionByIndex(ind: Integer; val: Integer); stdcall; // @addr $6B77AC
function DScriptTopologyGetPositionInRegion(x, y: Single; region, rad: Integer; var resX, resY: Single): Boolean; stdcall; // @addr $6B782C
function DScriptTopologyGetDistValue(x, y: Single): Integer; stdcall; // @addr $6B7884
function DScriptTopologyGetZonesPath(stind, endind: Integer): Boolean; stdcall; // @addr $6B791C
procedure DScriptTopologyGetPathToZone(zone: Integer); stdcall; // @addr $6B79FC
function DScriptTopologyGetZonesWeightPath(stind, endind: Integer): Boolean; stdcall; // @addr $6B7A7C
function DScriptTopologyGetWeightPathFromZone(zone: Integer; onlyNearest: Boolean): Integer; stdcall; // @addr $6B7B10
function DScriptTopologyGetZonesGraphDist(stind, endind, maxdist: Integer): Integer; stdcall; // @addr $6B7B78
procedure DScriptTopologyGetPathAroundCollision(xStart, yStart, xEnd, yEnd: Single); stdcall; // @addr $6B7BB8
procedure DScriptTopologySaveToFile(const filename: AnsiString); stdcall; // @addr $6B7C48
procedure DScriptTopologyLoadFromFile(const filename: AnsiString); stdcall; // @addr $6B7C7C
procedure DScriptWorldAddQuadTree(prior: Integer; testoption: AnsiString); stdcall; // @addr $6B7CB0
function DScriptGetCountEditManagerPickedObjects: Integer; stdcall; // @addr $6B7D3C
function DScriptGetHandleEditManagerPickedObjects(const index: Integer): Integer; stdcall; // @addr $6B7D54
function DScriptGetCountGameManagerPickedObjects: Integer; stdcall; // @addr $6B7DDC
function DScriptGetHandleGameManagerPickedObjects(const index: Integer): Integer; stdcall; // @addr $6B7DF4
procedure DScriptSetGameManagerSelectionSettings(const pickgroups, pickgamemanagerplayer, pickplayableObject, pickfrustum: Boolean); stdcall; // @addr $6B7E7C
procedure DScriptGetGameManagerSelectionSettings(var pickgroups, pickgamemanagerplayer, pickplayableObject, pickfrustum: Boolean); stdcall; // @addr $6B7EDC
procedure DScriptSetGameManagerSelectionRebuildGUICommands(const rebuild: Boolean); stdcall; // @addr $6B7F44
function DScriptGetGameManagerSelectionRebuildGUICommands: Boolean; stdcall; // @addr $6B7F60
procedure DScriptDoGameManagerSelectionRebuildGUI; stdcall; // @addr $6B7F74
function DScriptTraceLineQuadTree(stx, stz, endx, endz: Single; prior, quadtree: Integer): Boolean; stdcall; // @addr $6B7F88
function DScriptTraceLineQuadTreeExt(stx, stz, endx, endz: Single; prior, quadtree: Integer; var resnearx, resnearz, resfarx, resfarz: Single): Boolean; stdcall; // @addr $6B8010
function DScriptGetPatternPlayerName: AnsiString; stdcall; // @addr $6B80DC @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetPatternPlayerName(name: AnsiString); stdcall; // @addr $6B8110
function DScriptGetFOWEnable: Boolean; stdcall; // @addr $6B8168
procedure DScriptSetFOWEnable(val: Boolean); stdcall; // @addr $6B817C
function DScriptGetFOWElevation: Single; stdcall; // @addr $6B8198
procedure DScriptSetFOWElevation(val: Single); stdcall; // @addr $6B81BC
function DScriptGetFOWLerpFactor: Single; stdcall; // @addr $6B81E0
procedure DScriptSetFOWLerpFactor(val: Single); stdcall; // @addr $6B8204
function DScriptGetFOWTextured: Boolean; stdcall; // @addr $6B8228
procedure DScriptSetFOWTextured(val: Boolean); stdcall; // @addr $6B8244
procedure DScriptAddFOWPlayers(hnd: Integer); stdcall; // @addr $6B8268
procedure DScriptClearFOWPlayers; stdcall; // @addr $6B82C4
procedure DScriptAddFOWObjects(hnd: Integer); stdcall; // @addr $6B82E8
procedure DScriptDelFOWObjects(hnd: Integer); stdcall; // @addr $6B8344
procedure DScriptClearFOWObjects; stdcall; // @addr $6B8370
function DScriptGetFOWDovFunc: AnsiString; stdcall; // @addr $6B8394 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetFOWDovFunc(val: AnsiString); stdcall; // @addr $6B83BC
function DScriptGetFOWDefDov: Integer; stdcall; // @addr $6B8418
procedure DScriptSetFOWDefDov(val: Integer); stdcall; // @addr $6B8438
procedure DScriptGetFOWColor(var r, g, b, a: Single); stdcall; // @addr $6B8460
procedure DScriptSetFOWColor(r, g, b, a: Single); stdcall; // @addr $6B84E0
function DScriptGetFOWLOSData(x, z: Single): Integer; stdcall; // @addr $6B8524
procedure DScriptSetFOWFillMaxNum(val: Integer); stdcall; // @addr $6B855C
function DScriptGetFOWFillMaxNum: Integer; stdcall; // @addr $6B8584
function DScriptGetFOWDateTime: Boolean; stdcall; // @addr $6B85A4
procedure DScriptSetFOWDateTime(val: Boolean); stdcall; // @addr $6B85C0
procedure DScriptFOWBuildFull; stdcall; // @addr $6B85E4
procedure DScriptGetFOWSmooth(var pcfsmooth: Boolean; var pcffactor: Single; var aasmooth: Boolean; var aafactor: Single); stdcall; // @addr $6B8600
procedure DScriptSetFOWSmooth(pcfsmooth: Boolean; pcffactor: Single; aasmooth: Boolean; aafactor: Single); stdcall; // @addr $6B8680
function DScriptGetResourceExtDDSBuffEnable: Boolean; stdcall; // @addr $6B86F8
procedure DScriptSetResourceExtDDSBuffEnable(const val: Boolean); stdcall; // @addr $6B8700
function DScriptGetResourceExtOSMFileEnable: Boolean; stdcall; // @addr $6B8710
procedure DScriptSetResourceExtOSMFileEnable(const val: Boolean); stdcall; // @addr $6B8718
function DScriptGetAppParamExist: Boolean; stdcall; // @addr $6B8728
function DScriptGetAppParamCom(cmd: AnsiString; first: Integer): Integer; stdcall; // @addr $6B8730
function DScriptGetAppParamVal(ind: Integer; offset: Integer): AnsiString; stdcall; // @addr $6B8788 @ida "void __stdcall $name(char **a_Result, int a_ind, int a_offset);"
function DScriptGetAppParamDef(cmd, def: AnsiString): AnsiString; stdcall; // @addr $6B87AC @ida "void __stdcall $name(char **a_Result, char * a_cmd, char * a_def);"
procedure DScriptSetClipCursor(const val: Boolean); stdcall; // @addr $6B8804
function DScriptGetClipCursor: Boolean; stdcall; // @addr $6B881C
procedure DScriptOpenURL(const url: AnsiString); stdcall; // @addr $6B882C
procedure DScriptSetUseProgressPlayersThread(const val: Boolean); stdcall; // @addr $6B8888
function DScriptGetUseProgressPlayersThread: Boolean; stdcall; // @addr $6B88A0
procedure DScriptSetUseProgressControlThread(const val: Boolean); stdcall; // @addr $6B88B0
function DScriptGetUseProgressControlThread: Boolean; stdcall; // @addr $6B88C8
procedure DScriptSetUseMultithreadedMode(const val: Boolean); stdcall; // @addr $6B88D8
function DScriptGetUseMultithreadedMode: Boolean; stdcall; // @addr $6B88F0
function DScriptGetPerfTotal(index: Integer): Single; stdcall; // @addr $6B8900
function DScriptGetPerfRender(index: Integer): Single; stdcall; // @addr $6B892C
function DScriptGetPerfProgress(index: Integer): Single; stdcall; // @addr $6B8958
function DScriptGetPerfLanSend(index: Integer): Single; stdcall; // @addr $6B8984
function DScriptGetPerfLanRecv(index: Integer): Single; stdcall; // @addr $6B89B0
procedure DScriptModLibraryGetParser(const parser: Integer; full: Boolean); stdcall; // @addr $6B89DC
function DScriptModLibraryGetIniFile: AnsiString; stdcall; // @addr $6B89F8 @ida "void __stdcall $name(char **a_Result);"
function DScriptModLibraryGetRootDir: AnsiString; stdcall; // @addr $6B8A18 @ida "void __stdcall $name(char **a_Result);"
function DScriptModLibraryGetDatFile: AnsiString; stdcall; // @addr $6B8A38 @ida "void __stdcall $name(char **a_Result);"
function DScriptModLibraryGetCountOfFiles: Integer; stdcall; // @addr $6B8A58
function DScriptModLibraryGetFileExists(const f: AnsiString): Boolean; stdcall; // @addr $6B8A68
function DScriptModLibraryGetCount: Integer; stdcall; // @addr $6B8A84
procedure DScriptModLibraryGetData(libind: Integer; var tag, dir, last, tit, ownid, desc, tags, url, note: AnsiString; var numf, vis: Integer; var dis, acc, ban, root: Boolean); stdcall; // @addr $6B8A94
function DScriptModLibGetFileExist(libind: Integer; const f: AnsiString): Boolean; stdcall; // @addr $6B8BF8
procedure DScriptDlcLibraryGetParser(const parser: Integer; full: Boolean); stdcall; // @addr $6B8C24
function DScriptDlcLibraryGetIniFile: AnsiString; stdcall; // @addr $6B8C40 @ida "void __stdcall $name(char **a_Result);"
function DScriptDlcLibraryGetRootDir: AnsiString; stdcall; // @addr $6B8C60 @ida "void __stdcall $name(char **a_Result);"
function DScriptDlcLibraryGetDatFile: AnsiString; stdcall; // @addr $6B8C80 @ida "void __stdcall $name(char **a_Result);"
function DScriptDlcLibraryGetCountOfFiles: Integer; stdcall; // @addr $6B8CA0
function DScriptDlcLibraryGetFileExists(const f: AnsiString): Boolean; stdcall; // @addr $6B8CB0
function DScriptDlcLibraryGetCount: Integer; stdcall; // @addr $6B8CCC
procedure DScriptDlcLibraryGetData(libind: Integer; var tag, dir, last, tit, ownid, desc, tags, url, note: AnsiString; var numf, vis: Integer; var dis, acc, ban, root: Boolean); stdcall; // @addr $6B8CDC
function DScriptDlcLibGetFileExist(libind: Integer; const f: AnsiString): Boolean; stdcall; // @addr $6B8E40
procedure DScriptReloadProjectNeeded; stdcall; // @addr $6B8E6C

implementation

uses XSpacePartition, XSeasonType, OSWCadencer, OSWVectorTypes, OSWCrossPlatform, XWaterField, XFOWRender, OSWUtils, XCollisionMask, XMath, XGroup, XPicked, XMovement, XMapCover, XMapGenerator, XGlobalMap, OSWFileOSM, OSWOpenGL, XDScriptMisc, XCamera, XDecalSet, XWallConstructor, XCastleCollection, XMisc, XMaterialLibraryInterface, XProperty, OSWScreen, Forms{$IFNDEF LINUX}, ShellAPI{$ENDIF}{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable{$ENDIF}{$ENDIF};

function ProjectObjToScriptHandle(Obj: TObject): Integer; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := ScriptObjToHandle(Obj);
  {$ELSE}
  Result := Integer(PtrInt(Obj));
  {$ENDIF}{$ELSE}
  Result := PtrInt(Obj);
  {$ENDIF}
end;

{$IFDEF CPUX86_64}
{$IFDEF FPC}
procedure UnregisterProjectParserChildren(Node: TOSWParserStruct);
var
  I: Integer;
  Child: TOSWParserStruct;
begin
  if Node = nil then Exit;
  for I := Node.GetCount - 1 downto 0 do
  begin
    Child := Node.GetChildByIndex(I);
    if Child <> nil then
    begin
      UnregisterProjectParserChildren(Child);
      ScriptUnregisterObj(Child);
    end;
  end;
end;
{$ENDIF}
{$ENDIF}

{ @routine $69A70C RegisterUnit }
function RegisterUnit(ScriptUnit: TDSUnit): Boolean;
begin
  Result := False;
  ScriptUnit.CreateFunction(' function GetYear(): Integer', @DScriptGetYear);
  ScriptUnit.CreateFunction('procedure SetYear(year: Integer)', @DScriptSetYear);
  ScriptUnit.CreateFunction(' function GetMonth(): Integer', @DScriptGetMonth);
  ScriptUnit.CreateFunction('procedure SetMonth(month: Integer)', @DScriptSetMonth);
  ScriptUnit.CreateFunction(' function GetDay(): Integer', @DScriptGetDay);
  ScriptUnit.CreateFunction('procedure SetDay(day: Integer)', @DScriptSetDay);
  ScriptUnit.CreateFunction(' function GetHour(): Integer', @DScriptGetHour);
  ScriptUnit.CreateFunction('procedure SetHour(hour: Integer)', @DScriptSetHour);
  ScriptUnit.CreateFunction(' function GetMinute(): Integer', @DScriptGetMinute);
  ScriptUnit.CreateFunction('procedure SetMinute(minute: Integer)', @DScriptSetMinute);
  ScriptUnit.CreateFunction(' function GetSecond(): Integer', @DScriptGetSecond);
  ScriptUnit.CreateFunction('procedure SetSecond(second: Integer)', @DScriptSetSecond);
  ScriptUnit.CreateFunction('procedure ClearEditManagerPickedObjects()', @DScriptClearEditManagerPickedObjects);
  ScriptUnit.CreateFunction(' function GetMapWidth(): Integer', @DScriptGetMapWidth);
  ScriptUnit.CreateFunction(' function GetMapHeight(): Integer', @DScriptGetMapHeight);
  ScriptUnit.CreateFunction(' function GetAIRegionManagerEnabled(): Boolean', @DScriptGetAIRegionManagerEnabled);
  ScriptUnit.CreateFunction('procedure SetAIRegionManager(enabled: Boolean)', @DScriptSetAIRegionManager);
  ScriptUnit.CreateFunction(' function GetCurrentAIRegionName:String', @DScriptGetCurrentAIRegionName);
  ScriptUnit.CreateFunction(' function GetCurrentAIRegionIncludeEvent:Boolean', @DScriptGetCurrentAIRegionIncludeEvent);
  ScriptUnit.CreateFunction(' function AutoScanAIRegionEvadePortal(const sonnotify: String): Integer', @DScriptAutoScanAIRegionEvadePortal);
  ScriptUnit.CreateFunction(' function CountOfAIRegions(): Integer', @DScriptCountOfAIRegions);
  ScriptUnit.CreateFunction(' function GetAIRegionNameByIndex(index: Integer): String', @DScriptGetAIRegionNameByIndex);
  ScriptUnit.CreateFunction(' function GetAIRegionEnabled(const name: String): Boolean', @DScriptGetAIRegionEnabled);
  ScriptUnit.CreateFunction('procedure SetAIRegionEnabled(const name: String; enabled: Boolean)', @DScriptSetAIRegionEnabled);
  ScriptUnit.CreateFunction(' function GetAIRegionCountOfGameObjects(const name: String): Integer', @DScriptGetAIRegionCountOfGameObjects);
  ScriptUnit.CreateFunction(' function GetAIRegionPlayerNameByIndex(const name: String; index: Integer): String', @DScriptGetAIRegionPlayerNameByIndex);
  ScriptUnit.CreateFunction(' function GetAIRegionCustomNameByIndex(const name: String; index: Integer): String', @DScriptGetAIRegionCustomNameByIndex);
  ScriptUnit.CreateFunction(' function AIRegionDoScanObjects(const name: String): Integer', @DScriptAIRegionDoScanObjects);
  ScriptUnit.CreateFunction('procedure AIRegionDoClearObjects(const name: String)', @DScriptAIRegionDoClearObjects);
  ScriptUnit.CreateFunction(' function GetArrowAngle(startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordsx: Float; targetcoordsy: Float; targetcoordsz: Float; speed: Float): Float', @DScriptGetArrowAngle);
  ScriptUnit.CreateFunction(' function GetAIRegionCountOfGroups(const name: String): Integer', @DScriptGetAIRegionCountOfGroups);
  ScriptUnit.CreateFunction(' function GetAIRegionPlayerNameByGroupIndex(const name: String; groupindex: Integer): String', @DScriptGetAIRegionPlayerNameByGroupIndex);
  ScriptUnit.CreateFunction(' function GetAIRegionGroupNameByGroupIndex(const name: String; groupindex: Integer): String', @DScriptGetAIRegionGroupNameByGroupIndex);
  ScriptUnit.CreateFunction(' function GetAIRegionGRHandleByGroupIndex(const name: String; groupindex: Integer): Integer', @DScriptGetAIRegionGRHandleByGroupIndex);
  ScriptUnit.CreateFunction(' function GetAIRegionObjectExists(const name: String; const playername: String): Boolean', @DScriptGetAIRegionObjectExists);
  ScriptUnit.CreateFunction(' function GetAIRegionObjectExists2(const name: String; const playername: String; const basename: String): Boolean', @DScriptGetAIRegionObjectExists2);
  ScriptUnit.CreateFunction(' function GetAIRegionObjectIndex(const name: String; const playername: String; const basename: String): Integer', @DScriptGetAIRegionObjectIndex);
  ScriptUnit.CreateFunction(' function GetAIRegionGroupExists(const name: String; const playername: String): Boolean', @DScriptGetAIRegionGroupExists);
  ScriptUnit.CreateFunction(' function GetAIRegionGroupExists2(const name: String; const playername: String; const groupname: String): Boolean', @DScriptGetAIRegionGroupExists2);
  ScriptUnit.CreateFunction(' function GetAIRegionGroupIndex(const name: String; const playername: String; const groupname: String): Integer', @DScriptGetAIRegionGroupIndex);
  ScriptUnit.CreateFunction(' function GetAIRegionNotifyStateName(const name: String):String', @DScriptGetAIRegionNotifyStateName);
  ScriptUnit.CreateFunction('procedure GetAIRegionExtends(const name: String; var minx, miny, maxx, maxy: Float)', @DScriptGetAIRegionExtends);
  ScriptUnit.CreateFunction(' function GetViewerWidth(): Integer', @DScriptGetViewerWidth);
  ScriptUnit.CreateFunction(' function GetViewerHeight(): Integer', @DScriptGetViewerHeight);
  ScriptUnit.CreateFunction(' function GetProjectMode(): String', @DScriptGetProjectMode);
  ScriptUnit.CreateFunction(' function GetProjectModeInt(): Integer', @DScriptGetProjectModeInt);
  ScriptUnit.CreateFunction('procedure SetProjectMode(const mode: String)', @DScriptSetProjectMode);
  ScriptUnit.CreateFunction('procedure SetProjectModeInt(const mode: Integer)', @DScriptSetProjectModeInt);
  ScriptUnit.CreateFunction('procedure MapWorldUpdateTerrainData(tag: Integer; deltaheight: Float)', @DScriptMapWorldUpdateTerrainData);
  ScriptUnit.CreateFunction(' function GetCountOfRaces(): Integer', @DScriptGetCountOfRaces);
  ScriptUnit.CreateFunction(' function GetRaceNameByIndex(index: Integer): String', @DScriptGetRaceNameByIndex);
  ScriptUnit.CreateFunction(' function GetCountOfObjectsByRaceName(const racename: String): Integer', @DScriptGetCountOfObjectsByRaceName);
  ScriptUnit.CreateFunction(' function GetBaseNameOfObjectByIndex(const racename: String; index: Integer): String', @DScriptGetBaseNameOfObjectByIndex);
  ScriptUnit.CreateFunction(' function GetRadiusBoxOfObjectByIndex(const racename: String; index: Integer): Float', @DScriptGetRadiusBoxOfObjectByIndex);
  ScriptUnit.CreateFunction(' function GetCountMeshesOfObjectByIndex(const racename: String; index: Integer): Integer', @DScriptGetCountMeshesOfObjectByIndex);
  ScriptUnit.CreateFunction(' function GetIndexOfObjectByBaseName(const racename: String; const basename: String): Integer', @DScriptGetIndexOfObjectByBaseName);
  ScriptUnit.CreateFunction(' function GetMeshNameOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer): String', @DScriptGetMeshNameOfObjectByIndex);
  ScriptUnit.CreateFunction(' function GetMeshUseableOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer): Boolean', @DScriptGetMeshUseableOfObjectByIndex);
  ScriptUnit.CreateFunction(' function GetCountUseableMaterialsOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer): Integer', @DScriptGetCountUseableMaterialsOfObjectByIndex);
  ScriptUnit.CreateFunction(' function GetUseableMaterialNameOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer; indexmaterial: Integer): String', @DScriptGetUseableMaterialNameOfObjectByIndex);
  ScriptUnit.CreateFunction(' function GetVisibleAtDesignTimeOfObjectByIndex(const racename: String; index: Integer): Boolean', @DScriptGetVisibleAtDesignTimeOfObjectByIndex);
  ScriptUnit.CreateFunction(' function GameObjectRayCast(x: Float; z: Float): Integer', @DScriptGameObjectRayCast);
  ScriptUnit.CreateFunction(' function GameObjectRayCastByRadius(x, y, radius: Float): Integer', @DScriptGameObjectRayCastByRadius);
  ScriptUnit.CreateFunction(' function GameObjectRayCastMouseRay: Integer', @DScriptGameObjectRayCastMouseRay);
  ScriptUnit.CreateFunction('procedure ScreenToWorldRayCast(ascreenx, ascreeny: Integer; var arayx, arayy, arayz: Float)', @DScriptScreenToWorldRayCast);
  ScriptUnit.CreateFunction('procedure GameObjectSortRayCastList', @DScriptGameObjectSortRayCastList);
  ScriptUnit.CreateFunction(' function GetGameObjectRayCastByIndex(index: Integer): Integer', @DScriptGetGameObjectRayCastByIndex);
  ScriptUnit.CreateFunction(' function GetGameObjectRayCastCount(): Integer', @DScriptGetGameObjectRayCastCount);
  ScriptUnit.CreateFunction('procedure ClearGameManagerPickedObjects()', @DScriptClearGameManagerPickedObjects);
  ScriptUnit.CreateFunction('function GetRayCastIntersectGameObjectFromMouseRay(): Integer', @DScriptGetRayCastIntersectGameObjectFromMouseRay);
  ScriptUnit.CreateFunction('function GetRayCastIntersectGameObject(start_x, start_y, start_z: Float; end_x, end_y, end_z: Float; var int_x, int_y, int_z: Float): Integer', @DScriptGetRayCastIntersectGameObject);
  ScriptUnit.CreateFunction('function GetStretchGameObject: Integer', @DScriptGetStretchGameObject);
  ScriptUnit.CreateFunction('procedure GetStretchCoord(var x: Float; var y: Float; var z: Float)', @DScriptGetStretchCoord);
  ScriptUnit.CreateFunction(' function GetStretchBrushFadeIn(): Boolean', @DScriptGetStretchBrushFadeIn);
  ScriptUnit.CreateFunction('procedure SetStretchBrushFadeIn(value: Boolean)', @DScriptSetStretchBrushFadeIn);
  ScriptUnit.CreateFunction(' function GetStretchBrushFadeTime(): Float', @DScriptGetStretchBrushFadeTime);
  ScriptUnit.CreateFunction('procedure SetStretchBrushFadeTime(value: Float)', @DScriptSetStretchBrushFadeTime);
  ScriptUnit.CreateFunction(' function GetStretchBrushFadeInTime(): Float', @DScriptGetStretchBrushFadeInTime);
  ScriptUnit.CreateFunction('procedure SetStretchBrushFadeInTime(value: Float)', @DScriptSetStretchBrushFadeInTime);
  ScriptUnit.CreateFunction(' function GetStretchBrushUseGrid(): Boolean', @DScriptGetStretchBrushUseGrid);
  ScriptUnit.CreateFunction('procedure SetStretchBrushUseGrid(value: Boolean)', @DScriptSetStretchBrushUseGrid);
  ScriptUnit.CreateFunction('procedure GetStretchBrushDirection(var dirx: Float; var diry: Float; var dirz: Float)', @DScriptGetStretchBrushDirection);
  ScriptUnit.CreateFunction(' function GetStretchBrushAngleByDir(dirx, diry: Float): Float', @DScriptGetStretchBrushAngleByDir);
  ScriptUnit.CreateFunction('procedure GetStretchBrushDirByAngle(angle: Float; var dirx: Float; var diry: Float)', @DScriptGetStretchBrushDirByAngle);
  ScriptUnit.CreateFunction(' function GetStretchBrushCollisionPriority: Integer', @DScriptGetStretchBrushCollisionPriority);
  ScriptUnit.CreateFunction('procedure SetStretchBrushCollisionPriority(val: Integer)', @DScriptSetStretchBrushCollisionPriority);
  ScriptUnit.CreateFunction(' function GetStretchBrushTestPriorityOption: String', @DScriptGetStretchBrushTestPriorityOption);
  ScriptUnit.CreateFunction('procedure SetStretchBrushTestPriorityOption(val: String)', @DScriptSetStretchBrushTestPriorityOption);
  ScriptUnit.CreateFunction(' function GetStretchGridValueByGroupHandle(grhandle, row, col: Integer): Boolean', @DScriptGetStretchGridValueByGroupHandle);
  ScriptUnit.CreateFunction('procedure SetStretchGridValueByGroupHandle(grhandle, row, col: Integer; val: Boolean)', @DScriptSetStretchGridValueByGroupHandle);
  ScriptUnit.CreateFunction('function GetUserStretchGroupsCount: Integer', @DScriptGetUserStretchGroupsCount);
  ScriptUnit.CreateFunction('function GetUserStretchGroupByIndex(index: integer): Integer', @DScriptGetUserStretchGroupByIndex);
  ScriptUnit.CreateFunction('function GetUserStretchIntGameObjectHandleByIndex(index: integer): Integer', @DScriptGetUserStretchIntGameObjectHandleByIndex);
  ScriptUnit.CreateFunction('procedure GetUserStretchIntCoordByIndex(index: integer; var x,y,z: Float)', @DScriptGetUserStretchIntCoordByIndex);
  ScriptUnit.CreateFunction('procedure DeleteUserStretchGroupByGroupHandle(grhandle: Integer)', @DScriptDeleteUserStretchGroupByGroupHandle);
  ScriptUnit.CreateFunction('procedure UserStretchGroupsCopyToTemporary()', @DScriptUserStretchGroupsCopyToTemporary);
  ScriptUnit.CreateFunction('function GetStretchBrushLocked(): boolean', @DScriptGetStretchBrushLocked);
  ScriptUnit.CreateFunction('procedure SetStretchBrushLocked(value: boolean)', @DScriptSetStretchBrushLocked);
  ScriptUnit.CreateFunction('procedure SetStretchBrushLockedStart(startx, starty, startz: Float)', @DScriptSetStretchBrushLockedStart);
  ScriptUnit.CreateFunction('procedure SetStretchBrushLockedEnd(endx, endy, endz: Float)', @DScriptSetStretchBrushLockedEnd);
  ScriptUnit.CreateFunction('procedure SetStretchBrushLockedOffset(value: Float)', @DScriptSetStretchBrushLockedOffset);
  ScriptUnit.CreateFunction('procedure SetStretchBrushLockedOffsetDir(dirx, diry, dirz: Float)', @DScriptSetStretchBrushLockedOffsetDir);
  ScriptUnit.CreateFunction('procedure SetPickedObjectsTargetPosition(x: Float; y: Float; z: Float)', @DScriptSetPickedObjectsTargetPosition);
  ScriptUnit.CreateFunction('procedure LoadMapNeeded(const filename: String)', @DScriptLoadMapNeeded);
  ScriptUnit.CreateFunction('procedure GenerateMapNeeded(const filename, zonename, presetname: String; const w, h, c, k0, k1, seasind, watind: Integer; const mapinffile, trigfile, sndvolfile, ambsndfile, inimachfile, inimachstate, guifile, guistate, lightname: String)', @DScriptGenerateMapNeeded);
  ScriptUnit.CreateFunction('procedure GenerateMapNeededExt(const filename, zonename, presetname: String; const w,h,c,k0,k1,setind,seasind,watind: Integer; const mapinffile, trigfile, sndvolfile, ambsndfile, inimachfile, inimachstate, guifile, guistate, lightname, casttype: String)', @DScriptGenerateMapNeededExt);
  ScriptUnit.CreateFunction('procedure GenerateMapNeededExtBorder(filename,zonename,presetname:String;w,h,c,k0,k1,setind,seasind,watind:Integer;mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String; border: Boolean)', @DScriptGenerateMapNeededExtBorder);
  ScriptUnit.CreateFunction('procedure GetMapNeeded(var filen,zonen,presetn:String;var w,h,c,k0,k1,setind,seasind,watind:Integer;var mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String;var border,needed:Boolean)', @DScriptGetMapNeeded);
  ScriptUnit.CreateFunction('procedure SetMapNeeded(filen,zonen,presetn:String;w,h,c,k0,k1,setind,seasind,watind:Integer;mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String;border,needed:Boolean)', @DScriptSetMapNeeded);
  ScriptUnit.CreateFunction('procedure RegenerateMapNeeded()', @DScriptRegenerateMapNeeded);
  ScriptUnit.CreateFunction('procedure GenerateMapRandKey(var randkey0: Integer; var randkey1: Integer)', @DScriptGenerateMapRandKey);
  ScriptUnit.CreateFunction('procedure GetMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer)', @DScriptGetMapGeneratorRandomKey);
  ScriptUnit.CreateFunction('procedure SetMapGeneratorRandomKey(const randkey0, randkey1: Integer)', @DScriptSetMapGeneratorRandomKey);
  ScriptUnit.CreateFunction('procedure GetGlobalMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer)', @DScriptGetGlobalMapGeneratorRandomKey);
  ScriptUnit.CreateFunction('procedure SetGlobalMapGeneratorRandomKey(const randkey0, randkey1: Integer)', @DScriptSetGlobalMapGeneratorRandomKey);
  ScriptUnit.CreateFunction('procedure CloseQuery()', @DScriptCloseQuery);
  ScriptUnit.CreateFunction('procedure SwitchApplication(const app: String; const params: String)', @DScriptSwitchApplication);
  ScriptUnit.CreateFunction('procedure RestartApplication', @DScriptRestartApplication);
  ScriptUnit.CreateFunction('procedure RestartApplicationParam(const param: string)', @DScriptRestartApplicationParam);
  ScriptUnit.CreateFunction(' function GetCurrentMapFileName(): String', @DScriptGetCurrentMapFileName);
  ScriptUnit.CreateFunction(' function GetShadowEnabled(): Boolean', @DScriptGetShadowEnabled);
  ScriptUnit.CreateFunction('procedure SetShadowEnabled(enabled: Boolean)', @DScriptSetShadowEnabled);
  ScriptUnit.CreateFunction(' function GetShadowMapSize(): Integer', @DScriptGetShadowMapSize);
  ScriptUnit.CreateFunction('procedure SetShadowMapSize(size: Integer)', @DScriptSetShadowMapSize);
  ScriptUnit.CreateFunction(' function GetShadowMapScaleHeight(): Float', @DScriptGetShadowMapScaleHeight);
  ScriptUnit.CreateFunction('procedure SetShadowMapScaleHeight(val: Float)', @DScriptSetShadowMapScaleHeight);
  ScriptUnit.CreateFunction(' function GetShadowMapAddHeight(): Float', @DScriptGetShadowMapAddHeight);
  ScriptUnit.CreateFunction('procedure SetShadowMapAddHeight(val: Float)', @DScriptSetShadowMapAddHeight);
  ScriptUnit.CreateFunction(' function GetShadowMapLightDepth(): Float', @DScriptGetShadowMapLightDepth);
  ScriptUnit.CreateFunction('procedure SetShadowMapLightDepth(val: Float)', @DScriptSetShadowMapLightDepth);
  ScriptUnit.CreateFunction('procedure GetShadowMapPolygonOffset(var scale, bias: Float)', @DScriptGetShadowMapPolygonOffset);
  ScriptUnit.CreateFunction('procedure SetShadowMapPolygonOffset(scale, bias: Float)', @DScriptSetShadowMapPolygonOffset);
  ScriptUnit.CreateFunction('procedure SetTimeSpeedFactor(factor: Float)', @DScriptSetTimeSpeedFactor);
  ScriptUnit.CreateFunction(' function GetTimeSpeedFactor(): Float', @DScriptGetTimeSpeedFactor);
  ScriptUnit.CreateFunction('procedure GetPickPosition(var x: Float; var y: Float; var z: Float)', @DScriptGetPickPosition);
  ScriptUnit.CreateFunction(' function IsPositionInMapWorld(x: Float; y: Float; z: Float): Boolean', @DScriptIsPositionInMapWorld);
  ScriptUnit.CreateFunction(' function GetCurrentTime(): Float', @DScriptGetCurrentTime);
  ScriptUnit.CreateFunction(' function GetTotalTime(): Float', @DScriptGetTotalTime);
  ScriptUnit.CreateFunction(' function GetGameTime(): Float', @DScriptGetGameTime);
  ScriptUnit.CreateFunction('procedure SetGameTime(val: Float)', @DScriptSetGameTime);
  ScriptUnit.CreateFunction(' function GetRealTime(): Float', @DScriptGetRealTime);
  ScriptUnit.CreateFunction(' function GetSeasonType(): Integer', @DScriptGetSeasonType);
  ScriptUnit.CreateFunction('procedure SetSeasonType(index: integer)', @DScriptSetSeasonType);
  ScriptUnit.CreateFunction('procedure PlayerSwitchToByHandle(plhandle: Integer; const state: String)', @DScriptPlayerSwitchToByHandle);
  ScriptUnit.CreateFunction('procedure ProjectLoadLodActor(const lodactorname: String)', @DScriptProjectLoadLodActor);
  ScriptUnit.CreateFunction('procedure ProjectLoadLodActorsAndMaterials(const race, base: String)', @DScriptProjectLoadLodActorsAndMaterials);
  ScriptUnit.CreateFunction('procedure ProjectLoadDecalMaterial(const libmat: String)', @DScriptProjectLoadDecalMaterial);
  ScriptUnit.CreateFunction('procedure ProjectLoadPFXMaterial(const libmat: String)', @DScriptProjectLoadPFXMaterial);
  ScriptUnit.CreateFunction('procedure SetCurrentScenarioName(const name: String)', @DScriptSetCurrentScenarioName);
  ScriptUnit.CreateFunction('procedure SetCurrentScenarioIndex(index: Integer)', @DScriptSetCurrentScenarioIndex);
  ScriptUnit.CreateFunction('procedure BeginPlayingCurrentScenario()', @DScriptBeginPlayingCurrentScenario);
  ScriptUnit.CreateFunction('procedure EndPlayingCurrentScenario()', @DScriptEndPlayingCurrentScenario);
  ScriptUnit.CreateFunction('procedure PlayCurrentScenarioImmediately()', @DScriptPlayCurrentScenarioImmediately);
  ScriptUnit.CreateFunction(' function IsPlayingCurrentScenarioImmediately(): Boolean', @DScriptIsPlayingCurrentScenarioImmediately);
  ScriptUnit.CreateFunction('procedure DestroyEditManagerPickedObjects()', @DScriptDestroyEditManagerPickedObjects);
  ScriptUnit.CreateFunction('procedure DestroyGameManagerPickedObjects()', @DScriptDestroyGameManagerPickedObjects);
  ScriptUnit.CreateFunction('procedure SetProgressingPauseMode(value: Boolean)', @DScriptSetProgressingPauseMode);
  ScriptUnit.CreateFunction(' function GetProgressingPauseMode:Boolean', @DScriptGetProgressingPauseMode);
  ScriptUnit.CreateFunction(' function SetProjectOptionAsString(const aoption: String; const avalue: String): Boolean', @DScriptSetProjectOptionAsString);
  ScriptUnit.CreateFunction(' function SetProjectOptionAsInteger(const aoption: String; const avalue: Integer): Boolean', @DScriptSetProjectOptionAsInteger);
  ScriptUnit.CreateFunction(' function SetProjectOptionAsBoolean(const aoption: String; const avalue: Boolean): Boolean', @DScriptSetProjectOptionAsBoolean);
  ScriptUnit.CreateFunction(' function SetProjectOptionAsFloat(const aoption: String; const avalue: Float): Boolean', @DScriptSetProjectOptionAsFloat);
  ScriptUnit.CreateFunction(' function GetProjectOptionAsString(const aoption: String):String', @DScriptGetProjectOptionAsString);
  ScriptUnit.CreateFunction(' function GetProjectOptionAsInteger(const aoption: String):Integer', @DScriptGetProjectOptionAsInteger);
  ScriptUnit.CreateFunction(' function GetProjectOptionAsBoolean(const aoption: String):Boolean', @DScriptGetProjectOptionAsBoolean);
  ScriptUnit.CreateFunction(' function GetProjectOptionAsFloat(const aoption: String):Float', @DScriptGetProjectOptionAsFloat);
  ScriptUnit.CreateFunction('procedure ProjectSaveOptions', @DScriptProjectSaveOptions);
  ScriptUnit.CreateFunction('procedure GameManagerStartBrush', @DScriptGameManagerStartBrush);
  ScriptUnit.CreateFunction('procedure SetGameManagerStretchTargetMode(btargetmode: Boolean)', @DScriptSetGameManagerStretchTargetMode);
  ScriptUnit.CreateFunction('procedure GameManagerCancelBrush', @DScriptGameManagerCancelBrush);
  ScriptUnit.CreateFunction(' function GameManagerIsBrushMode:Boolean', @DScriptGameManagerIsBrushMode);
  ScriptUnit.CreateFunction(' function GameManagerIsStretchBrushMode:Boolean', @DScriptGameManagerIsStretchBrushMode);
  ScriptUnit.CreateFunction('procedure GameManagerStartSelection(const smode: String)', @DScriptGameManagerStartSelection);
  ScriptUnit.CreateFunction('procedure GameManagerCancelSelection', @DScriptGameManagerCancelSelection);
  ScriptUnit.CreateFunction(' function GameManagerIsSelectionMode:Boolean', @DScriptGameManagerIsSelectionMode);
  ScriptUnit.CreateFunction('procedure GameManagerBeginSelection', @DScriptGameManagerBeginSelection);
  ScriptUnit.CreateFunction('procedure GameManagerEndSelection', @DScriptGameManagerEndSelection);
  ScriptUnit.CreateFunction(' function GetGameManagerPickingMode: String', @DScriptGetGameManagerPickingMode);
  ScriptUnit.CreateFunction(' function GetGameManagerRestrictSelection(): boolean', @DScriptGetGameManagerRestrictSelection);
  ScriptUnit.CreateFunction('procedure SetGameManagerRestrictSelection(value: boolean)', @DScriptSetGameManagerRestrictSelection);
  ScriptUnit.CreateFunction(' function GetGameManagerSelectionUseStep(): boolean', @DScriptGetGameManagerSelectionUseStep);
  ScriptUnit.CreateFunction('procedure SetGameManagerSelectionUseStep(value: boolean)', @DScriptSetGameManagerSelectionUseStep);
  ScriptUnit.CreateFunction(' function GetLocaleTableFileName: String', @DScriptGetLocaleTableFileName);
  ScriptUnit.CreateFunction('procedure SetLocaleTableFileName(const val: String)', @DScriptSetLocaleTableFileName);
  ScriptUnit.CreateFunction(' function GetLocaleTableListFileName: String', @DScriptGetLocaleTableListFileName);
  ScriptUnit.CreateFunction('procedure SetLocaleTableListFileName(const val: String)', @DScriptSetLocaleTableListFileName);
  ScriptUnit.CreateFunction(' function GetLocaleTableItem(const skey: String): String', @DScriptGetLocaleTableItem);
  ScriptUnit.CreateFunction(' function GetLocaleTableListItemByIndex(const ind: Integer; const skey: String): String', @DScriptGetLocaleTableListItemByIndex);
  ScriptUnit.CreateFunction(' function GetLocaleTableListItemByID(const sid, skey: String): String', @DScriptGetLocaleTableListItemByID);
  ScriptUnit.CreateFunction(' function GetLocaleTableListUseTags: Boolean', @DScriptGetLocaleTableListUseTags);
  ScriptUnit.CreateFunction('procedure SetLocaleTableListUseTags(const val: Boolean)', @DScriptSetLocaleTableListUseTags);
  ScriptUnit.CreateFunction(' function CountLocaleTableList: Integer', @DScriptCountLocaleTableList);
  ScriptUnit.CreateFunction(' function AddLocaleTableList(const id, filename: String): Integer', @DScriptAddLocaleTableList);
  ScriptUnit.CreateFunction('procedure DeleteLocaleTableList(const ind: Integer)', @DScriptDeleteLocaleTableList);
  ScriptUnit.CreateFunction(' function IndexOfLocaleTableList(const id: String): Integer', @DScriptIndexOfLocaleTableList);
  ScriptUnit.CreateFunction(' function IndexOfLocaleTableListByFile(const filename: String): Integer', @DScriptIndexOfLocaleTableListByFile);
  ScriptUnit.CreateFunction('procedure SaveLocaleTableList(const ind: Integer; const filename: String)', @DScriptSaveLocaleTableList);
  ScriptUnit.CreateFunction(' function GetCurrentGameMapType: Integer', @DScriptGetCurrentGameMapType);
  ScriptUnit.CreateFunction('procedure SetCurrentGameMapType(const val: Integer)', @DScriptSetCurrentGameMapType);
  ScriptUnit.CreateFunction('procedure ImportSnapShotToCurrentMap(const sfile: String)', @DScriptImportSnapShotToCurrentMap);
  ScriptUnit.CreateFunction('procedure ExprotSnapShotFromCurrentMap(const sfile: String)', @DScriptExprotSnapShotFromCurrentMap);
  ScriptUnit.CreateFunction(' function GetAvailableResolutionsToActiveParser(awide: Boolean; aminwidth, aminheight: Integer): Boolean', @DScriptGetAvailableResolutionsToActiveParser);
  ScriptUnit.CreateFunction(' procedure SetFullScreenMode(const amode: integer);', @DScriptSetFullScreenMode);
  ScriptUnit.CreateFunction(' function GetCurrentResolutionMode: Integer', @DScriptGetCurrentResolutionMode);
  ScriptUnit.CreateFunction('procedure SetDisplayMode(const mode: String)', @DScriptSetDisplayMode);
  ScriptUnit.CreateFunction(' function GetDisplayMode: String', @DScriptGetDisplayMode);
  ScriptUnit.CreateFunction(' procedure CleanRecordManager', @DScriptCleanRecordManager);
  ScriptUnit.CreateFunction(' procedure ClearRecordManager', @DScriptClearRecordManager);
  ScriptUnit.CreateFunction('procedure EnvironmentLoadLensFlareFromFile(const afile: String)', @DScriptEnvironmentLoadLensFlareFromFile);
  ScriptUnit.CreateFunction('procedure EnvironmentSetSkyDomeMaterial(const amatname: String)', @DScriptEnvironmentSetSkyDomeMaterial);
  ScriptUnit.CreateFunction('function  EnvironmentGetSkyDomeMaterial: String', @DScriptEnvironmentGetSkyDomeMaterial);
  ScriptUnit.CreateFunction('procedure EnvironmentSetFogDensity(avalue: Float)', @DScriptEnvironmentSetFogDensity);
  ScriptUnit.CreateFunction('function GetCurrentAIRegionHandle: Integer)', @DScriptGetCurrentAIRegionHandle);
  ScriptUnit.CreateFunction('procedure SetAIRegionNameByHandle(const reghnd: Integer; name: String)', @DScriptSetAIRegionNameByHandle);
  ScriptUnit.CreateFunction(' function GetAIRegionNameByHandle(const reghnd: Integer): String', @DScriptGetAIRegionNameByHandle);
  ScriptUnit.CreateFunction(' function GetAIRegionHandleByName(const name: String): Integer', @DScriptGetAIRegionHandleByName);
  ScriptUnit.CreateFunction(' function GetAIRegionHandleByIndex(const index: Integer): Integer', @DScriptGetAIRegionHandleByIndex);
  ScriptUnit.CreateFunction(' function GetAIRegionIndexByHandle(const reghnd: Integer): Integer', @DScriptGetAIRegionIndexByHandle);
  ScriptUnit.CreateFunction(' function CreateAIRegion(const name: String): Integer', @DScriptCreateAIRegion);
  ScriptUnit.CreateFunction(' function GetAIRegionEnabledByHandle(const reghnd: Integer): Boolean', @DScriptGetAIRegionEnabledByHandle);
  ScriptUnit.CreateFunction('procedure SetAIRegionEnabledByHandle(const reghnd: Integer; enabled: Boolean)', @DScriptSetAIRegionEnabledByHandle);
  ScriptUnit.CreateFunction(' function GetAIRegionCountOfGroupsByHandle(const reghnd: Integer): Integer', @DScriptGetAIRegionCountOfGroupsByHandle);
  ScriptUnit.CreateFunction(' function GetAIRegionGRHandleByGroupIndexByHandle(const reghnd: Integer; groupindex: Integer): Integer', @DScriptGetAIRegionGRHandleByGroupIndexByHandle);
  ScriptUnit.CreateFunction(' function GetAIRegionCountOfGameObjectsByHandle(const reghnd: Integer): Integer', @DScriptGetAIRegionCountOfGameObjectsByHandle);
  ScriptUnit.CreateFunction(' function GetAIRegionGOHandleByGOIndexByHandle(const reghnd, index: Integer): Integer', @DScriptGetAIRegionGOHandleByGOIndexByHandle);
  ScriptUnit.CreateFunction(' function AIRegionDoScanObjectsByHandle(const reghnd: Integer): Integer', @DScriptAIRegionDoScanObjectsByHandle);
  ScriptUnit.CreateFunction(' function AIRegionDoScanObjectsExtByHandle(const reghnd: Integer; const clear, notify: boolean): Integer', @DScriptAIRegionDoScanObjectsExtByHandle);
  ScriptUnit.CreateFunction('procedure AIRegionDoUpdateObject(const reghnd, gohnd: Integer; const notify: boolean)', @DScriptAIRegionDoUpdateObject);
  ScriptUnit.CreateFunction('procedure AIRegionDoClearObjectsByHandle(const reghnd: Integer)', @DScriptAIRegionDoClearObjectsByHandle);
  ScriptUnit.CreateFunction(' function GetAIRegionNotifyStateNameByHandle(const reghnd: Integer): String', @DScriptGetAIRegionNotifyStateNameByHandle);
  ScriptUnit.CreateFunction('procedure SetAIRegionNotifyStateNameByHandle(const reghnd: Integer; state: String)', @DScriptSetAIRegionNotifyStateNameByHandle);
  ScriptUnit.CreateFunction('procedure GetAIRegionExtendsByHandle(const reghnd: Integer; var minx, miny, maxx, maxy: Float)', @DScriptGetAIRegionExtendsByHandle);
  ScriptUnit.CreateFunction('procedure SetAIRegionExtendsByHandle(const reghnd: Integer; minx, miny, maxx, maxy: Float)', @DScriptSetAIRegionExtendsByHandle);
  ScriptUnit.CreateFunction('procedure DeleteAIRegionByHandle(const reghnd: Integer)', @DScriptDeleteAIRegionByHandle);
  ScriptUnit.CreateFunction('procedure DeleteAIRegionByIndex(const airegind: Integer)', @DScriptDeleteAIRegionByIndex);
  ScriptUnit.CreateFunction('procedure AIRegionSaveToTextFile(const filename: String)', @DScriptAIRegionSaveToTextFile);
  ScriptUnit.CreateFunction('procedure AIRegionLoadFromTextFile(const filename: String)', @DScriptAIRegionLoadFromTextFile);
  ScriptUnit.CreateFunction('procedure AIRegionFromParserStruct(const parser: Integer)', @DScriptAIRegionFromParserStruct);
  ScriptUnit.CreateFunction('procedure AIRegionToParserStruct(const parser: Integer)', @DScriptAIRegionToParserStruct);
  ScriptUnit.CreateFunction(' function GetAIRegionStateMachineHandle(const reghnd: Integer): Integer', @DScriptGetAIRegionStateMachineHandle);
  ScriptUnit.CreateFunction(' function GetAIRegionStateMachineHandleByName(const regname: String): Integer', @DScriptGetAIRegionStateMachineHandleByName);
  ScriptUnit.CreateFunction(' function GetAIRegionScanObjectsByHandle(const reghnd: Integer): Boolean', @DScriptGetAIRegionScanObjectsByHandle);
  ScriptUnit.CreateFunction('procedure SetAIRegionScanObjectsByHandle(const reghnd: Integer; const scanobj: Boolean)', @DScriptSetAIRegionScanObjectsByHandle);
  ScriptUnit.CreateFunction(' function GetAIRegionOnProgressByHandle(const reghnd: Integer): String', @DScriptGetAIRegionOnProgressByHandle);
  ScriptUnit.CreateFunction('procedure SetAIRegionOnProgressByHandle(const reghnd: Integer; const onprogress: String)', @DScriptSetAIRegionOnProgressByHandle);
  ScriptUnit.CreateFunction(' function GetAIRegionIntervalByHandle(const reghnd: Integer): Integer', @DScriptGetAIRegionIntervalByHandle);
  ScriptUnit.CreateFunction('procedure SetAIRegionIntervalByHandle(const reghnd, interval: Integer)', @DScriptSetAIRegionIntervalByHandle);
  ScriptUnit.CreateFunction(' function GetAIRegionScanPlayerByHandle(const reghnd: Integer): Integer', @DScriptGetAIRegionScanPlayerByHandle);
  ScriptUnit.CreateFunction('procedure SetAIRegionScanPlayerByHandle(const reghnd, plhnd: Integer)', @DScriptSetAIRegionScanPlayerByHandle);
  ScriptUnit.CreateFunction(' function GetAIRegionScanModeByHandle(const reghnd: Integer): Integer', @DScriptGetAIRegionScanModeByHandle);
  ScriptUnit.CreateFunction('procedure SetAIRegionScanModeByHandle(const reghnd, scanmode: Integer)', @DScriptSetAIRegionScanModeByHandle);
  ScriptUnit.CreateFunction(' function GetAIRegionOnIncludeByHandle(const reghnd: Integer): String', @DScriptGetAIRegionOnIncludeByHandle);
  ScriptUnit.CreateFunction('procedure SetAIRegionOnIncludeByHandle(const reghnd: Integer; const oninclude: String)', @DScriptSetAIRegionOnIncludeByHandle);
  ScriptUnit.CreateFunction(' function GetAIRegionOnDecludeByHandle(const reghnd: Integer): String', @DScriptGetAIRegionOnDecludeByHandle);
  ScriptUnit.CreateFunction('procedure SetAIRegionOnDecludeByHandle(const reghnd: Integer; const ondeclude: String)', @DScriptSetAIRegionOnDecludeByHandle);
  ScriptUnit.CreateFunction(' function GetAIRegionOnNotifyByHandle(const reghnd: Integer): String', @DScriptGetAIRegionOnNotifyByHandle);
  ScriptUnit.CreateFunction('procedure SetAIRegionOnNotifyByHandle(const reghnd: Integer; const onnotify: String)', @DScriptSetAIRegionOnNotifyByHandle);
  ScriptUnit.CreateFunction(' function GetAIRegionExecuteAsFuncByHandle(const reghnd: Integer): Boolean', @DScriptGetAIRegionExecuteAsFuncByHandle);
  ScriptUnit.CreateFunction('procedure SetAIRegionExecuteAsFuncByHandle(const reghnd: Integer; const execasfunc: Boolean)', @DScriptSetAIRegionExecuteAsFuncByHandle);
  ScriptUnit.CreateFunction(' function GetAIRegionUseCollisionByHandle(const reghnd: Integer): Boolean', @DScriptGetAIRegionUseCollisionByHandle);
  ScriptUnit.CreateFunction('procedure SetAIRegionUseCollisionByHandle(const reghnd: Integer; const val: Boolean)', @DScriptSetAIRegionUseCollisionByHandle);
  ScriptUnit.CreateFunction(' function GetAIRegionUseScanPlayerByHandle(const reghnd: Integer): Boolean', @DScriptGetAIRegionUseScanPlayerByHandle);
  ScriptUnit.CreateFunction('procedure SetAIRegionUseScanPlayerByHandle(const reghnd: Integer; const val: Boolean)', @DScriptSetAIRegionUseScanPlayerByHandle);
  ScriptUnit.CreateFunction(' function GetAIRegionUseInitializedByHandle(const reghnd: Integer): Boolean', @DScriptGetAIRegionUseInitializedByHandle);
  ScriptUnit.CreateFunction('procedure SetAIRegionUseInitializedByHandle(const reghnd: Integer; const val: Boolean)', @DScriptSetAIRegionUseInitializedByHandle);
  ScriptUnit.CreateFunction(' function GetAIRegionUsePlayableObjByHandle(const reghnd: Integer): Boolean', @DScriptGetAIRegionUsePlayableObjByHandle);
  ScriptUnit.CreateFunction('procedure SetAIRegionUsePlayableObjByHandle(const reghnd: Integer; const val: Boolean)', @DScriptSetAIRegionUsePlayableObjByHandle);
  ScriptUnit.CreateFunction(' function GetAIRegionUseVisibleByHandle(const reghnd: Integer): Boolean', @DScriptGetAIRegionUseVisibleByHandle);
  ScriptUnit.CreateFunction('procedure SetAIRegionUseVisibleByHandle(const reghnd: Integer; const val: Boolean)', @DScriptSetAIRegionUseVisibleByHandle);
  ScriptUnit.CreateFunction('procedure SetTerrainBordersStep(step: Float)', @DScriptSetTerrainBordersStep);
  ScriptUnit.CreateFunction(' function GetTerrainBordersStep: Float', @DScriptGetTerrainBordersStep);
  ScriptUnit.CreateFunction('procedure TerrainBordersSmooth', @DScriptTerrainBordersSmooth);
  ScriptUnit.CreateFunction('procedure TerrainBordersNormalize', @DScriptTerrainBordersNormalize);
  ScriptUnit.CreateFunction('procedure SetTerrainBordersEnabled(enabled: Boolean)', @DScriptSetTerrainBordersEnabled);
  ScriptUnit.CreateFunction(' function GetTerrainBordersEnabled: Boolean', @DScriptGetTerrainBordersEnabled);
  ScriptUnit.CreateFunction('procedure SetCurrentHDRIndex(hdrindex: Integer)', @DScriptSetCurrentHDRIndex);
  ScriptUnit.CreateFunction(' function GetCurrentHDRIndex: Integer', @DScriptGetCurrentHDRIndex);
  ScriptUnit.CreateFunction('procedure SetCurrentPHDRIndex(phdrindex: Integer)', @DScriptSetCurrentPHDRIndex);
  ScriptUnit.CreateFunction(' function GetCurrentPHDRIndex: Integer', @DScriptGetCurrentPHDRIndex);
  ScriptUnit.CreateFunction('procedure SetDateTimeManagerEnabled(enabled: Boolean)', @DScriptSetDateTimeManagerEnabled);
  ScriptUnit.CreateFunction(' function GetDateTimeManagerEnabled: Boolean', @DScriptGetDateTimeManagerEnabled);
  ScriptUnit.CreateFunction('procedure ImportCameras(const filename: String; clear: Boolean)', @DScriptImportCameras);
  ScriptUnit.CreateFunction('procedure ExportCameras(const filename: String)', @DScriptExportCameras);
  ScriptUnit.CreateFunction('procedure ImportTextCameras(const filename: String; clear: Boolean)', @DScriptImportTextCameras);
  ScriptUnit.CreateFunction('procedure ExportTextCameras(const filename: String)', @DScriptExportTextCameras);
  ScriptUnit.CreateFunction(' function GetDOFEnable(): Boolean', @DScriptGetDOFEnable);
  ScriptUnit.CreateFunction('procedure SetDOFEnable(const val: Boolean)', @DScriptSetDOFEnable);
  ScriptUnit.CreateFunction(' function GetSSAOEnable(): Boolean', @DScriptGetSSAOEnable);
  ScriptUnit.CreateFunction('procedure SetSSAOEnable(const val: Boolean)', @DScriptSetSSAOEnable);
  ScriptUnit.CreateFunction(' function GetFXAAEnable(): Boolean', @DScriptGetFXAAEnable);
  ScriptUnit.CreateFunction('procedure SetFXAAEnable(const val: Boolean)', @DScriptSetFXAAEnable);
  ScriptUnit.CreateFunction('procedure SetTextureFilteringQuality(const val: String)', @DScriptSetTextureFilteringQuality);
  ScriptUnit.CreateFunction('procedure SetAntiAliasing(const val: String)', @DScriptSetAntiAliasing);
  ScriptUnit.CreateFunction(' function GetTextureFilteringQuality: String', @DScriptGetTextureFilteringQuality);
  ScriptUnit.CreateFunction(' function GetAntiAliasing: String', @DScriptGetAntiAliasing);
  ScriptUnit.CreateFunction('procedure SetVSyncMode(const val: String)', @DScriptSetVSyncMode);
  ScriptUnit.CreateFunction(' function GetVSyncMode: String', @DScriptGetVSyncMode);
  ScriptUnit.CreateFunction(' function RayCastHeight(x, y: Float): Float', @DScriptRayCastHeight);
  ScriptUnit.CreateFunction(' function RayCastTerrain(x1, y1, z1, x2, y2, z2: Float; var xres, yres, zres: Float): Boolean', @DScriptRayCastTerrain);
  ScriptUnit.CreateFunction(' function RayCastWater(x, y: Float; var h: Float): Boolean', @DScriptRayCastWater);
  ScriptUnit.CreateFunction(' function GetMapMostFrequentTile(const x, y: Integer; const rad: Float): String', @DScriptGetMapMostFrequentTile);
  ScriptUnit.CreateFunction(' function GetMapAverageHeight(const x, y: Integer; const rad: Float): Float', @DScriptGetMapAverageHeight);
  ScriptUnit.CreateFunction(' function GetMapMinHeight(const x, y: Integer; const rad: Float): Float', @DScriptGetMapMinHeight);
  ScriptUnit.CreateFunction(' function GetMapMaxHeight(const x, y: Integer; const rad: Float): Float', @DScriptGetMapMaxHeight);
  ScriptUnit.CreateFunction('procedure GetMapMinMaxHeight(const x, y: Integer; const rad: Float; var minh, maxh: Float)', @DScriptGetMapMinMaxHeight);
  ScriptUnit.CreateFunction(' function GetMapAverageAngle(const x, y: Integer; const rad: Float): Float', @DScriptGetMapAverageAngle);
  ScriptUnit.CreateFunction(' function GetMapAverageHeightInRect(const minx, miny, maxx, maxy: Float): Float', @DScriptGetMapAverageHeightInRect);
  ScriptUnit.CreateFunction(' function GetMapMinHeightInRect(const minx, miny, maxx, maxy: Float): Float', @DScriptGetMapMinHeightInRect);
  ScriptUnit.CreateFunction(' function GetMapMaxHeightInRect(const minx, miny, maxx, maxy: Float): Float', @DScriptGetMapMaxHeightInRect);
  ScriptUnit.CreateFunction('procedure GetMapMinMaxHeightInRect(const minx, miny, maxx, maxy: Float; var minh, maxh: Float)', @DScriptGetMapMinMaxHeightInRect);
  ScriptUnit.CreateFunction(' function GetClimaticZoneIndexByParams(const tile: Integer): Integer', @DScriptGetClimaticZoneIndexByParams);
  ScriptUnit.CreateFunction('procedure GetGameObjectsInArea(const x, y: Integer; const rad: Float; playername: String)', @DScriptGetGameObjectsInArea);
  ScriptUnit.CreateFunction('procedure GetGameObjectsInAreaFloat(const x, y: Float; const rad: Float; playername: String)', @DScriptGetGameObjectsInAreaFloat);
  ScriptUnit.CreateFunction('procedure GetGameObjectsInAreaByHandle(const x, y, rad: Float; plhnd: Integer)', @DScriptGetGameObjectsInAreaByHandle);
  ScriptUnit.CreateFunction('procedure GetGameObjectsInRadius(x, y, r: Float; justcollision, justvisible: Boolean; justplayerhnd, justracetag, justsrcplayerhnd: Integer; justenemy, justfriend, justneutral, justnotenemy, justnotfriend, justnotneutral: Boolean)', @DScriptGetGameObjectsInRadius);
  ScriptUnit.CreateFunction(' function GetGameObjectListByIndex(index: Integer): Integer', @DScriptGetGameObjectListByIndex);
  ScriptUnit.CreateFunction(' function GetGameObjectListCount(): Integer', @DScriptGetGameObjectListCount);
  ScriptUnit.CreateFunction('procedure GetDecalsInArea(const x, y: Integer; const rad: Float)', @DScriptGetDecalsInArea);
  ScriptUnit.CreateFunction(' function IsChildInCircle(const centerx, centery, radius: Float; const playername, basename: String): Boolean', @DScriptIsChildInCircle);
  ScriptUnit.CreateFunction(' function IsDecalInCircle(const centerx, centery, radius: Float; const materialname: String): Boolean', @DScriptIsDecalInCircle);
  ScriptUnit.CreateFunction(' function GetPresetByParams(const zoneindex: Integer; const minheight, maxheight, angle: Float): Integer', @DScriptGetPresetByParams);
  ScriptUnit.CreateFunction(' function GetDecalMaterialNameByHandle(const handle: Integer): String', @DScriptGetDecalMaterialNameByHandle);
  ScriptUnit.CreateFunction(' function GetTileIndex(const i, j: Integer): Integer', @DScriptGetTileIndex);
  ScriptUnit.CreateFunction('procedure SetTileIndex(const i, j, tile: Integer)', @DScriptSetTileIndex);
  ScriptUnit.CreateFunction(' function GetTileName(const i, j: Integer): String', @DScriptGetTileName);
  ScriptUnit.CreateFunction(' function GetWater(const i, j: Integer): Boolean', @DScriptGetWater);
  ScriptUnit.CreateFunction(' function GetWaterExt(const x, y: Float; var woffset: Float): Boolean', @DScriptGetWaterExt);
  ScriptUnit.CreateFunction(' function GetRiverMapValue(const i, j: Integer): Boolean', @DScriptGetRiverMapValue);
  ScriptUnit.CreateFunction(' function GetPointDecalDistance(const dhandle: Integer; const x, y: Float): Float', @DScriptGetPointDecalDistance);
  ScriptUnit.CreateFunction('procedure BreakWallByGOHandle(const gohandle: Integer)', @DScriptBreakWallByGOHandle);
  ScriptUnit.CreateFunction('procedure PrepareSpaceChildren', @DScriptPrepareSpaceChildren);
  ScriptUnit.CreateFunction(' function GetWallCount: Integer', @DScriptGetWallCount);
  ScriptUnit.CreateFunction(' function GetWallExtentsByIndex(wallindex: Integer; var leftx, leftz, rightx, rightz: Float): Boolean', @DScriptGetWallExtentsByIndex);
  ScriptUnit.CreateFunction(' function IsSegmentWallsIntersect(const x0, y0, x1, y1: Float; var xres, yres: Float): Boolean', @DScriptIsSegmentWallsIntersect);
  ScriptUnit.CreateFunction('procedure GetWallNearestPoint(const posx, posy: Float; var resx, resy: Float)', @DScriptGetWallNearestPoint);
  ScriptUnit.CreateFunction('procedure GetWallNearestPointAndIndex(const posx, posy: Float; var resx, resy: Float; var index: Integer)', @DScriptGetWallNearestPointAndIndex);
  ScriptUnit.CreateFunction(' function IsPointInsideCastle(const posx, posy: Float): Boolean', @DScriptIsPointInsideCastle);
  ScriptUnit.CreateFunction('procedure LoadPatterns(const binload, objload: Boolean)', @DScriptLoadPatterns);
  ScriptUnit.CreateFunction('procedure UnloadPatterns(const binunload, objunload: Boolean)', @DScriptUnloadPatterns);
  ScriptUnit.CreateFunction('procedure MapGeneratorSmoothTiles()', @DScriptMapGeneratorSmoothTiles);
  ScriptUnit.CreateFunction('procedure StandPatternWithAngle(const plhandle: Integer; const patternname: String; const standx, standz, rotangle, minangle, maxangle: Float)', @DScriptStandPatternWithAngle);
  ScriptUnit.CreateFunction('procedure StandPattern(const plhandle: Integer; const patternname: String; const standx, standz, rotangle: Float)', @DScriptStandPattern);
  ScriptUnit.CreateFunction(' function StandPatternAdv(const plhandle: Integer; const patternname: String; const standx, standz, rotangle: Float; makegr, movetopar: Boolean; grname, parbase: String; parind: Integer): Integer', @DScriptStandPatternAdv);
  ScriptUnit.CreateFunction(' function StandPatternWithAngleAdv(const plhandle: Integer; const patternname: String; const standx, standz, rotangle, minangle, maxangle: Float; makegr, movetopar: Boolean; grname, parbase: String; parind: Integer): Integer', @DScriptStandPatternWithAngleAdv);
  ScriptUnit.CreateFunction(' function GetPatternMaskWidth(const patternname: String): Integer', @DScriptGetPatternMaskWidth);
  ScriptUnit.CreateFunction(' function GetPatternMaskHeight(const patternname: String): Integer', @DScriptGetPatternMaskHeight);
  ScriptUnit.CreateFunction(' function GetPatternMaskValue(const patternname: String; i, j: Integer): Boolean', @DScriptGetPatternMaskValue);
  ScriptUnit.CreateFunction(' function GetPatternOffsetX(const patternname: String): Float', @DScriptGetPatternOffsetX);
  ScriptUnit.CreateFunction(' function GetPatternOffsetZ(const patternname: String): Float', @DScriptGetPatternOffsetZ);
  ScriptUnit.CreateFunction(' function GetPatternMaskStand(const patternname: String): Boolean', @DScriptGetPatternMaskStand);
  ScriptUnit.CreateFunction(' function GetPatternInvMaskStand(const patternname: String): Boolean', @DScriptGetPatternInvMaskStand);
  ScriptUnit.CreateFunction(' function GetPatternMapValue(const i, j: Integer): Boolean', @DScriptGetPatternMapValue);
  ScriptUnit.CreateFunction('procedure ResetPatternMap(const val: Boolean)', @DScriptResetPatternMap);
  ScriptUnit.CreateFunction('procedure MapGeneratorSmoothTerrain(const x, y, passes: Integer; const radius: Float)', @DScriptMapGeneratorSmoothTerrain);
  ScriptUnit.CreateFunction('procedure RaiseTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Float)', @DScriptRaiseTerrain);
  ScriptUnit.CreateFunction('procedure LowerTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Float)', @DScriptLowerTerrain);
  ScriptUnit.CreateFunction('procedure PlateauTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const reproduce: Boolean)', @DScriptPlateauTerrain);
  ScriptUnit.CreateFunction('procedure SmoothTerrain(const x, y: Integer; const round: Boolean; const mb: Integer)', @DScriptSmoothTerrain);
  ScriptUnit.CreateFunction('procedure RandomHeightTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Float)', @DScriptRandomHeightTerrain);
  ScriptUnit.CreateFunction('procedure PaintTerrain(const x, y: Float; const tilebrush, cliffbrush, waterbrush: Integer; const ramp: Boolean; const cliffapply, level, size: Integer; const round, reproduce: Boolean)', @DScriptPaintTerrain);
  ScriptUnit.CreateFunction(' function GetHeightData(const x, y: Integer): Float', @DScriptGetHeightData);
  ScriptUnit.CreateFunction('procedure SetHeightData(const x, y: Integer; const cheightvalue: Float)', @DScriptSetHeightData);
  ScriptUnit.CreateFunction(' function GetTerrainColorMode: Integer', @DScriptGetTerrainColorMode);
  ScriptUnit.CreateFunction('procedure SetTerrainColorMode(const mode: Integer)', @DScriptSetTerrainColorMode);
  ScriptUnit.CreateFunction('procedure GetTerrainColorData(const x, y: Integer; var r: Float; var g: Float; var b: Float; var a: Float)', @DScriptGetTerrainColorData);
  ScriptUnit.CreateFunction('procedure SetTerrainColorData(const x, y: Integer; const r, g, b, a: Float)', @DScriptSetTerrainColorData);
  ScriptUnit.CreateFunction('procedure TerrainUpdate(const terrainupdate, horizontexture: Boolean)', @DScriptTerrainUpdate);
  ScriptUnit.CreateFunction(' function FindUniqIdByGameObject(const gohnd: Integer): Integer', @DScriptFindUniqIdByGameObject);
  ScriptUnit.CreateFunction(' function FindGameObjectByUniqId(const id: Integer): Integer', @DScriptFindGameObjectByUniqId);
  ScriptUnit.CreateFunction(' function PutDecalByName(const x, y: Float; const decalname: String): Integer', @DScriptPutDecalByName);
  ScriptUnit.CreateFunction('procedure DestroyDecalByHandle(const dhandle: Integer)', @DScriptDestroyDecalByHandle);
  ScriptUnit.CreateFunction('procedure SetVisibilityCulling(const val: Boolean)', @DScriptSetVisibilityCulling);
  ScriptUnit.CreateFunction(' function GetVisibilityCulling: Boolean', @DScriptGetVisibilityCulling);
  ScriptUnit.CreateFunction('procedure SetObjectBasedVisibilityCulling(const val: Boolean)', @DScriptSetObjectBasedVisibilityCulling);
  ScriptUnit.CreateFunction(' function GetObjectBasedVisibilityCulling: Boolean', @DScriptGetObjectBasedVisibilityCulling);
  ScriptUnit.CreateFunction('procedure SetTerrainBordersVisible(const val: Boolean)', @DScriptSetTerrainBordersVisible);
  ScriptUnit.CreateFunction(' function GetTerrainBordersVisible: Boolean', @DScriptGetTerrainBordersVisible);
  ScriptUnit.CreateFunction('procedure SetTerrainVisible(const val: Boolean)', @DScriptSetTerrainVisible);
  ScriptUnit.CreateFunction(' function GetTerrainVisible: Boolean', @DScriptGetTerrainVisible);
  ScriptUnit.CreateFunction('procedure SetTerrainRayCastPrecison(const val: Float)', @DScriptSetTerrainRayCastPrecison);
  ScriptUnit.CreateFunction(' function GetTerrainRayCastPrecison: Float', @DScriptGetTerrainRayCastPrecison);
  ScriptUnit.CreateFunction('procedure ViewerBufferRender', @DScriptViewerBufferRender);
  ScriptUnit.CreateFunction('procedure ViewerBufferInvalidate', @DScriptViewerBufferInvalidate);
  ScriptUnit.CreateFunction('procedure ViewerBufferUpdate', @DScriptViewerBufferUpdate);
  ScriptUnit.CreateFunction('procedure CadencerProgressDeltaTime', @DScriptCadencerProgressDeltaTime);
  ScriptUnit.CreateFunction('procedure CadencerReset', @DScriptCadencerReset);
  ScriptUnit.CreateFunction('procedure CadencerProgress', @DScriptCadencerProgress);
  ScriptUnit.CreateFunction(' function GetCadencerSleepLength: Integer', @DScriptGetCadencerSleepLength);
  ScriptUnit.CreateFunction('procedure SetCadencerSleepLength(v: Integer)', @DScriptSetCadencerSleepLength);
  ScriptUnit.CreateFunction(' function GetCadencerTimeMultiplier: Float', @DScriptGetCadencerTimeMultiplier);
  ScriptUnit.CreateFunction('procedure SetCadencerTimeMultiplier(v: Float)', @DScriptSetCadencerTimeMultiplier);
  ScriptUnit.CreateFunction(' function GetCadencerMode: Integer', @DScriptGetCadencerMode);
  ScriptUnit.CreateFunction('procedure SetCadencerMode(v: Integer)', @DScriptSetCadencerMode);
  ScriptUnit.CreateFunction('procedure CadencerRestart', @DScriptCadencerRestart);
  ScriptUnit.CreateFunction(' function ASAPCadencerCount: Integer', @DScriptASAPCadencerCount);
  ScriptUnit.CreateFunction('procedure UnlockUpdating', @DScriptUnlockUpdating);
  ScriptUnit.CreateFunction(' function FramesPerSecond: Float', @DScriptFramesPerSecond);
  ScriptUnit.CreateFunction(' function FramesPerSecondText(decimals: Integer): String', @DScriptFramesPerSecondText);
  ScriptUnit.CreateFunction('procedure GetPerformanceView(var atotal, arender, aprogress, alansend, alanrecv: Boolean)', @DScriptGetPerformanceView);
  ScriptUnit.CreateFunction('procedure SetPerformanceView(atotal, arender, aprogress, alansend, alanrecv: Boolean)', @DScriptSetPerformanceView);
  ScriptUnit.CreateFunction('procedure DecalSetManagerBuildConnections(decalsetname: String; switched, modifypatternmap, updatehorizontexture: Boolean; randkey: Integer)', @DScriptDecalSetManagerBuildConnections);
  ScriptUnit.CreateFunction('procedure DecalSetManagerBuildConnections64(decalsetname: String; switched, modifypatternmap, updatehorizontexture: Boolean; randkey0, randkey1: Integer)', @DScriptDecalSetManagerBuildConnections64);
  ScriptUnit.CreateFunction(' function AddNewDecalByLibName(const parenthnd: Integer; const x, z, texrollangle: Float; const libdecalname, decalname: String): Integer', @DScriptAddNewDecalByLibName);
  ScriptUnit.CreateFunction('procedure GetDecalDataByHandle(dechnd: Integer; var w, h, x, z, texoff0, texoff1, scale0, scale1, texscale0, texscale1, texang, eps: Float; var texrot, texscale, texoff, texoffrot: Boolean; var libmat, decname: String)', @DScriptGetDecalDataByHandle);
  ScriptUnit.CreateFunction('procedure SetDecalDataByHandle(dechnd: Integer; w, h, x, z, texoff0, texoff1, scale0, scale1, texscale0, texscale1, texang, eps: Float; texrot, texscale, texoff, texoffrot: Boolean; libmat, decname: String)', @DScriptSetDecalDataByHandle);
  ScriptUnit.CreateFunction(' function GetDecalNameByHandle(dechnd: Integer): String', @DScriptGetDecalNameByHandle);
  ScriptUnit.CreateFunction('procedure SetDecalNameByHandle(dechnd: Integer; decname: String)', @DScriptSetDecalNameByHandle);
  ScriptUnit.CreateFunction('procedure GetDecalPositionByHandle(dechnd: Integer; var x, z: Float)', @DScriptGetDecalPositionByHandle);
  ScriptUnit.CreateFunction('procedure SetDecalPositionByHandle(dechnd: Integer; x, z: Float)', @DScriptSetDecalPositionByHandle);
  ScriptUnit.CreateFunction(' function GetDecalTexRollAngleByHandle(dechnd: Integer): Float', @DScriptGetDecalTexRollAngleByHandle);
  ScriptUnit.CreateFunction('procedure SetDecalTexRollAngleByHandle(dechnd: Integer; texrollangle: Float)', @DScriptSetDecalTexRollAngleByHandle);
  ScriptUnit.CreateFunction(' function GetDecalTexFlipVerticalByHandle(dechnd: Integer): Boolean', @DScriptGetDecalTexFlipVerticalByHandle);
  ScriptUnit.CreateFunction('procedure SetDecalTexFlipVerticalByHandle(dechnd: Integer; texflipvertical: Boolean)', @DScriptSetDecalTexFlipVerticalByHandle);
  ScriptUnit.CreateFunction(' function GetDecalParentHndByHandle(dechnd: Integer): Integer', @DScriptGetDecalParentHndByHandle);
  ScriptUnit.CreateFunction('procedure SetDecalParentHndByHandle(dechnd, parenthnd: Integer)', @DScriptSetDecalParentHndByHandle);
  ScriptUnit.CreateFunction('procedure DoDecalPositionChangedByHandle(dechnd: Integer)', @DScriptDoDecalPositionChangedByHandle);
  ScriptUnit.CreateFunction('procedure DoDecalSeasonChangedByHandle(dechnd: Integer)', @DScriptDoDecalSeasonChangedByHandle);
  ScriptUnit.CreateFunction(' function DecalManagerGetDecalIndexByHandle(dechnd: Integer): Integer', @DScriptDecalManagerGetDecalIndexByHandle);
  ScriptUnit.CreateFunction(' function DecalManagerGetDecalHandleByName(decname: String): Integer', @DScriptDecalManagerGetDecalHandleByName);
  ScriptUnit.CreateFunction(' function DecalManagerGetDecalHandleByNameExt(decname, libmatname: String): Integer', @DScriptDecalManagerGetDecalHandleByNameExt);
  ScriptUnit.CreateFunction(' function DecalManagerGetDecalHandleByIndex(decindex: Integer): Integer', @DScriptDecalManagerGetDecalHandleByIndex);
  ScriptUnit.CreateFunction(' function DecalManagerGetDecalCount: Integer', @DScriptDecalManagerGetDecalCount);
  ScriptUnit.CreateFunction('procedure DecalManagerClear', @DScriptDecalManagerClear);
  ScriptUnit.CreateFunction('procedure AddObjectToDestroyList(handle: Integer)', @DScriptAddObjectToDestroyList);
  ScriptUnit.CreateFunction(' function IsEditor: Boolean', @DScriptIsEditor);
  ScriptUnit.CreateFunction(' function IsEngine: Boolean', @DScriptIsEngine);
  ScriptUnit.CreateFunction(' function IsEditorAIX: Boolean', @DScriptIsEditorAIX);
  ScriptUnit.CreateFunction(' function ApplicationInvalidate(const framespersecond: Float): Boolean', @DScriptApplicationInvalidate);
  ScriptUnit.CreateFunction('procedure ApplicationProcessMessages', @DScriptApplicationProcessMessages);
  ScriptUnit.CreateFunction(' function FrameCount: Integer', @DScriptFrameCount);
  ScriptUnit.CreateFunction(' function LastFrameTime: Float', @DScriptLastFrameTime);
  ScriptUnit.CreateFunction('procedure ResetPerformanceMonitor', @DScriptResetPerformanceMonitor);
  ScriptUnit.CreateFunction(' function GetAppSaveDirectoryPath: String', @DScriptGetAppSaveDirectoryPath);
  ScriptUnit.CreateFunction(' function GetFogEnable: Boolean', @DScriptGetFogEnable);
  ScriptUnit.CreateFunction('procedure SetFogEnable(const val: Boolean)', @DScriptSetFogEnable);
  ScriptUnit.CreateFunction('procedure ResourceLODActorLibraryFullRequestPools', @DScriptResourceLODActorLibraryFullRequestPools);
  ScriptUnit.CreateFunction('procedure ResourceLODActorLibraryFullReload', @DScriptResourceLODActorLibraryFullReload);
  ScriptUnit.CreateFunction('procedure ResourceLODActorLibraryDestroyImposterHandles', @DScriptResourceLODActorLibraryDestroyImposterHandles);
  ScriptUnit.CreateFunction(' function GetResourceLODActorLibraryCount: Integer', @DScriptGetResourceLODActorLibraryCount);
  ScriptUnit.CreateFunction(' function GetResourceLODActorLibraryLibActorNameByIndex(index: integer): String', @DScriptGetResourceLODActorLibraryLibActorNameByIndex);
  ScriptUnit.CreateFunction(' function GetResourceLODActorLibraryLibActorHandleByIndex(index: integer): Integer', @DScriptGetResourceLODActorLibraryLibActorHandleByIndex);
  ScriptUnit.CreateFunction('procedure ResourceTexturesReload', @DScriptResourceTexturesReload);
  ScriptUnit.CreateFunction('procedure GetResourceTexturesLODBias(matname, matlib: String; gohnd: Integer; var enabled: Boolean; var min, max: Float; var baselevel, maxlevel: Integer)', @DScriptGetResourceTexturesLODBias);
  ScriptUnit.CreateFunction('procedure SetResourceTexturesLODBias(matname, matlib: String; gohnd: Integer; enabled: Boolean; min, max: Float; baselevel, maxlevel: Integer)', @DScriptSetResourceTexturesLODBias);
  ScriptUnit.CreateFunction(' function GetOGLTextureLODBias: Float', @DScriptGetOGLTextureLODBias);
  ScriptUnit.CreateFunction('procedure SetOGLTextureLODBias(bias: Float)', @DScriptSetOGLTextureLODBias);
  ScriptUnit.CreateFunction(' function GetLibActorHandleByLibActorName(libactorname: String): Integer', @DScriptGetLibActorHandleByLibActorName);
  ScriptUnit.CreateFunction('procedure LibActorReloadByHandle(libactorhandle: Integer)', @DScriptLibActorReloadByHandle);
  ScriptUnit.CreateFunction('procedure LibActorRequestPoolsByHandle(libactorhandle: Integer)', @DScriptLibActorRequestPoolsByHandle);
  ScriptUnit.CreateFunction('procedure LibActorLoadByHandle(libactorhandle: Integer; filename: String)', @DScriptLibActorLoadByHandle);
  ScriptUnit.CreateFunction('procedure LibActorSaveByHandle(libactorhandle: Integer; filename: String)', @DScriptLibActorSaveByHandle);
  ScriptUnit.CreateFunction('procedure LibActorGetMeshPoolDistIMByHandle(libactorhandle: Integer)', @DScriptLibActorGetMeshPoolDistIMByHandle);
  ScriptUnit.CreateFunction('procedure LibActorPrepareDistanceMaxByHandle(libactorhandle: Integer)', @DScriptLibActorPrepareDistanceMaxByHandle);
  ScriptUnit.CreateFunction('procedure LibActorDestroyImposterHandlesByHandle(libactorhandle: Integer)', @DScriptLibActorDestroyImposterHandlesByHandle);
  ScriptUnit.CreateFunction('procedure LibActorShaderLODListCalcMinMaxByHandle(libactorhandle: Integer; var min, max, minim, maxim: Float)', @DScriptLibActorShaderLODListCalcMinMaxByHandle);
  ScriptUnit.CreateFunction(' function GetLibActorDistanceMaxByHandle(libactorhandle: Integer): Float', @DScriptGetLibActorDistanceMaxByHandle);
  ScriptUnit.CreateFunction('procedure SetLibActorDistanceMaxByHandle(libactorhandle: Integer; distmax: Float)', @DScriptSetLibActorDistanceMaxByHandle);
  ScriptUnit.CreateFunction('procedure GetLibActorMeshPoolDataByHandle(libactorhandle: Integer; var pooled: Boolean; var childpooled: Integer; var poolmindist: Float; var poolmaxdist: Float; var childpoolmaxdist: Float)', @DScriptGetLibActorMeshPoolDataByHandle);
  ScriptUnit.CreateFunction('procedure SetLibActorMeshPoolDataByHandle(libactorhandle: Integer; pooled: Boolean; childpooled: Integer; poolmindist, poolmaxdist, childpoolmaxdist: Float)', @DScriptSetLibActorMeshPoolDataByHandle);
  ScriptUnit.CreateFunction('procedure GetLibActorShaderLODListDataByHandle(libactorhandle: Integer; var enabled: Boolean; var childpooled: Integer; var childpoolmax: Float)', @DScriptGetLibActorShaderLODListDataByHandle);
  ScriptUnit.CreateFunction('procedure SetLibActorShaderLODListDataByHandle(libactorhandle: Integer; enabled: Boolean; childpooled: Integer; childpoolmax: Float)', @DScriptSetLibActorShaderLODListDataByHandle);
  ScriptUnit.CreateFunction('procedure LibActorShaderLODListClearByHandle(libactorhandle: Integer)', @DScriptLibActorShaderLODListClearByHandle);
  ScriptUnit.CreateFunction(' function LibActorShaderLODListAddByHandle(libactorhandle: Integer): Integer', @DScriptLibActorShaderLODListAddByHandle);
  ScriptUnit.CreateFunction(' function GetLibActorShaderLODListCountByHandle(libactorhandle: Integer): Integer', @DScriptGetLibActorShaderLODListCountByHandle);
  ScriptUnit.CreateFunction('procedure GetLibActorShaderLODDataByHandleByIndex(libactorhnd, shaderlodlistind: Integer; var shaderid, shaderidnobones, shaderidim: Integer; var matdisableinimmode, norenderinimmode: Boolean; var mindist, maxdist, mindistim, maxdistim: Float)', @DScriptGetLibActorShaderLODDataByHandleByIndex);
  ScriptUnit.CreateFunction('procedure SetLibActorShaderLODDataByHandleByIndex(libactorhnd, shaderlodlistind: Integer; var shaderid, shaderidnobones, shaderidim: Integer; var matdisableinimmode, norenderinimmode: Boolean; var mindist, maxdist, mindistim, maxdistim: Float)', @DScriptSetLibActorShaderLODDataByHandleByIndex);
  ScriptUnit.CreateFunction('procedure LibActorDynamicUniformsClearByHandle(libactorhandle: Integer)', @DScriptLibActorDynamicUniformsClearByHandle);
  ScriptUnit.CreateFunction(' function LibActorDynamicUniformsAddByHandle(libactorhandle: Integer): Integer', @DScriptLibActorDynamicUniformsAddByHandle);
  ScriptUnit.CreateFunction(' function GetLibActorDynamicUniformsCountByHandle(libactorhandle: Integer): Integer', @DScriptGetLibActorDynamicUniformsCountByHandle);
  ScriptUnit.CreateFunction('procedure GetLibActorDynamicUniformsDataByHandleByIndex(libactorhandle, dynuniind: Integer; var ui: Integer; var uv0x, uv0y, uv0z, uv0w, uv1x, uv1y, uv1z, uv1w, uv2x, uv2y, uv2z, uv2w, uv3x, uv3y, uv3z, uv3w: Float)', @DScriptGetLibActorDynamicUniformsDataByHandleByIndex);
  ScriptUnit.CreateFunction('procedure SetLibActorDynamicUniformsDataByHandleByIndex(libactorhandle, dynuniind: Integer; ui: Integer; uv0x, uv0y, uv0z, uv0w, uv1x, uv1y, uv1z, uv1w, uv2x, uv2y, uv2z, uv2w, uv3x, uv3y, uv3z, uv3w: Float)', @DScriptSetLibActorDynamicUniformsDataByHandleByIndex);
  ScriptUnit.CreateFunction(' function GetLibActorLODActorCollectionCountByHandle(libactorhandle: Integer): Integer', @DScriptGetLibActorLODActorCollectionCountByHandle);
  ScriptUnit.CreateFunction(' function GetLibActorLODActorCollectionImpostoredByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Boolean', @DScriptGetLibActorLODActorCollectionImpostoredByHandleByIndex);
  ScriptUnit.CreateFunction('procedure SetLibActorLODActorCollectionImpostoredByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer; impostored: Boolean)', @DScriptSetLibActorLODActorCollectionImpostoredByHandleByIndex);
  ScriptUnit.CreateFunction('procedure GetLibActorImpDataByHndByInd(hnd,ind: Integer; var fr,smpsz,light,ref,comp,magf,minf: Integer; var imblend,imalpha,impers,imrot: Boolean; var smpratbias,smpalpscale, bckr,bckg,bckb,bcka, boffx,boffy,boffz, alptresh, mindist: Float)', @DScriptGetLibActorImpDataByHndByInd);
  ScriptUnit.CreateFunction('procedure SetLibActorImpDataByHndByInd(hnd,ind: Integer; fr,smpsz,light,ref,comp,magf,minf: Integer; imblend,imalpha,impers,imrot: Boolean; smpratbias,smpalpscale, bckr,bckg,bckb,bcka, boffx,boffy,boffz, alptresh, mindist: Float)', @DScriptSetLibActorImpDataByHndByInd);
  ScriptUnit.CreateFunction(' function GetLibActorImpCoronasAddByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Integer', @DScriptGetLibActorImpCoronasAddByHandleByIndex);
  ScriptUnit.CreateFunction(' function GetLibActorImpCoronasCountByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Integer', @DScriptGetLibActorImpCoronasCountByHandleByIndex);
  ScriptUnit.CreateFunction('procedure GetLibActorImpCoronasDataByHandleByIndex(libactorhandle, lodactorcollectionindex, coronasindex: Integer; var elevation: Float; var samples: Integer)', @DScriptGetLibActorImpCoronasDataByHandleByIndex);
  ScriptUnit.CreateFunction('procedure SetLibActorImpCoronasDataByHandleByIndex(libactorhandle, lodactorcollectionindex, coronasindex: Integer; elevation: Float; samples: Integer)', @DScriptSetLibActorImpCoronasDataByHandleByIndex);
  ScriptUnit.CreateFunction(' function GetLibActorLODActorCollectionImposterTextureFillRatioByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Float', @DScriptGetLibActorLODActorCollectionImposterTextureFillRatioByHandleByIndex);
  ScriptUnit.CreateFunction('procedure GetLibActorLODActorCollectionImposterTextureSizeByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer; var x: Integer; var y: Integer)', @DScriptGetLibActorLODActorCollectionImposterTextureSizeByHandleByIndex);
  ScriptUnit.CreateFunction('procedure GetLibActorLODActorCollectionImposterSamplesPerAxisByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer; var x: Integer; var y: Integer)', @DScriptGetLibActorLODActorCollectionImposterSamplesPerAxisByHandleByIndex);
  ScriptUnit.CreateFunction(' function GetLibActorLODActorCollectionCountLODByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Integer', @DScriptGetLibActorLODActorCollectionCountLODByHandleByIndex);
  ScriptUnit.CreateFunction(' function GetLibActorLODActorCollectionDistanceMinByHandleByIndex(libactorhandle, lodactorcollectionindex, lodindex: Integer): Float', @DScriptGetLibActorLODActorCollectionDistanceMinByHandleByIndex);
  ScriptUnit.CreateFunction(' function GetLibActorLODActorCollectionDistanceMaxByHandleByIndex(libactorhandle, lodactorcollectionindex, lodindex: Integer): Float', @DScriptGetLibActorLODActorCollectionDistanceMaxByHandleByIndex);
  ScriptUnit.CreateFunction('procedure SetLibActorLODActorCollectionDistanceMinMaxByHandleByIndex(libactorhandle, lodactorcollectionindex, lodindex: Integer; min, max: Float)', @DScriptSetLibActorLODActorCollectionDistanceMinMaxByHandleByIndex);
  ScriptUnit.CreateFunction(' function GetDecalVisibleByHandle(dechnd: Integer): Boolean', @DScriptGetDecalVisibleByHandle);
  ScriptUnit.CreateFunction('procedure SetDecalVisibleByHandle(dechnd: Integer; visible: Boolean)', @DScriptSetDecalVisibleByHandle);
  ScriptUnit.CreateFunction(' function DecalManagerGetDecalMaxDist: Float', @DScriptDecalManagerGetDecalMaxDist);
  ScriptUnit.CreateFunction('procedure DecalManagerSetDecalMaxDist(maxdist: Float)', @DScriptDecalManagerSetDecalMaxDist);
  ScriptUnit.CreateFunction(' function GetUseZLib: Boolean', @DScriptGetUseZLib);
  ScriptUnit.CreateFunction('procedure SetUseZLib(val: Boolean)', @DScriptSetUseZLib);
  ScriptUnit.CreateFunction(' function GetFormatMap: Integer', @DScriptGetFormatMap);
  ScriptUnit.CreateFunction('procedure SetFormatMap(val: Integer)', @DScriptSetFormatMap);
  ScriptUnit.CreateFunction('procedure TopologyCreate', @DScriptTopologyCreate);
  ScriptUnit.CreateFunction(' function IsTopologyExist: Boolean', @DScriptIsTopologyExist);
  ScriptUnit.CreateFunction('procedure TopologyAddPathGameObjectByHandle(gohandle: Integer)', @DScriptTopologyAddPathGameObjectByHandle);
  ScriptUnit.CreateFunction('procedure TopologyClearPathGameObjects', @DScriptTopologyClearPathGameObjects);
  ScriptUnit.CreateFunction('procedure TopologyAddPathGroupByHandle(grhandle: Integer)', @DScriptTopologyAddPathGroupByHandle);
  ScriptUnit.CreateFunction('procedure TopologyClearPathGroups', @DScriptTopologyClearPathGroups);
  ScriptUnit.CreateFunction('procedure TopologyGetPath', @DScriptTopologyGetPath);
  ScriptUnit.CreateFunction('procedure TopologyGetPathExt(quadtree, prior: Integer; tpo: String)', @DScriptTopologyGetPathExt);
  ScriptUnit.CreateFunction('procedure TopologyBuild', @DScriptTopologyBuild);
  ScriptUnit.CreateFunction('procedure TopologyRecalcAllQuadTrees', @DScriptTopologyRecalcAllQuadTrees);
  ScriptUnit.CreateFunction('procedure TopologyUpdate(minx, miny, maxx, maxy: Float)', @DScriptTopologyUpdate);
  ScriptUnit.CreateFunction(' function TopologyGetZoneSize: Integer', @DScriptTopologyGetZoneSize);
  ScriptUnit.CreateFunction('procedure TopologySetZoneSize(val: Integer)', @DScriptTopologySetZoneSize);
  ScriptUnit.CreateFunction(' function TopologyGetMaxZoneSize: Integer', @DScriptTopologyGetMaxZoneSize);
  ScriptUnit.CreateFunction('procedure TopologySetMaxZoneSize(val: Integer)', @DScriptTopologySetMaxZoneSize);
  ScriptUnit.CreateFunction(' function TopologyGetTopologyQuadTree: Integer', @DScriptTopologyGetTopologyQuadTree);
  ScriptUnit.CreateFunction('procedure TopologySetTopologyQuadTree(val: Integer)', @DScriptTopologySetTopologyQuadTree);
  ScriptUnit.CreateFunction(' function TopologyGetPathQuadTree: Integer', @DScriptTopologyGetPathQuadTree);
  ScriptUnit.CreateFunction('procedure TopologySetPathQuadTree(val: Integer)', @DScriptTopologySetPathQuadTree);
  ScriptUnit.CreateFunction(' function TopologyGetTopologyPriority: Integer', @DScriptTopologyGetTopologyPriority);
  ScriptUnit.CreateFunction('procedure TopologySetTopologyPriority(val: Integer)', @DScriptTopologySetTopologyPriority);
  ScriptUnit.CreateFunction(' function TopologyGetPathPriority: Integer', @DScriptTopologyGetPathPriority);
  ScriptUnit.CreateFunction('procedure TopologySetPathPriority(val: Integer)', @DScriptTopologySetPathPriority);
  ScriptUnit.CreateFunction(' function TopologyGetPosSearchRadius: Integer', @DScriptTopologyGetPosSearchRadius);
  ScriptUnit.CreateFunction('procedure TopologySetPosSearchRadius(val: Integer)', @DScriptTopologySetPosSearchRadius);
  ScriptUnit.CreateFunction('procedure TopologyGetBypassMap(i, j: Integer; var index, val: Integer)', @DScriptTopologyGetBypassMap);
  ScriptUnit.CreateFunction(' function TopologyGetPathDistance(stx, sty, endx, endy: Float; birregular: Boolean): Float', @DScriptTopologyGetPathDistance);
  ScriptUnit.CreateFunction(' function TopologyGetBufferSize: Integer', @DScriptTopologyGetBufferSize);
  ScriptUnit.CreateFunction('procedure TopologySetBufferSize(val: Integer)', @DScriptTopologySetBufferSize);
  ScriptUnit.CreateFunction(' function TopologyGetConnectionRadius: Integer', @DScriptTopologyGetConnectionRadius);
  ScriptUnit.CreateFunction('procedure TopologySetConnectionRadius(val: Integer)', @DScriptTopologySetConnectionRadius);
  ScriptUnit.CreateFunction(' function TopologyGetZoneIndex(x, y: Float): Integer', @DScriptTopologyGetZoneIndex);
  ScriptUnit.CreateFunction(' function TopologyGetZoneIndexByArrayIndices(i, j: Integer): Integer', @DScriptTopologyGetZoneIndexByArrayIndices);
  ScriptUnit.CreateFunction(' function TopologyGetZonesCount: Integer', @DScriptTopologyGetZonesCount);
  ScriptUnit.CreateFunction('procedure TopologyGetZoneCenterByIndex(ind: Integer; var x, y: Float)', @DScriptTopologyGetZoneCenterByIndex);
  ScriptUnit.CreateFunction(' function TopologyGetZoneTrackPointsCountByIndex(ind: Integer): Integer', @DScriptTopologyGetZoneTrackPointsCountByIndex);
  ScriptUnit.CreateFunction('procedure TopologyGetZoneTrackPointCoordsByIndex(tzind, tpind: Integer; var x, y: Float)', @DScriptTopologyGetZoneTrackPointCoordsByIndex);
  ScriptUnit.CreateFunction(' function TopologyGetZoneWeightByIndex(ind: Integer): Float', @DScriptTopologyGetZoneWeightByIndex);
  ScriptUnit.CreateFunction('procedure TopologySetZoneWeightByIndex(ind: Integer; val: Float)', @DScriptTopologySetZoneWeightByIndex);
  ScriptUnit.CreateFunction(' function TopologyGetZoneBufferByIndex(ind: Integer): Pointer', @DScriptTopologyGetZoneBufferByIndex);
  ScriptUnit.CreateFunction(' function TopologyGetZoneConnectionsCountByIndex(zone: Integer): Integer', @DScriptTopologyGetZoneConnectionsCountByIndex);
  ScriptUnit.CreateFunction(' function TopologyGetZoneConnectionByIndex(zone, ind: Integer): Integer', @DScriptTopologyGetZoneConnectionByIndex);
  ScriptUnit.CreateFunction(' function TopologyGetZoneConnectionDistByIndex(zone, ind: Integer): Integer', @DScriptTopologyGetZoneConnectionDistByIndex);
  ScriptUnit.CreateFunction(' function TopologyGetZoneNeighboursCountByIndex(zone: Integer): Integer', @DScriptTopologyGetZoneNeighboursCountByIndex);
  ScriptUnit.CreateFunction(' function TopologyGetZoneNeighbourByIndex(zone, ind: Integer): Integer', @DScriptTopologyGetZoneNeighbourByIndex);
  ScriptUnit.CreateFunction(' function TopologyGetZoneNeedPathByIndex(zone: Integer): Boolean', @DScriptTopologyGetZoneNeedPathByIndex);
  ScriptUnit.CreateFunction('procedure TopologySetZoneNeedPathByIndex(zone: Integer; needpath: Boolean)', @DScriptTopologySetZoneNeedPathByIndex);
  ScriptUnit.CreateFunction('procedure TopologyGetZoneExtents(zone: Integer; var imin, jmin, imax, jmax: Integer)', @DScriptTopologyGetZoneExtents);
  ScriptUnit.CreateFunction(' function TopologyGetZoneCheckedByIndex(ind: Integer): Boolean', @DScriptTopologyGetZoneCheckedByIndex);
  ScriptUnit.CreateFunction('procedure TopologySetZoneCheckedByIndex(ind: Integer; val: Boolean)', @DScriptTopologySetZoneCheckedByIndex);
  ScriptUnit.CreateFunction(' function TopologyGetZoneRegionByIndex(ind: Integer): Integer', @DScriptTopologyGetZoneRegionByIndex);
  ScriptUnit.CreateFunction('procedure TopologySetZoneRegionByIndex(ind: Integer; val: Integer)', @DScriptTopologySetZoneRegionByIndex);
  ScriptUnit.CreateFunction(' function TopologyGetPositionInRegion(x, y : Float; region, rad : Integer; var resX, resY : Float) : Boolean', @DScriptTopologyGetPositionInRegion);
  ScriptUnit.CreateFunction(' function TopologyGetDistValue(x, y: Float): Integer', @DScriptTopologyGetDistValue);
  ScriptUnit.CreateFunction(' function TopologyGetZonesPath(stind, endind: Integer): Boolean', @DScriptTopologyGetZonesPath);
  ScriptUnit.CreateFunction('procedure TopologyGetPathToZone(zone: Integer)', @DScriptTopologyGetPathToZone);
  ScriptUnit.CreateFunction(' function TopologyGetZonesWeightPath(stind, endind: Integer): Boolean', @DScriptTopologyGetZonesWeightPath);
  ScriptUnit.CreateFunction(' function TopologyGetWeightPathFromZone(zone: Integer; onlyNearest: Boolean): Integer', @DScriptTopologyGetWeightPathFromZone);
  ScriptUnit.CreateFunction(' function TopologyGetZonesGraphDist(stind, endind, maxdist: Integer): Integer', @DScriptTopologyGetZonesGraphDist);
  ScriptUnit.CreateFunction('procedure TopologyGetPathAroundCollision(xStart, yStart, xEnd, yEnd: Float)', @DScriptTopologyGetPathAroundCollision);
  ScriptUnit.CreateFunction('procedure TopologySaveToFile(const filename: String)', @DScriptTopologySaveToFile);
  ScriptUnit.CreateFunction('procedure TopologyLoadFromFile(const filename: String)', @DScriptTopologyLoadFromFile);
  ScriptUnit.CreateFunction('procedure WorldAddQuadTree(prior : Integer; testoption : String)', @DScriptWorldAddQuadTree);
  ScriptUnit.CreateFunction(' function GetCountEditManagerPickedObjects(): Integer', @DScriptGetCountEditManagerPickedObjects);
  ScriptUnit.CreateFunction(' function GetHandleEditManagerPickedObjects(const index: Integer): Integer', @DScriptGetHandleEditManagerPickedObjects);
  ScriptUnit.CreateFunction(' function GetCountGameManagerPickedObjects(): Integer', @DScriptGetCountGameManagerPickedObjects);
  ScriptUnit.CreateFunction(' function GetHandleGameManagerPickedObjects(const index: Integer): Integer', @DScriptGetHandleGameManagerPickedObjects);
  ScriptUnit.CreateFunction('procedure SetGameManagerSelectionSettings(const pickgroups, pickgamemanagerplayer, pickplayableObject, pickfrustum: Boolean)', @DScriptSetGameManagerSelectionSettings);
  ScriptUnit.CreateFunction('procedure GetGameManagerSelectionSettings(var pickgroups, pickgamemanagerplayer, pickplayableObject, pickfrustum: Boolean)', @DScriptGetGameManagerSelectionSettings);
  ScriptUnit.CreateFunction('procedure SetGameManagerSelectionRebuildGUICommands(const rebuild: Boolean)', @DScriptSetGameManagerSelectionRebuildGUICommands);
  ScriptUnit.CreateFunction(' function GetGameManagerSelectionRebuildGUICommands(): Boolean', @DScriptGetGameManagerSelectionRebuildGUICommands);
  ScriptUnit.CreateFunction('procedure DoGameManagerSelectionRebuildGUI()', @DScriptDoGameManagerSelectionRebuildGUI);
  ScriptUnit.CreateFunction(' function TraceLineQuadTree(stx, stz, endx, endz: Float; prior, quadtree: Integer): Boolean', @DScriptTraceLineQuadTree);
  ScriptUnit.CreateFunction(' function TraceLineQuadTreeExt(stx, stz, endx, endz: Float; prior, quadtree: Integer; var resnearx, resnearz, resfarx, resfarz: Float): Boolean', @DScriptTraceLineQuadTreeExt);
  ScriptUnit.CreateFunction(' function GetPatternPlayerName: String', @DScriptGetPatternPlayerName);
  ScriptUnit.CreateFunction('procedure SetPatternPlayerName(name: String)', @DScriptSetPatternPlayerName);
  ScriptUnit.CreateFunction(' function GetFOWEnable: Boolean', @DScriptGetFOWEnable);
  ScriptUnit.CreateFunction('procedure SetFOWEnable(val: Boolean)', @DScriptSetFOWEnable);
  ScriptUnit.CreateFunction(' function GetFOWElevation: Float', @DScriptGetFOWElevation);
  ScriptUnit.CreateFunction('procedure SetFOWElevation(val: Float)', @DScriptSetFOWElevation);
  ScriptUnit.CreateFunction(' function GetFOWLerpFactor: Float', @DScriptGetFOWLerpFactor);
  ScriptUnit.CreateFunction('procedure SetFOWLerpFactor(val: Float)', @DScriptSetFOWLerpFactor);
  ScriptUnit.CreateFunction(' function GetFOWTextured: Boolean', @DScriptGetFOWTextured);
  ScriptUnit.CreateFunction('procedure SetFOWTextured(val: Boolean)', @DScriptSetFOWTextured);
  ScriptUnit.CreateFunction('procedure AddFOWPlayers(hnd: Integer)', @DScriptAddFOWPlayers);
  ScriptUnit.CreateFunction('procedure ClearFOWPlayers', @DScriptClearFOWPlayers);
  ScriptUnit.CreateFunction('procedure AddFOWObjects(hnd: Integer)', @DScriptAddFOWObjects);
  ScriptUnit.CreateFunction('procedure DelFOWObjects(hnd: Integer)', @DScriptDelFOWObjects);
  ScriptUnit.CreateFunction('procedure ClearFOWObjects', @DScriptClearFOWObjects);
  ScriptUnit.CreateFunction(' function GetFOWDovFunc: String', @DScriptGetFOWDovFunc);
  ScriptUnit.CreateFunction('procedure SetFOWDovFunc(val: String)', @DScriptSetFOWDovFunc);
  ScriptUnit.CreateFunction(' function GetFOWDefDov: Integer', @DScriptGetFOWDefDov);
  ScriptUnit.CreateFunction('procedure SetFOWDefDov(val: Integer)', @DScriptSetFOWDefDov);
  ScriptUnit.CreateFunction('procedure GetFOWColor(var r, g, b, a: Float)', @DScriptGetFOWColor);
  ScriptUnit.CreateFunction('procedure SetFOWColor(r, g, b, a: Float)', @DScriptSetFOWColor);
  ScriptUnit.CreateFunction(' function GetFOWLOSData(x, z: Float): Integer', @DScriptGetFOWLOSData);
  ScriptUnit.CreateFunction('procedure SetFOWFillMaxNum(val: Integer)', @DScriptSetFOWFillMaxNum);
  ScriptUnit.CreateFunction(' function GetFOWFillMaxNum: Integer', @DScriptGetFOWFillMaxNum);
  ScriptUnit.CreateFunction(' function GetFOWDateTime: Boolean', @DScriptGetFOWDateTime);
  ScriptUnit.CreateFunction('procedure SetFOWDateTime(val: Boolean)', @DScriptSetFOWDateTime);
  ScriptUnit.CreateFunction('procedure FOWBuildFull', @DScriptFOWBuildFull);
  ScriptUnit.CreateFunction('procedure GetFOWSmooth(var pcfsmooth: boolean; var pcffactor: float; var aasmooth: boolean; var aafactor: float)', @DScriptGetFOWSmooth);
  ScriptUnit.CreateFunction('procedure SetFOWSmooth(pcfsmooth: boolean; pcffactor: float; aasmooth: boolean; aafactor: float)', @DScriptSetFOWSmooth);
  ScriptUnit.CreateFunction(' function GetResourceExtDDSBuffEnable: Boolean', @DScriptGetResourceExtDDSBuffEnable);
  ScriptUnit.CreateFunction('procedure SetResourceExtDDSBuffEnable(const val: Boolean)', @DScriptSetResourceExtDDSBuffEnable);
  ScriptUnit.CreateFunction(' function GetResourceExtOSMFileEnable: Boolean', @DScriptGetResourceExtOSMFileEnable);
  ScriptUnit.CreateFunction('procedure SetResourceExtOSMFileEnable(const val: Boolean)', @DScriptSetResourceExtOSMFileEnable);
  ScriptUnit.CreateFunction(' function GetAppParamExist: Boolean', @DScriptGetAppParamExist);
  ScriptUnit.CreateFunction(' function GetAppParamCom(cmd: String; first: Integer): Integer', @DScriptGetAppParamCom);
  ScriptUnit.CreateFunction(' function GetAppParamVal(ind: Integer; offset: Integer): String', @DScriptGetAppParamVal);
  ScriptUnit.CreateFunction(' function GetAppParamDef(cmd, def: String): String', @DScriptGetAppParamDef);
  ScriptUnit.CreateFunction('procedure SetClipCursor(const val: boolean)', @DScriptSetClipCursor);
  ScriptUnit.CreateFunction(' function GetClipCursor: boolean', @DScriptGetClipCursor);
  ScriptUnit.CreateFunction('procedure OpenURL(const url: string)', @DScriptOpenURL);
  ScriptUnit.CreateFunction('procedure SetUseProgressPlayersThread(const val: boolean)', @DScriptSetUseProgressPlayersThread);
  ScriptUnit.CreateFunction(' function GetUseProgressPlayersThread: boolean', @DScriptGetUseProgressPlayersThread);
  ScriptUnit.CreateFunction('procedure SetUseProgressControlThread(const val: boolean)', @DScriptSetUseProgressControlThread);
  ScriptUnit.CreateFunction(' function GetUseProgressControlThread: boolean', @DScriptGetUseProgressControlThread);
  ScriptUnit.CreateFunction('procedure SetUseMultithreadedMode(const val: boolean)', @DScriptSetUseMultithreadedMode);
  ScriptUnit.CreateFunction(' function GetUseMultithreadedMode: boolean', @DScriptGetUseMultithreadedMode);
  ScriptUnit.CreateFunction(' function GetPerfTotal(index: integer): Float', @DScriptGetPerfTotal);
  ScriptUnit.CreateFunction(' function GetPerfRender(index: integer): Float', @DScriptGetPerfRender);
  ScriptUnit.CreateFunction(' function GetPerfProgress(index: integer): Float', @DScriptGetPerfProgress);
  ScriptUnit.CreateFunction(' function GetPerfLanSend(index: integer): Float', @DScriptGetPerfLanSend);
  ScriptUnit.CreateFunction(' function GetPerfLanRecv(index: integer): Float', @DScriptGetPerfLanRecv);
  ScriptUnit.CreateFunction('procedure ModLibraryGetParser(const parser: integer; full: boolean)', @DScriptModLibraryGetParser);
  ScriptUnit.CreateFunction(' function ModLibraryGetIniFile: string', @DScriptModLibraryGetIniFile);
  ScriptUnit.CreateFunction(' function ModLibraryGetRootDir: string', @DScriptModLibraryGetRootDir);
  ScriptUnit.CreateFunction(' function ModLibraryGetDatFile: string', @DScriptModLibraryGetDatFile);
  ScriptUnit.CreateFunction(' function ModLibraryGetCountOfFiles: integer', @DScriptModLibraryGetCountOfFiles);
  ScriptUnit.CreateFunction(' function ModLibraryGetFileExists(const f: string): boolean', @DScriptModLibraryGetFileExists);
  ScriptUnit.CreateFunction(' function ModLibraryGetCount: integer', @DScriptModLibraryGetCount);
  ScriptUnit.CreateFunction('procedure ModLibraryGetData(libind: integer; var tag, dir, last, tit, ownid, desc, tags, url, note: string; var numf, vis: integer; var dis, acc, ban, root: boolean)', @DScriptModLibraryGetData);
  ScriptUnit.CreateFunction(' function ModLibGetFileExist(libind: integer; const f: string): boolean', @DScriptModLibGetFileExist);
  ScriptUnit.CreateFunction('procedure DlcLibraryGetParser(const parser: integer; full: boolean)', @DScriptDlcLibraryGetParser);
  ScriptUnit.CreateFunction(' function DlcLibraryGetIniFile: string', @DScriptDlcLibraryGetIniFile);
  ScriptUnit.CreateFunction(' function DlcLibraryGetRootDir: string', @DScriptDlcLibraryGetRootDir);
  ScriptUnit.CreateFunction(' function DlcLibraryGetDatFile: string', @DScriptDlcLibraryGetDatFile);
  ScriptUnit.CreateFunction(' function DlcLibraryGetCountOfFiles: integer', @DScriptDlcLibraryGetCountOfFiles);
  ScriptUnit.CreateFunction(' function DlcLibraryGetFileExists(const f: string): boolean', @DScriptDlcLibraryGetFileExists);
  ScriptUnit.CreateFunction(' function DlcLibraryGetCount: integer', @DScriptDlcLibraryGetCount);
  ScriptUnit.CreateFunction('procedure DlcLibraryGetData(libind: integer; var tag, dir, last, tit, ownid, desc, tags, url, note: string; var numf, vis: integer; var dis, acc, ban, root: boolean)', @DScriptDlcLibraryGetData);
  ScriptUnit.CreateFunction(' function DlcLibGetFileExist(libind: integer; const f: string): boolean', @DScriptDlcLibGetFileExist);
  ScriptUnit.CreateFunction('procedure ReloadProjectNeeded()', @DScriptReloadProjectNeeded);
  Result := True;
end;
{ @end $69A70C }

{ @routine $6A903C DScriptGetYear }
function DScriptGetYear: Integer; stdcall;
begin
  if DMScript.GetDateTimeManager <> nil then
    Result := DMScript.GetDateTimeManager.GetYear
  else
    Result := 0;
end;
{ @end $6A903C }

{ @routine $6A9060 DScriptSetYear }
procedure DScriptSetYear(year: Integer); stdcall;
begin
  if DMScript.GetDateTimeManager <> nil then
    DMScript.GetDateTimeManager.SetYear(year);
end;
{ @end $6A9060 }

{ @routine $6A9088 DScriptGetMonth }
function DScriptGetMonth: Integer; stdcall;
begin
  if DMScript.GetDateTimeManager <> nil then
    Result := DMScript.GetDateTimeManager.GetMonth
  else
    Result := 0;
end;
{ @end $6A9088 }

{ @routine $6A90AC DScriptSetMonth }
procedure DScriptSetMonth(month: Integer); stdcall;
begin
  if DMScript.GetDateTimeManager <> nil then
    DMScript.GetDateTimeManager.SetMonth(month);
end;
{ @end $6A90AC }

{ @routine $6A90D4 DScriptGetDay }
function DScriptGetDay: Integer; stdcall;
begin
  if DMScript.GetDateTimeManager <> nil then
    Result := DMScript.GetDateTimeManager.GetDay
  else
    Result := 0;
end;
{ @end $6A90D4 }

{ @routine $6A90F8 DScriptSetDay }
procedure DScriptSetDay(day: Integer); stdcall;
begin
  if DMScript.GetDateTimeManager <> nil then
    DMScript.GetDateTimeManager.SetDay(day);
end;
{ @end $6A90F8 }

{ @routine $6A9120 DScriptGetHour }
function DScriptGetHour: Integer; stdcall;
begin
  if DMScript.GetDateTimeManager <> nil then
    Result := DMScript.GetDateTimeManager.GetHour
  else
    Result := 0;
end;
{ @end $6A9120 }

{ @routine $6A9144 DScriptSetHour }
procedure DScriptSetHour(hour: Integer); stdcall;
begin
  if DMScript.GetDateTimeManager <> nil then
    DMScript.GetDateTimeManager.SetHour(hour);
end;
{ @end $6A9144 }

{ @routine $6A916C DScriptGetMinute }
function DScriptGetMinute: Integer; stdcall;
begin
  if DMScript.GetDateTimeManager <> nil then
    Result := DMScript.GetDateTimeManager.GetMinute
  else
    Result := 0;
end;
{ @end $6A916C }

{ @routine $6A9190 DScriptSetMinute }
procedure DScriptSetMinute(minute: Integer); stdcall;
begin
  if DMScript.GetDateTimeManager <> nil then
    DMScript.GetDateTimeManager.SetMinute(minute);
end;
{ @end $6A9190 }

{ @routine $6A91B8 DScriptGetSecond }
function DScriptGetSecond: Integer; stdcall;
begin
  if DMScript.GetDateTimeManager <> nil then
    Result := DMScript.GetDateTimeManager.GetSecond
  else
    Result := 0;
end;
{ @end $6A91B8 }

{ @routine $6A91DC DScriptSetSecond }
procedure DScriptSetSecond(second: Integer); stdcall;
begin
  if DMScript.GetDateTimeManager <> nil then
    DMScript.GetDateTimeManager.SetSecond(second);
end;
{ @end $6A91DC }

{ @routine $6A9204 DScriptClearEditManagerPickedObjects }
procedure DScriptClearEditManagerPickedObjects; stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.FEditManager.FPickedObjects.ClearPickedObjects;
end;
{ @end $6A9204 }

{ @routine $6A9228 DScriptGetMapWidth }
function DScriptGetMapWidth: Integer; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := DMScript.FProject.FMap.FWidth
  else
    Result := 1;
end;
{ @end $6A9228 }

{ @routine $6A9248 DScriptGetMapHeight }
function DScriptGetMapHeight: Integer; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := DMScript.FProject.FMap.FHeight
  else
    Result := 1;
end;
{ @end $6A9248 }

{ @routine $6A9268 DScriptGetAIRegionManagerEnabled }
function DScriptGetAIRegionManagerEnabled: Boolean; stdcall;
begin
  if DMScript.GetAIRegionManager <> nil then
    Result := DMScript.GetAIRegionManager.FEnabled
  else
    Result := False;
end;
{ @end $6A9268 }

{ @routine $6A9288 DScriptSetAIRegionManager }
procedure DScriptSetAIRegionManager(enabled: Boolean); stdcall;
begin
  if DMScript.GetAIRegionManager <> nil then
    DMScript.GetAIRegionManager.FEnabled := enabled;
end;
{ @end $6A9288 }

{ @routine $6A92B0 DScriptGetCurrentAIRegionName }
function DScriptGetCurrentAIRegionName: AnsiString; stdcall;
begin
  if DMScript.GetAIRegionManager.FCurrentRegion <> nil then
    Result := DMScript.GetAIRegionManager.FCurrentRegion.FName
  else
    Result := '';
end;
{ @end $6A92B0 }

{ @routine $6A92EC DScriptGetCurrentAIRegionIncludeEvent }
function DScriptGetCurrentAIRegionIncludeEvent: Boolean; stdcall;
begin
  if DMScript.GetAIRegionManager.FCurrentRegion <> nil then
    Result := DMScript.GetAIRegionManager.FCurrentAIRegionIncludeEvent
  else
    Result := False;
end;
{ @end $6A92EC }

{ @routine $6A9744 DScriptAutoScanAIRegionEvadePortal }
function DScriptAutoScanAIRegionEvadePortal(const sonnotify: AnsiString): Integer; stdcall;
var
  Probe: TXCollisionInterface;
  Grid: array of array of Byte;
  HalfHeight, HalfWidth: Integer;
  World: TXWorld;
  RegionId, Limit, SelectedX, SelectedY: Integer;
  Center: TAffineVector;
  Found: Boolean;
  X, Y: Integer;
  Region: TXAIRegion;

  // @nested $6A9360 SearchNeares
  function SearchNeares(Position: TAffineVector): TXAIRegion; // @addr $6A9360 @ida "TXAIRegion * __usercall $name@<eax>(const TAffineVector *Position@<eax>, void *Frame@<^0>);"
  var
    Index: Integer;
  begin
    for Index := 0 to DMScript.GetAIRegionManager.FRegions.Count - 1 do
    begin
      Result := DMScript.GetAIRegionManager.FRegions.GetItems(Index);
      if SameText(Result.FNotifyStateName, sonnotify) then
      begin
        if VectorDistance2D(Position, AffineVectorMake(Result.FMinX, 0, Result.FMinY)) < 10 then
          Exit;
        if VectorDistance2D(Position, AffineVectorMake(Result.FMinX, 0, Result.FMaxY)) < 10 then
          Exit;
        if VectorDistance2D(Position, AffineVectorMake(Result.FMaxX, 0, Result.FMinY)) < 10 then
          Exit;
        if VectorDistance2D(Position, AffineVectorMake(Result.FMaxX, 0, Result.FMaxY)) < 10 then
          Exit;
      end;
    end;
    Result := nil;
  end;

  // @nested $6A946C CheckCell
  function CheckCell(X, Y: Integer): Boolean; // @addr $6A946C
  begin
    Result := Probe.TestMaskWithWorld(Y * 2, X * 2) and
      Probe.TestMaskWithWorld(Y * 2 + 1, 2 * X) and
      Probe.TestMaskWithWorld(2 * Y, X * 2 + 1) and
      Probe.TestMaskWithWorld(Y * 2 + 1, X * 2 + 1);
  end;

  // @nested $6A94E0 ClearCells
  procedure ClearCells; // @addr $6A94E0
  var
    X, Y: Integer;
  begin
    for X := 0 to HalfWidth - 1 do
      for Y := 0 to HalfHeight - 1 do
        Grid[X, Y] := 0;
  end;

  // @nested $6A951C DoFillCells
  procedure DoFillCells(X, Y: Integer; Id: Byte); // @addr $6A951C
  var
    I, Start, Finish: Integer;
  begin
    Grid[X, Y] := Id;
    I := X - 1;
    while (I >= 0) and (Grid[I, Y] = 0) and CheckCell(I, Y) do
    begin
      Grid[I, Y] := Id;
      I := I - 1;
    end;
    Start := I + 1;
    I := X + 1;
    while (I < HalfWidth) and (Grid[I, Y] = 0) and CheckCell(I, Y) do
    begin
      Grid[I, Y] := Id;
      I := I + 1;
    end;
    Finish := I - 1;
    I := Start;
    while I <= Finish do
    begin
      if (Y > 0) and (Grid[I, Y - 1] = 0) and CheckCell(I, Y - 1) then
        DoFillCells(I, Y - 1, Id);
      if (Y < HalfHeight - 1) and (Grid[I, Y + 1] = 0) and CheckCell(I, Y + 1) then
        DoFillCells(I, Y + 1, Id);
      I := I + 1;
    end;
  end;

  // @nested $6A9644 FillCells
  function FillCells: Byte; // @addr $6A9644
  var
    X, Y: Integer;
  begin
    Result := 0;
    for X := 0 to HalfWidth - 1 do
      for Y := 0 to HalfHeight - 1 do
        if (Grid[X, Y] = 0) and CheckCell(X, Y) then
        begin
          Inc(Result);
          DoFillCells(X, Y, Result);
        end;
  end;

  // @nested $6A96BC GetBiggestAreaIndex
  function GetBiggestAreaIndex(Count: Byte): Byte; // @addr $6A96BC
  var
    Size, BestSize, Id, X, Y: Integer;
  begin
    Result := 0;
    BestSize := 0;
    for Id := 1 to Count do
    begin
      Size := 0;
      for X := 0 to HalfWidth - 1 do
        for Y := 0 to HalfHeight - 1 do
          if Id = Grid[X, Y] then
            Size := Size + 1;
      if Size >= BestSize then
      begin
        BestSize := Size;
        Result := Id;
      end;
    end;
  end;

begin
  Result := 0;
  if sonnotify <> '' then
  begin
    World := DMScript.FProject.FMap.FWorld;
    Probe := DMScript.FProject.FMap.FWorld.FPriorityProbe;
    HalfHeight := World.Height div 2;
    HalfWidth := World.Width div 2;
    SetLength(Grid, HalfWidth, HalfHeight);
    ClearCells;
    RegionId := GetBiggestAreaIndex(FillCells);
    if RegionId > 0 then
    begin
      if World.Height <= World.Width then
        Limit := World.Height div 4
      else
        Limit := World.Width div 4;

      Found := False;
      X := 0;
      while (X < Limit) and not Found do
      begin
        Y := X;
        while (Y < Limit) and not Found do
        begin
          if Grid[X, Y] = RegionId then
          begin
            Found := True;
            SelectedX := X;
            SelectedY := Y;
          end
          else if Grid[Y, X] = RegionId then
          begin
            Found := True;
            SelectedX := Y;
            SelectedY := X;
          end;
          Y := Y + 1;
        end;
        X := X + 1;
      end;
      Center := World.WorldToPosition(SelectedX * 2, SelectedY * 2);
      if Found and (SearchNeares(Center) = nil) then
      begin
        Result := Result + 1;
        Region := DMScript.GetAIRegionManager.FRegions.Add;
        Region.FName := '@EvadePortal.Left.Top';
        Region.FNotifyStateName := sonnotify;
        Region.SetRectangle(Center[0] - 6, Center[2] - 6, Center[0] + 6, Center[2] + 6);
        Region.FScanObjects := False;
        Region.ScanMode := airsmGroups;
        Region.FEnabled := True;
      end;

      Found := False;
      X := 0;
      while (X < Limit) and not Found do
      begin
        Y := X;
        while (Y < Limit) and not Found do
        begin
          if Grid[X, HalfHeight - 1 - Y] = RegionId then
          begin
            Found := True;
            SelectedX := X;
            SelectedY := HalfHeight - 1 - Y;
          end
          else if Grid[Y, HalfHeight - 1 - X] = RegionId then
          begin
            Found := True;
            SelectedX := Y;
            SelectedY := HalfHeight - 1 - X;
          end;
          Y := Y + 1;
        end;
        X := X + 1;
      end;
      Center := World.WorldToPosition(SelectedX * 2, SelectedY * 2);
      if Found and (SearchNeares(Center) = nil) then
      begin
        Result := Result + 1;
        Region := DMScript.GetAIRegionManager.FRegions.Add;
        Region.FName := '@EvadePortal.Right.Top';
        Region.FNotifyStateName := sonnotify;
        Region.SetRectangle(Center[0] - 6, Center[2] - 6, Center[0] + 6, Center[2] + 6);
        Region.FScanObjects := False;
        Region.ScanMode := airsmGroups;
        Region.FEnabled := True;
      end;

      Found := False;
      X := 0;
      while (X < Limit) and not Found do
      begin
        Y := X;
        while (Y < Limit) and not Found do
        begin
          if Grid[HalfWidth - 1 - X, Y] = RegionId then
          begin
            Found := True;
            SelectedX := HalfWidth - 1 - X;
            SelectedY := Y;
          end
          else if Grid[HalfWidth - 1 - Y, X] = RegionId then
          begin
            Found := True;
            SelectedX := HalfWidth - 1 - Y;
            SelectedY := X;
          end;
          Y := Y + 1;
        end;
        X := X + 1;
      end;
      Center := World.WorldToPosition(SelectedX * 2, SelectedY * 2);
      if Found and (SearchNeares(Center) = nil) then
      begin
        Result := Result + 1;
        Region := DMScript.GetAIRegionManager.FRegions.Add;
        Region.FName := '@EvadePortal.Left.Bottom';
        Region.FNotifyStateName := sonnotify;
        Region.SetRectangle(Center[0] - 6, Center[2] - 6, Center[0] + 6, Center[2] + 6);
        Region.FScanObjects := False;
        Region.ScanMode := airsmGroups;
        Region.FEnabled := True;
      end;

      Found := False;
      X := 0;
      while (X < Limit) and not Found do
      begin
        Y := X;
        while (Y < Limit) and not Found do
        begin
          if Grid[HalfWidth - 1 - X, HalfHeight - 1 - Y] = RegionId then
          begin
            Found := True;
            SelectedX := World.Height div 2 - X;
            SelectedY := World.Width div 2 - Y;
          end
          else if Grid[HalfWidth - 1 - Y, HalfHeight - 1 - X] = RegionId then
          begin
            Found := True;
            SelectedX := HalfWidth - 1 - Y;
            SelectedY := HalfHeight - 1 - X;
          end;
          Y := Y + 1;
        end;
        X := X + 1;
      end;
      Center := World.WorldToPosition(SelectedX * 2, SelectedY * 2);
      if Found and (SearchNeares(Center) = nil) then
      begin
        Result := Result + 1;
        Center := World.WorldToPosition(SelectedX * 2, SelectedY * 2);
        Region := DMScript.GetAIRegionManager.FRegions.Add;
        Region.FName := '@EvadePortal.Right.Bottom';
        Region.FNotifyStateName := sonnotify;
        Region.SetRectangle(Center[0] - 6, Center[2] - 6, Center[0] + 6, Center[2] + 6);
        Region.FScanObjects := False;
        Region.ScanMode := airsmGroups;
        Region.FEnabled := True;
      end;
    end;
    Grid := nil;
  end;
end;
{ @end $6A9744 }

{ @routine $6A9D60 DScriptCountOfAIRegions }
function DScriptCountOfAIRegions: Integer; stdcall;
begin
  if DMScript.GetAIRegionManager <> nil then
    Result := DMScript.GetAIRegionManager.FRegions.Count
  else
    Result := 0;
end;
{ @end $6A9D60 }

{ @routine $6A9D84 DScriptGetAIRegionNameByIndex }
function DScriptGetAIRegionNameByIndex(index: Integer): AnsiString; stdcall;
var
  AIRegion: TXAIRegion;
begin
  if DMScript.GetAIRegionManager <> nil then
    AIRegion := DMScript.GetAIRegionManager.FRegions.GetItems(index)
  else
    AIRegion := nil;
  if AIRegion <> nil then
    Result := AIRegion.FName
  else
    Result := '';
end;
{ @end $6A9D84 }

{ @routine $6A9DD4 DScriptGetAIRegionEnabled }
function DScriptGetAIRegionEnabled(const name: AnsiString): Boolean; stdcall;
var
  AIRegion: TXAIRegion;
begin
  if DMScript.GetAIRegionManager <> nil then
    AIRegion := DMScript.GetAIRegionManager.FRegions.FindName(name)
  else
    AIRegion := nil;
  if AIRegion <> nil then
    Result := AIRegion.FEnabled
  else
    Result := False;
end;
{ @end $6A9DD4 }

{ @routine $6A9E10 DScriptSetAIRegionEnabled }
procedure DScriptSetAIRegionEnabled(const name: AnsiString; enabled: Boolean); stdcall;
var
  AIRegion: TXAIRegion;
begin
  if DMScript.GetAIRegionManager <> nil then
    AIRegion := DMScript.GetAIRegionManager.FRegions.FindName(name)
  else
    AIRegion := nil;
  if AIRegion <> nil then
    AIRegion.FEnabled := enabled;
end;
{ @end $6A9E10 }

{ @routine $6A9E48 DScriptGetAIRegionCountOfGameObjects }
function DScriptGetAIRegionCountOfGameObjects(const name: AnsiString): Integer; stdcall;
var
  AIRegion: TXAIRegion;
begin
  if DMScript.GetAIRegionManager <> nil then
    AIRegion := DMScript.GetAIRegionManager.FRegions.FindName(name)
  else
    AIRegion := nil;
  if AIRegion <> nil then
    Result := AIRegion.CountObjects
  else
    Result := 0;
end;
{ @end $6A9E48 }

{ @routine $6A9E84 DScriptGetAIRegionPlayerNameByIndex }
function DScriptGetAIRegionPlayerNameByIndex(const name: AnsiString; index: Integer): AnsiString; stdcall;
var
  AIRegion: TXAIRegion;
  GameObject: TXGameObject;
begin
  if DMScript.GetAIRegionManager <> nil then
    AIRegion := DMScript.GetAIRegionManager.FRegions.FindName(name)
  else
    AIRegion := nil;
  if AIRegion <> nil then
    GameObject := AIRegion.GetObject(index)
  else
    GameObject := nil;
  if GameObject <> nil then
    Result := GameObject.GetPlayerName
  else
    Result := '';
end;
{ @end $6A9E84 }

{ @routine $6A9EE4 DScriptGetAIRegionCustomNameByIndex }
function DScriptGetAIRegionCustomNameByIndex(const name: AnsiString; index: Integer): AnsiString; stdcall;
var
  AIRegion: TXAIRegion;
  GameObject: TXGameObject;
begin
  if DMScript.GetAIRegionManager <> nil then
    AIRegion := DMScript.GetAIRegionManager.FRegions.FindName(name)
  else
    AIRegion := nil;
  if AIRegion <> nil then
    GameObject := AIRegion.GetObject(index)
  else
    GameObject := nil;
  if GameObject <> nil then
    Result := GameObject.GetCustomName
  else
    Result := '';
end;
{ @end $6A9EE4 }

{ @routine $6A9F44 DScriptAIRegionDoScanObjects }
function DScriptAIRegionDoScanObjects(const name: AnsiString): Integer; stdcall;
var
  AIRegionManager: TXAIRegionManager;
  AIRegion: TXAIRegion;
begin
  AIRegionManager := DMScript.GetAIRegionManager;
  if AIRegionManager <> nil then
    AIRegion := DMScript.GetAIRegionManager.FRegions.FindName(name)
  else
    AIRegion := nil;
  if AIRegion <> nil then
  begin
    AIRegion.DoScanObjects(True, False);
    Result := AIRegion.CountObjects;
  end
  else
    Result := 0;
end;
{ @end $6A9F44 }

{ @routine $6A9F90 DScriptAIRegionDoClearObjects }
procedure DScriptAIRegionDoClearObjects(const name: AnsiString); stdcall;
var
  AIRegion: TXAIRegion;
begin
  if DMScript.GetAIRegionManager <> nil then
    AIRegion := DMScript.GetAIRegionManager.FRegions.FindName(name)
  else
    AIRegion := nil;
  if AIRegion <> nil then
    AIRegion.ClearObjects;
end;
{ @end $6A9F90 }

{ @routine $6A9FC8 DScriptGetArrowAngle }
function DScriptGetArrowAngle(startpositionx: Single; startpositiony: Single; startpositionz: Single; targetcoordsx: Single; targetcoordsy: Single; targetcoordsz: Single; speed: Single): Single; stdcall;
var
  Start, Target: TAffineVector;
  Angle: Single;
begin
  Start[0] := startpositionx;
  Start[1] := startpositiony;
  Start[2] := startpositionz;
  Target[0] := targetcoordsx;
  Target[1] := targetcoordsy;
  Target[2] := targetcoordsz;
  Angle := GetArrowStartAngle(Start, Target, speed);
  Result := Angle;
end;
{ @end $6A9FC8 }

{ @routine $6AA014 DScriptGetAIRegionCountOfGroups }
function DScriptGetAIRegionCountOfGroups(const name: AnsiString): Integer; stdcall;
var
  AIRegion: TXAIRegion;
begin
  if DMScript.GetAIRegionManager <> nil then
    AIRegion := DMScript.GetAIRegionManager.FRegions.FindName(name)
  else
    AIRegion := nil;
  if AIRegion <> nil then
    Result := AIRegion.CountGroups
  else
    Result := 0;
end;
{ @end $6AA014 }

{ @routine $6AA050 DScriptGetAIRegionPlayerNameByGroupIndex }
function DScriptGetAIRegionPlayerNameByGroupIndex(const name: AnsiString; groupindex: Integer): AnsiString; stdcall;
var
  AIRegion: TXAIRegion;
  Group: TXGroup;
begin
  if DMScript.GetAIRegionManager <> nil then
    AIRegion := DMScript.GetAIRegionManager.FRegions.FindName(name)
  else
    AIRegion := nil;
  if AIRegion <> nil then
    Group := AIRegion.GetGroup(groupindex)
  else
    Group := nil;
  if Group <> nil then
    Result := Group.GetPlayerName
  else
    Result := '';
end;
{ @end $6AA050 }

{ @routine $6AA0B0 DScriptGetAIRegionGroupNameByGroupIndex }
function DScriptGetAIRegionGroupNameByGroupIndex(const name: AnsiString; groupindex: Integer): AnsiString; stdcall;
var
  AIRegion: TXAIRegion;
  Group: TXGroup;
begin
  if DMScript.GetAIRegionManager <> nil then
    AIRegion := DMScript.GetAIRegionManager.FRegions.FindName(name)
  else
    AIRegion := nil;
  if AIRegion <> nil then
    Group := AIRegion.GetGroup(groupindex)
  else
    Group := nil;
  if Group <> nil then
    Result := Group.GroupName
  else
    Result := '';
end;
{ @end $6AA0B0 }

{ @routine $6AA110 DScriptGetAIRegionGRHandleByGroupIndex }
function DScriptGetAIRegionGRHandleByGroupIndex(const name: AnsiString; groupindex: Integer): Integer; stdcall;
var
  AIRegionManager: TXAIRegionManager;
  AIRegion: TXAIRegion;
  Group: TXGroup;
begin
  AIRegionManager := DMScript.GetAIRegionManager;
  if AIRegionManager <> nil then
    AIRegion := DMScript.GetAIRegionManager.FRegions.FindName(name)
  else
    AIRegion := nil;
  if AIRegion <> nil then
    Group := AIRegion.GetGroup(groupindex)
  else
    Group := nil;
  if Group <> nil then
    Result := GetScriptHandleByGroup(Group)
  else
    Result := 0;
end;
{ @end $6AA110 }

{ @routine $6AA15C DScriptGetAIRegionObjectExists }
function DScriptGetAIRegionObjectExists(const name: AnsiString; const playername: AnsiString): Boolean; stdcall;
var
  AIRegion: TXAIRegion;
begin
  if DMScript.GetAIRegionManager <> nil then
    AIRegion := DMScript.GetAIRegionManager.FRegions.FindName(name)
  else
    AIRegion := nil;
  if AIRegion <> nil then
    Result := AIRegion.GetObjectExists(playername)
  else
    Result := False;
end;
{ @end $6AA15C }

{ @routine $6AA19C DScriptGetAIRegionObjectExists2 }
function DScriptGetAIRegionObjectExists2(const name: AnsiString; const playername: AnsiString; const basename: AnsiString): Boolean; stdcall;
var
  AIRegion: TXAIRegion;
begin
  if DMScript.GetAIRegionManager <> nil then
    AIRegion := DMScript.GetAIRegionManager.FRegions.FindName(name)
  else
    AIRegion := nil;
  if AIRegion <> nil then
    Result := AIRegion.GetObjectExists(playername, basename)
  else
    Result := False;
end;
{ @end $6AA19C }

{ @routine $6AA1E0 DScriptGetAIRegionObjectIndex }
function DScriptGetAIRegionObjectIndex(const name: AnsiString; const playername: AnsiString; const basename: AnsiString): Integer; stdcall;
var
  AIRegion: TXAIRegion;
begin
  if DMScript.GetAIRegionManager <> nil then
    AIRegion := DMScript.GetAIRegionManager.FRegions.FindName(name)
  else
    AIRegion := nil;
  if AIRegion <> nil then
    Result := AIRegion.GetObjectIndex(playername, basename)
  else
    Result := -1;
end;
{ @end $6AA1E0 }

{ @routine $6AA224 DScriptGetAIRegionGroupExists }
function DScriptGetAIRegionGroupExists(const name: AnsiString; const playername: AnsiString): Boolean; stdcall;
var
  AIRegion: TXAIRegion;
begin
  if DMScript.GetAIRegionManager <> nil then
    AIRegion := DMScript.GetAIRegionManager.FRegions.FindName(name)
  else
    AIRegion := nil;
  if AIRegion <> nil then
    Result := AIRegion.GetGroupExists(playername)
  else
    Result := False;
end;
{ @end $6AA224 }

{ @routine $6AA264 DScriptGetAIRegionGroupExists2 }
function DScriptGetAIRegionGroupExists2(const name: AnsiString; const playername: AnsiString; const groupname: AnsiString): Boolean; stdcall;
var
  AIRegion: TXAIRegion;
begin
  if DMScript.GetAIRegionManager <> nil then
    AIRegion := DMScript.GetAIRegionManager.FRegions.FindName(name)
  else
    AIRegion := nil;
  if AIRegion <> nil then
    Result := AIRegion.GetGroupExists(playername, groupname)
  else
    Result := False;
end;
{ @end $6AA264 }

{ @routine $6AA2A8 DScriptGetAIRegionGroupIndex }
function DScriptGetAIRegionGroupIndex(const name: AnsiString; const playername: AnsiString; const groupname: AnsiString): Integer; stdcall;
var
  AIRegion: TXAIRegion;
begin
  if DMScript.GetAIRegionManager <> nil then
    AIRegion := DMScript.GetAIRegionManager.FRegions.FindName(name)
  else
    AIRegion := nil;
  if AIRegion <> nil then
    Result := AIRegion.GetGroupIndex(playername, groupname)
  else
    Result := -1;
end;
{ @end $6AA2A8 }

{ @routine $6AA2EC DScriptGetAIRegionNotifyStateName }
function DScriptGetAIRegionNotifyStateName(const name: AnsiString): AnsiString; stdcall;
var
  AIRegion: TXAIRegion;
begin
  if DMScript.GetAIRegionManager <> nil then
    AIRegion := DMScript.GetAIRegionManager.FRegions.FindName(name)
  else
    AIRegion := nil;
  if AIRegion <> nil then
    Result := AIRegion.FNotifyStateName
  else
    Result := '';
end;
{ @end $6AA2EC }

{ @routine $6AA33C DScriptGetAIRegionExtends }
procedure DScriptGetAIRegionExtends(const name: AnsiString; var minx, miny, maxx, maxy: Single); stdcall;
var
  AIRegion: TXAIRegion;
begin
  if DMScript.GetAIRegionManager <> nil then
    AIRegion := DMScript.GetAIRegionManager.FRegions.FindName(name)
  else
    AIRegion := nil;
  if AIRegion <> nil then
  begin
    minx := AIRegion.FMinX;
    miny := AIRegion.FMinY;
    maxx := AIRegion.FMaxX;
    maxy := AIRegion.FMaxY;
  end
  else
  begin
    minx := 0;
    miny := 0;
    maxx := 0;
    maxy := 0;
  end;
end;
{ @end $6AA33C }

{ @routine $6AA3AC DScriptGetViewerWidth }
function DScriptGetViewerWidth: Integer; stdcall;
begin
  if DMScript.FProject <> nil then
  begin
    Result := DMScript.FProject.FViewer.GetWidth;
    Exit;
  end;
  Result := 0;
end;
{ @end $6AA3AC }

{ @routine $6AA3CC DScriptGetViewerHeight }
function DScriptGetViewerHeight: Integer; stdcall;
begin
  if DMScript.FProject <> nil then
  begin
    Result := DMScript.FProject.FViewer.GetHeight;
    Exit;
  end;
  Result := 0;
end;
{ @end $6AA3CC }

{ @routine $6AA3EC DScriptGetProjectMode }
function DScriptGetProjectMode: AnsiString; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := ProjectModeToString(DMScript.FProject.Mode)
  else
    Result := ProjectModeToString(XTypes.pmNone);
end;
{ @end $6AA3EC }

{ @routine $6AA420 DScriptGetProjectModeInt }
function DScriptGetProjectModeInt: Integer; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := Ord(DMScript.FProject.FProjectMode)
  else
    Result := 0;
end;
{ @end $6AA420 }

{ @routine $6AA43C DScriptSetProjectMode }
procedure DScriptSetProjectMode(const mode: AnsiString); stdcall;
var
  Paused: Boolean;
  ProjectMode: TXProjectMode;
begin
  if SameText(mode, 'pmNone') then ProjectMode := XTypes.pmNone
  else if SameText(mode, 'pmEdit') then ProjectMode := pmEdit
  else ProjectMode := pmRun;
  if ProjectMode = pmRun then
  begin
    if DMScript.FProject.FGameManager.Player = nil then
      DMScript.FProject.FGameManager.Player := DMScript.FProject.FPlayers.GetGameManagerPlayer('');
    DMScript.FProject.SetMode(ProjectMode);
  end
  else if ProjectMode = pmEdit then
  begin
    Paused := DMScript.FProject.GetProgressPauseMode;
    DMScript.FProject.SetMode(ProjectMode);
    DMScript.FProject.SetProgressPauseMode(Paused);
  end
  else
    DMScript.FProject.SetMode(ProjectMode);
end;
{ @end $6AA43C }

{ @routine $6AA528 DScriptSetProjectModeInt }
procedure DScriptSetProjectModeInt(const mode: Integer); stdcall;
var
  Paused: Boolean;
  ProjectMode: TXProjectMode;
begin
  ProjectMode := TXProjectMode(mode);
  if ProjectMode = pmRun then
  begin
    if DMScript.FProject.FGameManager.Player = nil then
      DMScript.FProject.FGameManager.Player := DMScript.FProject.FPlayers.GetGameManagerPlayer('');
    DMScript.FProject.SetMode(ProjectMode);
  end
  else if ProjectMode = pmEdit then
  begin
    Paused := DMScript.FProject.GetProgressPauseMode;
    DMScript.FProject.SetMode(ProjectMode);
    DMScript.FProject.SetProgressPauseMode(Paused);
  end
  else DMScript.FProject.SetMode(ProjectMode);
end;
{ @end $6AA528 }

{ @routine $6AA5CC DScriptMapWorldUpdateTerrainData }
procedure DScriptMapWorldUpdateTerrainData(tag: Integer; deltaheight: Single); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.FMap.FWorld.UpdateMapData(DMScript.FProject.FMap);
end;
{ @end $6AA5CC }

{ @routine $6AA600 DScriptGetCountOfRaces }
function DScriptGetCountOfRaces: Integer; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := DMScript.FProject.Races.CountOfRaces;
end;
{ @end $6AA600 }

{ @routine $6AA624 DScriptGetRaceNameByIndex }
function DScriptGetRaceNameByIndex(index: Integer): AnsiString; stdcall;
var
  Race: TXRace;
begin
  Race := DMScript.FProject.Races.GetRaceByIndex(index);
  if Race <> nil then
    Result := Race.FName
  else
    Result := '';
end;
{ @end $6AA624 }

{ @routine $6AA660 DScriptGetCountOfObjectsByRaceName }
function DScriptGetCountOfObjectsByRaceName(const racename: AnsiString): Integer; stdcall;
var
  Race: TXRace;
begin
  Race := DMScript.FProject.Races.GetRaceByName(racename);
  if Race <> nil then
    Result := Race.GetCountObjectCollection
  else
    Result := 0;
end;
{ @end $6AA660 }

{ @routine $6AA68C DScriptGetBaseNameOfObjectByIndex }
function DScriptGetBaseNameOfObjectByIndex(const racename: AnsiString; index: Integer): AnsiString; stdcall;
var
  Race: TXRace;
begin
  Race := DMScript.FProject.Races.GetRaceByName(racename);
  if Race <> nil then
    Result := Race.GetObjectBaseName(index)
  else
    Result := '';
end;
{ @end $6AA68C }

{ @routine $6AA6CC DScriptGetRadiusBoxOfObjectByIndex }
function DScriptGetRadiusBoxOfObjectByIndex(const racename: AnsiString; index: Integer): Single; stdcall;
var
  Race: TXRace;
  ObjectItem: TXObjectItem;
  Dimensions: TVector;
begin
  Race := DMScript.FProject.Races.GetRaceByName(racename);
  if Race <> nil then ObjectItem := Race.GetObjectItemByIndex(index)
  else ObjectItem := nil;
  if ObjectItem <> nil then
  begin
    Dimensions := ObjectItem.GetLODActor.AxisAlignedDimensionsUnscaled;
    if ObjectItem.GetProperties.FScale <> nil then
    begin
      Dimensions[0] := Dimensions[0] * ObjectItem.GetProperties.FScale.FDefaultScale[0] * ObjectItem.GetProperties.FScale.FDefaultScaleFactor;
      Dimensions[1] := Dimensions[1] * ObjectItem.GetProperties.FScale.FDefaultScale[1] * ObjectItem.GetProperties.FScale.FDefaultScaleFactor;
      Dimensions[2] := Dimensions[2] * ObjectItem.GetProperties.FScale.FDefaultScale[2] * ObjectItem.GetProperties.FScale.FDefaultScaleFactor;
    end;
    Result := MaxXYZComponent(Dimensions);
  end
  else Result := 1;
end;
{ @end $6AA6CC }

{ @routine $6AA7BC DScriptGetCountMeshesOfObjectByIndex }
function DScriptGetCountMeshesOfObjectByIndex(const racename: AnsiString; index: Integer): Integer; stdcall;
var
  Race: TXRace;
  ObjectItem: TXObjectItem;
begin
  Race := DMScript.FProject.Races.GetRaceByName(racename);
  if Race <> nil then
    ObjectItem := Race.GetObjectItemByIndex(index)
  else
    ObjectItem := nil;
  Result := 0;
  if ObjectItem <> nil then
    if ObjectItem.GetProperties.FActor <> nil then
      Result := ObjectItem.GetProperties.FActor.GetCountUseableMeshes;
end;
{ @end $6AA7BC }

{ @routine $6AA814 DScriptGetIndexOfObjectByBaseName }
function DScriptGetIndexOfObjectByBaseName(const racename: AnsiString; const basename: AnsiString): Integer; stdcall;
var
  Race: TXRace;
begin
  Race := DMScript.FProject.Races.GetRaceByName(racename);
  if Race <> nil then
    Result := Race.FObjectCollection.FindIndexBaseName(basename)
  else
    Result := -1;
end;
{ @end $6AA814 }

{ @routine $6AA844 DScriptGetMeshNameOfObjectByIndex }
function DScriptGetMeshNameOfObjectByIndex(const racename: AnsiString; index: Integer; indexmesh: Integer): AnsiString; stdcall;
var
  Race: TXRace;
  Item: TXObjectItem;
  MeshIndex: Integer;
begin
  Race := DMScript.FProject.Races.GetRaceByName(racename);
  if Race <> nil then Item := Race.GetObjectItemByIndex(index) else Item := nil;
  MeshIndex := indexmesh;
  Result := '';
  if Item <> nil then
    if Item.GetLODActor.GetActor(MeshIndex) <> nil then
      Result := Item.GetLODActor.GetActor(MeshIndex).Name;
end;
{ @end $6AA844 }

{ @routine $6AA8B4 DScriptGetMeshUseableOfObjectByIndex }
function DScriptGetMeshUseableOfObjectByIndex(const racename: AnsiString; index: Integer; indexmesh: Integer): Boolean; stdcall;
var
  Race: TXRace;
  ObjectItem: TXObjectItem;
  MeshIndex: Integer;
begin
  Race := DMScript.FProject.Races.GetRaceByName(racename);
  if Race <> nil then ObjectItem := Race.GetObjectItemByIndex(index)
  else ObjectItem := nil;
  MeshIndex := indexmesh;
  Result := False;
  if ObjectItem <> nil then
    if ObjectItem.GetProperties.FActor <> nil then
      Result := ObjectItem.GetProperties.FActor.GetUseableMesh(MeshIndex);
end;
{ @end $6AA8B4 }

{ @routine $6AA914 DScriptGetCountUseableMaterialsOfObjectByIndex }
function DScriptGetCountUseableMaterialsOfObjectByIndex(const racename: AnsiString; index: Integer; indexmesh: Integer): Integer; stdcall;
var
  Race: TXRace;
  ObjectItem: TXObjectItem;
  MeshIndex: Integer;
begin
  Race := DMScript.FProject.Races.GetRaceByName(racename);
  if Race <> nil then ObjectItem := Race.GetObjectItemByIndex(index)
  else ObjectItem := nil;
  MeshIndex := indexmesh;
  Result := 0;
  if ObjectItem <> nil then
    if ObjectItem.GetProperties.FMaterial <> nil then
      if ObjectItem.GetProperties.FMaterial.GetMeshMaterial(MeshIndex) <> nil then
        Result := ObjectItem.GetProperties.FMaterial.GetMeshMaterial(MeshIndex).GetUseableMaterials.Count;
end;
{ @end $6AA914 }

{ @routine $6AA994 DScriptGetUseableMaterialNameOfObjectByIndex }
function DScriptGetUseableMaterialNameOfObjectByIndex(const racename: AnsiString; index: Integer; indexmesh: Integer; indexmaterial: Integer): AnsiString; stdcall;
var
  Race: TXRace;
  ObjectItem: TXObjectItem;
  MeshIndex, MaterialIndex: Integer;
begin
  Race := DMScript.FProject.Races.GetRaceByName(racename);
  if Race <> nil then ObjectItem := Race.GetObjectItemByIndex(index)
  else ObjectItem := nil;
  MeshIndex := indexmesh;
  MaterialIndex := indexmaterial;
  Result := '';
  if ObjectItem <> nil then
    if ObjectItem.GetProperties.FMaterial <> nil then
      if ObjectItem.GetProperties.FMaterial.GetMeshMaterial(MeshIndex) <> nil then
        if (MaterialIndex >= 0) and (MaterialIndex < ObjectItem.GetProperties.FMaterial.GetMeshMaterial(MeshIndex).GetUseableMaterials.Count) then
          Result := ObjectItem.GetProperties.FMaterial.GetMeshMaterial(MeshIndex).GetUseableMaterials[MaterialIndex];
end;
{ @end $6AA994 }

{ @routine $6AAA48 DScriptGetVisibleAtDesignTimeOfObjectByIndex }
function DScriptGetVisibleAtDesignTimeOfObjectByIndex(const racename: AnsiString; index: Integer): Boolean; stdcall;
var
  Race: TXRace;
  ObjectItem: TXObjectItem;
begin
  Race := DMScript.FProject.Races.GetRaceByName(racename);
  if Race <> nil then
    ObjectItem := Race.GetObjectItemByIndex(index)
  else
    ObjectItem := nil;
  Result := False;
  if ObjectItem <> nil then
    if ObjectItem.GetProperties <> nil then
      if ObjectItem.GetProperties.FDesign <> nil then
        Result := ObjectItem.GetProperties.FDesign.FVisibleAtDesignTime;
end;
{ @end $6AAA48 }

{ @routine $6AAAA8 DScriptGameObjectRayCast }
function DScriptGameObjectRayCast(x: Single; z: Single): Integer; stdcall;
begin
  DMScript.FObjectArray.Clear;
  DMScript.FProject.GetSpacePartition.GetChildrenInPoint(x, z, DMScript.FObjectArray);
  Result := DMScript.FObjectArray.Count;
end;
{ @end $6AAAA8 }

{ @routine $6AAAEC DScriptGameObjectRayCastByRadius }
function DScriptGameObjectRayCastByRadius(x, y, radius: Single): Integer; stdcall;
begin
  DMScript.FObjectArray.Clear;
  DMScript.FProject.GetSpacePartition.GetChildrenInCircle(x, y, radius, DMScript.FObjectArray);
  Result := DMScript.FObjectArray.Count;
end;
{ @end $6AAAEC }

{ @routine $6AAB30 DScriptGameObjectRayCastMouseRay }
function DScriptGameObjectRayCastMouseRay: Integer; stdcall;
var
  UnusedRayLocals: array[0..59] of Byte;
  MousePoint: TVector;
  UnusedRayValue: Single;
begin
  DMScript.FObjectArray.Clear;
  DMScript.FProject.RayCastMouseRay(MousePoint);
  DMScript.FProject.GetSpacePartition.GetPickedObjectsInRay(DMScript.FObjectArray,
    AffineVectorMake(DMScript.FProject.Camera.GetAbsolutePosition), AffineVectorMake(MousePoint));
  gFloatRegister0 := MousePoint[0];
  gFloatRegister1 := MousePoint[1];
  gFloatRegister2 := MousePoint[2];
  Result := DMScript.FObjectArray.Count;
end;
{ @end $6AAB30 }

{ @routine $6AABD4 DScriptScreenToWorldRayCast }
procedure DScriptScreenToWorldRayCast(ascreenx, ascreeny: Integer; var arayx, arayy, arayz: Single); stdcall;
var
  Camera: TXCamera;
  Direction, Origin, Horizontal: TVector;
  TerrainPoint: TAffineVector;
  Hit: TVector;
  Scale: Single;
begin
  Camera := DMScript.FProject.Camera;
  TerrainPoint := DMScript.FProject.PixelRayToWorld(ascreenx, ascreeny);
  Origin := Camera.GetAbsolutePosition;
  Origin[2] := -Origin[2];
  Direction := VectorSubtract(VectorMake(TerrainPoint, 0), Origin);
  NormalizeVector(Direction);
  if not DMScript.FProject.GetTerrain.RayCastIntersect(Origin, Direction, @Hit, nil) then
  begin
    Hit[2] := -Hit[2];
    Horizontal := VectorSubtract(Hit, Camera.GetAbsolutePosition);
    Horizontal[1] := 0;
    NormalizeVector(Horizontal);
    Scale := VectorDistance2D(AffineVectorMake(Camera.GetAbsolutePosition), AffineVectorMake(Hit));
    Scale := Scale / VectorDotProduct(Direction, Horizontal);
    Hit := VectorAdd(Camera.GetAbsolutePosition, VectorScale(Direction, Scale));
  end
  else Hit[2] := -Hit[2];
  arayx := Hit[0];
  arayy := Hit[1];
  arayz := Hit[2];
end;
{ @end $6AABD4 }

{ @routine $6AAD2C DScriptGameObjectSortRayCastList }
procedure DScriptGameObjectSortRayCastList; stdcall;
begin
  DMScript.FProject.GetSpacePartition.SortPickedObjectsByDistance(DMScript.FObjectArray,
    AffineVectorMake(DMScript.FProject.Camera.GetAbsolutePosition));
end;
{ @end $6AAD2C }

{ @routine $6AAD74 DScriptGetGameObjectRayCastByIndex }
function DScriptGetGameObjectRayCastByIndex(index: Integer): Integer; stdcall;
begin
  if (index < 0) or (index >= DMScript.FObjectArray.Count) then Result := 0
  else Result := ProjectObjToScriptHandle(TObject(DMScript.FObjectArray.Get(index)));
end;
{ @end $6AAD74 }

{ @routine $6AADA4 DScriptGetGameObjectRayCastCount }
function DScriptGetGameObjectRayCastCount: Integer; stdcall;
begin
  Result := DMScript.FObjectArray.Count;
end;
{ @end $6AADA4 }

{ @routine $6AADB0 DScriptClearGameManagerPickedObjects }
procedure DScriptClearGameManagerPickedObjects; stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.FGameManager.FPickedObjects.ClearPickedObjects;
end;
{ @end $6AADB0 }

{ @routine $6AADD4 DScriptGetRayCastIntersectGameObjectFromMouseRay }
function DScriptGetRayCastIntersectGameObjectFromMouseRay: Integer; stdcall;
var
  Start, Finish: TAffineVector;
  HitObject: TXGameObject;
  Hit: TAffineVector;
begin
  if DMScript.FProject.FGameManager <> nil then
  begin
    Start := AffineVectorMake(DMScript.FProject.Camera.GetAbsolutePosition);
    Finish := DMScript.FProject.FViewer.GetBuffer.ScreenToWorld(DMScript.FProject.FMouseX,
      DMScript.FProject.FMouseY);
    Finish := VectorCombine(Start, VectorDirection(Start, Finish), DMScript.FProject.Camera.DepthOfView);
    DMScript.FProject.FGameManager.RayTrace(DMScript.FObjectArray, Start, Finish, HitObject, Hit);
    if HitObject <> nil then Result := ProjectObjToScriptHandle(HitObject)
    else Result := 0;
  end
  else Result := 0;
end;
{ @end $6AADD4 }

{ @routine $6AAED8 DScriptGetRayCastIntersectGameObject }
function DScriptGetRayCastIntersectGameObject(start_x, start_y, start_z: Single; end_x, end_y, end_z: Single; var int_x, int_y, int_z: Single): Integer; stdcall;
var
  Start, Finish: TAffineVector;
  HitObject: TXGameObject;
  Hit: TAffineVector;
begin
  if DMScript.FProject.FGameManager <> nil then
  begin
    Start[0] := start_x;
    Start[1] := start_y;
    Start[2] := start_z;
    Finish[0] := end_x;
    Finish[1] := end_y;
    Finish[2] := end_z;
    Hit := Finish;
    DMScript.FProject.FGameManager.RayTrace(DMScript.FObjectArray, Start, Finish, HitObject, Hit);
    int_x := Hit[0];
    int_y := Hit[1];
    int_z := Hit[2];
    if HitObject <> nil then Result := ProjectObjToScriptHandle(HitObject)
    else Result := 0;
  end
  else Result := 0;
end;
{ @end $6AAED8 }

{ @routine $6AAF80 DScriptGetStretchGameObject }
function DScriptGetStretchGameObject: Integer; stdcall;
begin
  if DMScript.FProject.FGameManager.StretchGameObject <> nil then
  begin
    Result := ProjectObjToScriptHandle(DMScript.FProject.FGameManager.StretchGameObject);
    Exit;
  end;
  Result := 0;
end;
{ @end $6AAF80 }

{ @routine $6AAFAC DScriptGetStretchCoord }
procedure DScriptGetStretchCoord(var x: Single; var y: Single; var z: Single); stdcall;
begin
  x := DMScript.FProject.FGameManager.FStretchRayHit[0];
  y := DMScript.FProject.FGameManager.FStretchRayHit[1];
  z := DMScript.FProject.FGameManager.FStretchRayHit[2];
end;
{ @end $6AAFAC }

{ @routine $6AAFF8 DScriptGetStretchBrushFadeIn }
function DScriptGetStretchBrushFadeIn: Boolean; stdcall;
begin
  Result := DMScript.FProject.FGameManager.GetStretchBrush.FFadeIn;
end;
{ @end $6AAFF8 }

{ @routine $6AB010 DScriptSetStretchBrushFadeIn }
procedure DScriptSetStretchBrushFadeIn(value: Boolean); stdcall;
begin
  DMScript.FProject.FGameManager.GetStretchBrush.FFadeIn := value;
end;
{ @end $6AB010 }

{ @routine $6AB030 DScriptGetStretchBrushFadeTime }
function DScriptGetStretchBrushFadeTime: Single; stdcall;
begin
  Result := DMScript.FProject.FGameManager.GetStretchBrush.FFadeTime;
end;
{ @end $6AB030 }

{ @routine $6AB050 DScriptSetStretchBrushFadeTime }
procedure DScriptSetStretchBrushFadeTime(value: Single); stdcall;
begin
  DMScript.FProject.FGameManager.GetStretchBrush.SetFadeTime(value);
end;
{ @end $6AB050 }

{ @routine $6AB070 DScriptGetStretchBrushFadeInTime }
function DScriptGetStretchBrushFadeInTime: Single; stdcall;
begin
  Result := DMScript.FProject.FGameManager.GetStretchBrush.FFadeInTime;
end;
{ @end $6AB070 }

{ @routine $6AB090 DScriptSetStretchBrushFadeInTime }
procedure DScriptSetStretchBrushFadeInTime(value: Single); stdcall;
begin
  DMScript.FProject.FGameManager.GetStretchBrush.SetFadeInTime(value);
end;
{ @end $6AB090 }

{ @routine $6AB0B0 DScriptGetStretchBrushUseGrid }
function DScriptGetStretchBrushUseGrid: Boolean; stdcall;
begin
  Result := DMScript.FProject.FGameManager.GetStretchBrush.FUseGrid;
end;
{ @end $6AB0B0 }

{ @routine $6AB0C8 DScriptSetStretchBrushUseGrid }
procedure DScriptSetStretchBrushUseGrid(value: Boolean); stdcall;
begin
  DMScript.FProject.FGameManager.GetStretchBrush.FUseGrid := value;
end;
{ @end $6AB0C8 }

{ @routine $6AB0E8 DScriptGetStretchBrushDirection }
procedure DScriptGetStretchBrushDirection(var dirx: Single; var diry: Single; var dirz: Single); stdcall;
var
  Script: TXDMScript;
  Stretch: TXStretchLogicBase;
begin
  Script := DMScript;
  if (Script.FProject.FGameManager.FStretchLogic <> nil) then
  begin
    Stretch := DMScript.FProject.FGameManager.FStretchLogic;
    dirx := Stretch.Direction[0];
    diry := Stretch.Direction[1];
    dirz := Stretch.Direction[2];
  end;
end;
{ @end $6AB0E8 }

{ @routine $6AB12C DScriptGetStretchBrushAngleByDir }
function DScriptGetStretchBrushAngleByDir(dirx: Single; diry: Single): Single; stdcall;
var
  Direction: TAffineVector;
  Script: TXDMScript;
begin
  Script := DMScript;
  if Script.FProject.FGameManager.FStretchLogic <> nil then
  begin
    Direction := AffineVectorMake(dirx, 0.0, diry);
    Result := DMScript.FProject.FGameManager.FStretchLogic.DirToStretchAngle(Direction);
    Exit;
  end
  else
  begin
    Result := 0.0;
    Exit;
  end;
end;
{ @end $6AB12C }

{ @routine $6AB184 DScriptGetStretchBrushDirByAngle }
procedure DScriptGetStretchBrushDirByAngle(angle: Single; var dirx: Single; var diry: Single); stdcall;
var
  Direction: TAffineVector;
begin
  if DMScript.FProject.FGameManager.FStretchLogic <> nil then
  begin
    Direction := DMScript.FProject.FGameManager.FStretchLogic.StretchAngleToDir(angle);
    dirx := Direction[0];
    diry := Direction[2];
  end
  else
  begin
    dirx := 0;
    diry := 0;
  end;
end;
{ @end $6AB184 }

{ @routine $6AB1E0 DScriptGetStretchBrushCollisionPriority }
function DScriptGetStretchBrushCollisionPriority: Integer; stdcall;
begin
  if DMScript.FProject.FGameManager.FStretchLogic <> nil then Result := DMScript.FProject.FGameManager.FStretchLogic.Collision.Priority
  else Result := 0;
end;
{ @end $6AB1E0 }

{ @routine $6AB210 DScriptSetStretchBrushCollisionPriority }
procedure DScriptSetStretchBrushCollisionPriority(val: Integer); stdcall;
begin
  if DMScript.FProject.FGameManager.FStretchLogic <> nil then DMScript.FProject.FGameManager.FStretchLogic.Collision.Priority := val;
end;
{ @end $6AB210 }

{ @routine $6AB248 DScriptGetStretchBrushTestPriorityOption }
function DScriptGetStretchBrushTestPriorityOption: AnsiString; stdcall;
var
  Priority: TXCollisionTestPriorityOption;
begin
  if DMScript.FProject.FGameManager.FStretchLogic <> nil then
  begin
    Priority := DMScript.FProject.FGameManager.FStretchLogic.Collision.PriorityComparison;
    Result := cTXCollisionTestPriorityOption[Priority];
  end
  else Result := '';
end;
{ @end $6AB248 }

{ @routine $6AB2A0 DScriptSetStretchBrushTestPriorityOption }
procedure DScriptSetStretchBrushTestPriorityOption(val: AnsiString); stdcall;
begin
  if DMScript.FProject.FGameManager.FStretchLogic <> nil then
    with DMScript.FProject.FGameManager.FStretchLogic.Collision do PriorityComparison := TXCollisionTestPriorityOption(GetEnumByName(cTXCollisionTestPriorityOption, val, Ord(PriorityComparison)));
end;
{ @end $6AB2A0 }

{ @routine $6AB320 DScriptGetStretchGridValueByGroupHandle }
function DScriptGetStretchGridValueByGroupHandle(grhandle, row, col: Integer): Boolean; stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Result := False;
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    with DMScript.FProject.FGameManager.GetStretchBrush do
      for I := 0 to FGroupInfos.Count do
        if FGroupInfos.GetItems(I).Group = Group then
        begin
          if (row > -1) and (High(FGroupInfos.GetItems(I).Occupied) >= row) and
             (col > -1) and (High(FGroupInfos.GetItems(I).Occupied[row]) >= col) then
            Result := FGroupInfos.GetItems(I).Occupied[row, col];
          Break;
        end;
  end;
end;
{ @end $6AB320 }

{ @routine $6AB3FC DScriptSetStretchGridValueByGroupHandle }
procedure DScriptSetStretchGridValueByGroupHandle(grhandle, row, col: Integer; val: Boolean); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    with DMScript.FProject.FGameManager.GetStretchBrush do
      for I := 0 to FGroupInfos.Count do
        if FGroupInfos.GetItems(I).Group = Group then
        begin
          if (row > -1) and (High(FGroupInfos.GetItems(I).Occupied) >= row) and
             (col > -1) and (High(FGroupInfos.GetItems(I).Occupied[row]) >= col) then
            FGroupInfos.GetItems(I).Occupied[row, col] := val;
          Break;
        end;
  end;
end;
{ @end $6AB3FC }

{ @routine $6AB4CC DScriptGetStretchBrushLocked }
function DScriptGetStretchBrushLocked: Boolean; stdcall;
begin
  Result := DMScript.FProject.FGameManager.FStretchBrushLocked;
end;
{ @end $6AB4CC }

{ @routine $6AB4E0 DScriptSetStretchBrushLocked }
procedure DScriptSetStretchBrushLocked(value: Boolean); stdcall;
begin
  DMScript.FProject.FGameManager.FStretchBrushLocked := value;
end;
{ @end $6AB4E0 }

{ @routine $6AB4FC DScriptSetStretchBrushLockedStart }
procedure DScriptSetStretchBrushLockedStart(startx, starty, startz: Single); stdcall;
begin
  DMScript.FProject.FGameManager.FStretchWallStart := AffineVectorMake(startx, starty, startz);
end;
{ @end $6AB4FC }

{ @routine $6AB540 DScriptSetStretchBrushLockedEnd }
procedure DScriptSetStretchBrushLockedEnd(endx, endy, endz: Single); stdcall;
begin
  DMScript.FProject.FGameManager.FStretchWallEnd := AffineVectorMake(endx, endy, endz);
end;
{ @end $6AB540 }

{ @routine $6AB584 DScriptSetStretchBrushLockedOffset }
procedure DScriptSetStretchBrushLockedOffset(value: Single); stdcall;
begin
  DMScript.FProject.FGameManager.FStretchBrushLockedOffset := value;
end;
{ @end $6AB584 }

{ @routine $6AB5A0 DScriptSetStretchBrushLockedOffsetDir }
procedure DScriptSetStretchBrushLockedOffsetDir(dirx, diry, dirz: Single); stdcall;
begin
  DMScript.FProject.FGameManager.FStretchWallNormal := AffineVectorMake(dirx, diry, dirz);
end;
{ @end $6AB5A0 }

{ @routine $6AB5E4 DScriptGetUserStretchGroupsCount }
function DScriptGetUserStretchGroupsCount: Integer; stdcall;
begin
  Result := DMScript.FProject.FGameManager.FStretchGroupCollection.GetGroupsCount;
end;
{ @end $6AB5E4 }

{ @routine $6AB5FC DScriptGetUserStretchGroupByIndex }
function DScriptGetUserStretchGroupByIndex(index: Integer): Integer; stdcall;
begin
  if (index >= 0) and (index < DMScript.FProject.FGameManager.FStretchGroupCollection.GetGroupsCount) then
    Result := GetScriptHandleByGroup(TXGroup(DMScript.FProject.FGameManager.FStretchGroupCollection.Infos.GetItems(index).Group))
  else
    Result := 0;
end;
{ @end $6AB5FC }

{ @routine $6AB650 DScriptGetUserStretchIntGameObjectHandleByIndex }
function DScriptGetUserStretchIntGameObjectHandleByIndex(index: Integer): Integer; stdcall;
begin
  if (index >= 0) and (index < DMScript.FProject.FGameManager.FStretchGroupCollection.GetGroupsCount) then
    Result := ProjectObjToScriptHandle(DMScript.FProject.FGameManager.FStretchGroupCollection.Infos.GetItems(index).WallObject)
  else
    Result := 0;
end;
{ @end $6AB650 }

{ @routine $6AB69C DScriptGetUserStretchIntCoordByIndex }
procedure DScriptGetUserStretchIntCoordByIndex(index: Integer; var x: Single; var y: Single; var z: Single); stdcall;
begin
  if (index >= 0) and (index < DMScript.FProject.FGameManager.FStretchGroupCollection.GetGroupsCount) then
  begin
    x := DMScript.FProject.FGameManager.FStretchGroupCollection.Infos.GetItems(index).WallHit[0];
    y := DMScript.FProject.FGameManager.FStretchGroupCollection.Infos.GetItems(index).WallHit[1];
    z := DMScript.FProject.FGameManager.FStretchGroupCollection.Infos.GetItems(index).WallHit[2];
  end;
end;
{ @end $6AB69C }

{ @routine $6AB734 DScriptDeleteUserStretchGroupByGroupHandle }
procedure DScriptDeleteUserStretchGroupByGroupHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    for I := 0 to DMScript.FProject.FGameManager.FStretchGroupCollection.GetGroupsCount - 1 do
      if Group = DMScript.FProject.FGameManager.FStretchGroupCollection.GetGroupByIndex(I) then
      begin
        DMScript.FProject.FGameManager.FStretchGroupCollection.DeleteGroup(I);
        Break;
      end;
end;
{ @end $6AB734 }

{ @routine $6AB7B0 DScriptUserStretchGroupsCopyToTemporary }
procedure DScriptUserStretchGroupsCopyToTemporary; stdcall;
begin
  DMScript.FProject.FGameManager.FStretchGroupCollection.CopyToTemporary;
end;
{ @end $6AB7B0 }

{ @routine $6AB7C8 DScriptSetPickedObjectsTargetPosition }
procedure DScriptSetPickedObjectsTargetPosition(x: Single; y: Single; z: Single); stdcall;
var
  Position: TAffineVector;
begin
  if DMScript.FProject <> nil then
  begin
    Position[0] := x;
    Position[1] := y;
    Position[2] := z;
    SetObjectsTargetPosition(DMScript.FProject.FGameManager.FPickedObjects.FItems, Position);
  end;
end;
{ @end $6AB7C8 }

{ @routine $6AB810 DScriptLoadMapNeeded }
procedure DScriptLoadMapNeeded(const filename: AnsiString); stdcall;
begin
  DMScript.FProject.FPendingMapFile := filename;
  DMScript.FProject.FLoadMapNeeded := True;
end;
{ @end $6AB810 }

{ @routine $6AB83C DScriptGenerateMapNeeded }
procedure DScriptGenerateMapNeeded(const filename, zonename, presetname: AnsiString; const w, h, c, k0, k1, seasind, watind: Integer; const mapinffile, trigfile, sndvolfile, ambsndfile, inimachfile, inimachstate, guifile, guistate, lightname: AnsiString); stdcall;
begin
  DMScript.FProject.FRegenerateMapNeeded := True;
  DMScript.FProject.FMapRequestFileName := filename;
  DMScript.FProject.FMapRequestZoneName := zonename;
  DMScript.FProject.FMapRequestPresetName := presetname;
  DMScript.FProject.FMapRequestWidth := w;
  DMScript.FProject.FMapRequestHeight := h;
  DMScript.FProject.FMapRequestCount := c;
  DMScript.FProject.FMapRequestSeed := TwoInt32ToInt64(k0, k1);
  DMScript.FProject.FMapRequestSeasonSetIndex := DMScript.FProject.Resources.FSeasonSetLibrary.DefaultIndex;
  DMScript.FProject.FMapRequestSeasonIndex := seasind;
  DMScript.FProject.FMapRequestWaterIndex := watind;
  DMScript.FProject.FMapRequestInfoFile := mapinffile;
  DMScript.FProject.FMapRequestTriggerFile := trigfile;
  DMScript.FProject.FMapRequestSoundVolumesFile := sndvolfile;
  DMScript.FProject.FMapRequestAmbientSoundsFile := ambsndfile;
  DMScript.FProject.FMapRequestMachineFile := inimachfile;
  DMScript.FProject.FMapRequestMachineState := inimachstate;
  DMScript.FProject.FMapRequestGuiFile := guifile;
  DMScript.FProject.FMapRequestGuiState := guistate;
  DMScript.FProject.FMapRequestLightName := lightname;
  DMScript.FProject.FMapRequestCastleType := '';
  DMScript.FProject.FMapRequestBorder := True;
  DMScript.FProject.FMapRequestPostState := '';
end;
{ @end $6AB83C }

{ @routine $6ABA18 DScriptGenerateMapNeededExt }
procedure DScriptGenerateMapNeededExt(const filename, zonename, presetname: AnsiString; const w, h, c, k0, k1, setind, seasind, watind: Integer; const mapinffile, trigfile, sndvolfile, ambsndfile, inimachfile, inimachstate, guifile, guistate, lightname, casttype: AnsiString); stdcall;
begin
  DMScript.FProject.FRegenerateMapNeeded := True;
  DMScript.FProject.FMapRequestFileName := filename;
  DMScript.FProject.FMapRequestZoneName := zonename;
  DMScript.FProject.FMapRequestPresetName := presetname;
  DMScript.FProject.FMapRequestWidth := w;
  DMScript.FProject.FMapRequestHeight := h;
  DMScript.FProject.FMapRequestCount := c;
  DMScript.FProject.FMapRequestSeed := TwoInt32ToInt64(k0, k1);
  DMScript.FProject.FMapRequestSeasonSetIndex := setind;
  DMScript.FProject.FMapRequestSeasonIndex := seasind;
  DMScript.FProject.FMapRequestWaterIndex := watind;
  DMScript.FProject.FMapRequestInfoFile := mapinffile;
  DMScript.FProject.FMapRequestTriggerFile := trigfile;
  DMScript.FProject.FMapRequestSoundVolumesFile := sndvolfile;
  DMScript.FProject.FMapRequestAmbientSoundsFile := ambsndfile;
  DMScript.FProject.FMapRequestMachineFile := inimachfile;
  DMScript.FProject.FMapRequestMachineState := inimachstate;
  DMScript.FProject.FMapRequestGuiFile := guifile;
  DMScript.FProject.FMapRequestGuiState := guistate;
  DMScript.FProject.FMapRequestLightName := lightname;
  DMScript.FProject.FMapRequestCastleType := casttype;
  DMScript.FProject.FMapRequestBorder := True;
  DMScript.FProject.FMapRequestPostState := '';
end;
{ @end $6ABA18 }

{ @routine $6ABBE8 DScriptGenerateMapNeededExtBorder }
procedure DScriptGenerateMapNeededExtBorder(const filename, zonename, presetname: AnsiString; w, h, c, k0, k1, setind, seasind, watind: Integer; const mapinffile, trigfile, sndvolfile, ambsndfile, inimachfile, inimachstate, guifile, guistate, lightname, casttype, poststate: AnsiString; border: Boolean); stdcall;
begin
  DMScript.FProject.FRegenerateMapNeeded := True;
  DMScript.FProject.FMapRequestFileName := filename;
  DMScript.FProject.FMapRequestZoneName := zonename;
  DMScript.FProject.FMapRequestPresetName := presetname;
  DMScript.FProject.FMapRequestWidth := w;
  DMScript.FProject.FMapRequestHeight := h;
  DMScript.FProject.FMapRequestCount := c;
  DMScript.FProject.FMapRequestSeed := TwoInt32ToInt64(k0, k1);
  DMScript.FProject.FMapRequestSeasonSetIndex := setind;
  DMScript.FProject.FMapRequestSeasonIndex := seasind;
  DMScript.FProject.FMapRequestWaterIndex := watind;
  DMScript.FProject.FMapRequestInfoFile := mapinffile;
  DMScript.FProject.FMapRequestTriggerFile := trigfile;
  DMScript.FProject.FMapRequestSoundVolumesFile := sndvolfile;
  DMScript.FProject.FMapRequestAmbientSoundsFile := ambsndfile;
  DMScript.FProject.FMapRequestMachineFile := inimachfile;
  DMScript.FProject.FMapRequestMachineState := inimachstate;
  DMScript.FProject.FMapRequestGuiFile := guifile;
  DMScript.FProject.FMapRequestGuiState := guistate;
  DMScript.FProject.FMapRequestLightName := lightname;
  DMScript.FProject.FMapRequestCastleType := casttype;
  DMScript.FProject.FMapRequestBorder := border;
  DMScript.FProject.FMapRequestPostState := poststate;
end;
{ @end $6ABBE8 }

{ @routine $6ABDBC DScriptGetMapNeeded }
procedure DScriptGetMapNeeded(var filen, zonen, presetn: AnsiString; var w, h, c, k0, k1, setind, seasind, watind: Integer; var mapinffile, trigfile, sndvolfile, ambsndfile, inimachfile, inimachstate, guifile, guistate, lightname, casttype, poststate: AnsiString; var border, needed: Boolean); stdcall;
begin
  needed := DMScript.FProject.FRegenerateMapNeeded;
  filen := DMScript.FProject.FMapRequestFileName;
  zonen := DMScript.FProject.FMapRequestZoneName;
  presetn := DMScript.FProject.FMapRequestPresetName;
  w := DMScript.FProject.FMapRequestWidth;
  h := DMScript.FProject.FMapRequestHeight;
  c := DMScript.FProject.FMapRequestCount;
  Int64ToTwoInt32(DMScript.FProject.FMapRequestSeed, k0, k1);
  setind := DMScript.FProject.FMapRequestSeasonSetIndex;
  seasind := DMScript.FProject.FMapRequestSeasonIndex;
  watind := DMScript.FProject.FMapRequestWaterIndex;
  mapinffile := DMScript.FProject.FMapRequestInfoFile;
  trigfile := DMScript.FProject.FMapRequestTriggerFile;
  sndvolfile := DMScript.FProject.FMapRequestSoundVolumesFile;
  ambsndfile := DMScript.FProject.FMapRequestAmbientSoundsFile;
  inimachfile := DMScript.FProject.FMapRequestMachineFile;
  inimachstate := DMScript.FProject.FMapRequestMachineState;
  guifile := DMScript.FProject.FMapRequestGuiFile;
  guistate := DMScript.FProject.FMapRequestGuiState;
  lightname := DMScript.FProject.FMapRequestLightName;
  casttype := DMScript.FProject.FMapRequestCastleType;
  border := DMScript.FProject.FMapRequestBorder;
  poststate := DMScript.FProject.FMapRequestPostState;
end;
{ @end $6ABDBC }

{ @routine $6ABFB0 DScriptSetMapNeeded }
procedure DScriptSetMapNeeded(filen, zonen, presetn: AnsiString; w, h, c, k0, k1, setind, seasind, watind: Integer; mapinffile, trigfile, sndvolfile, ambsndfile, inimachfile, inimachstate, guifile, guistate, lightname, casttype, poststate: AnsiString; border, needed: Boolean); stdcall;
begin
  DMScript.FProject.FRegenerateMapNeeded := needed;
  DMScript.FProject.FMapRequestFileName := filen;
  DMScript.FProject.FMapRequestZoneName := zonen;
  DMScript.FProject.FMapRequestPresetName := presetn;
  DMScript.FProject.FMapRequestWidth := w;
  DMScript.FProject.FMapRequestHeight := h;
  DMScript.FProject.FMapRequestCount := c;
  DMScript.FProject.FMapRequestSeed := TwoInt32ToInt64(k0, k1);
  DMScript.FProject.FMapRequestSeasonSetIndex := setind;
  DMScript.FProject.FMapRequestSeasonIndex := seasind;
  DMScript.FProject.FMapRequestWaterIndex := watind;
  DMScript.FProject.FMapRequestInfoFile := mapinffile;
  DMScript.FProject.FMapRequestTriggerFile := trigfile;
  DMScript.FProject.FMapRequestSoundVolumesFile := sndvolfile;
  DMScript.FProject.FMapRequestAmbientSoundsFile := ambsndfile;
  DMScript.FProject.FMapRequestMachineFile := inimachfile;
  DMScript.FProject.FMapRequestMachineState := inimachstate;
  DMScript.FProject.FMapRequestGuiFile := guifile;
  DMScript.FProject.FMapRequestGuiState := guistate;
  DMScript.FProject.FMapRequestLightName := lightname;
  DMScript.FProject.FMapRequestCastleType := casttype;
  DMScript.FProject.FMapRequestBorder := border;
  DMScript.FProject.FMapRequestPostState := poststate;
end;
{ @end $6ABFB0 }

{ @routine $6AC234 DScriptRegenerateMapNeeded }
procedure DScriptRegenerateMapNeeded; stdcall;
begin
  DMScript.FProject.FRegenerateMapNeeded := True;
end;
{ @end $6AC234 }

{ @routine $6AC244 DScriptGenerateMapRandKey }
procedure DScriptGenerateMapRandKey(var randkey0: Integer; var randkey1: Integer); stdcall;
begin
  Int64ToTwoInt32(System.Random(MaxInt), randkey0, randkey1);
end;
{ @end $6AC244 }

{ @routine $6AC264 DScriptGetMapGeneratorRandomKey }
procedure DScriptGetMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer); stdcall;
begin
  Int64ToTwoInt32(TXMapGenerator(DMScript.FProject.MapGen).Seed, randkey0, randkey1);
end;
{ @end $6AC264 }

{ @routine $6AC28C DScriptSetMapGeneratorRandomKey }
procedure DScriptSetMapGeneratorRandomKey(const randkey0, randkey1: Integer); stdcall;
begin
  TXMapGenerator(DMScript.FProject.MapGen).Seed := TwoInt32ToInt64(randkey0, randkey1);
end;
{ @end $6AC28C }

{ @routine $6AC2B4 DScriptGetGlobalMapGeneratorRandomKey }
procedure DScriptGetGlobalMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer); stdcall;
begin
  Int64ToTwoInt32(TXGlobalMapGenerator(DMScript.FProject.GlobalMapGen).Seed, randkey0, randkey1);
end;
{ @end $6AC2B4 }

{ @routine $6AC2E0 DScriptSetGlobalMapGeneratorRandomKey }
procedure DScriptSetGlobalMapGeneratorRandomKey(const randkey0, randkey1: Integer); stdcall;
begin
  TXGlobalMapGenerator(DMScript.FProject.GlobalMapGen).Seed := TwoInt32ToInt64(randkey0, randkey1);
end;
{ @end $6AC2E0 }

{ @routine $6AC310 DScriptCloseQuery }
procedure DScriptCloseQuery; stdcall;
begin
  DMScript.FProject.FCloseQuery := True;
end;
{ @end $6AC310 }

{ @routine $6AC320 DScriptSwitchApplication }
procedure DScriptSwitchApplication(const app: AnsiString; const params: AnsiString); stdcall;
begin
  {$IFDEF LINUX}
  ProcExecute(app, params, 0);
  {$ELSE}
  ShellExecute(0, 'open', PChar(app), PChar(params), nil, 1);
  {$ENDIF}
  DMScript.FProject.FCloseQuery := True;
end;
{ @end $6AC320 }

{ @routine $6AC360 DScriptRestartApplication }
procedure DScriptRestartApplication; stdcall;
begin
  gNeedRestart := True;
  DMScript.FProject.FCloseQuery := True;
end;
{ @end $6AC360 }

{ @routine $6AC378 DScriptRestartApplicationParam }
procedure DScriptRestartApplicationParam(const param: AnsiString); stdcall;
begin
  gNeedRestart := True;
  gNeedRestartParam := param;
  DMScript.FProject.FCloseQuery := True;
end;
{ @end $6AC378 }

{ @routine $6AC3A4 DScriptGetCurrentMapFileName }
function DScriptGetCurrentMapFileName: AnsiString; stdcall;
begin
  Result := OptimizeFilePath(Application.ExeName, DMScript.FProject.FResourceFileName);
end;
{ @end $6AC3A4 }

{ @routine $6AC400 DScriptGetShadowEnabled }
function DScriptGetShadowEnabled: Boolean; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := DMScript.FProject.RenderTree.FShadowEnabled
  else
    Result := False;
end;
{ @end $6AC400 }

{ @routine $6AC424 DScriptSetShadowEnabled }
procedure DScriptSetShadowEnabled(enabled: Boolean); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.RenderTree.SetShadowEnable(enabled);
end;
{ @end $6AC424 }

{ @routine $6AC44C DScriptGetShadowMapSize }
function DScriptGetShadowMapSize: Integer; stdcall;
begin
  Result := DMScript.FProject.RenderTree.FShadowMap.FViewportWidth;
end;
{ @end $6AC44C }

{ @routine $6AC468 DScriptSetShadowMapSize }
procedure DScriptSetShadowMapSize(size: Integer); stdcall;
begin
  DMScript.FProject.RenderTree.FShadowMap.SetDepthTextureWidth(size);
  DMScript.FProject.RenderTree.FShadowMap.SetDepthTextureHeight(size);
end;
{ @end $6AC468 }

{ @routine $6AC4A8 DScriptGetShadowMapScaleHeight }
function DScriptGetShadowMapScaleHeight: Single; stdcall;
begin
  Result := DMScript.FProject.RenderTree.FShadowMap.FHeightFactor;
end;
{ @end $6AC4A8 }

{ @routine $6AC4CC DScriptSetShadowMapScaleHeight }
procedure DScriptSetShadowMapScaleHeight(val: Single); stdcall;
begin
  DMScript.FProject.RenderTree.FShadowMap.FHeightFactor := val;
end;
{ @end $6AC4CC }

{ @routine $6AC4F0 DScriptGetShadowMapAddHeight }
function DScriptGetShadowMapAddHeight: Single; stdcall;
begin
  Result := DMScript.FProject.RenderTree.FShadowMap.FHeightOffset;
end;
{ @end $6AC4F0 }

{ @routine $6AC514 DScriptSetShadowMapAddHeight }
procedure DScriptSetShadowMapAddHeight(val: Single); stdcall;
begin
  DMScript.FProject.RenderTree.FShadowMap.FHeightOffset := val;
end;
{ @end $6AC514 }

{ @routine $6AC538 DScriptGetShadowMapLightDepth }
function DScriptGetShadowMapLightDepth: Single; stdcall;
begin
  Result := DMScript.FProject.RenderTree.FShadowMap.FLightDepth;
end;
{ @end $6AC538 }

{ @routine $6AC55C DScriptSetShadowMapLightDepth }
procedure DScriptSetShadowMapLightDepth(val: Single); stdcall;
begin
  DMScript.FProject.RenderTree.FShadowMap.FLightDepth := val;
end;
{ @end $6AC55C }

{ @routine $6AC580 DScriptGetShadowMapPolygonOffset }
procedure DScriptGetShadowMapPolygonOffset(var scale, bias: Single); stdcall;
begin
  scale := DMScript.FProject.RenderTree.FShadowMap.FPolygonOffsetScale;
  bias := DMScript.FProject.RenderTree.FShadowMap.FPolygonOffsetBias;
end;
{ @end $6AC580 }

{ @routine $6AC5C4 DScriptSetShadowMapPolygonOffset }
procedure DScriptSetShadowMapPolygonOffset(scale, bias: Single); stdcall;
begin
  DMScript.FProject.RenderTree.FShadowMap.FPolygonOffsetScale := scale;
  DMScript.FProject.RenderTree.FShadowMap.FPolygonOffsetBias := bias;
end;
{ @end $6AC5C4 }

{ @routine $6AC604 DScriptSetTimeSpeedFactor }
procedure DScriptSetTimeSpeedFactor(factor: Single); stdcall;
begin
  if factor > 0.0 then
    DMScript.FProject.GetEnvironment.DateTimeManager.SetSpeedFactor(factor);
end;
{ @end $6AC604 }

{ @routine $6AC638 DScriptGetTimeSpeedFactor }
function DScriptGetTimeSpeedFactor: Single; stdcall;
begin
  Result := DMScript.FProject.GetEnvironment.DateTimeManager.GetSpeedFactor;
end;
{ @end $6AC638 }

{ @routine $6AC65C DScriptGetPickPosition }
procedure DScriptGetPickPosition(var x: Single; var y: Single; var z: Single); stdcall;
begin
  x := DMScript.FProject.FMouseTerrainPosition[0];
  y := DMScript.FProject.FMouseTerrainPosition[2];
  z := -(DMScript.FProject.FMouseTerrainPosition[1]);
end;
{ @end $6AC65C }

{ @routine $6AC6A0 DScriptIsPositionInMapWorld }
function DScriptIsPositionInMapWorld(x: Single; y: Single; z: Single): Boolean; stdcall;
begin
  x := DMScript.FProject.GetTerrain.Width div 2 + x;
  z := DMScript.FProject.GetTerrain.Height div 2 + z;
  Result := (x >= 0) and (x <= DMScript.FProject.GetTerrain.Width) and
    (z >= 0) and (z <= DMScript.FProject.GetTerrain.Height);
end;
{ @end $6AC6A0 }

{ @routine $6AC754 DScriptGetCurrentTime }
function DScriptGetCurrentTime: Single; stdcall;
begin
  if DMScript.FProject <> nil then Result := DMScript.FProject.FCadencer.CurrentTime;
end;
{ @end $6AC754 }

{ @routine $6AC778 DScriptGetTotalTime }
function DScriptGetTotalTime: Single; stdcall;
begin
  if DMScript.FProject <> nil then
    if DMScript.FProject.FRecordManager.FGameMode = rgmReplay then
      Result := DMScript.FProject.FRecordManager.FPlaybackTime / ActiveManager.GetNormalSpeedFactor
    else
      Result := DMScript.FProject.FRecordManager.FRecordedTime / ActiveManager.GetNormalSpeedFactor;
end;
{ @end $6AC778 }

{ @routine $6AC7F4 DScriptGetGameTime }
function DScriptGetGameTime: Single; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := DMScript.FProject.FRecordManager.FRecordedTime / ActiveManager.GetNormalSpeedFactor;
end;
{ @end $6AC7F4 }

{ @routine $6AC830 DScriptSetGameTime }
procedure DScriptSetGameTime(val: Single); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.FRecordManager.FRecordedTime := val * ActiveManager.GetNormalSpeedFactor;
end;
{ @end $6AC830 }

{ @routine $6AC864 DScriptGetRealTime }
function DScriptGetRealTime: Single; stdcall;
begin
  Result := SysUtils.{$IFDEF FPC}Time{$ELSE}GetTime{$ENDIF};
end;
{ @end $6AC864 }

{ @routine $6AC874 DScriptGetSeasonType }
function DScriptGetSeasonType: Integer; stdcall;
begin
  if DMScript.FProject.FMap.FSeasonSet <> nil then
    Result := Ord(DMScript.FProject.FMap.FSeasonSet.DefaultIndex)
  else
    Result := 0;
end;
{ @end $6AC874 }

{ @routine $6AC89C DScriptSetSeasonType }
procedure DScriptSetSeasonType(index: Integer); stdcall;
var
  Season, Current: Byte;
begin
  if DMScript.FProject.FMap.FSeasonSet <> nil then
  begin
    Current := Ord(DMScript.FProject.FMap.FSeasonSet.DefaultIndex);
    Season := Byte(index);
    if Season = Current then Exit;
    DMScript.FProject.FMap.FSeasonSet.SetDefaultIndex(TXSeasonType(Season));
    DMScript.FProject.FMap.SetSeasonSet(DMScript.FProject.FMap.FSeasonSet);
  end;
end;
{ @end $6AC89C }

{ @routine $6AC904 DScriptPlayerSwitchToByHandle }
procedure DScriptPlayerSwitchToByHandle(plhandle: Integer; const state: AnsiString); stdcall;
var
  Player: TXPlayer;
begin
  Player := DMScript.GetPlayerByHandle(plhandle);
  if Player <> nil then
    Player.SwitchToState(state);
end;
{ @end $6AC904 }

{ @routine $6AC924 DScriptProjectLoadLodActor }
procedure DScriptProjectLoadLodActor(const lodactorname: AnsiString); stdcall;
var
  LODActorLibItem: TXLODActorLibItem;
begin
  LODActorLibItem := DMScript.FProject.Resources.FLODActorLibrary.GetLibItemsByName(lodactorname);
  if LODActorLibItem <> nil then
    LODActorLibItem.SetLODActorLoaded(True);
end;
{ @end $6AC924 }

{ @routine $6AC950 DScriptProjectLoadLodActorsAndMaterials }
procedure DScriptProjectLoadLodActorsAndMaterials(const race, base: AnsiString); stdcall;
var
  RaceItem: TXRace;
  Item: TXObjectItem;
  I, J: Integer;
  Material: TOSWLibMaterial;
begin
  RaceItem := DMScript.FProject.Races.GetRaceByName(race);
  if RaceItem <> nil then
  begin
    Item := RaceItem.FObjectCollection.FindObjectItemBaseName(base);
    if Item <> nil then
    begin
      Item.SetLODActorLoaded(True);
      if Item.GetProperties.FMaterial <> nil then
        for I := 0 to Item.GetProperties.FMaterial.GetMeshMaterialsCount - 1 do
          for J := 0 to Item.GetProperties.FMaterial.GetMeshMaterial(I).GetUseableMaterials.Count - 1 do
          begin
            Material := Item.GetLODActor.Material.MaterialLibrary.LibMaterialByName(
              Item.GetProperties.FMaterial.GetMeshMaterial(I).GetUseableMaterials[J]);
            if Material <> nil then Material.SetRequested(True);
          end;
    end;
  end;
end;
{ @end $6AC950 }

{ @routine $6ACA88 DScriptProjectLoadDecalMaterial }
procedure DScriptProjectLoadDecalMaterial(const libmat: AnsiString); stdcall;
var
  LibMaterial: TOSWLibMaterial;
begin
  LibMaterial := DMScript.FProject.Resources.Decals.MaterialLibraryInterface.GetMaterialLib(libmat);
  if LibMaterial <> nil then
    LibMaterial.SetRequested(True);
end;
{ @end $6ACA88 }

{ @routine $6ACAB4 DScriptProjectLoadPFXMaterial }
procedure DScriptProjectLoadPFXMaterial(const libmat: AnsiString); stdcall;
var
  I: Integer;
  Material: TOSWLibMaterial;
begin
  if libmat = '' then
  begin
    for I := 0 to DMScript.FProject.Resources.FPFXMaterialLibrary.GetCountMaterials - 1 do
      DMScript.FProject.Resources.FPFXMaterialLibrary.MaterialLibrary.Materials.GetItems(I).SetRequested(True);
  end
  else
  begin
    Material := DMScript.FProject.Resources.FPFXMaterialLibrary.GetMaterialLib(libmat);
    if Material <> nil then Material.SetRequested(True);
  end;
end;
{ @end $6ACAB4 }

{ @routine $6ACB34 DScriptSetCurrentScenarioName }
procedure DScriptSetCurrentScenarioName(const name: AnsiString); stdcall;
begin
  if DMScript.GetPlayers <> nil then
    DMScript.GetPlayers.FScenarios.SetCurrentScenarioName(name);
end;
{ @end $6ACB34 }

{ @routine $6ACB60 DScriptSetCurrentScenarioIndex }
procedure DScriptSetCurrentScenarioIndex(index: Integer); stdcall;
begin
  if DMScript.GetPlayers <> nil then
    DMScript.GetPlayers.FScenarios.SetCurrentScenarioIndex(index);
end;
{ @end $6ACB60 }

{ @routine $6ACB8C DScriptBeginPlayingCurrentScenario }
procedure DScriptBeginPlayingCurrentScenario; stdcall;
begin
  if (DMScript.GetPlayers <> nil) and (DMScript.GetPlayers.FScenarios.GetCurrentScenario <> nil) then
    DMScript.GetPlayers.FScenarios.GetCurrentScenario.BeginPlayingScenario;
end;
{ @end $6ACB8C }

{ @routine $6ACBC8 DScriptEndPlayingCurrentScenario }
procedure DScriptEndPlayingCurrentScenario; stdcall;
begin
  if (DMScript.GetPlayers <> nil) and (DMScript.GetPlayers.FScenarios.GetCurrentScenario <> nil) then
    DMScript.GetPlayers.FScenarios.GetCurrentScenario.EndPlayingScenario;
end;
{ @end $6ACBC8 }

{ @routine $6ACC04 DScriptPlayCurrentScenarioImmediately }
procedure DScriptPlayCurrentScenarioImmediately; stdcall;
begin
  DMScript.FIsPlayingCurrentScenarioImmediately := True;
  if (DMScript.GetPlayers <> nil) and (DMScript.GetPlayers.FScenarios.GetCurrentScenario <> nil) then
    DMScript.GetPlayers.FScenarios.GetCurrentScenario.PlayScenarioImmediately;
  DMScript.FIsPlayingCurrentScenarioImmediately := False;
end;
{ @end $6ACC04 }

{ @routine $6ACC54 DScriptIsPlayingCurrentScenarioImmediately }
function DScriptIsPlayingCurrentScenarioImmediately: Boolean; stdcall;
begin
  Result := DMScript.FIsPlayingCurrentScenarioImmediately;
end;
{ @end $6ACC54 }

{ @routine $6ACC60 DScriptDestroyEditManagerPickedObjects }
procedure DScriptDestroyEditManagerPickedObjects; stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  I: Integer;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  for I := DMScript.FProject.FEditManager.FPickedObjects.CountOfPickedObjects - 1 downto 0 do
    ScriptUnregisterObj(DMScript.FProject.FEditManager.FPickedObjects.GetPickedObject(I));
  {$ENDIF}{$ENDIF}
  DMScript.FProject.FEditManager.FPickedObjects.DestroyPickedObjects;
end;
{ @end $6ACC60 }

{ @routine $6ACC78 DScriptDestroyGameManagerPickedObjects }
procedure DScriptDestroyGameManagerPickedObjects; stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  I: Integer;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  for I := DMScript.FProject.FGameManager.FPickedObjects.CountOfPickedObjects - 1 downto 0 do
    ScriptUnregisterObj(DMScript.FProject.FGameManager.FPickedObjects.GetPickedObject(I));
  {$ENDIF}{$ENDIF}
  DMScript.FProject.FGameManager.FPickedObjects.DestroyPickedObjects;
end;
{ @end $6ACC78 }

{ @routine $6ACC90 DScriptSetProgressingPauseMode }
procedure DScriptSetProgressingPauseMode(value: Boolean); stdcall;
begin
  DMScript.FProject.SetProgressPauseMode(value);
end;
{ @end $6ACC90 }

{ @routine $6ACCA8 DScriptGetProgressingPauseMode }
function DScriptGetProgressingPauseMode: Boolean; stdcall;
begin
  Result := DMScript.FProject.GetProgressPauseMode;
end;
{ @end $6ACCA8 }

{ @routine $6ACCB8 DScriptSetProjectOptionAsInteger }
function DScriptSetProjectOptionAsInteger(const aoption: AnsiString; const avalue: Integer): Boolean; stdcall;
begin
  Result := DScriptSetProjectOptionAsString(aoption, IntToStr(avalue));
end;
{ @end $6ACCB8 }

{ @routine $6ACD0C DScriptSetProjectOptionAsBoolean }
function DScriptSetProjectOptionAsBoolean(const aoption: AnsiString; const avalue: Boolean): Boolean; stdcall;
begin
  Result := DScriptSetProjectOptionAsString(aoption, BoolToStr(avalue));
end;
{ @end $6ACD0C }

{ @routine $6ACD64 DScriptSetProjectOptionAsFloat }
function DScriptSetProjectOptionAsFloat(const aoption: AnsiString; const avalue: Single): Boolean; stdcall;
begin
  Result := DScriptSetProjectOptionAsString(aoption, FloatToStrDot(avalue));
end;
{ @end $6ACD64 }

{ @routine $6ACDC0 DScriptGetProjectOptionAsInteger }
function DScriptGetProjectOptionAsInteger(const aoption: AnsiString): Integer; stdcall;
begin
  Result := StrToIntDef(DScriptGetProjectOptionAsString(aoption), -1);
end;
{ @end $6ACDC0 }

{ @routine $6ACE14 DScriptGetProjectOptionAsBoolean }
function DScriptGetProjectOptionAsBoolean(const aoption: AnsiString): Boolean; stdcall;
begin
  Result := StrToBoolDef(DScriptGetProjectOptionAsString(aoption), False);
end;
{ @end $6ACE14 }

{ @routine $6ACE68 DScriptGetProjectOptionAsFloat }
function DScriptGetProjectOptionAsFloat(const aoption: AnsiString): Single; stdcall;
begin
  Result := OSWUtils.StrToFloatDef(DScriptGetProjectOptionAsString(aoption), -1);
end;
{ @end $6ACE68 }

{ @routine $6ACECC DScriptSetProjectOptionAsString }
function DScriptSetProjectOptionAsString(const aoption: AnsiString; const avalue: AnsiString): Boolean; stdcall;
var
  Detail: TDDSDetailLevels;
  Filtering: TOSWTextureFilteringQuality;
begin
  Result := False;
  if SameText(aoption, 'ShaderType') then
    DMScript.FProject.RenderTree.FShadowMap.LightShader.SetShaderLevel(StringToShaderType(avalue))
  else if SameText(aoption, 'HDRType') then
    DMScript.FProject.RenderTree.SetHDRType(StringToHDRType(avalue))
  else if SameText(aoption, 'DOFEnable') then
    DMScript.FProject.RenderTree.FDOFEnable := StrToBoolDef(avalue, True)
  else if SameText(aoption, 'SSAOEnable') then
    DMScript.FProject.RenderTree.FSSAOEnable := StrToBoolDef(avalue, True)
  else if SameText(aoption, 'FXAAEnable') then
    DMScript.FProject.RenderTree.FFXAAEnable := StrToBoolDef(avalue, True)
  else if SameText(aoption, 'AntiAliasing') then
    DMScript.FProject.SetAntiAliasing(TOSWAntiAliasing(GetEnumByName(cTOSWAntiAliasing, avalue, Ord(DMScript.FProject.GetAntiAliasing))))
  else if SameText(aoption, 'VSyncMode') then
    DMScript.FProject.FViewer.SetVSyncMode(TVSyncMode(GetEnumByName(cTVSyncMode, avalue, Ord(DMScript.FProject.FViewer.GetVSyncMode))))
  else if SameText(aoption, 'WaterReflection') then
  begin
    DMScript.FProject.FMap.WaterManager.SetReflectionMode(TXWaterReflectionMode(GetEnumByName(cTXWaterReflectionMode, avalue, Ord(DMScript.FProject.FMap.WaterManager.Quality))));
    DMScript.FProject.RenderTree.FTerrain.FHeightField.ChangedFlag := True;
  end
  else if SameText(aoption, 'TextureFilteringQuality') then
  begin
    Filtering := TOSWTextureFilteringQuality(GetEnumByName(cTOSWTextureFilteringQuality, avalue, Ord(DMScript.FProject.FViewer.GetTextureFilteringQuality)));
    if DMScript.FProject.FViewer.GetTextureFilteringQuality <> Filtering then
    begin
      DMScript.FProject.FViewer.SetTextureFilteringQuality(Filtering);
      DMScript.FProject.Resources.UnloadTextures(True);
    end;
  end
  else if SameText(aoption, 'DDSDetailLevel') then
  begin
    Detail := TDDSDetailLevels(StrToIntDef(avalue, Ord(GetDDSDetailLevel)));
    if GetDDSDetailLevel <> Detail then
    begin
      SetDDSDetailLevel(Detail);
      DMScript.FProject.Resources.UnloadTextures(True);
    end;
  end
  else if SameText(aoption, 'ShadowMapEnabled') then
    DMScript.FProject.RenderTree.SetShadowEnable(StrToBoolDef(avalue, True))
  else if SameText(aoption, 'ShadowMap') then
  begin
    DMScript.FProject.RenderTree.FShadowMap.SetDepthTextureWidth(StrToIntDef(avalue, 1024));
    DMScript.FProject.RenderTree.FShadowMap.SetDepthTextureHeight(StrToIntDef(avalue, 1024));
  end
  else if SameText(aoption, 'HorizonRenderEnabled') then
  begin
    DMScript.FProject.RenderTree.FHorizon.FEnabled := StrToBoolDef(avalue, True);
    if DMScript.FProject.RenderTree.FHorizon.FEnabled then
      DMScript.FProject.RenderTree.FHorizon.UpdateHorizonTexture;
  end
  else if SameText(aoption, 'TerrainBordersEnabled') then
    DMScript.FProject.RenderTree.FTerrainBorders.SetEnabled(StrToBoolDef(avalue, True))
  else if SameText(aoption, 'TerrainBordersVisible') then
    DMScript.FProject.RenderTree.FTerrainBorders.SetVisible(StrToBoolDef(avalue, True))
  else if SameText(aoption, 'PFX') then
    DMScript.FProject.Resources.FParticleFX.Enabled := StrToBoolDef(avalue, True)
  else if SameText(aoption, 'CoverEnabled') then
    DMScript.FProject.RenderTree.FTerrain.FHeightField.FCoverEnabled := StrToBoolDef(avalue, True)
  else if SameText(aoption, 'CoverPPLEnabled') then
    DMScript.FProject.RenderTree.FTerrain.FHeightField.FCoverPPLEnabled := StrToBoolDef(avalue, True)
  else if SameText(aoption, 'SelfShadowingTerrain') then
    DMScript.FProject.RenderTree.FTerrain.FHeightField.FSelfShadowing := StrToBoolDef(avalue, False)
  else if SameText(aoption, 'svgMusic') then
  begin
    if DMScript.FProject.FSoundManager.GetActiveManager <> nil then
      DMScript.FProject.FSoundManager.GetActiveManager.SetMusicVolume(OSWUtils.StrToFloatDef(avalue, 0));
  end
  else if SameText(aoption, 'svgAmbient') then
  begin
    if DMScript.FProject.FSoundManager.GetActiveManager <> nil then
      DMScript.FProject.FSoundManager.GetActiveManager.SetAmbientVolume(OSWUtils.StrToFloatDef(avalue, 0));
  end
  else if SameText(aoption, 'svgSFX') then
  begin
    if DMScript.FProject.FSoundManager.GetActiveManager <> nil then
      DMScript.FProject.FSoundManager.GetActiveManager.SetSFXVolume(OSWUtils.StrToFloatDef(avalue, 0));
  end
  else if SameText(aoption, 'svgVoice') then
  begin
    if DMScript.FProject.FSoundManager.GetActiveManager <> nil then
      DMScript.FProject.FSoundManager.GetActiveManager.SetVoiceVolume(OSWUtils.StrToFloatDef(avalue, 0));
  end
  else if SameText(aoption, 'svgInterface') then
  begin
    if DMScript.FProject.FSoundManager.GetActiveManager <> nil then
      DMScript.FProject.FSoundManager.GetActiveManager.SetInterfaceVolume(OSWUtils.StrToFloatDef(avalue, 0));
  end
  else if SameText(aoption, 'Sound.Master') then
  begin
    if DMScript.FProject.FSoundManager.GetActiveManager <> nil then
      DMScript.FProject.FSoundManager.GetActiveManager.SetMasterVolume(OSWUtils.StrToFloatDef(avalue, 0));
  end
  else if SameText(aoption, 'qual.tiles') then
  begin
    Result := not SameText(DMScript.FProject.Resources.FTileBlocksLibMatFileName, avalue);
    DMScript.FProject.Resources.SetTileBlocksLibMatFileName(avalue);
  end
  else if SameText(aoption, 'qual.declas') then
  begin
    Result := not SameText(DMScript.FProject.Resources.FDecalCollectionMaterialFileName, avalue);
    DMScript.FProject.Resources.SetDecalCollectionMaterialFileName(avalue);
  end
  else if SameText(aoption, 'qual.materials') then
  begin
    Result := not SameText(DMScript.FProject.Resources.FMaterialLibraryInterfaceCollectionFileName, avalue);
    DMScript.FProject.Resources.SetMaterialLibraryInterfaceCollectionFileName(avalue);
  end
  else if SameText(aoption, 'qual.geometry') then
  begin
    Result := not SameText(DMScript.FProject.Resources.FLODActorLibraryFileName, avalue);
    DMScript.FProject.Resources.SetLODActorLibraryFileName(avalue);
  end
  else if SameText(aoption, 'qual.grass') then
  begin
    Result := not SameText(DMScript.FProject.Resources.FCoverManagerFileName, avalue);
    DMScript.FProject.Resources.SetCoverManagerFileName(avalue);
  end
  else if SameText(aoption, 'UseMultithreadedMode') then
    DMScript.FProject.SetUseMultithreadedMode(StrToBoolDef(avalue, True));
end;
{ @end $6ACECC }

{ @routine $6ADA80 DScriptGetProjectOptionAsString }
function DScriptGetProjectOptionAsString(const aoption: AnsiString): AnsiString; stdcall;
begin
  Result := '';
  if SameText(aoption, 'ShaderType') then
    Result := ShaderTypeToString(DMScript.FProject.RenderTree.FShadowMap.LightShader.FShaderType)
  else if SameText(aoption, 'HorizonRenderEnabled') then
    Result := BoolToStr(DMScript.FProject.RenderTree.FHorizon.FEnabled, False)
  else if SameText(aoption, 'TerrainBordersEnabled') then
    Result := BoolToStr(DMScript.FProject.RenderTree.FTerrainBorders.Enabled, False)
  else if SameText(aoption, 'TerrainBordersVisible') then
    Result := BoolToStr(DMScript.FProject.RenderTree.FTerrainBorders.FVisible, False)
  else if SameText(aoption, 'HDRType') then
    Result := HDRTypeToString(DMScript.FProject.RenderTree.FHDRType)
  else if SameText(aoption, 'DOFEnable') then
    Result := BoolToStr(DMScript.FProject.RenderTree.FDOFEnable, False)
  else if SameText(aoption, 'SSAOEnable') then
    Result := BoolToStr(DMScript.FProject.RenderTree.FSSAOEnable, False)
  else if SameText(aoption, 'FXAAEnable') then
    Result := BoolToStr(DMScript.FProject.RenderTree.FFXAAEnable, False)
  else if SameText(aoption, 'AntiAliasing') then
    Result := cTOSWAntiAliasing[DMScript.FProject.GetAntiAliasing]
  else if SameText(aoption, 'VSyncMode') then
    Result := cTVSyncMode[DMScript.FProject.FViewer.GetVSyncMode]
  else if SameText(aoption, 'WaterReflection') then
    Result := cTXWaterReflectionMode[DMScript.FProject.FMap.WaterManager.Quality]
  else if SameText(aoption, 'TextureFilteringQuality') then
    Result := cTOSWTextureFilteringQuality[Ord(DMScript.FProject.FViewer.GetTextureFilteringQuality)]
  else if SameText(aoption, 'DDSDetailLevel') then
    Result := IntToStr(Ord(GetDDSDetailLevel))
  else if SameText(aoption, 'ShadowMapEnabled') then
    Result := BoolToStr(DMScript.FProject.RenderTree.FShadowEnabled, False)
  else if SameText(aoption, 'ShadowMap') then
    Result := IntToStr(DMScript.FProject.RenderTree.FShadowMap.FViewportWidth)
  else if SameText(aoption, 'PFX') then
    Result := BoolToStr(DMScript.FProject.Resources.FParticleFX.Enabled, False)
  else if SameText(aoption, 'CoverEnabled') then
    Result := BoolToStr(DMScript.FProject.RenderTree.FTerrain.FHeightField.FCoverEnabled, False)
  else if SameText(aoption, 'CoverPPLEnabled') then
    Result := BoolToStr(DMScript.FProject.RenderTree.FTerrain.FHeightField.FCoverPPLEnabled, False)
  else if SameText(aoption, 'SelfShadowingTerrain') then
    Result := BoolToStr(DMScript.FProject.RenderTree.FTerrain.FHeightField.FSelfShadowing, False)
  else if SameText(aoption, 'svgMusic') then
  begin
    if DMScript.FProject.FSoundManager.GetActiveManager <> nil then
      Result := FloatToStrDot(DMScript.FProject.FSoundManager.GetActiveManager.GetMusicVolume);
  end
  else if SameText(aoption, 'svgAmbient') then
  begin
    if DMScript.FProject.FSoundManager.GetActiveManager <> nil then
      Result := FloatToStrDot(DMScript.FProject.FSoundManager.GetActiveManager.GetAmbientVolume);
  end
  else if SameText(aoption, 'svgSFX') then
  begin
    if DMScript.FProject.FSoundManager.GetActiveManager <> nil then
      Result := FloatToStrDot(DMScript.FProject.FSoundManager.GetActiveManager.GetSFXVolume);
  end
  else if SameText(aoption, 'svgVoice') then
  begin
    if DMScript.FProject.FSoundManager.GetActiveManager <> nil then
      Result := FloatToStrDot(DMScript.FProject.FSoundManager.GetActiveManager.GetVoiceVolume);
  end
  else if SameText(aoption, 'svgInterface') then
  begin
    if DMScript.FProject.FSoundManager.GetActiveManager <> nil then
      Result := FloatToStrDot(DMScript.FProject.FSoundManager.GetActiveManager.GetInterfaceVolume);
  end
  else if SameText(aoption, 'Sound.Master') then
  begin
    if DMScript.FProject.FSoundManager.GetActiveManager <> nil then
      Result := FloatToStrDot(DMScript.FProject.FSoundManager.GetActiveManager.FMasterVolume);
  end
  else if SameText(aoption, 'qual.tiles') then
    Result := DMScript.FProject.Resources.FTileBlocksLibMatFileName
  else if SameText(aoption, 'qual.declas') then
    Result := DMScript.FProject.Resources.FDecalCollectionMaterialFileName
  else if SameText(aoption, 'qual.materials') then
    Result := DMScript.FProject.Resources.FMaterialLibraryInterfaceCollectionFileName
  else if SameText(aoption, 'qual.geometry') then
    Result := DMScript.FProject.Resources.FLODActorLibraryFileName
  else if SameText(aoption, 'qual.grass') then
    Result := DMScript.FProject.Resources.FCoverManagerFileName
  else if SameText(aoption, 'UseMultithreadedMode') then
    Result := BoolToStr(DMScript.FProject.FUseMultithreadedMode, False);
end;
{ @end $6ADA80 }

{ @routine $6AE450 DScriptProjectSaveOptions }
procedure DScriptProjectSaveOptions; stdcall;
begin
  DMScript.FProject.SaveResource;
end;
{ @end $6AE450 }

{ @routine $6AE460 DScriptGameManagerCancelBrush }
procedure DScriptGameManagerCancelBrush; stdcall;
begin
  if DScriptGameManagerIsBrushMode then DMScript.FProject.FGameManager.GetStretchBrush.Hide(True);
  DMScript.FProject.FGameManager.CancelBrush(True);
end;
{ @end $6AE460 }

{ @routine $6AE494 DScriptGameManagerIsStretchBrushMode }
function DScriptGameManagerIsStretchBrushMode: Boolean; stdcall;
begin
  Result := DMScript.FProject.FGameManager.IsGameEventExists(getStretch) and DMScript.FProject.FGameManager.IsStretchBrushMode;
end;
{ @end $6AE494 }

{ @routine $6AE4C4 DScriptGameManagerIsBrushMode }
function DScriptGameManagerIsBrushMode: Boolean; stdcall;
begin
  Result := DMScript.FProject.FGameManager.IsGameEventExists(getStretch) or
    DMScript.FProject.FGameManager.IsGameEventExists(getArrow);
end;
{ @end $6AE4C4 }

{ @routine $6AE4F8 DScriptGameManagerStartBrush }
procedure DScriptGameManagerStartBrush; stdcall;
begin
  DMScript.FProject.FGameManager.SetUseTargetBrush(False);
  DMScript.FProject.FGameManager.StartBrush;
end;
{ @end $6AE4F8 }

{ @routine $6AE51C DScriptSetGameManagerStretchTargetMode }
procedure DScriptSetGameManagerStretchTargetMode(btargetmode: Boolean); stdcall;
begin
  DMScript.FProject.FGameManager.SetUseTargetBrush(btargetmode);
end;
{ @end $6AE51C }

{ @routine $6AE538 DScriptGameManagerStartSelection }
procedure DScriptGameManagerStartSelection(const smode: AnsiString); stdcall;
begin
  DMScript.FProject.FGameManager.StartSelection(StringToPickingMode(smode));
end;
{ @end $6AE538 }

{ @routine $6AE55C DScriptGameManagerCancelSelection }
procedure DScriptGameManagerCancelSelection; stdcall;
begin
  DMScript.FProject.FGameManager.CancelSelection(True);
end;
{ @end $6AE55C }

{ @routine $6AE570 DScriptGameManagerIsSelectionMode }
function DScriptGameManagerIsSelectionMode: Boolean; stdcall;
begin
  Result := DMScript.FProject.FGameManager.IsGameEventExists(getPick);
end;
{ @end $6AE570 }

{ @routine $6AE584 DScriptGameManagerBeginSelection }
procedure DScriptGameManagerBeginSelection; stdcall;
begin
  DMScript.FProject.FGameManager.BeginSelection;
end;
{ @end $6AE584 }

{ @routine $6AE598 DScriptGameManagerEndSelection }
procedure DScriptGameManagerEndSelection; stdcall;
begin
  DMScript.FProject.FGameManager.EndSelection;
end;
{ @end $6AE598 }

{ @routine $6AE5AC DScriptGetGameManagerPickingMode }
function DScriptGetGameManagerPickingMode: AnsiString; stdcall;
begin
  Result := PickingModeToString(DMScript.FProject.FGameManager.PickingMode);
end;
{ @end $6AE5AC }

{ @routine $6AE5CC DScriptGetGameManagerRestrictSelection }
function DScriptGetGameManagerRestrictSelection: Boolean; stdcall;
begin
  Result := DMScript.FProject.FGameManager.FRestrictSelection;
end;
{ @end $6AE5CC }

{ @routine $6AE5E0 DScriptSetGameManagerRestrictSelection }
procedure DScriptSetGameManagerRestrictSelection(value: Boolean); stdcall;
begin
  DMScript.FProject.FGameManager.FRestrictSelection := value;
end;
{ @end $6AE5E0 }

{ @routine $6AE5FC DScriptGetGameManagerSelectionUseStep }
function DScriptGetGameManagerSelectionUseStep: Boolean; stdcall;
begin
  Result := DMScript.FProject.RenderTree.FSelectionBrush.FSelectionUseStep;
end;
{ @end $6AE5FC }

{ @routine $6AE618 DScriptSetGameManagerSelectionUseStep }
procedure DScriptSetGameManagerSelectionUseStep(value: Boolean); stdcall;
begin
  DMScript.FProject.RenderTree.FSelectionBrush.FSelectionUseStep := value;
end;
{ @end $6AE618 }

{ @routine $6AE63C DScriptGetLocaleTableFileName }
function DScriptGetLocaleTableFileName: AnsiString; stdcall;
begin
  Result := DMScript.FProject.Resources.GetLocaleTableFileName;
end;
{ @end $6AE63C }

{ @routine $6AE658 DScriptSetLocaleTableFileName }
procedure DScriptSetLocaleTableFileName(const val: AnsiString); stdcall;
begin
  DMScript.FProject.Resources.SetLocaleTableFileName(val);
end;
{ @end $6AE658 }

{ @routine $6AE674 DScriptGetLocaleTableListFileName }
function DScriptGetLocaleTableListFileName: AnsiString; stdcall;
begin
  Result := DMScript.FProject.Resources.GetLocaleTableListFileName;
end;
{ @end $6AE674 }

{ @routine $6AE690 DScriptSetLocaleTableListFileName }
procedure DScriptSetLocaleTableListFileName(const val: AnsiString); stdcall;
begin
  DMScript.FProject.Resources.SetLocaleTableListFileName(val);
end;
{ @end $6AE690 }

{ @routine $6AE6AC DScriptGetLocaleTableItem }
function DScriptGetLocaleTableItem(const skey: AnsiString): AnsiString; stdcall;
begin
  Result := DMScript.FProject.Resources.FLocaleTable.GetValueByKey(skey);
end;
{ @end $6AE6AC }

{ @routine $6AE6D0 DScriptGetLocaleTableListItemByIndex }
function DScriptGetLocaleTableListItemByIndex(const ind: Integer; const skey: AnsiString): AnsiString; stdcall;
begin
  Result := TXLocaleTableList(DMScript.FProject.Resources.FLocaleTableList).GetValues(ind, skey, TXLocaleTableList(DMScript.FProject.Resources.FLocaleTableList).FExpandIncludes);
end;
{ @end $6AE6D0 }

{ @routine $6AE70C DScriptGetLocaleTableListItemByID }
function DScriptGetLocaleTableListItemByID(const sid, skey: AnsiString): AnsiString; stdcall;
begin
  Result := TXLocaleTableList(DMScript.FProject.Resources.FLocaleTableList).GetValues(sid, skey, TXLocaleTableList(DMScript.FProject.Resources.FLocaleTableList).FExpandIncludes);
end;
{ @end $6AE70C }

{ @routine $6AE748 DScriptGetLocaleTableListUseTags }
function DScriptGetLocaleTableListUseTags: Boolean; stdcall;
begin
  Result := TXLocaleTableList(DMScript.FProject.Resources.FLocaleTableList).FExpandIncludes;
end;
{ @end $6AE748 }

{ @routine $6AE760 DScriptSetLocaleTableListUseTags }
procedure DScriptSetLocaleTableListUseTags(const val: Boolean); stdcall;
begin
  TXLocaleTableList(DMScript.FProject.Resources.FLocaleTableList).FExpandIncludes := val;
end;
{ @end $6AE760 }

{ @routine $6AE780 DScriptCountLocaleTableList }
function DScriptCountLocaleTableList: Integer; stdcall;
begin
  Result := TXLocaleTableList(DMScript.FProject.Resources.FLocaleTableList).Count;
end;
{ @end $6AE780 }

{ @routine $6AE798 DScriptAddLocaleTableList }
function DScriptAddLocaleTableList(const id: AnsiString; const filename: AnsiString): Integer; stdcall;
var
  TableIndex: Integer;
begin
  TableIndex := TXLocaleTableList(DMScript.FProject.Resources.FLocaleTableList).Count;
  TXLocaleTableList(DMScript.FProject.Resources.FLocaleTableList).Add(id, filename);
  Result := TableIndex;
end;
{ @end $6AE798 }

{ @routine $6AE7D8 DScriptDeleteLocaleTableList }
procedure DScriptDeleteLocaleTableList(const ind: Integer); stdcall;
begin
  if (ind >= 0) and (ind < TXLocaleTableList(DMScript.FProject.Resources.FLocaleTableList).Count) then
    TXLocaleTableList(DMScript.FProject.Resources.FLocaleTableList).Delete(ind);
end;
{ @end $6AE7D8 }

{ @routine $6AE81C DScriptIndexOfLocaleTableList }
function DScriptIndexOfLocaleTableList(const id: AnsiString): Integer; stdcall;
begin
  Result := TXLocaleTableList(DMScript.FProject.Resources.FLocaleTableList).IndexOf(id);
end;
{ @end $6AE81C }

{ @routine $6AE83C DScriptIndexOfLocaleTableListByFile }
function DScriptIndexOfLocaleTableListByFile(const filename: AnsiString): Integer; stdcall;
begin
  Result := TXLocaleTableList(DMScript.FProject.Resources.FLocaleTableList).IndexOfFile(filename);
end;
{ @end $6AE83C }

{ @routine $6AE85C DScriptSaveLocaleTableList }
procedure DScriptSaveLocaleTableList(const ind: Integer; const filename: AnsiString); stdcall;
var
  Path: AnsiString;
begin
  if (ind >= 0) and (ind < TXLocaleTableList(DMScript.FProject.Resources.FLocaleTableList).Count) then
  begin
    if filename = '' then Path := TXLocaleTableList(DMScript.FProject.Resources.FLocaleTableList).Get(ind).FileName
    else Path := filename;
    if Path <> '' then
      if SameText(ExtFromFileName(Path), 'txt') then TXLocaleTableList(DMScript.FProject.Resources.FLocaleTableList).Get(ind).SaveToTXTFile(Path)
      else if SameText(ExtFromFileName(Path), 'csv') then TXLocaleTableList(DMScript.FProject.Resources.FLocaleTableList).Get(ind).SaveToCSVFile(Path, True)
      else TXLocaleTableList(DMScript.FProject.Resources.FLocaleTableList).Get(ind).SaveToFile(Path);
  end;
end;
{ @end $6AE85C }

{ @routine $6AE9BC DScriptGetCurrentGameMapType }
function DScriptGetCurrentGameMapType: Integer; stdcall;
begin
  Result := Ord(DMScript.FProject.FCurrentGameMapType);
end;
{ @end $6AE9BC }

{ @routine $6AE9CC DScriptSetCurrentGameMapType }
procedure DScriptSetCurrentGameMapType(const val: Integer); stdcall;
begin
  DMScript.FProject.FCurrentGameMapType := TXGameMapType(val);
end;
{ @end $6AE9CC }

{ @routine $6AE9E4 DScriptImportSnapShotToCurrentMap }
procedure DScriptImportSnapShotToCurrentMap(const sfile: AnsiString); stdcall;
begin
  try
    if FileStreamExists(sfile) then DMScript.FProject.FMapSnapshot.LoadFromFile(sfile);
  except
  end;
end;
{ @end $6AE9E4 }

{ @routine $6AEA38 DScriptExprotSnapShotFromCurrentMap }
procedure DScriptExprotSnapShotFromCurrentMap(const sfile: AnsiString); stdcall;
begin
  try
    CreateDirectories(ExtractFilePath(sfile));
    DMScript.FProject.FMapSnapshot.SaveToFile(sfile);
  except
  end;
end;
{ @end $6AEA38 }

{ @routine $6AEAC0 DScriptGetAvailableResolutionsToActiveParser }
function DScriptGetAvailableResolutionsToActiveParser(awide: Boolean; aminwidth, aminheight: Integer): Boolean; stdcall;
var
  I: Integer;
  IsWide: Boolean;
  Node: TOSWParserStruct;
  {$IFNDEF LINUX}
  DefaultIdx, DesktopFreq, BestDefaultFreq: Integer;
  {$ENDIF}
begin
  Result := False;
  if DMScript.FActiveParser <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterProjectParserChildren(DMScript.FActiveParser);
    {$ENDIF}{$ENDIF}
    DMScript.FActiveParser.Clear;
    ReadVideoModes;
    {$IFNDEF LINUX}
    DesktopFreq := OSWGetCurrentRefreshRate;
    DefaultIdx := -1;
    BestDefaultFreq := -1;
    for I := 1 to vNumberVideoModes - 1 do
    begin
      if (vVideoModes[I].ColorDepth <> 32) or (vVideoModes[I].Width < aminwidth) or
        (vVideoModes[I].Height < aminheight) or (vVideoModes[I].Height = 0) then Continue;
      IsWide := (vVideoModes[I].Width / vVideoModes[I].Height) >= 1.55;
      if awide <> IsWide then Continue;
      if (Screen.Width = vVideoModes[I].Width) and (Screen.Height = vVideoModes[I].Height) then
      begin
        if (DesktopFreq > 0) and (Integer(vVideoModes[I].MaxFrequency) = DesktopFreq) then
        begin
          DefaultIdx := I;
          Break;
        end;
        if Integer(vVideoModes[I].MaxFrequency) > BestDefaultFreq then
        begin
          BestDefaultFreq := vVideoModes[I].MaxFrequency;
          DefaultIdx := I;
        end;
      end;
    end;
    {$ENDIF}
    for I := {$IFDEF LINUX}0{$ELSE}1{$ENDIF} to vNumberVideoModes - 1 do
    begin
      {$IFDEF LINUX}
      if vVideoModes[I] = nil then Continue;
      if (vVideoModes[I]^.hdisplay < aminwidth) or (vVideoModes[I]^.vdisplay < aminheight) or
        (vVideoModes[I]^.vdisplay = 0) then Continue;
      IsWide := (vVideoModes[I]^.hdisplay / vVideoModes[I]^.vdisplay) >= 1.55;
      if awide <> IsWide then Continue;
      {$ELSE}
      if (vVideoModes[I].ColorDepth <> 32) or (vVideoModes[I].Width < aminwidth) or
        (vVideoModes[I].Height < aminheight) or (vVideoModes[I].Height = 0) then Continue;
      IsWide := (vVideoModes[I].Width / vVideoModes[I].Height) >= 1.55;
      if awide <> IsWide then Continue;
      {$ENDIF}
      Node := DMScript.FActiveParser.AddChild('*');
      Node.WriteAsInteger('index', I);
      {$IFDEF LINUX}
      Node.WriteAsInteger('Width', vVideoModes[I]^.hdisplay);
      Node.WriteAsInteger('Height', vVideoModes[I]^.vdisplay);
      if (vVideoModes[I]^.hdisplay = Screen.Width) and (vVideoModes[I]^.vdisplay = Screen.Height) then
        Node.WriteAsBoolean('Default', True);
      {$ELSE}
      Node.WriteAsInteger('Width', vVideoModes[I].Width);
      Node.WriteAsInteger('Height', vVideoModes[I].Height);
      Node.WriteAsInteger('ColorDepth', vVideoModes[I].ColorDepth);
      Node.WriteAsInteger('MaxFrequency', vVideoModes[I].MaxFrequency);
      Node.WriteAsString('Description', vVideoModes[I].Description);
      if I = DefaultIdx then
        Node.WriteAsBoolean('Default', True);
      {$ENDIF}
    end;
    Result := True;
  end;
end;
{ @end $6AEAC0 }

{ @routine $6AEDC4 DScriptSetFullScreenMode }
procedure DScriptSetFullScreenMode(const amode: Integer); stdcall;
begin
  {$IFNDEF LINUX}
  {$IFNDEF EDITOR}
  DMScript.FProject.FViewer.FFullScreenViewer.SetScreenMode(amode);
  {$ENDIF}
  {$ENDIF}
end;
{ @end $6AEDC4 }

{ @routine $6AEDE4 DScriptGetCurrentResolutionMode }
function DScriptGetCurrentResolutionMode: Integer; stdcall;
begin
  {$IFDEF EDITOR}
  Result := 0;
  {$ELSE}
  Result := DMScript.FProject.FViewer.FFullScreenViewer.FVideoModeIndex;
  {$ENDIF}
end;
{ @end $6AEDE4 }

{ @routine $6AEDFC DScriptSetDisplayMode }
procedure DScriptSetDisplayMode(const mode: AnsiString); stdcall;
var
  DisplayMode: TXDisplayMode;
begin
  DisplayMode := TXDisplayMode(GetEnumByName(cTXDisplayMode, mode, Ord(DMScript.FProject.Resources.FDisplayMode)));
  DMScript.FProject.SwitchToDisplayMode(DisplayMode);
end;
{ @end $6AEDFC }

{ @routine $6AEE3C DScriptGetDisplayMode }
function DScriptGetDisplayMode: AnsiString; stdcall;
begin
  Result := cTXDisplayMode[DMScript.FProject.Resources.FDisplayMode];
end;
{ @end $6AEE3C }

{ @routine $6AEE68 DScriptCleanRecordManager }
procedure DScriptCleanRecordManager; stdcall;
begin
  DMScript.FProject.FRecordManager.Initialize;
end;
{ @end $6AEE68 }

{ @routine $6AEE7C DScriptClearRecordManager }
procedure DScriptClearRecordManager; stdcall;
begin
  DMScript.FProject.FRecordManager.FRecordPackages.Clean;
end;
{ @end $6AEE7C }

{ @routine $6AEE94 DScriptEnvironmentLoadLensFlareFromFile }
procedure DScriptEnvironmentLoadLensFlareFromFile(const afile: AnsiString); stdcall;
begin
  DMScript.FProject.GetEnvironment.LFLoadFromFile(afile);
end;
{ @end $6AEE94 }

{ @routine $6AEEB0 DScriptEnvironmentSetSkyDomeMaterial }
procedure DScriptEnvironmentSetSkyDomeMaterial(const amatname: AnsiString); stdcall;
begin
  DMScript.FProject.GetEnvironment.Sky.Material.SetLibMaterialName(amatname);
end;
{ @end $6AEEB0 }

{ @routine $6AEED8 DScriptEnvironmentGetSkyDomeMaterial }
function DScriptEnvironmentGetSkyDomeMaterial: AnsiString; stdcall;
begin
  Result := DMScript.FProject.GetEnvironment.Sky.Material.LibMaterialName;
end;
{ @end $6AEED8 }

{ @routine $6AEF04 DScriptEnvironmentSetFogDensity }
procedure DScriptEnvironmentSetFogDensity(avalue: Single); stdcall;
begin
  DMScript.FProject.GetEnvironment.CloudsBlock.FogDensity := avalue;
end;
{ @end $6AEF04 }

{ @routine $6AEF28 DScriptGetCurrentAIRegionHandle }
function DScriptGetCurrentAIRegionHandle: Integer; stdcall;
begin
  if DMScript.GetAIRegionManager.FCurrentRegion <> nil then
    Result := ProjectObjToScriptHandle(DMScript.GetAIRegionManager.FCurrentRegion)
  else
    Result := 0;
end;
{ @end $6AEF28 }

{ @routine $6AEF4C DScriptSetAIRegionNameByHandle }
procedure DScriptSetAIRegionNameByHandle(const reghnd: Integer; name: AnsiString); stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    AIRegion.FName := name;
end;
{ @end $6AEF4C }

{ @routine $6AEFA8 DScriptGetAIRegionNameByHandle }
function DScriptGetAIRegionNameByHandle(const reghnd: Integer): AnsiString; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Result := AIRegion.FName
  else
    Result := '';
end;
{ @end $6AEFA8 }

{ @routine $6AEFDC DScriptGetAIRegionHandleByName }
function DScriptGetAIRegionHandleByName(const name: AnsiString): Integer; stdcall;
begin
  Result := ProjectObjToScriptHandle(DMScript.GetAIRegionManager.FRegions.FindName(name));
end;
{ @end $6AEFDC }

{ @routine $6AEFF8 DScriptGetAIRegionHandleByIndex }
function DScriptGetAIRegionHandleByIndex(const index: Integer): Integer; stdcall;
begin
  Result := ProjectObjToScriptHandle(DMScript.GetAIRegionManager.FRegions.GetItems(index));
end;
{ @end $6AEFF8 }

{ @routine $6AF014 DScriptGetAIRegionIndexByHandle }
function DScriptGetAIRegionIndexByHandle(const reghnd: Integer): Integer; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Result := AIRegion.Index
  else
    Result := -1;
end;
{ @end $6AF014 }

{ @routine $6AF038 DScriptCreateAIRegion }
function DScriptCreateAIRegion(const name: AnsiString): Integer; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionManager.FRegions.Add;
  AIRegion.FName := name;
  Result := ProjectObjToScriptHandle(AIRegion);
end;
{ @end $6AF038 }

{ @routine $6AF064 DScriptGetAIRegionEnabledByHandle }
function DScriptGetAIRegionEnabledByHandle(const reghnd: Integer): Boolean; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Result := AIRegion.FEnabled
  else
    Result := False;
end;
{ @end $6AF064 }

{ @routine $6AF084 DScriptSetAIRegionEnabledByHandle }
procedure DScriptSetAIRegionEnabledByHandle(const reghnd: Integer; enabled: Boolean); stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    AIRegion.FEnabled := enabled;
end;
{ @end $6AF084 }

{ @routine $6AF0A4 DScriptGetAIRegionCountOfGroupsByHandle }
function DScriptGetAIRegionCountOfGroupsByHandle(const reghnd: Integer): Integer; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Result := AIRegion.CountGroups
  else
    Result := 0;
end;
{ @end $6AF0A4 }

{ @routine $6AF0C8 DScriptGetAIRegionGRHandleByGroupIndexByHandle }
function DScriptGetAIRegionGRHandleByGroupIndexByHandle(const reghnd: Integer; groupindex: Integer): Integer; stdcall;
var
  AIRegion: TXAIRegion;
  Group: TXGroup;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Group := AIRegion.GetGroup(groupindex)
  else
    Group := nil;
  if Group <> nil then
    Result := GetScriptHandleByGroup(Group)
  else
    Result := 0;
end;
{ @end $6AF0C8 }

{ @routine $6AF0FC DScriptGetAIRegionCountOfGameObjectsByHandle }
function DScriptGetAIRegionCountOfGameObjectsByHandle(const reghnd: Integer): Integer; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Result := AIRegion.CountObjects
  else
    Result := 0;
end;
{ @end $6AF0FC }

{ @routine $6AF120 DScriptGetAIRegionGOHandleByGOIndexByHandle }
function DScriptGetAIRegionGOHandleByGOIndexByHandle(const reghnd, index: Integer): Integer; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Result := ProjectObjToScriptHandle(AIRegion.GetObject(index))
  else
    Result := 0;
end;
{ @end $6AF120 }

{ @routine $6AF14C DScriptAIRegionDoScanObjectsByHandle }
function DScriptAIRegionDoScanObjectsByHandle(const reghnd: Integer): Integer; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
  begin
    AIRegion.DoScanObjects(True, False);
    Result := AIRegion.CountObjects;
  end
  else
    Result := 0;
end;
{ @end $6AF14C }

{ @routine $6AF180 DScriptAIRegionDoScanObjectsExtByHandle }
function DScriptAIRegionDoScanObjectsExtByHandle(const reghnd: Integer; const clear, notify: Boolean): Integer; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
  begin
    AIRegion.DoScanObjects(clear, notify);
    Result := AIRegion.CountObjects;
  end
  else
    Result := 0;
end;
{ @end $6AF180 }

{ @routine $6AF1B4 DScriptAIRegionDoUpdateObject }
procedure DScriptAIRegionDoUpdateObject(const reghnd, gohnd: Integer; const notify: Boolean); stdcall;
var
  GameObject: TXGameObject;
  AIRegion: TXAIRegion;
begin
  GameObject := DMScript.GetGameObjectByHandle(gohnd);
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    AIRegion.DoUpdateObject(GameObject, notify)
  else
    DMScript.GetAIRegionManager.DoUpdateObject(GameObject, notify);
end;
{ @end $6AF1B4 }

{ @routine $6AF200 DScriptAIRegionDoClearObjectsByHandle }
procedure DScriptAIRegionDoClearObjectsByHandle(const reghnd: Integer); stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    AIRegion.ClearObjects;
end;
{ @end $6AF200 }

{ @routine $6AF220 DScriptGetAIRegionNotifyStateNameByHandle }
function DScriptGetAIRegionNotifyStateNameByHandle(const reghnd: Integer): AnsiString; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Result := AIRegion.FNotifyStateName
  else
    Result := '';
end;
{ @end $6AF220 }

{ @routine $6AF254 DScriptSetAIRegionNotifyStateNameByHandle }
procedure DScriptSetAIRegionNotifyStateNameByHandle(const reghnd: Integer; state: AnsiString); stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    AIRegion.FNotifyStateName := state;
end;
{ @end $6AF254 }

{ @routine $6AF2B0 DScriptGetAIRegionExtendsByHandle }
procedure DScriptGetAIRegionExtendsByHandle(const reghnd: Integer; var minx, miny, maxx, maxy: Single); stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
  begin
    minx := AIRegion.FMinX;
    miny := AIRegion.FMinY;
    maxx := AIRegion.FMaxX;
    maxy := AIRegion.FMaxY;
  end
  else
  begin
    minx := 0;
    miny := 0;
    maxx := 0;
    maxy := 0;
  end;
end;
{ @end $6AF2B0 }

{ @routine $6AF304 DScriptSetAIRegionExtendsByHandle }
procedure DScriptSetAIRegionExtendsByHandle(const reghnd: Integer; minx, miny, maxx, maxy: Single); stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
  begin
    AIRegion.SetMinX(minx);
    AIRegion.SetMinY(miny);
    AIRegion.SetMaxX(maxx);
    AIRegion.SetMaxY(maxy);
  end;
end;
{ @end $6AF304 }

{ @routine $6AF348 DScriptDeleteAIRegionByHandle }
procedure DScriptDeleteAIRegionByHandle(const reghnd: Integer); stdcall;
var
  Region: TXAIRegion;
begin
  Region := DMScript.GetAIRegionByHandle(reghnd);
  if Region <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    ScriptUnregisterObj(Region.FStateMachine);
    ScriptUnregisterObj(Region);
    {$ENDIF}{$ENDIF}
    DMScript.GetAIRegionManager.FRegions.Delete(Region.Index);
  end;
end;
{ @end $6AF348 }

{ @routine $6AF380 DScriptDeleteAIRegionByIndex }
procedure DScriptDeleteAIRegionByIndex(const airegind: Integer); stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  Region: TXAIRegion;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if (airegind >= 0) and (airegind < DMScript.GetAIRegionManager.FRegions.Count) then
  begin
    Region := DMScript.GetAIRegionManager.FRegions.GetItems(airegind);
    if Region <> nil then
    begin
      ScriptUnregisterObj(Region.FStateMachine);
      ScriptUnregisterObj(Region);
    end;
  end;
  {$ENDIF}{$ENDIF}
  DMScript.GetAIRegionManager.FRegions.Delete(airegind);
end;
{ @end $6AF380 }

{ @routine $6AF39C DScriptAIRegionSaveToTextFile }
procedure DScriptAIRegionSaveToTextFile(const filename: AnsiString); stdcall;
begin
  DMScript.GetAIRegionManager.SaveToTextFile(filename);
end;
{ @end $6AF39C }

{ @routine $6AF3B8 DScriptAIRegionLoadFromTextFile }
procedure DScriptAIRegionLoadFromTextFile(const filename: AnsiString); stdcall;
begin
  DMScript.GetAIRegionManager.LoadFromTextFile(filename);
end;
{ @end $6AF3B8 }

{ @routine $6AF3D4 DScriptAIRegionFromParserStruct }
procedure DScriptAIRegionFromParserStruct(const parser: Integer); stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  ParserObj: TOSWParserStruct;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  ParserObj := DMScript.GetParserStructByHandle(parser);
  if ParserObj <> nil then
    DMScript.GetAIRegionManager.FromParserStruct(ParserObj);
  {$ELSE}
  DMScript.GetAIRegionManager.FromParserStruct(TOSWParserStruct(PtrInt(parser)));
  {$ENDIF}{$ELSE}
  DMScript.GetAIRegionManager.FromParserStruct(TOSWParserStruct(PtrInt(parser)));
  {$ENDIF}
end;
{ @end $6AF3D4 }

{ @routine $6AF3F0 DScriptAIRegionToParserStruct }
procedure DScriptAIRegionToParserStruct(const parser: Integer); stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  ParserObj: TOSWParserStruct;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  ParserObj := DMScript.GetParserStructByHandle(parser);
  if ParserObj <> nil then
    DMScript.GetAIRegionManager.ToParserStruct(ParserObj);
  {$ELSE}
  DMScript.GetAIRegionManager.ToParserStruct(TOSWParserStruct(PtrInt(parser)));
  {$ENDIF}{$ELSE}
  DMScript.GetAIRegionManager.ToParserStruct(TOSWParserStruct(PtrInt(parser)));
  {$ENDIF}
end;
{ @end $6AF3F0 }

{ @routine $6AF40C DScriptGetAIRegionStateMachineHandle }
function DScriptGetAIRegionStateMachineHandle(const reghnd: Integer): Integer; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Result := ProjectObjToScriptHandle(AIRegion.FStateMachine)
  else
    Result := 0;
end;
{ @end $6AF40C }

{ @routine $6AF42C DScriptGetAIRegionStateMachineHandleByName }
function DScriptGetAIRegionStateMachineHandleByName(const regname: AnsiString): Integer; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionManager.FRegions.FindName(regname);
  if AIRegion <> nil then
    Result := ProjectObjToScriptHandle(AIRegion.FStateMachine)
  else
    Result := 0;
end;
{ @end $6AF42C }

{ @routine $6AF454 DScriptGetAIRegionScanObjectsByHandle }
function DScriptGetAIRegionScanObjectsByHandle(const reghnd: Integer): Boolean; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Result := AIRegion.FScanObjects
  else
    Result := False;
end;
{ @end $6AF454 }

{ @routine $6AF474 DScriptSetAIRegionScanObjectsByHandle }
procedure DScriptSetAIRegionScanObjectsByHandle(const reghnd: Integer; const scanobj: Boolean); stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    AIRegion.FScanObjects := scanobj;
end;
{ @end $6AF474 }

{ @routine $6AF494 DScriptGetAIRegionOnProgressByHandle }
function DScriptGetAIRegionOnProgressByHandle(const reghnd: Integer): AnsiString; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Result := AIRegion.GetOnProgress
  else
    Result := '';
end;
{ @end $6AF494 }

{ @routine $6AF4C8 DScriptSetAIRegionOnProgressByHandle }
procedure DScriptSetAIRegionOnProgressByHandle(const reghnd: Integer; const onprogress: AnsiString); stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    AIRegion.SetOnProgress(onprogress);
end;
{ @end $6AF4C8 }

{ @routine $6AF4E8 DScriptGetAIRegionIntervalByHandle }
function DScriptGetAIRegionIntervalByHandle(const reghnd: Integer): Integer; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Result := AIRegion.FInterval
  else
    Result := 0;
end;
{ @end $6AF4E8 }

{ @routine $6AF508 DScriptSetAIRegionIntervalByHandle }
procedure DScriptSetAIRegionIntervalByHandle(const reghnd, interval: Integer); stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    AIRegion.FInterval := interval;
end;
{ @end $6AF508 }

{ @routine $6AF528 DScriptGetAIRegionScanPlayerByHandle }
function DScriptGetAIRegionScanPlayerByHandle(const reghnd: Integer): Integer; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Result := ProjectObjToScriptHandle(AIRegion.ScanPlayer)
  else
    Result := 0;
end;
{ @end $6AF528 }

{ @routine $6AF548 DScriptSetAIRegionScanPlayerByHandle }
procedure DScriptSetAIRegionScanPlayerByHandle(const reghnd, plhnd: Integer); stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    AIRegion.ScanPlayer := DMScript.GetPlayerByHandle(plhnd);
end;
{ @end $6AF548 }

{ @routine $6AF57C DScriptGetAIRegionScanModeByHandle }
function DScriptGetAIRegionScanModeByHandle(const reghnd: Integer): Integer; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Result := Ord(AIRegion.ScanMode)
  else
    Result := 0;
end;
{ @end $6AF57C }

{ @routine $6AF59C DScriptSetAIRegionScanModeByHandle }
procedure DScriptSetAIRegionScanModeByHandle(const reghnd, scanmode: Integer); stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    AIRegion.ScanMode := TXAIRegionScanMode(scanmode);
end;
{ @end $6AF59C }

{ @routine $6AF5BC DScriptGetAIRegionOnIncludeByHandle }
function DScriptGetAIRegionOnIncludeByHandle(const reghnd: Integer): AnsiString; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Result := AIRegion.FOnInclude
  else
    Result := '';
end;
{ @end $6AF5BC }

{ @routine $6AF5F0 DScriptSetAIRegionOnIncludeByHandle }
procedure DScriptSetAIRegionOnIncludeByHandle(const reghnd: Integer; const oninclude: AnsiString); stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    AIRegion.SetOnInclude(oninclude);
end;
{ @end $6AF5F0 }

{ @routine $6AF610 DScriptGetAIRegionOnDecludeByHandle }
function DScriptGetAIRegionOnDecludeByHandle(const reghnd: Integer): AnsiString; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Result := AIRegion.FOnDeclude
  else
    Result := '';
end;
{ @end $6AF610 }

{ @routine $6AF644 DScriptSetAIRegionOnDecludeByHandle }
procedure DScriptSetAIRegionOnDecludeByHandle(const reghnd: Integer; const ondeclude: AnsiString); stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    AIRegion.SetOnDeclude(ondeclude);
end;
{ @end $6AF644 }

{ @routine $6AF664 DScriptGetAIRegionOnNotifyByHandle }
function DScriptGetAIRegionOnNotifyByHandle(const reghnd: Integer): AnsiString; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Result := AIRegion.FNotifyStateName
  else
    Result := '';
end;
{ @end $6AF664 }

{ @routine $6AF698 DScriptSetAIRegionOnNotifyByHandle }
procedure DScriptSetAIRegionOnNotifyByHandle(const reghnd: Integer; const onnotify: AnsiString); stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    AIRegion.FNotifyStateName := onnotify;
end;
{ @end $6AF698 }

{ @routine $6AF6C0 DScriptGetAIRegionExecuteAsFuncByHandle }
function DScriptGetAIRegionExecuteAsFuncByHandle(const reghnd: Integer): Boolean; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Result := AIRegion.FExecuteAsFunc
  else
    Result := False;
end;
{ @end $6AF6C0 }

{ @routine $6AF6E0 DScriptSetAIRegionExecuteAsFuncByHandle }
procedure DScriptSetAIRegionExecuteAsFuncByHandle(const reghnd: Integer; const execasfunc: Boolean); stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    AIRegion.FExecuteAsFunc := execasfunc;
end;
{ @end $6AF6E0 }

{ @routine $6AF700 DScriptGetAIRegionUseCollisionByHandle }
function DScriptGetAIRegionUseCollisionByHandle(const reghnd: Integer): Boolean; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Result := AIRegion.FUseCollision
  else
    Result := False;
end;
{ @end $6AF700 }

{ @routine $6AF720 DScriptSetAIRegionUseCollisionByHandle }
procedure DScriptSetAIRegionUseCollisionByHandle(const reghnd: Integer; const val: Boolean); stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    AIRegion.FUseCollision := val;
end;
{ @end $6AF720 }

{ @routine $6AF740 DScriptGetAIRegionUseScanPlayerByHandle }
function DScriptGetAIRegionUseScanPlayerByHandle(const reghnd: Integer): Boolean; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Result := AIRegion.FUseScanPlayer
  else
    Result := False;
end;
{ @end $6AF740 }

{ @routine $6AF760 DScriptSetAIRegionUseScanPlayerByHandle }
procedure DScriptSetAIRegionUseScanPlayerByHandle(const reghnd: Integer; const val: Boolean); stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    AIRegion.FUseScanPlayer := val;
end;
{ @end $6AF760 }

{ @routine $6AF780 DScriptGetAIRegionUseInitializedByHandle }
function DScriptGetAIRegionUseInitializedByHandle(const reghnd: Integer): Boolean; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Result := AIRegion.FUseInitialized
  else
    Result := False;
end;
{ @end $6AF780 }

{ @routine $6AF7A0 DScriptSetAIRegionUseInitializedByHandle }
procedure DScriptSetAIRegionUseInitializedByHandle(const reghnd: Integer; const val: Boolean); stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    AIRegion.FUseInitialized := val;
end;
{ @end $6AF7A0 }

{ @routine $6AF7C0 DScriptGetAIRegionUsePlayableObjByHandle }
function DScriptGetAIRegionUsePlayableObjByHandle(const reghnd: Integer): Boolean; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Result := AIRegion.FUsePlayableObj
  else
    Result := False;
end;
{ @end $6AF7C0 }

{ @routine $6AF7E0 DScriptSetAIRegionUsePlayableObjByHandle }
procedure DScriptSetAIRegionUsePlayableObjByHandle(const reghnd: Integer; const val: Boolean); stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    AIRegion.FUsePlayableObj := val;
end;
{ @end $6AF7E0 }

{ @routine $6AF800 DScriptGetAIRegionUseVisibleByHandle }
function DScriptGetAIRegionUseVisibleByHandle(const reghnd: Integer): Boolean; stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    Result := AIRegion.FUseVisible
  else
    Result := False;
end;
{ @end $6AF800 }

{ @routine $6AF820 DScriptSetAIRegionUseVisibleByHandle }
procedure DScriptSetAIRegionUseVisibleByHandle(const reghnd: Integer; const val: Boolean); stdcall;
var
  AIRegion: TXAIRegion;
begin
  AIRegion := DMScript.GetAIRegionByHandle(reghnd);
  if AIRegion <> nil then
    AIRegion.FUseVisible := val;
end;
{ @end $6AF820 }

{ @routine $6AF840 DScriptSetTerrainBordersStep }
procedure DScriptSetTerrainBordersStep(step: Single); stdcall;
begin
  TXTerrainBorders(DMScript.FProject.GetTerrain.Borders).SetStep(step);
end;
{ @end $6AF840 }

{ @routine $6AF864 DScriptGetTerrainBordersStep }
function DScriptGetTerrainBordersStep: Single; stdcall;
begin
  Result := TXTerrainBorders(DMScript.FProject.GetTerrain.Borders).SamplingStep;
end;
{ @end $6AF864 }

{ @routine $6AF888 DScriptTerrainBordersSmooth }
procedure DScriptTerrainBordersSmooth; stdcall;
begin
  TXTerrainBorders(DMScript.FProject.GetTerrain.Borders).NormalizeTerrainData;
  TXTerrainBorders(DMScript.FProject.GetTerrain.Borders).ReinitHF;
end;
{ @end $6AF888 }

{ @routine $6AF8BC DScriptTerrainBordersNormalize }
procedure DScriptTerrainBordersNormalize; stdcall;
begin
  TXTerrainBorders(DMScript.FProject.GetTerrain.Borders).NormalizeHeightData;
end;
{ @end $6AF8BC }

{ @routine $6AF8D8 DScriptSetTerrainBordersEnabled }
procedure DScriptSetTerrainBordersEnabled(enabled: Boolean); stdcall;
begin
  TXTerrainBorders(DMScript.FProject.GetTerrain.Borders).SetEnabled(enabled);
end;
{ @end $6AF8D8 }

{ @routine $6AF8FC DScriptGetTerrainBordersEnabled }
function DScriptGetTerrainBordersEnabled: Boolean; stdcall;
begin
  Result := TXTerrainBorders(DMScript.FProject.GetTerrain.Borders).Enabled;
end;
{ @end $6AF8FC }

{ @routine $6AF918 DScriptSetCurrentHDRIndex }
procedure DScriptSetCurrentHDRIndex(hdrindex: Integer); stdcall;
begin
  DMScript.FProject.RenderTree.PHDR.Presets.SetCurrentHDRIndex(hdrindex);
end;
{ @end $6AF918 }

{ @routine $6AF940 DScriptGetCurrentHDRIndex }
function DScriptGetCurrentHDRIndex: Integer; stdcall;
begin
  Result := DMScript.FProject.RenderTree.PHDR.Presets.CurrentIndex;
end;
{ @end $6AF940 }

{ @routine $6AF95C DScriptSetCurrentPHDRIndex }
procedure DScriptSetCurrentPHDRIndex(phdrindex: Integer); stdcall;
begin
  DMScript.FProject.RenderTree.PHDR.Presets.SetCurrentHDRIndex(phdrindex);
end;
{ @end $6AF95C }

{ @routine $6AF984 DScriptGetCurrentPHDRIndex }
function DScriptGetCurrentPHDRIndex: Integer; stdcall;
begin
  Result := DMScript.FProject.RenderTree.PHDR.Presets.CurrentIndex;
end;
{ @end $6AF984 }

{ @routine $6AF9A0 DScriptSetDateTimeManagerEnabled }
procedure DScriptSetDateTimeManagerEnabled(enabled: Boolean); stdcall;
begin
  ActiveManager.FEnabled := enabled;
end;
{ @end $6AF9A0 }

{ @routine $6AF9B4 DScriptGetDateTimeManagerEnabled }
function DScriptGetDateTimeManagerEnabled: Boolean; stdcall;
begin
  Result := ActiveManager.FEnabled;
end;
{ @end $6AF9B4 }

{ @routine $6AF9C0 DScriptImportCameras }
procedure DScriptImportCameras(const filename: AnsiString; clear: Boolean); stdcall;
var
  Stream: TStream;
begin
  Stream := CreateFileStream(filename, fmOpenRead, False);
  try
    DMScript.FProject.GetCameraList.LoadFromStream(Stream, clear);
  finally
    Stream.Free;
  end;
end;
{ @end $6AF9C0 }

{ @routine $6AFA1C DScriptExportCameras }
procedure DScriptExportCameras(const filename: AnsiString); stdcall;
var
  Stream: TStream;
begin
  Stream := CreateFileStream(filename, fmCreate, False);
  try
    DMScript.FProject.GetCameraList.SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;
{ @end $6AFA1C }

{ @routine $6AFA78 DScriptImportTextCameras }
procedure DScriptImportTextCameras(const filename: AnsiString; clear: Boolean); stdcall;
begin
  try
    DMScript.FProject.GetCameraList.LoadFromTextFile(filename, clear);
  finally
  end;
end;
{ @end $6AFA78 }

{ @routine $6AFABC DScriptExportTextCameras }
procedure DScriptExportTextCameras(const filename: AnsiString); stdcall;
begin
  try
    DMScript.FProject.GetCameraList.SaveToTextFile(filename);
  finally
  end;
end;
{ @end $6AFABC }

{ @routine $6AFAFC DScriptGetDOFEnable }
function DScriptGetDOFEnable: Boolean; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := DMScript.FProject.RenderTree.FDOFEnable
  else
    Result := False;
end;
{ @end $6AFAFC }

{ @routine $6AFB20 DScriptSetDOFEnable }
procedure DScriptSetDOFEnable(const val: Boolean); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.RenderTree.FDOFEnable := val;
end;
{ @end $6AFB20 }

{ @routine $6AFB48 DScriptGetSSAOEnable }
function DScriptGetSSAOEnable: Boolean; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := DMScript.FProject.RenderTree.FSSAOEnable
  else
    Result := False;
end;
{ @end $6AFB48 }

{ @routine $6AFB6C DScriptSetSSAOEnable }
procedure DScriptSetSSAOEnable(const val: Boolean); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.RenderTree.FSSAOEnable := val;
end;
{ @end $6AFB6C }

{ @routine $6AFB94 DScriptGetFXAAEnable }
function DScriptGetFXAAEnable: Boolean; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := DMScript.FProject.RenderTree.FFXAAEnable
  else
    Result := False;
end;
{ @end $6AFB94 }

{ @routine $6AFBB8 DScriptSetFXAAEnable }
procedure DScriptSetFXAAEnable(const val: Boolean); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.RenderTree.FFXAAEnable := val;
end;
{ @end $6AFBB8 }

{ @routine $6AFBE0 DScriptSetTextureFilteringQuality }
procedure DScriptSetTextureFilteringQuality(const val: AnsiString); stdcall;
var
  Filtering: TOSWTextureFilteringQuality;
begin
  if DMScript.FProject <> nil then
  begin
    Filtering := TOSWTextureFilteringQuality(GetEnumByName(cTOSWTextureFilteringQuality, val, Ord(DMScript.FProject.FViewer.GetTextureFilteringQuality)));
    if DMScript.FProject.FViewer.GetTextureFilteringQuality <> Filtering then
    begin
      DMScript.FProject.FViewer.SetTextureFilteringQuality(Filtering);
      DMScript.FProject.Resources.UnloadTextures(True);
    end;
  end;
end;
{ @end $6AFBE0 }

{ @routine $6AFC54 DScriptSetAntiAliasing }
procedure DScriptSetAntiAliasing(const val: AnsiString); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.SetAntiAliasing(TOSWAntiAliasing(GetEnumByName(cTOSWAntiAliasing, val, 0)));
end;
{ @end $6AFC54 }

{ @routine $6AFC8C DScriptGetTextureFilteringQuality }
function DScriptGetTextureFilteringQuality: AnsiString; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := cTOSWTextureFilteringQuality[Ord(DMScript.FProject.FViewer.GetTextureFilteringQuality)]
  else
    Result := cTOSWTextureFilteringQuality[0];
end;
{ @end $6AFC8C }

{ @routine $6AFCD8 DScriptGetAntiAliasing }
function DScriptGetAntiAliasing: AnsiString; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := cTOSWAntiAliasing[DMScript.FProject.GetAntiAliasing]
  else
    Result := cTOSWAntiAliasing[aaDefault];
end;
{ @end $6AFCD8 }

{ @routine $6AFD20 DScriptSetVSyncMode }
procedure DScriptSetVSyncMode(const val: AnsiString); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.FViewer.SetVSyncMode(TVSyncMode(GetEnumByName(cTVSyncMode, val, 1)));
end;
{ @end $6AFD20 }

{ @routine $6AFD58 DScriptGetVSyncMode }
function DScriptGetVSyncMode: AnsiString; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := cTVSyncMode[DMScript.FProject.FViewer.GetVSyncMode]
  else
    Result := cTVSyncMode[vsmNoSync];
end;
{ @end $6AFD58 }

{ @routine $6AFDA4 DScriptRayCastHeight }
function DScriptRayCastHeight(x: Single; y: Single): Single; stdcall;
begin
  DMScript.FProject.TerrainRayCast(x, y, Result);
end;
{ @end $6AFDA4 }

{ @routine $6AFDC8 DScriptRayCastTerrain }
function DScriptRayCastTerrain(x1, y1, z1, x2, y2, z2: Single; var xres, yres, zres: Single): Boolean; stdcall;
var
  Start, Finish, Direction, Hit: TVector;
begin
  Start := VectorMake(x1, y1, -z1, 0);
  Finish := VectorMake(x2, y2, -z2, 0);
  Direction := VectorSubtract(Finish, Start);
  if VectorLength(Direction) > 0 then
  begin
    Result := DMScript.FProject.GetTerrain.RayCastIntersect(Start, Direction, @Hit, nil);
    xres := Hit[0];
    yres := Hit[1];
    zres := Hit[2];
  end
  else
  begin
    Result := False;
    xres := 0;
    yres := 0;
    zres := 0;
  end;
end;
{ @end $6AFDC8 }

{ @routine $6AFE80 DScriptRayCastWater }
function DScriptRayCastWater(x, y: Single; var h: Single): Boolean; stdcall;
var
  MinimumHeight: Single;
begin
  MinimumHeight := -3.4E38;
  h := DMScript.FProject.GetTerrain.GetOnRayCastWater(x, MinimumHeight, y, 0);
  if h > MinimumHeight then Result := True
  else
  begin
    h := 0;
    Result := False;
  end;
end;
{ @end $6AFE80 }

{ @routine $6AFEF4 DScriptGetMapMostFrequentTile }
function DScriptGetMapMostFrequentTile(const x, y: Integer; const rad: Single): AnsiString; stdcall;
var
  TileIndex: Integer;
  CenterX, CenterY: Integer;
  Counts: array of Integer;
  BestCount: Integer;
  I, J: Integer;
begin
  if DMScript.FProject <> nil then
  begin
    if not (OSWGeometry.IsInRange(x, -DMScript.FProject.FMap.FWidth div 2, DMScript.FProject.FMap.FWidth div 2) and
       OSWGeometry.IsInRange(y, -DMScript.FProject.FMap.FHeight div 2, DMScript.FProject.FMap.FHeight div 2)) then
    begin
      Result := '';
      Exit;
    end;
    SetLength(Counts, DMScript.FProject.FMap.FSeasonSet.GetDefaultSeason.Count);
    for I := 0 to DMScript.FProject.FMap.FSeasonSet.GetDefaultSeason.Count - 1 do
      Counts[I] := 0;
    CenterX := x + DMScript.FProject.FMap.FWidth div 2;
    CenterY := -y + DMScript.FProject.FMap.FHeight div 2;
    with DMScript.FProject.FMap.GetTerrain do
      for I := -Math.Ceil(rad) to Math.Ceil(rad) do
        for J := -Math.Ceil(rad) to Math.Ceil(rad) do
          if (Sqr(I) + Sqr(J) <= Sqr(rad)) and
             OSWGeometry.IsInRange(CenterX + I, 0, Width - 1) and
             OSWGeometry.IsInRange(CenterY + J, 0, Height - 1) then
          begin
            TileIndex := TerrainData.GetTileInf(CenterX + I, CenterY + J).Corners[0, 0];
            if TileIndex < Length(Counts) then
              Counts[TileIndex] := Counts[TileIndex] + 1;
          end;
    BestCount := 0;
    TileIndex := -1;
    for I := 0 to DMScript.FProject.FMap.FSeasonSet.GetDefaultSeason.Count - 1 do
      if BestCount < Counts[I] then
      begin
        BestCount := Counts[I];
        TileIndex := I;
      end;
    Result := TXTileBlock(DMScript.FProject.FMap.FSeasonSet.GetDefaultSeason.GetTileBlock(TileIndex)).FTileBlockName;
    Counts := nil;
  end
  else
    Result := '';
end;
{ @end $6AFEF4 }

{ @routine $6B0268 DScriptGetMapAverageHeight }
function DScriptGetMapAverageHeight(const x, y: Integer; const rad: Single): Single; stdcall;
var
  Count: Integer;
  CenterX, CenterY: Integer;
  Total: Single;
  I, J: Integer;
begin
  if DMScript.FProject <> nil then
  begin
    if not (OSWGeometry.IsInRange(x, -DMScript.FProject.FMap.FWidth div 2, DMScript.FProject.FMap.FWidth div 2) and
       OSWGeometry.IsInRange(y, -DMScript.FProject.FMap.FHeight div 2, DMScript.FProject.FMap.FHeight div 2)) then
    begin
      Result := 0;
      Exit;
    end;
    CenterX := x + DMScript.FProject.FMap.FWidth div 2;
    CenterY := -y + DMScript.FProject.FMap.FHeight div 2;
    Total := 0;
    Count := 0;
    with DMScript.FProject.FMap.GetTerrain do
    begin
      for I := -Math.Ceil(rad) to Math.Ceil(rad) do
        for J := -Math.Ceil(rad) to Math.Ceil(rad) do
          if (Sqr(I) + Sqr(J) <= Sqr(rad)) and
             OSWGeometry.IsInRange(CenterX + I, 0, Width - 1) and
             OSWGeometry.IsInRange(CenterY + J, 0, Height - 1) then
          begin
            Inc(Count);
            Total := Total + TerrainData.GetHeightData(CenterX + I, CenterY + J);
          end;
      Result := Total / Count;
    end;
  end
  else
    Result := 0;
end;
{ @end $6B0268 }

{ @routine $6B04CC DScriptGetMapMinHeight }
function DScriptGetMapMinHeight(const x, y: Integer; const rad: Single): Single; stdcall;
var
  CenterX, CenterY: Integer;
  I, J: Integer;
begin
  if DMScript.FProject <> nil then
  begin
    if not (OSWGeometry.IsInRange(x, -DMScript.FProject.FMap.FWidth div 2, DMScript.FProject.FMap.FWidth div 2) and
       OSWGeometry.IsInRange(y, -DMScript.FProject.FMap.FHeight div 2, DMScript.FProject.FMap.FHeight div 2)) then
    begin
      Result := 0;
      Exit;
    end;
    CenterX := x + DMScript.FProject.FMap.FWidth div 2;
    CenterY := -y + DMScript.FProject.FMap.FHeight div 2;
    Result := 3.4E38;
    with DMScript.FProject.FMap.GetTerrain do
      for I := -Math.Ceil(rad) to Math.Ceil(rad) do
        for J := -Math.Ceil(rad) to Math.Ceil(rad) do
          if (Sqr(I) + Sqr(J) <= Sqr(rad)) and
             OSWGeometry.IsInRange(CenterX + I, 0, Width - 1) and
             OSWGeometry.IsInRange(CenterY + J, 0, Height - 1) then
          begin
            if TerrainData.GetHeightData(CenterX + I, CenterY + J) < Result then
              Result := TerrainData.GetHeightData(CenterX + I, CenterY + J);
          end;
  end
  else
    Result := 0;
end;
{ @end $6B04CC }

{ @routine $6B0738 DScriptGetMapMaxHeight }
function DScriptGetMapMaxHeight(const x, y: Integer; const rad: Single): Single; stdcall;
var
  CenterX, CenterY: Integer;
  I, J: Integer;
begin
  if DMScript.FProject <> nil then
  begin
    if not (OSWGeometry.IsInRange(x, -DMScript.FProject.FMap.FWidth div 2, DMScript.FProject.FMap.FWidth div 2) and
       OSWGeometry.IsInRange(y, -DMScript.FProject.FMap.FHeight div 2, DMScript.FProject.FMap.FHeight div 2)) then
    begin
      Result := 0;
      Exit;
    end;
    CenterX := x + DMScript.FProject.FMap.FWidth div 2;
    CenterY := -y + DMScript.FProject.FMap.FHeight div 2;
    Result := -3.4E38;
    with DMScript.FProject.FMap.GetTerrain do
      for I := -Math.Ceil(rad) to Math.Ceil(rad) do
        for J := -Math.Ceil(rad) to Math.Ceil(rad) do
          if (Sqr(I) + Sqr(J) <= Sqr(rad)) and
             OSWGeometry.IsInRange(CenterX + I, 0, Width - 1) and
             OSWGeometry.IsInRange(CenterY + J, 0, Height - 1) then
          begin
            if TerrainData.GetHeightData(CenterX + I, CenterY + J) > Result then
              Result := TerrainData.GetHeightData(CenterX + I, CenterY + J);
          end;
  end
  else
    Result := 0;
end;
{ @end $6B0738 }

{ @routine $6B09A4 DScriptGetMapMinMaxHeight }
procedure DScriptGetMapMinMaxHeight(const x, y: Integer; const rad: Single; var minh, maxh: Single); stdcall;
var
  CenterX, CenterY: Integer;
  I, J: Integer;
begin
  if DMScript.FProject <> nil then
  begin
    if not (OSWGeometry.IsInRange(x, -DMScript.FProject.FMap.FWidth div 2, DMScript.FProject.FMap.FWidth div 2) and
       OSWGeometry.IsInRange(y, -DMScript.FProject.FMap.FHeight div 2, DMScript.FProject.FMap.FHeight div 2)) then
    begin
      minh := 0;
      maxh := 0;
      Exit;
    end;
    CenterX := x + DMScript.FProject.FMap.FWidth div 2;
    CenterY := -y + DMScript.FProject.FMap.FHeight div 2;
    maxh := -3.4E38;
    minh := 3.4E38;
    with DMScript.FProject.FMap.GetTerrain do
      for I := -Math.Ceil(rad) to Math.Ceil(rad) do
        for J := -Math.Ceil(rad) to Math.Ceil(rad) do
          if (Sqr(I) + Sqr(J) <= Sqr(rad)) and
             OSWGeometry.IsInRange(CenterX + I, 0, Width - 1) and
             OSWGeometry.IsInRange(CenterY + J, 0, Height - 1) then
          begin
            if TerrainData.GetHeightData(CenterX + I, CenterY + J) > maxh then
              maxh := TerrainData.GetHeightData(CenterX + I, CenterY + J);
            if TerrainData.GetHeightData(CenterX + I, CenterY + J) < minh then
              minh := TerrainData.GetHeightData(CenterX + I, CenterY + J);
          end;
  end
  else
  begin
    minh := 0;
    maxh := 0;
  end;
end;
{ @end $6B09A4 }

{ @routine $6B0C6C DScriptGetMapAverageAngle }
function DScriptGetMapAverageAngle(const x, y: Integer; const rad: Single): Single; stdcall;
var
  FirstAngle, Cosine, SecondAngle: Single;
  Count: Integer;
  CenterX, CenterY: Integer;
  I, J: Integer;
  EdgeA, EdgeB: TAffineVector;
begin
  Result := 0;
  if DMScript.FProject <> nil then
  begin
    if not (OSWGeometry.IsInRange(x, -DMScript.FProject.FMap.FWidth div 2, DMScript.FProject.FMap.FWidth div 2) and
       OSWGeometry.IsInRange(y, -DMScript.FProject.FMap.FHeight div 2, DMScript.FProject.FMap.FHeight div 2)) then
      Exit;
    CenterX := x + DMScript.FProject.FMap.FWidth div 2;
    CenterY := -y + DMScript.FProject.FMap.FHeight div 2;
    FirstAngle := 0;
    Count := 0;
    with DMScript.FProject.FMap.GetTerrain do
      for I := -Math.Ceil(rad) to Math.Ceil(rad) do
        for J := -Math.Ceil(rad) to Math.Ceil(rad) do
          if (Sqr(I) + Sqr(J) <= Sqr(rad)) and
             OSWGeometry.IsInRange(CenterX + I, 1, Width - 1) and
             OSWGeometry.IsInRange(CenterY + J, 1, Height - 1) then
          begin
            Inc(Count);
            EdgeA := AffineVectorMake(-1, TerrainData.GetHeightData(CenterX + I, CenterY + J) -
              TerrainData.GetHeightData(CenterX + I + 1, CenterY + J), 0);
            EdgeB := AffineVectorMake(0, TerrainData.GetHeightData(CenterX + I + 1, CenterY + J - 1) -
              TerrainData.GetHeightData(CenterX + I + 1, CenterY + J), -1);
            EdgeA := VectorCrossProduct(EdgeA, EdgeB);
            NormalizeVector(EdgeA);
            EdgeA[1] := Abs(EdgeA[1]);
            Cosine := VectorDotProduct(EdgeA, YVector);
            FirstAngle := RadToDeg(OSWGeometry.ArcCos(Cosine));
            EdgeA := AffineVectorMake(0, TerrainData.GetHeightData(CenterX + I, CenterY + J) -
              TerrainData.GetHeightData(CenterX + I, CenterY + J - 1), -1);
            EdgeB := AffineVectorMake(1, TerrainData.GetHeightData(CenterX + I + 1, CenterY + J - 1) -
              TerrainData.GetHeightData(CenterX + I, CenterY + J - 1), 0);
            EdgeA := VectorCrossProduct(EdgeA, EdgeB);
            NormalizeVector(EdgeA);
            EdgeA[1] := Abs(EdgeA[1]);
            Cosine := VectorDotProduct(EdgeA, YVector);
            SecondAngle := RadToDeg(OSWGeometry.ArcCos(Cosine));
            Result := Result + MaxFloat(FirstAngle, SecondAngle);
          end;
    if Count > 0 then
      Result := Result / Count;
  end;
end;
{ @end $6B0C6C }

{ @routine $6B10AC DScriptGetMapAverageHeightInRect }
function DScriptGetMapAverageHeightInRect(const minx, miny, maxx, maxy: Single): Single; stdcall;
var
  Count: Integer;
  Total: Single;
  I, J: Integer;
  Map: TXMap;
begin
  Result := 0;
  if DMScript.FProject <> nil then
  begin
    Total := 0;
    Count := 0;
    Map := DMScript.FProject.FMap;
    for I := OSWGeometry.Floor(minx) to Math.Ceil(maxx) do
      for J := OSWGeometry.Floor(miny) to Math.Ceil(maxy) do
        if OSWGeometry.IsInRange(I, -DMScript.FProject.FMap.FWidth div 2, DMScript.FProject.FMap.FWidth div 2) and
           OSWGeometry.IsInRange(J, -DMScript.FProject.FMap.FHeight div 2, DMScript.FProject.FMap.FHeight div 2) then
        begin
          Inc(Count);
          Total := Total + Map.GetTerrain.TerrainData.GetHeightData(I + Map.FWidth div 2, -J + Map.FHeight div 2);
        end;
    if Count > 0 then
      Result := Total / Count;
  end;
end;
{ @end $6B10AC }

{ @routine $6B1254 DScriptGetMapMinHeightInRect }
function DScriptGetMapMinHeightInRect(const minx, miny, maxx, maxy: Single): Single; stdcall;
var
  I, J: Integer;
  Map: TXMap;
begin
  if DMScript.FProject <> nil then
  begin
    Result := 3.4E38;
    Map := DMScript.FProject.FMap;
    for I := OSWGeometry.Floor(minx) to Math.Ceil(maxx) do
      for J := OSWGeometry.Floor(miny) to Math.Ceil(maxy) do
        if OSWGeometry.IsInRange(I, -DMScript.FProject.FMap.FWidth div 2, DMScript.FProject.FMap.FWidth div 2) and
           OSWGeometry.IsInRange(J, -DMScript.FProject.FMap.FHeight div 2, DMScript.FProject.FMap.FHeight div 2) then
        begin
          if Map.GetTerrain.TerrainData.GetHeightData(I + Map.FWidth div 2, -J + Map.FHeight div 2) < Result then
            Result := Map.GetTerrain.TerrainData.GetHeightData(I + Map.FWidth div 2, -J + Map.FHeight div 2);
        end;
    if Result >= 3.4E38 then
      Result := 0;
  end
  else
    Result := 0;
end;
{ @end $6B1254 }

{ @routine $6B1434 DScriptGetMapMaxHeightInRect }
function DScriptGetMapMaxHeightInRect(const minx, miny, maxx, maxy: Single): Single; stdcall;
var
  I, J: Integer;
  Map: TXMap;
begin
  if DMScript.FProject <> nil then
  begin
    Result := -3.4E38;
    Map := DMScript.FProject.FMap;
    for I := OSWGeometry.Floor(minx) to Math.Ceil(maxx) do
      for J := OSWGeometry.Floor(miny) to Math.Ceil(maxy) do
        if OSWGeometry.IsInRange(I, -DMScript.FProject.FMap.FWidth div 2, DMScript.FProject.FMap.FWidth div 2) and
           OSWGeometry.IsInRange(J, -DMScript.FProject.FMap.FHeight div 2, DMScript.FProject.FMap.FHeight div 2) then
        begin
          if Map.GetTerrain.TerrainData.GetHeightData(I + Map.FWidth div 2, -J + Map.FHeight div 2) > Result then
            Result := Map.GetTerrain.TerrainData.GetHeightData(I + Map.FWidth div 2, -J + Map.FHeight div 2);
        end;
    if Result <= -3.4E38 then
      Result := 0;
  end
  else
    Result := 0;
end;
{ @end $6B1434 }

{ @routine $6B1614 DScriptGetMapMinMaxHeightInRect }
procedure DScriptGetMapMinMaxHeightInRect(const minx, miny, maxx, maxy: Single; var minh, maxh: Single); stdcall;
var
  CenterX, CenterY: Integer;
  I, J: Integer;
  Terrain: TXTerrain;
  Map: TXMap;
begin
  if DMScript.FProject <> nil then
  begin
    maxh := -3.4E38;
    minh := 3.4E38;
    Terrain := DMScript.FProject.FMap.GetTerrain;
    Map := DMScript.FProject.FMap;
    for I := OSWGeometry.Floor(minx) to Math.Ceil(maxx) do
      for J := OSWGeometry.Floor(miny) to Math.Ceil(maxy) do
        if OSWGeometry.IsInRange(I, -DMScript.FProject.FMap.FWidth div 2, DMScript.FProject.FMap.FWidth div 2) and
           OSWGeometry.IsInRange(J, -DMScript.FProject.FMap.FHeight div 2, DMScript.FProject.FMap.FHeight div 2) then
        begin
          if Map.GetTerrain.TerrainData.GetHeightData(I + Map.FWidth div 2, -J + Map.FHeight div 2) > maxh then
            maxh := Terrain.TerrainData.GetHeightData(I + Map.FWidth div 2, -J + Map.FHeight div 2);
          if Map.GetTerrain.TerrainData.GetHeightData(I + Map.FWidth div 2, -J + Map.FHeight div 2) < minh then
            // The original minimum update uses two uninitialized grid offsets.
            minh := Map.GetTerrain.TerrainData.GetHeightData(CenterX + I, CenterY + J);
        end;
    if maxh <= -3.4E38 then
      maxh := 0;
    if minh >= 3.4E38 then
      minh := 0;
  end
  else
  begin
    minh := 0;
    maxh := 0;
  end;
end;
{ @end $6B1614 }

{ @routine $6B189C DScriptGetClimaticZoneIndexByParams }
function DScriptGetClimaticZoneIndexByParams(const tile: Integer): Integer; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := TXMapGenerator(DMScript.FProject.MapGen).ClimaticZoneParams.GetClimaticZoneIndexByParams(tile)
  else Result := -1;
end;
{ @end $6B189C }

{ @routine $6B18CC DScriptGetGameObjectsInArea }
procedure DScriptGetGameObjectsInArea(const x, y: Integer; const rad: Single; playername: AnsiString); stdcall;
var
  PlayerHandle: PtrInt;
begin
  DMScript.FIntegerArray.Clear;
  if DMScript.FProject <> nil then
  begin
    PlayerHandle := PtrInt(DMScript.FProject.FPlayers.GetPlayerByName(playername));
    DMScript.FProject.GetSpacePartition.GetChildrenInCircle(x + 0.5, y + 0.5, rad, DMScript.FIntegerArray, False,
      True, TObject(PtrInt(PlayerHandle)));
  end;
end;
{ @end $6B18CC }

{ @routine $6B1980 DScriptGetGameObjectsInAreaFloat }
procedure DScriptGetGameObjectsInAreaFloat(const x, y: Single; const rad: Single; playername: AnsiString); stdcall;
var
  PlayerHandle: PtrInt;
begin
  DMScript.FIntegerArray.Clear;
  PlayerHandle := PtrInt(DMScript.FProject.FPlayers.GetPlayerByName(playername));
  if PlayerHandle <> 0 then
    DMScript.FProject.GetSpacePartition.GetChildrenInCircle(x, y, rad, DMScript.FIntegerArray, False, True,
      TObject(PtrInt(PlayerHandle)));
end;
{ @end $6B1980 }

{ @routine $6B1A0C DScriptGetGameObjectsInAreaByHandle }
procedure DScriptGetGameObjectsInAreaByHandle(const x, y, rad: Single; plhnd: Integer); stdcall;
var
  Player: TXPlayer;
begin
  DMScript.FIntegerArray.Clear;
  Player := DMScript.GetPlayerByHandle(plhnd);
  if Player <> nil then
    DMScript.FProject.GetSpacePartition.GetChildrenInCircle(x, y, rad, DMScript.FIntegerArray, False, True, Player);
end;
{ @end $6B1A0C }

{ @routine $6B1A60 DScriptGetGameObjectsInRadius }
procedure DScriptGetGameObjectsInRadius(x, y, r: Single; justcollision, justvisible: Boolean; justplayerhnd, justracetag, justsrcplayerhnd: Integer; justenemy, justfriend, justneutral, justnotenemy, justnotfriend, justnotneutral: Boolean); stdcall;
var
  Owner, SourcePlayer: TXPlayer;
begin
  DMScript.FObjectList.Clear;
  Owner := DMScript.GetPlayerByHandle(justplayerhnd);
  SourcePlayer := DMScript.GetPlayerByHandle(justsrcplayerhnd);
  DMScript.FProject.GetSpacePartition.GetGameObjectsInRadius(x, y, r, DMScript.FObjectList, justcollision,
    justvisible, Owner, justracetag, SourcePlayer, justenemy, justfriend, justneutral, justnotenemy, justnotfriend,
    justnotneutral);
end;
{ @end $6B1A60 }

{ @routine $6B1AE0 DScriptGetGameObjectListByIndex }
function DScriptGetGameObjectListByIndex(index: Integer): Integer; stdcall;
begin
  if (index >= 0) and (index < DMScript.FObjectList.Count) then
    Result := ProjectObjToScriptHandle(TObject(DMScript.FObjectList.Get(index)))
  else Result := 0;
end;
{ @end $6B1AE0 }

{ @routine $6B1B10 DScriptGetGameObjectListCount }
function DScriptGetGameObjectListCount: Integer; stdcall;
begin
  Result := DMScript.FObjectList.Count;
end;
{ @end $6B1B10 }

{ @routine $6B1B1C DScriptGetDecalsInArea }
procedure DScriptGetDecalsInArea(const x, y: Integer; const rad: Single); stdcall;
var
  I: Integer;
begin
  if DMScript.FProject <> nil then
  begin
    DMScript.FIntegerArray.Clear;
    DMScript.FProject.GetSpacePartition.GetChildrenInCircle(x + 0.5, y + 0.5, rad, DMScript.FIntegerArray);
    for I := DMScript.FIntegerArray.Count - 1 downto 0 do
      if (DMScript.FIntegerArray.Get(I) = nil) or not (TObject(DMScript.FIntegerArray.Get(I)) is TXDecal) then
        DMScript.FIntegerArray.Delete(I);
  end
  else DMScript.FIntegerArray.Clear;
end;
{ @end $6B1B1C }

{ @routine $6B1BEC DScriptIsChildInCircle }
function DScriptIsChildInCircle(const centerx, centery, radius: Single; const playername, basename: AnsiString): Boolean; stdcall;
var
  Owner: TXPlayer;
begin
  Owner := DMScript.FProject.FPlayers.GetPlayerByName(playername);
  Result := DMScript.FProject.GetSpacePartition.IsChildInCircle(centerx + 0.5, centery + 0.5, radius, Owner, basename);
end;
{ @end $6B1BEC }

{ @routine $6B1C48 DScriptIsDecalInCircle }
function DScriptIsDecalInCircle(const centerx: Single; const centery: Single; const radius: Single; const materialname: AnsiString): Boolean; stdcall;
begin
  Result := DMScript.FProject.GetSpacePartition.IsDecalInCircle((centerx + 0.5), (centery + 0.5), radius, materialname);
end;
{ @end $6B1C48 }

{ @routine $6B1C8C DScriptGetPresetByParams }
function DScriptGetPresetByParams(const zoneindex: Integer; const minheight, maxheight, angle: Single): Integer; stdcall;
var
  Zone: TXClimaticZoneParams;
begin
  if DMScript.FProject <> nil then
  begin
    Zone := TXMapGenerator(DMScript.FProject.MapGen).ClimaticZoneParams.GetClimaticZoneParams(zoneindex);
    if Zone <> nil then Result := Zone.GetPresetByParams(minheight, maxheight, angle)
    else Result := -1;
  end
  else Result := -1;
end;
{ @end $6B1C8C }

{ @routine $6B1CD4 DScriptGetDecalMaterialNameByHandle }
function DScriptGetDecalMaterialNameByHandle(const handle: Integer): AnsiString; stdcall;
var
  Decal: TXDecal;
begin
  Decal := DMScript.GetDecalByHandle(handle);
  if Decal <> nil then
    Result := Decal.FMaterialName
  else
    Result := '';
end;
{ @end $6B1CD4 }

{ @routine $6B1D0C DScriptGetTileIndex }
function DScriptGetTileIndex(const i, j: Integer): Integer; stdcall;
begin
  if DMScript.FProject <> nil then Result := DMScript.FProject.GetTerrain.TerrainData.GetTileInf(i, j).Corners[0, 0]
  else Result := 0;
end;
{ @end $6B1D0C }

{ @routine $6B1D50 DScriptSetTileIndex }
procedure DScriptSetTileIndex(const i, j, tile: Integer); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.GetTerrain.TerrainData.SetTile(i, j, tile);
end;
{ @end $6B1D50 }

{ @routine $6B1D84 DScriptGetTileName }
function DScriptGetTileName(const i, j: Integer): AnsiString; stdcall;
var
  TileIndex: Integer;
begin
  if DMScript.FProject <> nil then
  begin
    TileIndex := DMScript.FProject.GetTerrain.TerrainData.GetTileInf(i, j).Corners[0, 0];
    Result := DMScript.FProject.FMap.FSeasonSet.GetDefaultSeason.GetTileBlock(TileIndex).FTileBlockName;
  end
  else Result := '';
end;
{ @end $6B1D84 }

{ @routine $6B1DF8 DScriptGetWater }
function DScriptGetWater(const i, j: Integer): Boolean; stdcall;
var
  Fields: TXWaterFields;
  K: Integer;
begin
  if (DMScript.FProject <> nil) and (i > -1) and (i < DMScript.FProject.FMap.FWidth) and
    (j > -1) and (j < DMScript.FProject.FMap.FHeight) then
  begin
    Result := False;
    Fields := DMScript.FProject.FMap.FWaterFields;
    for K := 0 to Fields.GetWaterFieldCount - 1 do
      if (Fields.GetByIndex(K).FPosition.FCoords[0] - Fields.GetByIndex(K).Width / 2 <= i - DMScript.FProject.FMap.FWidth div 2) and
        (Fields.GetByIndex(K).FPosition.FCoords[0] + Fields.GetByIndex(K).Width / 2 >= i - DMScript.FProject.FMap.FWidth div 2) and
        (Fields.GetByIndex(K).FPosition.FCoords[2] - Fields.GetByIndex(K).Depth / 2 <= -j + DMScript.FProject.FMap.FHeight div 2) and
        (Fields.GetByIndex(K).FPosition.FCoords[2] + Fields.GetByIndex(K).Depth / 2 >= -j + DMScript.FProject.FMap.FHeight div 2) then
      begin
        if DMScript.FProject.GetTerrain.TerrainData.GetHeightData(i, j) < Fields.GetByIndex(K).AbsoluteY then
          Result := True
        else
          Result := False;
        Exit;
      end;
  end;
  Result := False;
end;
{ @end $6B1DF8 }

{ @routine $6B2048 DScriptGetWaterExt }
function DScriptGetWaterExt(const x, y: Single; var woffset: Single): Boolean; stdcall;
var
  Fields: TXWaterFields;
  I: Integer;
  Height: Single;
begin
  woffset := 0;
  if (DMScript.FProject <> nil) and
    (x > -DMScript.FProject.FMap.FWidth div 2) and (x < DMScript.FProject.FMap.FWidth div 2) and
    (y > -DMScript.FProject.FMap.FHeight div 2) and (y < DMScript.FProject.FMap.FHeight div 2) then
  begin
    Result := False;
    Fields := DMScript.FProject.FMap.FWaterFields;
    for I := 0 to Fields.GetWaterFieldCount - 1 do
      if (Fields.GetByIndex(I).FPosition.FCoords[0] - Fields.GetByIndex(I).Width / 2 <= x) and
        (Fields.GetByIndex(I).FPosition.FCoords[0] + Fields.GetByIndex(I).Width / 2 >= x) and
        (Fields.GetByIndex(I).FPosition.FCoords[2] - Fields.GetByIndex(I).Depth / 2 <= y) and
        (Fields.GetByIndex(I).FPosition.FCoords[2] + Fields.GetByIndex(I).Depth / 2 >= y) then
      begin
        Height := DMScript.FProject.GetTerrain.RayCastIntersect(x, -y);
        if Fields.GetByIndex(I).AbsoluteY > Height then
        begin
          Result := True;
          woffset := Fields.GetByIndex(I).AbsoluteY;
        end
        else
          Result := False;
        Exit;
      end;
  end;
  Result := False;
end;
{ @end $6B2048 }

{ @routine $6B2284 DScriptGetRiverMapValue }
function DScriptGetRiverMapValue(const i, j: Integer): Boolean; stdcall;
begin
  if DMScript.FProject <> nil then
  begin
    if (i > -1) and (i < DMScript.FProject.FMap.FWidth) and (j > -1) and (j < DMScript.FProject.FMap.FHeight) then
      Result := TXGlobalMapGenerator(DMScript.FProject.GlobalMapGen).GetRiverMapValue(i, j) > -1
    else Result := True;
  end
  else Result := True;
end;
{ @end $6B2284 }

{ @routine $6B22F0 DScriptGetPointDecalDistance }
function DScriptGetPointDecalDistance(const dhandle: Integer; const x, y: Single): Single; stdcall;
var
  Decal: TXDecal;
  Center, A, B, Direction, Position: TAffineVector;
begin
  if DMScript.FProject <> nil then
  begin
    Decal := DMScript.GetDecalByHandle(dhandle);
    if Decal <> nil then
    begin
      Center := Decal.FPosition.AsAffineVector;
      Direction := VectorRotateAroundY(Decal.FDirection.AsAffineVector, OSWGeometry.DegToRad(Decal.GetTexRollAngle));
      A := VectorAdd(Center, VectorScale(Direction, Decal.ScaleFactor[0] * Decal.Height / 2));
      B := VectorSubtract(Center, VectorScale(Direction, Decal.ScaleFactor[0] * Decal.Height / 2));
      Position := AffineVectorMake(x, 0, y);
      Result := PointSegmentDistance(Position, A, B);
    end;
  end;
end;
{ @end $6B22F0 }

{ @routine $6B23EC DScriptBreakWallByGOHandle }
procedure DScriptBreakWallByGOHandle(const gohandle: Integer); stdcall;
var
  Obj: TXGameObject;
begin
  if DMScript.FProject <> nil then
  begin
    Obj := DMScript.GetGameObjectByHandle(gohandle);
    if Obj <> nil then TXWallConstructor(DMScript.FProject.WallConstructor).BreakWallByGameObjectCustomName(Obj.GetCustomName);
  end;
end;
{ @end $6B23EC }

{ @routine $6B2464 DScriptPrepareSpaceChildren }
procedure DScriptPrepareSpaceChildren; stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.GetSpacePartition.PrepareSpaceChildren;
end;
{ @end $6B2464 }

{ @routine $6B2484 DScriptGetWallCount }
function DScriptGetWallCount: Integer; stdcall;
begin
  if DMScript.FProject <> nil then Result := TXWallConstructor(DMScript.FProject.WallConstructor).CastleWalls.Count;
end;
{ @end $6B2484 }

{ @routine $6B24A8 DScriptGetWallExtentsByIndex }
function DScriptGetWallExtentsByIndex(wallindex: Integer; var leftx, leftz, rightx, rightz: Single): Boolean; stdcall;
begin
  Result := False;
  leftx := 0;
  leftz := 0;
  rightx := 0;
  rightz := 0;
  if DMScript.FProject <> nil then
  begin
    with TXWallConstructor(DMScript.FProject.WallConstructor) do
      if OSWGeometry.IsInRange(wallindex, 0, CastleWalls.Count - 1) then
      begin
        Result := True;
        leftx := TXCastleWall(CastleWalls.Get(wallindex)).Start[0];
        leftz := TXCastleWall(CastleWalls.Get(wallindex)).Start[2];
        rightx := TXCastleWall(CastleWalls.Get(wallindex)).Finish[0];
        rightz := TXCastleWall(CastleWalls.Get(wallindex)).Finish[2];
      end;
  end;
end;
{ @end $6B24A8 }

{ @routine $6B2574 DScriptIsSegmentWallsIntersect }
function DScriptIsSegmentWallsIntersect(const x0, y0, x1, y1: Single; var xres, yres: Single): Boolean; stdcall;
var
  Start, Finish, Hit: TAffineVector;
begin
  if DMScript.FProject <> nil then
  begin
    Start := AffineVectorMake(x0, 0, y0);
    Finish := AffineVectorMake(x1, 0, y1);
    Result := TXWallConstructor(DMScript.FProject.WallConstructor).IsSegmentWallsIntersect(Start, Finish, Hit);
    xres := Hit[0];
    yres := Hit[2];
  end;
end;
{ @end $6B2574 }

{ @routine $6B25E0 DScriptGetWallNearestPoint }
procedure DScriptGetWallNearestPoint(const posx, posy: Single; var resx, resy: Single); stdcall;
var
  Best, Distance: Single;
  UnusedLocal: array[0..7] of Byte;
  A, B, Point, Nearest: TAffineVector;
  I: Integer;
begin
  resx := 0;
  resy := 0;
  Best := 3.4E38;
  Point := AffineVectorMake(posx, 0, posy);
  with TXWallConstructor(DMScript.FProject.WallConstructor) do
    for I := 0 to CastleWalls.Count - 1 do
    begin
      A := TXCastleWall(CastleWalls.Get(I)).Start;
      B := TXCastleWall(CastleWalls.Get(I)).Finish;
      Nearest := PointSegmentClosestPoint(Point, A, B);
      Distance := VectorDistance(Point, Nearest);
      if Distance < Best then
      begin
        Best := Distance;
        resx := Nearest[0];
        resy := Nearest[2];
      end;
    end;
end;
{ @end $6B25E0 }

{ @routine $6B26B8 DScriptGetWallNearestPointAndIndex }
procedure DScriptGetWallNearestPointAndIndex(const posx, posy: Single; var resx, resy: Single; var index: Integer); stdcall;
var
  Best, Distance: Single;
  UnusedLocal: array[0..7] of Byte;
  A, B, Point, Nearest: TAffineVector;
  I: Integer;
begin
  resx := 0;
  resy := 0;
  index := -1;
  Best := 3.4E38;
  Point := AffineVectorMake(posx, 0, posy);
  with TXWallConstructor(DMScript.FProject.WallConstructor) do
    for I := 0 to CastleWalls.Count - 1 do
    begin
      A := TXCastleWall(CastleWalls.Get(I)).Start;
      B := TXCastleWall(CastleWalls.Get(I)).Finish;
      Nearest := PointSegmentClosestPoint(Point, A, B);
      Distance := VectorDistance(Point, Nearest);
      if Distance < Best then
      begin
        Best := Distance;
        index := I;
        resx := Nearest[0];
        resy := Nearest[2];
      end;
    end;
end;
{ @end $6B26B8 }

{ @routine $6B27A0 DScriptIsPointInsideCastle }
function DScriptIsPointInsideCastle(const posx, posy: Single): Boolean; stdcall;
var
  Point: TAffineVector;
begin
  Point := AffineVectorMake(posx, 0, posy);
  if DMScript.FProject <> nil then Result := TXWallConstructor(DMScript.FProject.WallConstructor).IsPointInsideCastle(Point);
end;
{ @end $6B27A0 }

{ @routine $6B27E4 DScriptLoadPatterns }
procedure DScriptLoadPatterns(const binload, objload: Boolean); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.Resources.FPatternCollection.LoadPatterns(binload, objload);
end;
{ @end $6B27E4 }

{ @routine $6B2814 DScriptUnloadPatterns }
procedure DScriptUnloadPatterns(const binunload, objunload: Boolean); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.Resources.FPatternCollection.UnloadPatterns(binunload, objunload);
end;
{ @end $6B2814 }

{ @routine $6B2844 DScriptMapGeneratorSmoothTiles }
procedure DScriptMapGeneratorSmoothTiles; stdcall;
var
  Script: TXDMScript;
  Generator: TXMapGenerator;
begin
  Script := DMScript;
  if Script.FProject <> nil then
  begin
    Generator := TXMapGenerator(DMScript.FProject.MapGen);
    Generator.Initialize;
    Generator.SmoothTiles;
    Generator.UnPrepare;
  end;
end;
{ @end $6B2844 }

{ @routine $6B2878 DScriptStandPatternWithAngle }
procedure DScriptStandPatternWithAngle(const plhandle: Integer; const patternname: AnsiString;
  const standx, standz, rotangle, minangle, maxangle: Single); stdcall;
var
  Player: TXPlayer;
  Pattern: TXPattern;
begin
  if DMScript.FProject = nil then Exit;
  Pattern := DMScript.FProject.Resources.FPatternCollection.GetPatternByName(patternname);
  Player := DMScript.GetPlayerByHandle(plhandle);
  if (Pattern <> nil) and (Player <> nil) then
    Pattern.Stand(Player, standx, standz, rotangle, minangle, maxangle, False);
end;
{ @end $6B2878 }

{ @routine $6B28D8 DScriptStandPattern }
procedure DScriptStandPattern(const plhandle: Integer; const patternname: AnsiString;
  const standx, standz, rotangle: Single); stdcall;
var
  Player: TXPlayer;
  Pattern: TXPattern;
begin
  if DMScript.FProject = nil then Exit;
  Pattern := DMScript.FProject.Resources.FPatternCollection.GetPatternByName(patternname);
  Player := DMScript.GetPlayerByHandle(plhandle);
  if (Pattern <> nil) and (Player <> nil) then
    Pattern.Stand(Player, standx, standz, rotangle, False);
end;
{ @end $6B28D8 }

{ @routine $6B2930 DScriptStandPatternAdv }
function DScriptStandPatternAdv(const plhandle: Integer; const patternname: AnsiString;
  const standx, standz, rotangle: Single; makegr, movetopar: Boolean;
  grname, parbase: AnsiString; parind: Integer): Integer; stdcall;
var
  Player: TXPlayer;
  Pattern: TXPattern;
  FirstObject, I: Integer;
  Group: TXGroup;
  GroupName: AnsiString;
  NewParent, Obj: TXGameObject;
begin
  Result := 0;
  if DMScript.FProject <> nil then
  begin
    Pattern := DMScript.FProject.Resources.FPatternCollection.GetPatternByName(patternname);
    Player := DMScript.GetPlayerByHandle(plhandle);
    if (Pattern <> nil) and (Player <> nil) then
    begin
      FirstObject := Player.CountOfGameObject;
      Pattern.Stand(Player, standx, standz, rotangle, False);
      if makegr then
      begin
        if grname = '' then GroupName := 'group.' + IntToStr(Player.FGroups.Count)
        else GroupName := grname;
        Group := TXGroup(Player.AddNewGroup);
        Group.GroupName := GroupName;
        for I := Player.CountOfGameObject - 1 downto FirstObject do
        begin
          Obj := Player.GetGameObject(I);
          Group.AddGameObject(Obj);
        end;
        Result := ProjectObjToScriptHandle(Group);
      end;
      if movetopar then
      begin
        NewParent := nil;
        if parbase <> '' then
          for I := Player.CountOfGameObject - 1 downto FirstObject do
            if SameText(Player.GetGameObject(I).GetBaseName, parbase) then
            begin
              NewParent := Player.GetGameObject(I);
              Break;
            end;
        if NewParent = nil then
        begin
          if (parind + FirstObject >= FirstObject) and (parind + FirstObject < Player.CountOfGameObject) then
            NewParent := Player.GetGameObject(parind + FirstObject)
          else
            NewParent := Player.GetGameObject(FirstObject);
        end;
        if NewParent <> nil then
          for I := Player.CountOfGameObject - 1 downto FirstObject do
          begin
            Obj := Player.GetGameObject(I);
            if Obj <> NewParent then Obj.MoveToParent(NewParent);
          end;
        Result := ProjectObjToScriptHandle(NewParent);
      end;
    end;
  end;
end;
{ @end $6B2930 }

{ @routine $6B2B60 DScriptStandPatternWithAngleAdv }
function DScriptStandPatternWithAngleAdv(const plhandle: Integer; const patternname: AnsiString;
  const standx, standz, rotangle, minangle, maxangle: Single; makegr, movetopar: Boolean;
  grname, parbase: AnsiString; parind: Integer): Integer; stdcall;
var
  Player: TXPlayer;
  Pattern: TXPattern;
  FirstObject, I: Integer;
  Group: TXGroup;
  GroupName: AnsiString;
  NewParent, Obj: TXGameObject;
begin
  Result := 0;
  if DMScript.FProject <> nil then
  begin
    Pattern := DMScript.FProject.Resources.FPatternCollection.GetPatternByName(patternname);
    Player := DMScript.GetPlayerByHandle(plhandle);
    if (Pattern <> nil) and (Player <> nil) then
    begin
      FirstObject := Player.CountOfGameObject;
      Pattern.Stand(Player, standx, standz, rotangle, minangle, maxangle, False);
      if makegr then
      begin
        if grname = '' then GroupName := 'group.' + IntToStr(Player.FGroups.Count)
        else GroupName := grname;
        Group := TXGroup(Player.AddNewGroup);
        Group.GroupName := GroupName;
        for I := Player.CountOfGameObject - 1 downto FirstObject do
        begin
          Obj := Player.GetGameObject(I);
          Group.AddGameObject(Obj);
        end;
        Result := ProjectObjToScriptHandle(Group);
      end;
      if movetopar then
      begin
        NewParent := nil;
        if parbase <> '' then
          for I := Player.CountOfGameObject - 1 downto FirstObject do
            if SameText(Player.GetGameObject(I).GetBaseName, parbase) then
            begin
              NewParent := Player.GetGameObject(I);
              Break;
            end;
        if NewParent = nil then
        begin
          if (parind + FirstObject >= FirstObject) and (parind + FirstObject < Player.CountOfGameObject) then
            NewParent := Player.GetGameObject(parind + FirstObject)
          else
            NewParent := Player.GetGameObject(FirstObject);
        end;
        if NewParent <> nil then
          for I := Player.CountOfGameObject - 1 downto FirstObject do
          begin
            Obj := Player.GetGameObject(I);
            if Obj <> NewParent then Obj.MoveToParent(NewParent);
          end;
        Result := ProjectObjToScriptHandle(NewParent);
      end;
    end;
  end;
end;
{ @end $6B2B60 }

{ @routine $6B2D98 DScriptGetPatternMaskWidth }
function DScriptGetPatternMaskWidth(const patternname: AnsiString): Integer; stdcall;
var
  Pattern: TXPattern;
begin
  if DMScript.FProject <> nil then
  begin
    Pattern := DMScript.FProject.Resources.FPatternCollection.GetPatternByName(patternname);
    if Pattern <> nil then
      Result := Pattern.FWidth
    else
      Result := 0;
  end
  else
    Result := 0;
end;
{ @end $6B2D98 }

{ @routine $6B2DD4 DScriptGetPatternMaskHeight }
function DScriptGetPatternMaskHeight(const patternname: AnsiString): Integer; stdcall;
var
  Pattern: TXPattern;
begin
  if DMScript.FProject <> nil then
  begin
    Pattern := DMScript.FProject.Resources.FPatternCollection.GetPatternByName(patternname);
    if Pattern <> nil then
      Result := Pattern.FHeight
    else
      Result := 0;
  end
  else
    Result := 0;
end;
{ @end $6B2DD4 }

{ @routine $6B2E10 DScriptGetPatternMaskValue }
function DScriptGetPatternMaskValue(const patternname: AnsiString; i, j: Integer): Boolean; stdcall;
var
  Pattern: TXPattern;
begin
  if DMScript.FProject <> nil then
  begin
    Pattern := DMScript.FProject.Resources.FPatternCollection.GetPatternByName(patternname);
    if Pattern <> nil then
      Result := Pattern.GetMaskValue(i, j)
    else
      Result := False;
  end
  else
    Result := False;
end;
{ @end $6B2E10 }

{ @routine $6B2E54 DScriptGetPatternOffsetX }
function DScriptGetPatternOffsetX(const patternname: AnsiString): Single; stdcall;
var
  Pattern: TXPattern;
begin
  if DMScript.FProject <> nil then
  begin
    Pattern := DMScript.FProject.Resources.FPatternCollection.GetPatternByName(patternname);
    if Pattern <> nil then
      Result := Pattern.FOffsetX
    else
      Result := 0;
  end
  else
    Result := 0;
end;
{ @end $6B2E54 }

{ @routine $6B2E9C DScriptGetPatternOffsetZ }
function DScriptGetPatternOffsetZ(const patternname: AnsiString): Single; stdcall;
var
  Pattern: TXPattern;
begin
  if DMScript.FProject <> nil then
  begin
    Pattern := DMScript.FProject.Resources.FPatternCollection.GetPatternByName(patternname);
    if Pattern <> nil then
      Result := Pattern.FOffsetZ
    else
      Result := 0;
  end
  else
    Result := 0;
end;
{ @end $6B2E9C }

{ @routine $6B2EE4 DScriptGetPatternMaskStand }
function DScriptGetPatternMaskStand(const patternname: AnsiString): Boolean; stdcall;
var
  Pattern: TXPattern;
begin
  if DMScript.FProject <> nil then
  begin
    Pattern := DMScript.FProject.Resources.FPatternCollection.GetPatternByName(patternname);
    if Pattern <> nil then
      Result := Pattern.FPatternMaskStand
    else
      Result := False;
  end
  else
    Result := False;
end;
{ @end $6B2EE4 }

{ @routine $6B2F24 DScriptGetPatternInvMaskStand }
function DScriptGetPatternInvMaskStand(const patternname: AnsiString): Boolean; stdcall;
var
  Script: TXDMScript;
  Pattern: TXPattern;
begin
  Script := DMScript;
  if (Script.FProject <> nil) then
  begin
    Pattern := DMScript.FProject.Resources.FPatternCollection.GetPatternByName(patternname);
    if Pattern <> nil then
    begin
      Result := Pattern.FPatternMaskReverceStand;
    end
    else
    begin
      Result := False;
    end;
  end
  else
  begin
    Result := False;
  end;
end;
{ @end $6B2F24 }

{ @routine $6B2F64 DScriptGetPatternMapValue }
function DScriptGetPatternMapValue(const i, j: Integer): Boolean; stdcall;
begin
  if DMScript.FProject <> nil then Result := DMScript.FProject.Resources.FPatternCollection.FPlacementMask.GetCell(i, j)
  else Result := False;
end;
{ @end $6B2F64 }

{ @routine $6B2F9C DScriptResetPatternMap }
procedure DScriptResetPatternMap(const val: Boolean); stdcall;
var
  I, J: Integer;
begin
  if DMScript.FProject <> nil then
    with DMScript.FProject.Resources.FPatternCollection.FPlacementMask do
      for I := 0 to FHeight - 1 do
        for J := 0 to FWidth - 1 do SetCell(I, J, val);
end;
{ @end $6B2F9C }

{ @routine $6B3010 DScriptMapGeneratorSmoothTerrain }
procedure DScriptMapGeneratorSmoothTerrain(const x: Integer; const y: Integer; const passes: Integer; const radius: Single); stdcall;
var
  Script: TXDMScript;
begin
  Script := DMScript;
  if Script.FProject <> nil then
  begin
    TXMapGenerator(DMScript.FProject.MapGen).SmoothTerrain(x, y, passes, radius);
  end;
end;
{ @end $6B3010 }

{ @routine $6B3044 DScriptRaiseTerrain }
procedure DScriptRaiseTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Single); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.GetTerrain.RaiseTerrain(x, y, round, mb, delta);
end;
{ @end $6B3044 }

{ @routine $6B307C DScriptLowerTerrain }
procedure DScriptLowerTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Single); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.GetTerrain.LowerTerrain(x, y, round, mb, delta);
end;
{ @end $6B307C }

{ @routine $6B30B4 DScriptPlateauTerrain }
procedure DScriptPlateauTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const reproduce: Boolean); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.GetTerrain.Plateau(x, y, round, mb, reproduce);
end;
{ @end $6B30B4 }

{ @routine $6B30EC DScriptSmoothTerrain }
procedure DScriptSmoothTerrain(const x, y: Integer; const round: Boolean; const mb: Integer); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.GetTerrain.Smooth(x, y, round, mb);
end;
{ @end $6B30EC }

{ @routine $6B3120 DScriptRandomHeightTerrain }
procedure DScriptRandomHeightTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Single); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.GetTerrain.RandomHeight(x, y, round, mb, delta);
end;
{ @end $6B3120 }

{ @routine $6B3158 DScriptPaintTerrain }
procedure DScriptPaintTerrain(const x, y: Single; const tilebrush, cliffbrush, waterbrush: Integer; const ramp: Boolean; const cliffapply, level, size: Integer; const round, reproduce: Boolean); stdcall;
var
  Tool: TBorderSurfaceTool;
begin
  if DMScript.FProject <> nil then
  begin
    Tool.SurfaceIndex := tilebrush;
    Tool.CliffIndex := cliffbrush;
    Tool.EdgeIndex := waterbrush;
    Tool.Ramp := ramp;
    Tool.Action := TXCliffApply(cliffapply);
    Tool.SampleLevel := level;
    Tool.Radius := size;
    Tool.Circular := round;
    DMScript.FProject.GetTerrain.PaintTerrain(x, y, Tool, reproduce);
  end;
end;
{ @end $6B3158 }

{ @routine $6B31C4 DScriptGetHeightData }
function DScriptGetHeightData(const x, y: Integer): Single; stdcall;
var
  I, J: Integer;
begin
  if DMScript.FProject <> nil then
  begin
    if not OSWGeometry.IsInRange(x, -DMScript.FProject.FMap.FWidth div 2,
      DMScript.FProject.FMap.FWidth div 2) or
      not OSWGeometry.IsInRange(y, -DMScript.FProject.FMap.FHeight div 2,
        DMScript.FProject.FMap.FHeight div 2) then
    begin
      Result := 0;
      Exit;
    end;
    I := x + DMScript.FProject.FMap.FWidth div 2;
    J := -y + DMScript.FProject.FMap.FHeight div 2;
    Result := DMScript.FProject.GetTerrain.TerrainData.GetHeightData(I, J);
  end;
end;
{ @end $6B31C4 }

{ @routine $6B3300 DScriptSetHeightData }
procedure DScriptSetHeightData(const x, y: Integer; const cheightvalue: Single); stdcall;
var
  I, J: Integer;
begin
  if DMScript.FProject <> nil then
  begin
    if OSWGeometry.IsInRange(x, -DMScript.FProject.FMap.FWidth div 2,
      DMScript.FProject.FMap.FWidth div 2) and
      OSWGeometry.IsInRange(y, -DMScript.FProject.FMap.FHeight div 2,
        DMScript.FProject.FMap.FHeight div 2) then
    begin
      I := x + DMScript.FProject.FMap.FWidth div 2;
      J := -y + DMScript.FProject.FMap.FHeight div 2;
      DMScript.FProject.GetTerrain.TerrainData.SetHeightData(I, J, cheightvalue);
    end;
  end;
end;
{ @end $6B3300 }

{ @routine $6B3428 DScriptGetTerrainColorMode }
function DScriptGetTerrainColorMode: Integer; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := Ord(DMScript.FProject.GetTerrain.FHeightField.DrawMode)
  else
    Result := 0;
end;
{ @end $6B3428 }

{ @routine $6B3454 DScriptSetTerrainColorMode }
procedure DScriptSetTerrainColorMode(const mode: Integer); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.GetTerrain.FHeightField.SetColorMode(THeightFieldColorMode(mode));
end;
{ @end $6B3454 }

{ @routine $6B3484 DScriptGetTerrainColorData }
procedure DScriptGetTerrainColorData(const x, y: Integer; var r: Single; var g: Single; var b: Single; var a: Single); stdcall;
var
  I, J: Integer;
  Color: TVector4f;
begin
  if DMScript.FProject = nil then Exit;
  if OSWGeometry.IsInRange(x, -DMScript.FProject.FMap.FWidth div 2,
    DMScript.FProject.FMap.FWidth div 2) and
    OSWGeometry.IsInRange(y, -DMScript.FProject.FMap.FHeight div 2,
      DMScript.FProject.FMap.FHeight div 2) then
  begin
    I := x + DMScript.FProject.FMap.FWidth div 2;
    J := -y + DMScript.FProject.FMap.FHeight div 2;
    Color := DMScript.FProject.GetTerrain.TerrainData.GetColorData(I, J);
    r := Color[0];
    g := Color[1];
    b := Color[2];
    a := Color[3];
  end;
end;
{ @end $6B3484 }

{ @routine $6B35D8 DScriptSetTerrainColorData }
procedure DScriptSetTerrainColorData(const x, y: Integer; const r, g, b, a: Single); stdcall;
var
  I, J: Integer;
  Color: TVector4f;
begin
  if DMScript.FProject = nil then Exit;
  if OSWGeometry.IsInRange(x, -DMScript.FProject.FMap.FWidth div 2,
    DMScript.FProject.FMap.FWidth div 2) and
    OSWGeometry.IsInRange(y, -DMScript.FProject.FMap.FHeight div 2,
      DMScript.FProject.FMap.FHeight div 2) then
  begin
    I := x + DMScript.FProject.FMap.FWidth div 2;
    J := -y + DMScript.FProject.FMap.FHeight div 2;
    SetVector(Color, r, g, b, a);
    DMScript.FProject.GetTerrain.TerrainData.SetColorData(I, J, Color);
  end;
end;
{ @end $6B35D8 }

{ @routine $6B3720 DScriptTerrainUpdate }
procedure DScriptTerrainUpdate(const ATerrainupdate, horizontexture: Boolean); stdcall;
begin
  if DMScript.FProject <> nil then
  begin
    if ATerrainupdate then
      DMScript.FProject.RenderTree.FTerrain.Update;
    if horizontexture then
      if DMScript.FProject.RenderTree.FHorizon.FEnabled then
      begin
        DMScript.FProject.RenderTree.FTerrain.FHeightField.ChangedFlag := True;
        DMScript.FProject.RenderTree.FHorizon.UpdateHorizonTexture;
      end;
  end;
end;
{ @end $6B3720 }

{ @routine $6B37AC DScriptFindUniqIdByGameObject }
function DScriptFindUniqIdByGameObject(const gohnd: Integer): Integer; stdcall;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := DMScript.FProject.FPlayers.FindUniqIdByGameObject(DMScript.GetGameObjectByHandle(gohnd));
  {$ELSE}
  Result := DMScript.FProject.FPlayers.FindUniqIdByGameObject(TXGameObject(PtrInt(gohnd)));
  {$ENDIF}{$ELSE}
  Result := DMScript.FProject.FPlayers.FindUniqIdByGameObject(TXGameObject(PtrInt(gohnd)));
  {$ENDIF}
end;
{ @end $6B37AC }

{ @routine $6B37C8 DScriptFindGameObjectByUniqId }
function DScriptFindGameObjectByUniqId(const id: Integer): Integer; stdcall;
begin
  Result := ProjectObjToScriptHandle(DMScript.FProject.FPlayers.GetGameObjectByUniqID(id));
end;
{ @end $6B37C8 }

{ @routine $6B37E4 DScriptPutDecalByName }
function DScriptPutDecalByName(const x, y: Single; const decalname: AnsiString): Integer; stdcall;
var
  Decal: TXDecal;
begin
  Decal := TXDecalManager(DMScript.FProject.GetDecalManager).AddNewDecal(decalname);
  if Decal <> nil then Decal.FPosition.SetAsAffineVector(AffineVectorMake(x, 0, y));
  Result := ProjectObjToScriptHandle(Decal);
end;
{ @end $6B37E4 }

{ @routine $6B382C DScriptDestroyDecalByHandle }
procedure DScriptDestroyDecalByHandle(const dhandle: Integer); stdcall;
var
  Decal: TXDecal;
begin
  Decal := DMScript.GetDecalByHandle(dhandle);
  if Decal <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    ScriptUnregisterObj(Decal);
    {$ENDIF}{$ENDIF}
    Decal.Destroy;
  end;
end;
{ @end $6B382C }

{ @routine $6B384C DScriptSetVisibilityCulling }
procedure DScriptSetVisibilityCulling(const val: Boolean); stdcall;
begin
  if val then
    DMScript.FProject.GetSpacePartition.SetRenderMode(sprmVisibilityCulling)
  else
    DMScript.FProject.GetSpacePartition.SetRenderMode(sprmNoVisibilityCulling);
end;
{ @end $6B384C }

{ @routine $6B3884 DScriptGetVisibilityCulling }
function DScriptGetVisibilityCulling: Boolean; stdcall;
begin
  Result := DMScript.FProject.GetSpacePartition.FVisibilityCulling = sprmVisibilityCulling;
end;
{ @end $6B3884 }

{ @routine $6B389C DScriptSetObjectBasedVisibilityCulling }
procedure DScriptSetObjectBasedVisibilityCulling(const val: Boolean); stdcall;
begin
  if val then
    DMScript.FProject.GetSpacePartition.SetRenderMode(sprmObjectBasedVisibilityCulling)
  else
    DMScript.FProject.GetSpacePartition.SetRenderMode(sprmVisibilityCulling);
end;
{ @end $6B389C }

{ @routine $6B38D4 DScriptGetObjectBasedVisibilityCulling }
function DScriptGetObjectBasedVisibilityCulling: Boolean; stdcall;
begin
  Result := DMScript.FProject.GetSpacePartition.FVisibilityCulling = sprmObjectBasedVisibilityCulling;
end;
{ @end $6B38D4 }

{ @routine $6B38EC DScriptSetTerrainBordersVisible }
procedure DScriptSetTerrainBordersVisible(const val: Boolean); stdcall;
begin
  TXTerrainBorders(DMScript.FProject.GetTerrain.Borders).SetVisible(val);
end;
{ @end $6B38EC }

{ @routine $6B3910 DScriptGetTerrainBordersVisible }
function DScriptGetTerrainBordersVisible: Boolean; stdcall;
begin
  Result := TXTerrainBorders(DMScript.FProject.GetTerrain.Borders).FVisible;
end;
{ @end $6B3910 }

{ @routine $6B3928 DScriptSetTerrainVisible }
procedure DScriptSetTerrainVisible(const val: Boolean); stdcall;
begin
  if val then
  begin
    DMScript.FProject.GetTerrain.FHeightField.TerrainMode := tdmTextured;
    DMScript.FProject.GetTerrain.FHeightField.SetVisible(True);
  end
  else
  begin
    DMScript.FProject.GetTerrain.FHeightField.TriangleCount := 0;
    DMScript.FProject.GetTerrain.FHeightField.TerrainMode := tdmHidden;
    DMScript.FProject.GetTerrain.FHeightField.SetVisible(False);
  end;
end;
{ @end $6B3928 }

{ @routine $6B39BC DScriptGetTerrainVisible }
function DScriptGetTerrainVisible: Boolean; stdcall;
begin
  Result := DMScript.FProject.GetTerrain.FHeightField.FVisible;
end;
{ @end $6B39BC }

{ @routine $6B39D4 DScriptSetTerrainRayCastPrecison }
procedure DScriptSetTerrainRayCastPrecison(const val: Single); stdcall;
begin
  DMScript.FProject.GetTerrain.FRayCastPrecison := val;
end;
{ @end $6B39D4 }

{ @routine $6B39F4 DScriptGetTerrainRayCastPrecison }
function DScriptGetTerrainRayCastPrecison: Single; stdcall;
begin
  Result := DMScript.FProject.GetTerrain.FRayCastPrecison;
end;
{ @end $6B39F4 }

{ @routine $6B3A10 DScriptViewerBufferRender }
procedure DScriptViewerBufferRender; stdcall;
begin
  try
    if DMScript.FProject <> nil then DMScript.FProject.FViewer.Render(nil);
  except
    DMScript.FProject.UnlockUpdating;
  end;
end;
{ @end $6B3A10 }

{ @routine $6B3A68 DScriptViewerBufferInvalidate }
procedure DScriptViewerBufferInvalidate; stdcall;
begin
  try
    if DMScript.FProject <> nil then DMScript.FProject.FViewer.Invalidate;
  except
    DMScript.FProject.UnlockUpdating;
  end;
end;
{ @end $6B3A68 }

{ @routine $6B3AC0 DScriptViewerBufferUpdate }
procedure DScriptViewerBufferUpdate; stdcall;
begin
  try
    if DMScript.FProject <> nil then DMScript.FProject.FViewer.EndUpdate;
  except
    DMScript.FProject.UnlockUpdating;
  end;
end;
{ @end $6B3AC0 }

{ @routine $6B3B18 DScriptCadencerProgressDeltaTime }
procedure DScriptCadencerProgressDeltaTime; stdcall;
begin
  try
    if DMScript.FProject <> nil then DMScript.FProject.FCadencer.ProgressDeltaTime;
  except
    DMScript.FProject.UnlockUpdating;
  end;
end;
{ @end $6B3B18 }

{ @routine $6B3B70 DScriptCadencerReset }
procedure DScriptCadencerReset; stdcall;
begin
  try
    if DMScript.FProject <> nil then DMScript.FProject.FCadencer.Reset;
  except
    DMScript.FProject.UnlockUpdating;
  end;
end;
{ @end $6B3B70 }

{ @routine $6B3BC8 DScriptCadencerProgress }
procedure DScriptCadencerProgress; stdcall;
begin
  try
    if DMScript.FProject <> nil then DMScript.FProject.FCadencer.Progress;
  except
    DMScript.FProject.UnlockUpdating;
  end;
end;
{ @end $6B3BC8 }

{ @routine $6B3C20 DScriptGetCadencerSleepLength }
function DScriptGetCadencerSleepLength: Integer; stdcall;
var
  Script: TXDMScript;
begin
  Script := DMScript;
  if (Script.FProject <> nil) then
  begin
    Result := DMScript.FProject.FCadencer.FSleepLength;
  end
  else
  begin
    Result := -1;
  end;
end;
{ @end $6B3C20 }

{ @routine $6B3C40 DScriptSetCadencerSleepLength }
procedure DScriptSetCadencerSleepLength(v: Integer); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.FCadencer.FSleepLength := v;
end;
{ @end $6B3C40 }

{ @routine $6B3C64 DScriptGetCadencerTimeMultiplier }
function DScriptGetCadencerTimeMultiplier: Single; stdcall;
begin
  if DMScript.FProject <> nil then Result := DMScript.FProject.FCadencer.FTimeMultiplier
  else Result := 1;
end;
{ @end $6B3C64 }

{ @routine $6B3C90 DScriptSetCadencerTimeMultiplier }
procedure DScriptSetCadencerTimeMultiplier(v: Single); stdcall;
var
  Script: TXDMScript;
begin
  Script := DMScript;
  if Script.FProject <> nil then
  begin
    DMScript.FProject.FCadencer.SetTimeMultiplier(v);
  end;
end;
{ @end $6B3C90 }

{ @routine $6B3CBC DScriptGetCadencerMode }
function DScriptGetCadencerMode: Integer; stdcall;
begin
  if DMScript.FProject <> nil then
  begin
    Result := Ord(DMScript.FProject.FCadencer.Mode);
    Exit;
  end;
  Result := 1;
end;
{ @end $6B3CBC }

{ @routine $6B3CE0 DScriptSetCadencerMode }
procedure DScriptSetCadencerMode(v: Integer); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.FCadencer.SetMode(TOSWCadencerMode(v));
end;
{ @end $6B3CE0 }

{ @routine $6B3D08 DScriptCadencerRestart }
procedure DScriptCadencerRestart; stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.FCadencer.Restart;
end;
{ @end $6B3D08 }

{ @routine $6B3D24 DScriptASAPCadencerCount }
function DScriptASAPCadencerCount: Integer; stdcall;
begin
  Result := GetASAPCadencerCount;
end;
{ @end $6B3D24 }

{ @routine $6B3D2C DScriptUnlockUpdating }
procedure DScriptUnlockUpdating; stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.UnlockUpdating;
end;
{ @end $6B3D2C }

{ @routine $6B3D48 DScriptFramesPerSecond }
function DScriptFramesPerSecond: Single; stdcall;
begin
  if DMScript.FProject <> nil then Result := DMScript.FProject.FViewer.FramesPerSecond
  else Result := 0;
end;
{ @end $6B3D48 }

{ @routine $6B3D74 DScriptFramesPerSecondText }
function DScriptFramesPerSecondText(decimals: Integer): AnsiString; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := DMScript.FProject.FViewer.FramesPerSecondText(decimals)
  else
    Result := '';
end;
{ @end $6B3D74 }

{ @routine $6B3DAC DScriptGetPerformanceView }
procedure DScriptGetPerformanceView(var atotal, arender, aprogress, alansend, alanrecv: Boolean); stdcall;
var
  RenderTree: TXRenderTree;
begin
  RenderTree := DMScript.FProject.GetRender.Tree;
  atotal := RenderTree.PerfView.FVisible;
  arender := RenderTree.PerfViewRender.FVisible;
  aprogress := RenderTree.PerfViewProgress.FVisible;
  if RenderTree.PerfViewLanSend <> nil then
    alansend := RenderTree.PerfViewLanSend.FVisible
  else
    alansend := False;
  if RenderTree.PerfViewLanRecv <> nil then
    alanrecv := RenderTree.PerfViewLanRecv.FVisible
  else
    alanrecv := False;
end;
{ @end $6B3DAC }

{ @routine $6B3E20 DScriptSetPerformanceView }
procedure DScriptSetPerformanceView(atotal, arender, aprogress, alansend, alanrecv: Boolean); stdcall;
begin
  DMScript.FProject.ShowPerformance(atotal, arender, aprogress, alansend, alanrecv);
end;
{ @end $6B3E20 }

{ @routine $6B3E48 DScriptDecalSetManagerBuildConnections }
procedure DScriptDecalSetManagerBuildConnections(decalsetname: AnsiString; switched, modifypatternmap, updatehorizontexture: Boolean; randkey: Integer); stdcall;
begin
  if DMScript.FProject <> nil then
  begin
    if randkey <> 0 then
      TXGlobalMapGenerator(DMScript.FProject.GlobalMapGen).Seed := randkey;
    TXDecalSetManager(DMScript.FProject.DecalSetManager).BuildConnections(decalsetname,
      DMScript.FVectorArray, nil, nil, switched, modifypatternmap);
    if updatehorizontexture then DMScript.FProject.RenderTree.FHorizon.UpdateHorizonTexture;
  end;
end;
{ @end $6B3E48 }

{ @routine $6B3EFC DScriptDecalSetManagerBuildConnections64 }
procedure DScriptDecalSetManagerBuildConnections64(decalsetname: AnsiString; switched, modifypatternmap, updatehorizontexture: Boolean; randkey0, randkey1: Integer); stdcall;
begin
  if DMScript.FProject <> nil then
  begin
    if (randkey0 <> 0) and (randkey1 <> 0) then
      TXGlobalMapGenerator(DMScript.FProject.GlobalMapGen).Seed := TwoInt32ToInt64(randkey0, randkey1);
    TXDecalSetManager(DMScript.FProject.DecalSetManager).BuildConnections(decalsetname,
      DMScript.FVectorArray, nil, nil, switched, modifypatternmap);
    if updatehorizontexture then DMScript.FProject.RenderTree.FHorizon.UpdateHorizonTexture;
  end;
end;
{ @end $6B3EFC }

{ @routine $6B3FC0 DScriptAddNewDecalByLibName }
function DScriptAddNewDecalByLibName(const parenthnd: Integer; const x, z, texrollangle: Single; const libdecalname, decalname: AnsiString): Integer; stdcall;
var
  Decal: TXDecal;
  Parent: TXGameObject;
begin
  if libdecalname <> '' then
    Decal := TXDecalManager(DMScript.FProject.GetDecalManager).AddNewDecal(libdecalname)
  else Decal := TXDecalManager(DMScript.FProject.GetDecalManager).AddNewDecal;
  if Decal <> nil then
  begin
    if decalname <> '' then Decal.FName := decalname;
    Decal.SetTexRollAngle(texrollangle);
    Decal.FPosition.SetAsAffineVector(AffineVectorMake(x, 0, z));
    if parenthnd <> 0 then
    begin
      Parent := DMScript.GetGameObjectByHandle(parenthnd);
      if Parent <> nil then
      begin
        Parent.FDecal := Decal;
        Decal.Tag := PtrInt(Parent);
        TOSWBaseSceneObject(Parent).CoordinateChanged(Parent.FPosition);
      end;
    end;
  end;
  Result := ProjectObjToScriptHandle(Decal);
end;
{ @end $6B3FC0 }

{ @routine $6B406C DScriptGetDecalDataByHandle }
procedure DScriptGetDecalDataByHandle(dechnd: Integer; var w, h, x, z, texoff0, texoff1, scale0, scale1, texscale0, texscale1, texang, eps: Single; var texrot, texscale, texoff, texoffrot: Boolean; var libmat, decname: AnsiString); stdcall;
var
  Decal: TXDecal;
begin
  Decal := DMScript.GetDecalByHandle(dechnd);
  if Decal <> nil then
  begin
    w := Decal.Width;
    h := Decal.Height;
    x := Decal.FPosition.FCoords[0];
    z := Decal.FPosition.FCoords[2];
    texoff0 := Decal.TexOffset[0];
    texoff1 := Decal.TexOffset[1];
    scale0 := Decal.ScaleFactor[0];
    scale1 := Decal.ScaleFactor[1];
    texscale0 := Decal.TexScale[0];
    texscale1 := Decal.TexScale[1];
    texang := Decal.GetTexRollAngle;
    eps := Decal.Epsilon;
    texrot := Decal.FTexRotateEnable;
    texscale := Decal.FTexScaleEnable;
    texoff := Decal.FTexOffsetEnable;
    texoffrot := Decal.FTexOffsetByRotate;
    libmat := Decal.Material.LibMaterialName;
    decname := Decal.FName;
  end;
end;
{ @end $6B406C }

{ @routine $6B415C DScriptSetDecalDataByHandle }
procedure DScriptSetDecalDataByHandle(dechnd: Integer; w, h, x, z, texoff0, texoff1, scale0, scale1, texscale0, texscale1, texang, eps: Single; texrot, texscale, texoff, texoffrot: Boolean; libmat, decname: AnsiString); stdcall;
var
  Decal: TXDecal;
begin
  Decal := DMScript.GetDecalByHandle(dechnd);
  if Decal <> nil then
  begin
    Decal.SetWidth(w);
    Decal.SetHeight(h);
    Decal.FPosition.SetCoordinate(0, x);
    Decal.FPosition.SetCoordinate(2, z);
    Decal.TexOffset := AffineVectorMake(texoff0, texoff1, Decal.TexOffset[2]);
    Decal.SetScaleFactor(AffineVectorMake(scale0, scale1, Decal.ScaleFactor[2]));
    Decal.TexScale := AffineVectorMake(texscale0, texscale1, Decal.TexScale[2]);
    Decal.SetTexRollAngle(texang);
    Decal.SetEpsilon(eps);
    Decal.FTexRotateEnable := texrot;
    Decal.FTexScaleEnable := texscale;
    Decal.FTexOffsetEnable := texoff;
    Decal.FTexOffsetByRotate := texoffrot;
    Decal.Material.SetLibMaterialName(libmat);
    Decal.FName := decname;
  end;
end;
{ @end $6B415C }

{ @routine $6B42C4 DScriptGetDecalNameByHandle }
function DScriptGetDecalNameByHandle(dechnd: Integer): AnsiString; stdcall;
var
  Decal: TXDecal;
begin
  Decal := DMScript.GetDecalByHandle(dechnd);
  if Decal <> nil then
    Result := Decal.FName
  else
    Result := '';
end;
{ @end $6B42C4 }

{ @routine $6B42FC DScriptSetDecalNameByHandle }
procedure DScriptSetDecalNameByHandle(dechnd: Integer; decname: AnsiString); stdcall;
var
  Decal: TXDecal;
begin
  Decal := DMScript.GetDecalByHandle(dechnd);
  if Decal <> nil then
    Decal.FName := decname;
end;
{ @end $6B42FC }

{ @routine $6B435C DScriptGetDecalPositionByHandle }
procedure DScriptGetDecalPositionByHandle(dechnd: Integer; var x, z: Single); stdcall;
var
  Decal: TXDecal;
begin
  Decal := DMScript.GetDecalByHandle(dechnd);
  if Decal <> nil then
  begin
    x := Decal.FPosition.FCoords[0];
    z := Decal.FPosition.FCoords[2];
  end;
end;
{ @end $6B435C }

{ @routine $6B438C DScriptSetDecalPositionByHandle }
procedure DScriptSetDecalPositionByHandle(dechnd: Integer; x, z: Single); stdcall;
var
  Decal: TXDecal;
begin
  Decal := DMScript.GetDecalByHandle(dechnd);
  if Decal <> nil then
    Decal.FPosition.SetAsAffineVector(AffineVectorMake(x, Decal.FPosition.FCoords[1], z));
end;
{ @end $6B438C }

{ @routine $6B43D0 DScriptGetDecalTexRollAngleByHandle }
function DScriptGetDecalTexRollAngleByHandle(dechnd: Integer): Single; stdcall;
var
  Decal: TXDecal;
begin
  Decal := DMScript.GetDecalByHandle(dechnd);
  if Decal <> nil then
    Result := Decal.GetTexRollAngle
  else
    Result := 0;
end;
{ @end $6B43D0 }

{ @routine $6B4400 DScriptSetDecalTexRollAngleByHandle }
procedure DScriptSetDecalTexRollAngleByHandle(dechnd: Integer; texrollangle: Single); stdcall;
var
  Decal: TXDecal;
begin
  Decal := DMScript.GetDecalByHandle(dechnd);
  if Decal <> nil then
    Decal.SetTexRollAngle(texrollangle);
end;
{ @end $6B4400 }

{ @routine $6B4420 DScriptGetDecalTexFlipVerticalByHandle }
function DScriptGetDecalTexFlipVerticalByHandle(dechnd: Integer): Boolean; stdcall;
var
  Decal: TXDecal;
begin
  Decal := DMScript.GetDecalByHandle(dechnd);
  if Decal <> nil then
    Result := Decal.FTexFlipVertical
  else
    Result := False;
end;
{ @end $6B4420 }

{ @routine $6B4444 DScriptSetDecalTexFlipVerticalByHandle }
procedure DScriptSetDecalTexFlipVerticalByHandle(dechnd: Integer; texflipvertical: Boolean); stdcall;
var
  Decal: TXDecal;
begin
  Decal := DMScript.GetDecalByHandle(dechnd);
  if Decal <> nil then
    Decal.FTexFlipVertical := texflipvertical;
end;
{ @end $6B4444 }

{ @routine $6B4468 DScriptGetDecalParentHndByHandle }
function DScriptGetDecalParentHndByHandle(dechnd: Integer): Integer; stdcall;
var
  Decal: TXDecal;
begin
  Decal := DMScript.GetDecalByHandle(dechnd);
  if Decal <> nil then
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    Result := ProjectObjToScriptHandle(DMScript.GetGameObjectByHandle(Decal.Tag))
    {$ELSE}
    Result := Decal.Tag
    {$ENDIF}{$ELSE}
    Result := Decal.Tag
    {$ENDIF}
  else
    Result := 0;
end;
{ @end $6B4468 }

{ @routine $6B4488 DScriptSetDecalParentHndByHandle }
procedure DScriptSetDecalParentHndByHandle(dechnd, parenthnd: Integer); stdcall;
var
  Decal: TXDecal;
  Previous, Current: TXGameObject;
begin
  Decal := DMScript.GetDecalByHandle(dechnd);
  if Decal <> nil then
  begin
    Previous := DMScript.GetGameObjectByHandle(Decal.Tag);
    Current := DMScript.GetGameObjectByHandle(parenthnd);
    if Previous <> nil then
    begin
      Previous.FDecal := nil;
      Decal.Tag := 0;
    end;
    if Current <> nil then
    begin
      Current.FDecal := Decal;
      Decal.Tag := PtrInt(Current);
    end;
  end;
end;
{ @end $6B4488 }

{ @routine $6B44E0 DScriptDoDecalPositionChangedByHandle }
procedure DScriptDoDecalPositionChangedByHandle(dechnd: Integer); stdcall;
var
  Decal: TXDecal;
begin
  Decal := DMScript.GetDecalByHandle(dechnd);
  if Decal <> nil then
    Decal.CoordinateChanged(Decal.FPosition);
end;
{ @end $6B44E0 }

{ @routine $6B4504 DScriptDoDecalSeasonChangedByHandle }
procedure DScriptDoDecalSeasonChangedByHandle(dechnd: Integer); stdcall;
var
  Decal: TXDecal;
begin
  Decal := DMScript.GetDecalByHandle(dechnd);
  if Decal <> nil then
    Decal.SeasonChanged;
end;
{ @end $6B4504 }

{ @routine $6B4524 DScriptDecalManagerGetDecalIndexByHandle }
function DScriptDecalManagerGetDecalIndexByHandle(dechnd: Integer): Integer; stdcall;
var
  Decal: TXDecal;
begin
  Decal := DMScript.GetDecalByHandle(dechnd);
  if Decal <> nil then
    Result := TXDecalManager(DMScript.FProject.GetDecalManager).GetDecalIndex(Decal)
  else
    Result := -1;
end;
{ @end $6B4524 }

{ @routine $6B455C DScriptDecalManagerGetDecalHandleByName }
function DScriptDecalManagerGetDecalHandleByName(decname: AnsiString): Integer; stdcall;
var
  Decal: TXDecal;
begin
  Decal := TXDecalManager(DMScript.FProject.GetDecalManager).GetDecal(decname);
  Result := ProjectObjToScriptHandle(Decal);
end;
{ @end $6B455C }

{ @routine $6B45B4 DScriptDecalManagerGetDecalHandleByNameExt }
function DScriptDecalManagerGetDecalHandleByNameExt(decname, libmatname: AnsiString): Integer; stdcall;
begin
  Result := ProjectObjToScriptHandle(TXDecalManager(DMScript.FProject.GetDecalManager).GetDecal(decname, libmatname));
end;
{ @end $6B45B4 }

{ @routine $6B461C DScriptDecalManagerGetDecalHandleByIndex }
function DScriptDecalManagerGetDecalHandleByIndex(decindex: Integer): Integer; stdcall;
begin
  Result := ProjectObjToScriptHandle(TXDecalManager(DMScript.FProject.GetDecalManager).GetDecal(decindex));
end;
{ @end $6B461C }

{ @routine $6B4638 DScriptDecalManagerGetDecalCount }
function DScriptDecalManagerGetDecalCount: Integer; stdcall;
begin
  Result := TXDecalManager(DMScript.FProject.GetDecalManager).GetDecalCount;
end;
{ @end $6B4638 }

{ @routine $6B464C DScriptDecalManagerClear }
procedure DScriptDecalManagerClear; stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  Mgr: TXDecalManager;
  I: Integer;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Mgr := TXDecalManager(DMScript.FProject.GetDecalManager);
  if Mgr <> nil then
    for I := Mgr.GetDecalCount - 1 downto 0 do
      ScriptUnregisterObj(Mgr.GetDecal(I));
  {$ENDIF}{$ENDIF}
  TXDecalManager(DMScript.FProject.GetDecalManager).Clear;
end;
{ @end $6B464C }

{ @routine $6B4660 DScriptAddObjectToDestroyList }
procedure DScriptAddObjectToDestroyList(handle: Integer); stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  Obj: TObject;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Obj := ScriptHandleToObj(handle);
  if Obj <> nil then
    DMScript.FProject.GetSpacePartition.AddToDestroyList(Obj);
  {$ELSE}
  DMScript.FProject.GetSpacePartition.AddToDestroyList(TObject(PtrInt(handle)));
  {$ENDIF}{$ELSE}
  DMScript.FProject.GetSpacePartition.AddToDestroyList(TObject(PtrInt(handle)));
  {$ENDIF}
end;
{ @end $6B4660 }

{ @routine $6B467C DScriptIsEditor }
function DScriptIsEditor: Boolean; stdcall;
begin
  {$IFDEF EDITOR}
  Result := True;
  {$ELSE}
  Result := False;
  {$ENDIF}
end;
{ @end $6B467C }

{ @routine $6B4680 DScriptIsEngine }
function DScriptIsEngine: Boolean; stdcall;
begin
  {$IFDEF COMPANION}
  Result := False;
  {$ELSE}
  Result := True;
  {$ENDIF}
end;
{ @end $6B4680 }

{ @routine $6B4684 DScriptIsEditorAIX }
function DScriptIsEditorAIX: Boolean; stdcall;
begin
  Result := False;
end;
{ @end $6B4684 }

{ @routine $6B4688 DScriptApplicationInvalidate }
function DScriptApplicationInvalidate(const framespersecond: Single): Boolean; stdcall;
begin
  if not ((DMScript.FProject.FViewer.FramesPerSecond >= framespersecond)) then
  begin
    DMScript.FProject.FCadencer.Progress;
    DMScript.FProject.FViewer.Invalidate;
    Result := True;
    Exit;
  end
  else
  begin
    DMScript.FProject.FViewer.CalcPerformanceMonitor(0);
    Result := False;
    Exit;
  end;
end;
{ @end $6B4688 }

{ @routine $6B46E0 DScriptApplicationProcessMessages }
procedure DScriptApplicationProcessMessages; stdcall;
begin
  DMScript.FProject.ProcessMessages;
end;
{ @end $6B46E0 }

{ @routine $6B46F0 DScriptFrameCount }
function DScriptFrameCount: Integer; stdcall;
begin
  Result := DMScript.FProject.FViewer.FrameCount;
end;
{ @end $6B46F0 }

{ @routine $6B4704 DScriptLastFrameTime }
function DScriptLastFrameTime: Single; stdcall;
begin
  Result := DMScript.FProject.FViewer.LastFrameTime;
end;
{ @end $6B4704 }

{ @routine $6B4720 DScriptResetPerformanceMonitor }
procedure DScriptResetPerformanceMonitor; stdcall;
begin
  DMScript.FProject.FViewer.ResetPerformanceMonitor;
end;
{ @end $6B4720 }

{ @routine $6B4734 DScriptGetAppSaveDirectoryPath }
function DScriptGetAppSaveDirectoryPath: AnsiString; stdcall;
begin
  Result := OSWGetAppSaveDirectoryPath;
end;
{ @end $6B4734 }

{ @routine $6B4744 DScriptGetFogEnable }
function DScriptGetFogEnable: Boolean; stdcall;
begin
  Result := DMScript.FProject.FViewer.GetBuffer.FogEnabled;
end;
{ @end $6B4744 }

{ @routine $6B475C DScriptSetFogEnable }
procedure DScriptSetFogEnable(const val: Boolean); stdcall;
begin
  DMScript.FProject.FViewer.GetBuffer.SetFogEnable(val);
end;
{ @end $6B475C }

{ @routine $6B477C DScriptResourceLODActorLibraryFullRequestPools }
procedure DScriptResourceLODActorLibraryFullRequestPools; stdcall;
var
  I, P: Integer;
begin
  for P := 0 to DMScript.FProject.FPlayers.Count - 1 do
    for I := 0 to DMScript.FProject.FPlayers.GetPlayer(P).CountOfGameObject - 1 do
    begin
      TXGameObject(DMScript.FProject.FPlayers.GetPlayer(P).GetGameObject(I)).UnrequestPoolsChildren;
      TXGameObject(DMScript.FProject.FPlayers.GetPlayer(P).GetGameObject(I)).RequestPoolsChildren;
    end;
end;
{ @end $6B477C }

{ @routine $6B4804 DScriptResourceLODActorLibraryFullReload }
procedure DScriptResourceLODActorLibraryFullReload; stdcall;
var
  I, P, ActorIndex: Integer;
begin
  for P := 0 to DMScript.FProject.FPlayers.Count - 1 do
    for I := 0 to DMScript.FProject.FPlayers.GetPlayer(P).CountOfGameObject - 1 do
      TXGameObject(DMScript.FProject.FPlayers.GetPlayer(P).GetGameObject(I)).UnrequestPoolsChildren;
  for ActorIndex := 0 to DMScript.FProject.Resources.FLODActorLibrary.Count - 1 do
    if DMScript.FProject.Resources.FLODActorLibrary.GetLibItems(ActorIndex).GetLODActorLoaded then
    begin
      DMScript.FProject.Resources.FLODActorLibrary.GetLibItems(ActorIndex).Unload;
      DMScript.FProject.Resources.FLODActorLibrary.GetLibItems(ActorIndex).Load;
    end;
  for P := 0 to DMScript.FProject.FPlayers.Count - 1 do
    for I := 0 to DMScript.FProject.FPlayers.GetPlayer(P).CountOfGameObject - 1 do
      TXGameObject(DMScript.FProject.FPlayers.GetPlayer(P).GetGameObject(I)).RequestPoolsChildren;
end;
{ @end $6B4804 }

{ @routine $6B4950 DScriptResourceLODActorLibraryDestroyImposterHandles }
procedure DScriptResourceLODActorLibraryDestroyImposterHandles; stdcall;
begin
  DMScript.FProject.Resources.FLODActorLibrary.DestroyImposterHandles;
end;
{ @end $6B4950 }

{ @routine $6B4968 DScriptGetResourceLODActorLibraryCount }
function DScriptGetResourceLODActorLibraryCount: Integer; stdcall;
begin
  Result := TCollection(DMScript.FProject.Resources.FLODActorLibrary).Count;
end;
{ @end $6B4968 }

{ @routine $6B4980 DScriptGetResourceLODActorLibraryLibActorNameByIndex }
function DScriptGetResourceLODActorLibraryLibActorNameByIndex(index: Integer): AnsiString; stdcall;
var
  LODActorLibItem: TXLODActorLibItem;
begin
  LODActorLibItem := DMScript.FProject.Resources.FLODActorLibrary.GetLibItems(index);
  if LODActorLibItem <> nil then
    Result := LODActorLibItem.GetLibActorName
  else
    Result := '';
end;
{ @end $6B4980 }

{ @routine $6B49C0 DScriptGetResourceLODActorLibraryLibActorHandleByIndex }
function DScriptGetResourceLODActorLibraryLibActorHandleByIndex(index: Integer): Integer; stdcall;
var
  LODActorLibItem: TXLODActorLibItem;
begin
  LODActorLibItem := DMScript.FProject.Resources.FLODActorLibrary.GetLibItems(index);
  if LODActorLibItem <> nil then
    Result := ProjectObjToScriptHandle(LODActorLibItem.FActor)
  else
    Result := 0;
end;
{ @end $6B49C0 }

{ @routine $6B49EC DScriptResourceTexturesReload }
procedure DScriptResourceTexturesReload; stdcall;
begin
  DMScript.FProject.Resources.UnloadTextures(True);
end;
{ @end $6B49EC }

{ @routine $6B4A00 DScriptGetResourceTexturesLODBias }
procedure DScriptGetResourceTexturesLODBias(matname, matlib: AnsiString; gohnd: Integer; var enabled: Boolean; var min, max: Single; var baselevel, maxlevel: Integer); stdcall;
var
  Obj: TXGameObject;
  Material: TOSWLibMaterial;
begin
  if gohnd <> 0 then Obj := DMScript.GetGameObjectByHandle(gohnd)
  else Obj := nil;
  if Obj <> nil then Material := Obj.GetLibMaterial
  else Material := DMScript.FProject.Resources.FMaterialLibraryInterfaceCollection.GetLibMaterial(matname, matlib);
  if Material <> nil then
  begin
    enabled := Material.Material.GetTexture.GetMipmapControlEnabled;
    min := Material.Material.GetTexture.GetMipmapControlMinLOD;
    max := Material.Material.GetTexture.GetMipmapControlMaxLOD;
    baselevel := Material.Material.GetTexture.GetMipmapControlBaseLevel;
    maxlevel := Material.Material.GetTexture.GetMipmapControlMaxLevel;
  end;
end;
{ @end $6B4A00 }

{ @routine $6B4AEC DScriptSetResourceTexturesLODBias }
procedure DScriptSetResourceTexturesLODBias(matname, matlib: AnsiString; gohnd: Integer; enabled: Boolean; min, max: Single; baselevel, maxlevel: Integer); stdcall;
var
  Obj: TXGameObject;
  Material: TOSWLibMaterial;
begin
  if gohnd <> 0 then Obj := DMScript.GetGameObjectByHandle(gohnd)
  else Obj := nil;
  if Obj <> nil then Material := Obj.GetLibMaterial
  else Material := DMScript.FProject.Resources.FMaterialLibraryInterfaceCollection.GetLibMaterial(matname, matlib);
  if Material <> nil then
  begin
    Material.Material.GetTexture.SetMipmapControlEnabled(enabled);
    Material.Material.GetTexture.SetMipmapControlMinLOD(min);
    Material.Material.GetTexture.SetMipmapControlMaxLOD(max);
    Material.Material.GetTexture.SetMipmapControlBaseLevel(baselevel);
    Material.Material.GetTexture.SetMipmapControlMaxLevel(maxlevel);
    Material.Material.GetTexture.DestroyHandles;
    Material.SetRequested(False);
  end;
end;
{ @end $6B4AEC }

{ @routine $6B4BE4 DScriptGetOGLTextureLODBias }
function DScriptGetOGLTextureLODBias: Single; stdcall;
begin
  Result := vTextureLODBias;
end;
{ @end $6B4BE4 }

{ @routine $6B4BF4 DScriptSetOGLTextureLODBias }
procedure DScriptSetOGLTextureLODBias(bias: Single); stdcall;
begin
  vTextureLODBias := bias;
end;
{ @end $6B4BF4 }

{ @routine $6B4C08 DScriptGetLibActorHandleByLibActorName }
function DScriptGetLibActorHandleByLibActorName(libactorname: AnsiString): Integer; stdcall;
var
  Item: TXLODActorLibItem;
begin
  Item := DMScript.FProject.Resources.FLODActorLibrary.GetLibItemsByName(libactorname);
  if Item <> nil then Result := ProjectObjToScriptHandle(Item.FActor) else Result := 0;
end;
{ @end $6B4C08 }

{ @routine $6B4C6C DScriptLibActorReloadByHandle }
procedure DScriptLibActorReloadByHandle(libactorhandle: Integer); stdcall;
var
  Actor: TXLODActor;
  P, J: Integer;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if Actor <> nil then
  begin
    for P := 0 to DMScript.FProject.FPlayers.Count - 1 do
      for J := 0 to DMScript.FProject.FPlayers.GetPlayer(P).CountOfGameObject - 1 do
        TXGameObject(DMScript.FProject.FPlayers.GetPlayer(P).GetGameObject(J)).UnRequestPoolsChildrenByLODActor(Actor);
    TXLODActorLibItem(Actor.LibItemOwner).Unload;
    TXLODActorLibItem(Actor.LibItemOwner).Load;
    for P := 0 to DMScript.FProject.FPlayers.Count - 1 do
      for J := 0 to DMScript.FProject.FPlayers.GetPlayer(P).CountOfGameObject - 1 do
        TXGameObject(DMScript.FProject.FPlayers.GetPlayer(P).GetGameObject(J)).RequestPoolsChildrenByLODActor(Actor);
  end;
end;
{ @end $6B4C6C }

{ @routine $6B4D84 DScriptLibActorRequestPoolsByHandle }
procedure DScriptLibActorRequestPoolsByHandle(libactorhandle: Integer); stdcall;
var
  Actor: TXLODActor;
  P, J: Integer;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if Actor <> nil then
  begin
    for P := 0 to DMScript.FProject.FPlayers.Count - 1 do
      for J := 0 to DMScript.FProject.FPlayers.GetPlayer(P).CountOfGameObject - 1 do
        TXGameObject(DMScript.FProject.FPlayers.GetPlayer(P).GetGameObject(J)).UnRequestPoolsChildrenByLODActor(Actor);
    for P := 0 to DMScript.FProject.FPlayers.Count - 1 do
      for J := 0 to DMScript.FProject.FPlayers.GetPlayer(P).CountOfGameObject - 1 do
        TXGameObject(DMScript.FProject.FPlayers.GetPlayer(P).GetGameObject(J)).RequestPoolsChildrenByLODActor(Actor);
  end;
end;
{ @end $6B4D84 }

{ @routine $6B4E80 DScriptLibActorLoadByHandle }
procedure DScriptLibActorLoadByHandle(libactorhandle: Integer; filename: AnsiString); stdcall;
var
  Actor: TXLODActor;
  P, J: Integer;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if Actor <> nil then
  begin
    for P := 0 to DMScript.FProject.FPlayers.Count - 1 do
      for J := 0 to DMScript.FProject.FPlayers.GetPlayer(P).CountOfGameObject - 1 do
        TXGameObject(DMScript.FProject.FPlayers.GetPlayer(P).GetGameObject(J)).UnRequestPoolsChildrenByLODActor(Actor);
    TXLODActorLibItem(Actor.LibItemOwner).Unload;
    TXLODActorLibItem(Actor.LibItemOwner).SetLODActorFileName(filename);
    TXLODActorLibItem(Actor.LibItemOwner).Load;
    for P := 0 to DMScript.FProject.FPlayers.Count - 1 do
      for J := 0 to DMScript.FProject.FPlayers.GetPlayer(P).CountOfGameObject - 1 do
        TXGameObject(DMScript.FProject.FPlayers.GetPlayer(P).GetGameObject(J)).RequestPoolsChildrenByLODActor(Actor);
  end;
end;
{ @end $6B4E80 }

{ @routine $6B4FDC DScriptLibActorSaveByHandle }
procedure DScriptLibActorSaveByHandle(libactorhandle: Integer; filename: AnsiString); stdcall;
var
  LODActor: TXLODActor;
begin
  LODActor := DMScript.GetLODActorByHandle(libactorhandle);
  if LODActor <> nil then
    LODActor.SaveToFile(filename);
end;
{ @end $6B4FDC }

{ @routine $6B5034 DScriptLibActorGetMeshPoolDistIMByHandle }
procedure DScriptLibActorGetMeshPoolDistIMByHandle(libactorhandle: Integer); stdcall;
var
  LODActor: TXLODActor;
begin
  LODActor := DMScript.GetLODActorByHandle(libactorhandle);
  if LODActor <> nil then
    LODActor.GetMeshPoolDistIM;
end;
{ @end $6B5034 }

{ @routine $6B5054 DScriptLibActorPrepareDistanceMaxByHandle }
procedure DScriptLibActorPrepareDistanceMaxByHandle(libactorhandle: Integer); stdcall;
var
  LODActor: TXLODActor;
begin
  LODActor := DMScript.GetLODActorByHandle(libactorhandle);
  if LODActor <> nil then
    LODActor.PrepareDistanceMax;
end;
{ @end $6B5054 }

{ @routine $6B5074 DScriptLibActorDestroyImposterHandlesByHandle }
procedure DScriptLibActorDestroyImposterHandlesByHandle(libactorhandle: Integer); stdcall;
var
  LODActor: TXLODActor;
begin
  LODActor := DMScript.GetLODActorByHandle(libactorhandle);
  if LODActor <> nil then
    LODActor.DestroyImposterHandles;
end;
{ @end $6B5074 }

{ @routine $6B5094 DScriptLibActorShaderLODListCalcMinMaxByHandle }
procedure DScriptLibActorShaderLODListCalcMinMaxByHandle(libactorhandle: Integer; var min, max, minim, maxim: Single); stdcall;
var
  Actor: TXLODActor;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if Actor <> nil then
    Actor.ShaderLODList.CalcMinMax;
end;
{ @end $6B5094 }

{ @routine $6B50B8 DScriptGetLibActorDistanceMaxByHandle }
function DScriptGetLibActorDistanceMaxByHandle(libactorhandle: Integer): Single; stdcall;
var
  Actor: TXLODActor;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if Actor <> nil then
    Result := Actor.DistanceMax
  else
    Result := 0;
end;
{ @end $6B50B8 }

{ @routine $6B50E8 DScriptSetLibActorDistanceMaxByHandle }
procedure DScriptSetLibActorDistanceMaxByHandle(libactorhandle: Integer; distmax: Single); stdcall;
var
  LODActor: TXLODActor;
begin
  LODActor := DMScript.GetLODActorByHandle(libactorhandle);
  if LODActor <> nil then
    LODActor.SetDistanceMax(distmax);
end;
{ @end $6B50E8 }

{ @routine $6B5108 DScriptGetLibActorMeshPoolDataByHandle }
procedure DScriptGetLibActorMeshPoolDataByHandle(libactorhandle: Integer; var pooled: Boolean; var childpooled: Integer; var poolmindist: Single; var poolmaxdist: Single; var childpoolmaxdist: Single); stdcall;
var
  Actor: TXLODActor;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if Actor <> nil then
  begin
    pooled := Actor.MeshPooled;
    childpooled := Ord(Actor.MeshChildPooled);
    poolmindist := Actor.MeshPoolMinDist;
    poolmaxdist := Actor.MeshPoolMaxDist;
    childpoolmaxdist := Actor.MeshChildPoolMaxDist;
  end;
end;
{ @end $6B5108 }

{ @routine $6B515C DScriptSetLibActorMeshPoolDataByHandle }
procedure DScriptSetLibActorMeshPoolDataByHandle(libactorhandle: Integer; pooled: Boolean; childpooled: Integer; poolmindist, poolmaxdist, childpoolmaxdist: Single); stdcall;
var
  Actor: TXLODActor;
  P, J: Integer;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if Actor <> nil then
  begin
    for P := 0 to DMScript.FProject.FPlayers.Count - 1 do
      for J := 0 to DMScript.FProject.FPlayers.GetPlayer(P).CountOfGameObject - 1 do
        TXGameObject(DMScript.FProject.FPlayers.GetPlayer(P).GetGameObject(J)).UnRequestPoolsChildrenByLODActor(Actor);
    Actor.MeshPooled := pooled;
    Actor.MeshChildPooled := TXPoolOption(childpooled);
    Actor.SetMeshPoolMinDist(poolmindist);
    Actor.SetMeshPoolMaxDist(poolmaxdist);
    Actor.SetMeshChildPoolMaxDist(childpoolmaxdist);
    for P := 0 to DMScript.FProject.FPlayers.Count - 1 do
      for J := 0 to DMScript.FProject.FPlayers.GetPlayer(P).CountOfGameObject - 1 do
        TXGameObject(DMScript.FProject.FPlayers.GetPlayer(P).GetGameObject(J)).RequestPoolsChildrenByLODActor(Actor);
  end;
end;
{ @end $6B515C }

{ @routine $6B5290 DScriptGetLibActorShaderLODListDataByHandle }
procedure DScriptGetLibActorShaderLODListDataByHandle(libactorhandle: Integer; var enabled: Boolean; var childpooled: Integer; var childpoolmax: Single); stdcall;
var
  Actor: TXLODActor;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if Actor <> nil then
  begin
    enabled := Actor.ShaderLODList.Enabled;
    childpooled := Ord(Actor.ShaderLODList.ChildPooled);
    childpoolmax := Actor.ShaderLODList.ChildPoolMax;
  end;
end;
{ @end $6B5290 }

{ @routine $6B52CC DScriptSetLibActorShaderLODListDataByHandle }
procedure DScriptSetLibActorShaderLODListDataByHandle(libactorhandle: Integer; enabled: Boolean; childpooled: Integer; childpoolmax: Single); stdcall;
var
  Actor: TXLODActor;
  P, J: Integer;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if Actor <> nil then
  begin
    for P := 0 to DMScript.FProject.FPlayers.Count - 1 do
      for J := 0 to DMScript.FProject.FPlayers.GetPlayer(P).CountOfGameObject - 1 do
        TXGameObject(DMScript.FProject.FPlayers.GetPlayer(P).GetGameObject(J)).UnRequestPoolsChildrenByLODActor(Actor);
    Actor.ShaderLODList.Enabled := enabled;
    Actor.ShaderLODList.ChildPooled := TXPoolOption(childpooled);
    Actor.ShaderLODList.SetChildPoolMax(childpoolmax);
    for P := 0 to DMScript.FProject.FPlayers.Count - 1 do
      for J := 0 to DMScript.FProject.FPlayers.GetPlayer(P).CountOfGameObject - 1 do
        TXGameObject(DMScript.FProject.FPlayers.GetPlayer(P).GetGameObject(J)).RequestPoolsChildrenByLODActor(Actor);
  end;
end;
{ @end $6B52CC }

{ @routine $6B53E4 DScriptLibActorShaderLODListClearByHandle }
procedure DScriptLibActorShaderLODListClearByHandle(libactorhandle: Integer); stdcall;
var
  Actor: TXLODActor;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if Actor <> nil then
    Actor.ShaderLODList.Clear;
end;
{ @end $6B53E4 }

{ @routine $6B5408 DScriptLibActorShaderLODListAddByHandle }
function DScriptLibActorShaderLODListAddByHandle(libactorhandle: Integer): Integer; stdcall;
var
  Actor: TXLODActor;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if Actor <> nil then
  begin
    Actor.ShaderLODList.Add;
    Result := Actor.ShaderLODList.Count - 1;
  end
  else
    Result := -1;
end;
{ @end $6B5408 }

{ @routine $6B5440 DScriptGetLibActorShaderLODListCountByHandle }
function DScriptGetLibActorShaderLODListCountByHandle(libactorhandle: Integer): Integer; stdcall;
var
  Actor: TXLODActor;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if Actor <> nil then
    Result := Actor.ShaderLODList.Count
  else
    Result := 0;
end;
{ @end $6B5440 }

{ @routine $6B5468 DScriptGetLibActorShaderLODDataByHandleByIndex }
procedure DScriptGetLibActorShaderLODDataByHandleByIndex(libactorhnd, shaderlodlistind: Integer; var shaderid, shaderidnobones, shaderidim: Integer; var matdisableinimmode, norenderinimmode: Boolean; var mindist, maxdist, mindistim, maxdistim: Single); stdcall;
var
  Actor: TXLODActor;
  Item: TXShaderLOD;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhnd);
  if (Actor <> nil) and (shaderlodlistind >= 0) and (shaderlodlistind < Actor.ShaderLODList.Count) then
  begin
    Item := Actor.ShaderLODList.Get(shaderlodlistind);
    shaderid := Item.ShaderID;
    shaderidnobones := Item.ShaderIDNoBones;
    shaderidim := Item.ShaderIDIM;
    matdisableinimmode := Item.MatDisableInIMMode;
    norenderinimmode := Item.NoRenderInIMMode;
    mindist := Item.MinDist;
    maxdist := Item.MaxDist;
    mindistim := Item.MinDistIM;
    maxdistim := Item.MaxDistIM;
  end;
end;
{ @end $6B5468 }

{ @routine $6B54F4 DScriptSetLibActorShaderLODDataByHandleByIndex }
procedure DScriptSetLibActorShaderLODDataByHandleByIndex(libactorhnd, shaderlodlistind: Integer; var shaderid, shaderidnobones, shaderidim: Integer; var matdisableinimmode, norenderinimmode: Boolean; var mindist, maxdist, mindistim, maxdistim: Single); stdcall;
var
  Actor: TXLODActor;
  Item: TXShaderLOD;
  P, J: Integer;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhnd);
  if (Actor <> nil) and (shaderlodlistind >= 0) and (shaderlodlistind < Actor.ShaderLODList.Count) then
  begin
    for P := 0 to DMScript.FProject.FPlayers.Count - 1 do
      for J := 0 to DMScript.FProject.FPlayers.GetPlayer(P).CountOfGameObject - 1 do
        TXGameObject(DMScript.FProject.FPlayers.GetPlayer(P).GetGameObject(J)).UnRequestPoolsChildrenByLODActor(Actor);
    Item := Actor.ShaderLODList.Get(shaderlodlistind);
    Item.ShaderID := shaderid;
    Item.ShaderIDNoBones := shaderidnobones;
    Item.ShaderIDIM := shaderidim;
    Item.MatDisableInIMMode := matdisableinimmode;
    Item.NoRenderInIMMode := norenderinimmode;
    Item.SetMinDist(mindist);
    Item.SetMaxDist(maxdist);
    Item.SetMinDistIM(mindistim);
    Item.SetMaxDistIM(maxdistim);
    Actor.ShaderLODList.CalcMinMax;
    Actor.SetDistanceMax(Actor.ShaderLODList.MaxDist);
    for P := 0 to DMScript.FProject.FPlayers.Count - 1 do
      for J := 0 to DMScript.FProject.FPlayers.GetPlayer(P).CountOfGameObject - 1 do
        TXGameObject(DMScript.FProject.FPlayers.GetPlayer(P).GetGameObject(J)).RequestPoolsChildrenByLODActor(Actor);
  end;
end;
{ @end $6B54F4 }

{ @routine $6B569C DScriptLibActorDynamicUniformsClearByHandle }
procedure DScriptLibActorDynamicUniformsClearByHandle(libactorhandle: Integer); stdcall;
var
  Actor: TXLODActor;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if (Actor <> nil) and (Actor.DynamicUniforms <> nil) then
    Actor.DynamicUniforms.Clear;
end;
{ @end $6B569C }

{ @routine $6B56C8 DScriptLibActorDynamicUniformsAddByHandle }
function DScriptLibActorDynamicUniformsAddByHandle(libactorhandle: Integer): Integer; stdcall;
var
  Actor: TXLODActor;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if (Actor <> nil) and (Actor.DynamicUniforms <> nil) then
  begin
    Actor.DynamicUniforms.Add;
    Result := Actor.DynamicUniforms.Count - 1;
  end
  else
    Result := -1;
end;
{ @end $6B56C8 }

{ @routine $6B570C DScriptGetLibActorDynamicUniformsCountByHandle }
function DScriptGetLibActorDynamicUniformsCountByHandle(libactorhandle: Integer): Integer; stdcall;
var
  Actor: TXLODActor;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if (Actor <> nil) and (Actor.DynamicUniforms <> nil) then
    Result := Actor.DynamicUniforms.Count
  else
    Result := 0;
end;
{ @end $6B570C }

{ @routine $6B573C DScriptGetLibActorDynamicUniformsDataByHandleByIndex }
procedure DScriptGetLibActorDynamicUniformsDataByHandleByIndex(libactorhandle, dynuniind: Integer; var ui: Integer; var uv0x, uv0y, uv0z, uv0w, uv1x, uv1y, uv1z, uv1w, uv2x, uv2y, uv2z, uv2w, uv3x, uv3y, uv3z, uv3w: Single); stdcall;
var
  Actor: TXLODActor;
  Item: TXDynamicUniform;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if (Actor <> nil) and (Actor.DynamicUniforms <> nil) and (dynuniind >= 0) and (dynuniind < Actor.DynamicUniforms.Count) then
  begin
    Item := Actor.DynamicUniforms.Get(dynuniind);
    ui := Item.UniformIndex;
    uv0x := Item.Components[0][0];
    uv0y := Item.Components[0][1];
    uv0z := Item.Components[0][2];
    uv0w := Item.Components[0][3];
    uv1x := Item.Components[1][0];
    uv1y := Item.Components[1][1];
    uv1z := Item.Components[1][2];
    uv1w := Item.Components[1][3];
    uv2x := Item.Components[2][0];
    uv2y := Item.Components[2][1];
    uv2z := Item.Components[2][2];
    uv2w := Item.Components[2][3];
    uv3x := Item.Components[3][0];
    uv3y := Item.Components[3][1];
    uv3z := Item.Components[3][2];
    uv3w := Item.Components[3][3];
  end;
end;
{ @end $6B573C }

{ @routine $6B5820 DScriptSetLibActorDynamicUniformsDataByHandleByIndex }
procedure DScriptSetLibActorDynamicUniformsDataByHandleByIndex(libactorhandle, dynuniind: Integer; ui: Integer; uv0x, uv0y, uv0z, uv0w, uv1x, uv1y, uv1z, uv1w, uv2x, uv2y, uv2z, uv2w, uv3x, uv3y, uv3z, uv3w: Single); stdcall;
var
  Actor: TXLODActor;
  Item: TXDynamicUniform;
  Values: TMatrix;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if (Actor <> nil) and (Actor.DynamicUniforms <> nil) and (dynuniind >= 0) and (dynuniind < Actor.DynamicUniforms.Count) then
  begin
    Item := Actor.DynamicUniforms.Get(dynuniind);
    Item.UniformIndex := ui;
    SetVector(Values[0], uv0x, uv0y, uv0z, uv0w);
    SetVector(Values[1], uv1x, uv1y, uv1z, uv1w);
    SetVector(Values[2], uv2x, uv2y, uv2z, uv2w);
    SetVector(Values[3], uv3x, uv3y, uv3z, uv3w);
    Item.Components := Values;
  end;
end;
{ @end $6B5820 }

{ @routine $6B58E4 DScriptGetLibActorLODActorCollectionCountByHandle }
function DScriptGetLibActorLODActorCollectionCountByHandle(libactorhandle: Integer): Integer; stdcall;
var
  LODActor: TXLODActor;
begin
  LODActor := DMScript.GetLODActorByHandle(libactorhandle);
  if LODActor <> nil then
    Result := LODActor.GetActorCount
  else
    Result := 0;
end;
{ @end $6B58E4 }

{ @routine $6B5908 DScriptGetLibActorLODActorCollectionImpostoredByHandleByIndex }
function DScriptGetLibActorLODActorCollectionImpostoredByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Boolean; stdcall;
var
  LODActor: TXLODActor;
begin
  LODActor := DMScript.GetLODActorByHandle(libactorhandle);
  if (LODActor <> nil) and (lodactorcollectionindex >= 0) and (lodactorcollectionindex < LODActor.GetActorCount) then
    Result := LODActor.GetActor(lodactorcollectionindex).Impostored
  else
    Result := False;
end;
{ @end $6B5908 }

{ @routine $6B5948 DScriptSetLibActorLODActorCollectionImpostoredByHandleByIndex }
procedure DScriptSetLibActorLODActorCollectionImpostoredByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer; impostored: Boolean); stdcall;
var
  Actor: TXLODActor;
  P, J: Integer;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if (Actor <> nil) and (lodactorcollectionindex >= 0) and (lodactorcollectionindex < Actor.GetActorCount) then
  begin
    for P := 0 to DMScript.FProject.FPlayers.Count - 1 do
      for J := 0 to DMScript.FProject.FPlayers.GetPlayer(P).CountOfGameObject - 1 do
        TXGameObject(DMScript.FProject.FPlayers.GetPlayer(P).GetGameObject(J)).UnRequestPoolsChildrenByLODActor(Actor);
    Actor.GetActor(lodactorcollectionindex).SetImpostored(impostored);
    for P := 0 to DMScript.FProject.FPlayers.Count - 1 do
      for J := 0 to DMScript.FProject.FPlayers.GetPlayer(P).CountOfGameObject - 1 do
        TXGameObject(DMScript.FProject.FPlayers.GetPlayer(P).GetGameObject(J)).RequestPoolsChildrenByLODActor(Actor);
  end;
end;
{ @end $6B5948 }

{ @routine $6B5A70 DScriptGetLibActorImpDataByHndByInd }
procedure DScriptGetLibActorImpDataByHndByInd(hnd, ind: Integer; var fr, smpsz, light, ref, comp, magf, minf: Integer; var imblend, imalpha, impers, imrot: Boolean; var smpratbias, smpalpscale, bckr, bckg, bckb, bcka, boffx, boffy, boffz, alptresh, mindist: Single); stdcall;
var
  Actor: TXLODActor;
  LOD: TXLODActorCollection;
begin
  Actor := DMScript.GetLODActorByHandle(hnd);
  if (Actor <> nil) and (ind >= 0) and (ind < Actor.GetActorCount) then
  begin
    LOD := Actor.GetActor(ind);
    if LOD.Impostored and (LOD.ImposterBuilder <> nil) then
    begin
      fr := LOD.ImposterFrame;
      smpsz := LOD.ImposterBuilder.SampleSize;
      light := Ord(LOD.ImposterBuilder.Lighting);
      ref := Ord(LOD.ImposterBuilder.ImposterReference);
      comp := Ord(LOD.ImposterBuilder.Compression);
      magf := Ord(LOD.ImposterBuilder.MagFilter);
      minf := Ord(LOD.ImposterBuilder.MinFilter);
      imblend := impoBlended in LOD.ImposterBuilder.ImposterOptions;
      imalpha := impoAlphaTest in LOD.ImposterBuilder.ImposterOptions;
      impers := impoPerspectiveCorrection in LOD.ImposterBuilder.ImposterOptions;
      imrot := impoRotated in LOD.ImposterBuilder.ImposterOptions;
      smpratbias := LOD.ImposterBuilder.SamplingRatioBias;
      smpalpscale := LOD.ImposterBuilder.SamplesAlphaScale;
      bckr := LOD.ImposterBuilder.BackColor.Channels[0];
      bckg := LOD.ImposterBuilder.BackColor.Channels[1];
      bckb := LOD.ImposterBuilder.BackColor.Channels[2];
      bcka := LOD.ImposterBuilder.BackColor.Channels[3];
      boffx := LOD.ImposterBuilder.BuildOffset.FCoords[0];
      boffy := LOD.ImposterBuilder.BuildOffset.FCoords[1];
      boffz := LOD.ImposterBuilder.BuildOffset.FCoords[2];
      alptresh := LOD.ImposterBuilder.AlphaTreshold;
      mindist := LOD.ImposterBuilder.MinDistance;
    end;
  end;
end;
{ @end $6B5A70 }

{ @routine $6B5BAC DScriptSetLibActorImpDataByHndByInd }
procedure DScriptSetLibActorImpDataByHndByInd(hnd, ind: Integer; fr, smpsz, light, ref, comp, magf, minf: Integer; imblend, imalpha, impers, imrot: Boolean; smpratbias, smpalpscale, bckr, bckg, bckb, bcka, boffx, boffy, boffz, alptresh, mindist: Single); stdcall;
var
  Actor: TXLODActor;
  LOD: TXLODActorCollection;
  P, J: Integer;
begin
  Actor := DMScript.GetLODActorByHandle(hnd);
  if (Actor <> nil) and (ind >= 0) and (ind < Actor.GetActorCount) then
  begin
    LOD := Actor.GetActor(ind);
    if LOD.Impostored and (LOD.ImposterBuilder <> nil) then
    begin
      for P := 0 to DMScript.FProject.FPlayers.Count - 1 do
        for J := 0 to DMScript.FProject.FPlayers.GetPlayer(P).CountOfGameObject - 1 do
          TXGameObject(DMScript.FProject.FPlayers.GetPlayer(P).GetGameObject(J)).UnRequestPoolsChildrenByLODActor(Actor);
      LOD.ImposterFrame := fr;
      LOD.ImposterBuilder.SetSampleSize(smpsz);
      LOD.ImposterBuilder.Lighting := TSIBLigthing(light);
      LOD.ImposterBuilder.ImposterReference := TImposterReference(ref);
      LOD.ImposterBuilder.Compression := TOSWTextureCompression(comp);
      LOD.ImposterBuilder.MagFilter := TGLMagFilter(magf);
      LOD.ImposterBuilder.MinFilter := TGLMinFilter(minf);
      if imblend and not (impoBlended in LOD.ImposterBuilder.ImposterOptions) then
        with LOD.ImposterBuilder do
          ImposterOptions := ImposterOptions + [impoBlended]
      else
        with LOD.ImposterBuilder do
          ImposterOptions := ImposterOptions - [impoBlended];
      if imalpha and not (impoAlphaTest in LOD.ImposterBuilder.ImposterOptions) then
        with LOD.ImposterBuilder do
          ImposterOptions := ImposterOptions + [impoAlphaTest]
      else
        with LOD.ImposterBuilder do
          ImposterOptions := ImposterOptions - [impoAlphaTest];
      if impers and not (impoPerspectiveCorrection in LOD.ImposterBuilder.ImposterOptions) then
        with LOD.ImposterBuilder do
          ImposterOptions := ImposterOptions + [impoPerspectiveCorrection]
      else
        with LOD.ImposterBuilder do
          ImposterOptions := ImposterOptions - [impoPerspectiveCorrection];
      if imrot and not (impoRotated in LOD.ImposterBuilder.ImposterOptions) then
        with LOD.ImposterBuilder do
          ImposterOptions := ImposterOptions + [impoRotated]
      else
        with LOD.ImposterBuilder do
          ImposterOptions := ImposterOptions - [impoRotated];
      LOD.ImposterBuilder.SetSamplingRatioBias(smpratbias);
      LOD.ImposterBuilder.SetSamplesAlphaScale(smpalpscale);
      LOD.ImposterBuilder.BackColor.SetColorComponent(0, bckr);
      LOD.ImposterBuilder.BackColor.SetColorComponent(1, bckg);
      LOD.ImposterBuilder.BackColor.SetColorComponent(2, bckb);
      LOD.ImposterBuilder.BackColor.SetColorComponent(3, bcka);
      LOD.ImposterBuilder.BuildOffset.SetCoordinate(0, boffx);
      LOD.ImposterBuilder.BuildOffset.SetCoordinate(1, boffy);
      LOD.ImposterBuilder.BuildOffset.SetCoordinate(2, boffz);
      LOD.ImposterBuilder.AlphaTreshold := alptresh;
      LOD.ImposterBuilder.MinDistance := mindist;
      LOD.ImposterBuilder.NotifyChange(Actor);
      for P := 0 to DMScript.FProject.FPlayers.Count - 1 do
        for J := 0 to DMScript.FProject.FPlayers.GetPlayer(P).CountOfGameObject - 1 do
          TXGameObject(DMScript.FProject.FPlayers.GetPlayer(P).GetGameObject(J)).RequestPoolsChildrenByLODActor(Actor);
    end;
  end;
end;
{ @end $6B5BAC }

{ @routine $6B5EFC DScriptGetLibActorImpCoronasAddByHandleByIndex }
function DScriptGetLibActorImpCoronasAddByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Integer; stdcall;
var
  Actor: TXLODActor;
  LOD: TXLODActorCollection;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if (Actor <> nil) and (lodactorcollectionindex >= 0) and (lodactorcollectionindex < Actor.GetActorCount) then
  begin
    LOD := Actor.GetActor(lodactorcollectionindex);
    if LOD.Impostored and (LOD.ImposterBuilder <> nil) then
    begin
      LOD.ImposterBuilder.Coronas.Add;
      Result := LOD.ImposterBuilder.Coronas.Count - 1;
    end
    else
      Result := -1;
  end
  else
    Result := -1;
end;
{ @end $6B5EFC }

{ @routine $6B5F64 DScriptGetLibActorImpCoronasCountByHandleByIndex }
function DScriptGetLibActorImpCoronasCountByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Integer; stdcall;
var
  Actor: TXLODActor;
  LOD: TXLODActorCollection;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if (Actor <> nil) and (lodactorcollectionindex >= 0) and (lodactorcollectionindex < Actor.GetActorCount) then
  begin
    LOD := Actor.GetActor(lodactorcollectionindex);
    if LOD.Impostored and (LOD.ImposterBuilder <> nil) then
      Result := LOD.ImposterBuilder.Coronas.Count
    else
      Result := 0;
  end
  else
    Result := 0;
end;
{ @end $6B5F64 }

{ @routine $6B5FBC DScriptGetLibActorImpCoronasDataByHandleByIndex }
procedure DScriptGetLibActorImpCoronasDataByHandleByIndex(libactorhandle, lodactorcollectionindex, coronasindex: Integer; var elevation: Single; var samples: Integer); stdcall;
var
  Actor: TXLODActor;
  LOD: TXLODActorCollection;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if (Actor <> nil) and (lodactorcollectionindex >= 0) and (lodactorcollectionindex < Actor.GetActorCount) then
  begin
    LOD := Actor.GetActor(lodactorcollectionindex);
    if LOD.Impostored and (LOD.ImposterBuilder <> nil) and (coronasindex >= 0) and (coronasindex < LOD.ImposterBuilder.Coronas.Count) then
    begin
      elevation := LOD.ImposterBuilder.Coronas.GetItems(coronasindex).Elevation;
      samples := LOD.ImposterBuilder.Coronas.GetItems(coronasindex).Samples;
    end;
  end;
end;
{ @end $6B5FBC }

{ @routine $6B6048 DScriptSetLibActorImpCoronasDataByHandleByIndex }
procedure DScriptSetLibActorImpCoronasDataByHandleByIndex(libactorhandle, lodactorcollectionindex, coronasindex: Integer; elevation: Single; samples: Integer); stdcall;
var
  Actor: TXLODActor;
  LOD: TXLODActorCollection;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if (Actor <> nil) and (lodactorcollectionindex >= 0) and (lodactorcollectionindex < Actor.GetActorCount) then
  begin
    LOD := Actor.GetActor(lodactorcollectionindex);
    if LOD.Impostored and (LOD.ImposterBuilder <> nil) and (coronasindex >= 0) and (coronasindex < LOD.ImposterBuilder.Coronas.Count) then
    begin
      LOD.ImposterBuilder.Coronas.GetItems(coronasindex).SetElevation(elevation);
      LOD.ImposterBuilder.Coronas.GetItems(coronasindex).SetSamples(samples);
    end;
  end;
end;
{ @end $6B6048 }

{ @routine $6B60D4 DScriptGetLibActorLODActorCollectionImposterTextureFillRatioByHandleByIndex }
function DScriptGetLibActorLODActorCollectionImposterTextureFillRatioByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Single; stdcall;
var
  Actor: TXLODActor;
  LOD: TXLODActorCollection;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if (Actor <> nil) and (lodactorcollectionindex >= 0) and (lodactorcollectionindex < Actor.GetActorCount) then
  begin
    LOD := Actor.GetActor(lodactorcollectionindex);
    if LOD.Impostored and (LOD.ImposterBuilder <> nil) then
      Result := LOD.ImposterBuilder.TextureFillRatio
    else
      Result := 0;
  end
  else
    Result := 0;
end;
{ @end $6B60D4 }

{ @routine $6B6138 DScriptGetLibActorLODActorCollectionImposterTextureSizeByHandleByIndex }
procedure DScriptGetLibActorLODActorCollectionImposterTextureSizeByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer; var x: Integer; var y: Integer); stdcall;
var
  Actor: TXLODActor;
  LOD: TXLODActorCollection;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if (Actor <> nil) and (lodactorcollectionindex >= 0) and (lodactorcollectionindex < Actor.GetActorCount) then
  begin
    LOD := Actor.GetActor(lodactorcollectionindex);
    if LOD.Impostored and (LOD.ImposterBuilder <> nil) then
    begin
      x := LOD.ImposterBuilder.TextureSize.X;
      y := LOD.ImposterBuilder.TextureSize.Y;
    end;
  end;
end;
{ @end $6B6138 }

{ @routine $6B6198 DScriptGetLibActorLODActorCollectionImposterSamplesPerAxisByHandleByIndex }
procedure DScriptGetLibActorLODActorCollectionImposterSamplesPerAxisByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer; var x: Integer; var y: Integer); stdcall;
var
  Actor: TXLODActor;
  LOD: TXLODActorCollection;
begin
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if (Actor <> nil) and (lodactorcollectionindex >= 0) and (lodactorcollectionindex < Actor.GetActorCount) then
  begin
    LOD := Actor.GetActor(lodactorcollectionindex);
    if LOD.Impostored and (LOD.ImposterBuilder <> nil) then
    begin
      x := LOD.ImposterBuilder.SamplesPerAxis.X;
      y := LOD.ImposterBuilder.SamplesPerAxis.Y;
    end;
  end;
end;
{ @end $6B6198 }

{ @routine $6B61F8 DScriptGetLibActorLODActorCollectionCountLODByHandleByIndex }
function DScriptGetLibActorLODActorCollectionCountLODByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Integer; stdcall;
var
  LODActor: TXLODActor;
begin
  LODActor := DMScript.GetLODActorByHandle(libactorhandle);
  if ((LODActor <> nil) and (lodactorcollectionindex >= 0)) and (lodactorcollectionindex < LODActor.GetActorCount) then
    Result := LODActor.GetActor(lodactorcollectionindex).GetCountLOD
  else
    Result := 0;
end;
{ @end $6B61F8 }

{ @routine $6B623C DScriptGetLibActorLODActorCollectionDistanceMinByHandleByIndex }
function DScriptGetLibActorLODActorCollectionDistanceMinByHandleByIndex(libactorhandle, lodactorcollectionindex, lodindex: Integer): Single; stdcall;
var
  LODActor: TXLODActor;
  LODActorCollection: TXLODActorCollection;
begin
  LODActor := DMScript.GetLODActorByHandle(libactorhandle);
  if ((LODActor <> nil) and (lodactorcollectionindex >= 0)) and (lodactorcollectionindex < LODActor.GetActorCount) then
  begin
    LODActorCollection := LODActor.GetActor(lodactorcollectionindex);
    if (lodindex >= 0) and (lodindex < LODActorCollection.GetCountLOD) then
      Result := LODActorCollection.GetLOD(lodindex).DistanceMin
    else
      Result := 0;
  end
  else
    Result := 0;
end;
{ @end $6B623C }

{ @routine $6B62B0 DScriptGetLibActorLODActorCollectionDistanceMaxByHandleByIndex }
function DScriptGetLibActorLODActorCollectionDistanceMaxByHandleByIndex(libactorhandle, lodactorcollectionindex, lodindex: Integer): Single; stdcall;
var
  LODActor: TXLODActor;
  LODActorCollection: TXLODActorCollection;
begin
  LODActor := DMScript.GetLODActorByHandle(libactorhandle);
  if ((LODActor <> nil) and (lodactorcollectionindex >= 0)) and (lodactorcollectionindex < LODActor.GetActorCount) then
  begin
    LODActorCollection := LODActor.GetActor(lodactorcollectionindex);
    if (lodindex >= 0) and (lodindex < LODActorCollection.GetCountLOD) then
      Result := LODActorCollection.GetLOD(lodindex).DistanceMax
    else
      Result := 0;
  end
  else
    Result := 0;
end;
{ @end $6B62B0 }

{ @routine $6B6324 DScriptSetLibActorLODActorCollectionDistanceMinMaxByHandleByIndex }
procedure DScriptSetLibActorLODActorCollectionDistanceMinMaxByHandleByIndex(libactorhandle: Integer; lodactorcollectionindex: Integer; lodindex: Integer; min: Single; max: Single); stdcall;
var
  LevelIndex: Integer;
  CollectionIndex: Integer;
  Actor: TXLODActor;
  LODCollection: TXLODActorCollection;
begin
  LevelIndex := lodindex;
  CollectionIndex := lodactorcollectionindex;
  Actor := DMScript.GetLODActorByHandle(libactorhandle);
  if Actor = nil then
  begin
    Exit;
  end
  else if (CollectionIndex < 0) then
  begin
    Exit;
  end
  else if (CollectionIndex < Actor.GetActorCount) then
  begin
    LODCollection := Actor.GetActor(CollectionIndex);
    if (LevelIndex < 0) then
    begin
      Exit;
    end
    else if (LevelIndex < LODCollection.GetCountLOD) then
    begin
      LODCollection.GetLOD(LevelIndex).SetDistanceMin(min);
      LODCollection.GetLOD(LevelIndex).SetDistanceMax(max);
      Exit;
    end
    else
    begin
      Exit;
    end;
  end
  else
  begin
    Exit;
  end;
end;
{ @end $6B6324 }

{ @routine $6B6398 DScriptGetDecalVisibleByHandle }
function DScriptGetDecalVisibleByHandle(dechnd: Integer): Boolean; stdcall;
var
  Decal: TXDecal;
begin
  Decal := DMScript.GetDecalByHandle(dechnd);
  if Decal <> nil then
    Result := Decal.FVisible
  else
    Result := False;
end;
{ @end $6B6398 }

{ @routine $6B63B8 DScriptSetDecalVisibleByHandle }
procedure DScriptSetDecalVisibleByHandle(dechnd: Integer; visible: Boolean); stdcall;
var
  Decal: TXDecal;
begin
  Decal := DMScript.GetDecalByHandle(dechnd);
  if Decal <> nil then
    Decal.SetVisible(visible);
end;
{ @end $6B63B8 }

{ @routine $6B63D8 DScriptDecalManagerGetDecalMaxDist }
function DScriptDecalManagerGetDecalMaxDist: Single; stdcall;
begin
  Result := TXDecalManager(DMScript.FProject.GetDecalManager).GetShaderLODListMaxDist;
end;
{ @end $6B63D8 }

{ @routine $6B63F4 DScriptDecalManagerSetDecalMaxDist }
procedure DScriptDecalManagerSetDecalMaxDist(maxdist: Single); stdcall;
begin
  TXDecalManager(DMScript.FProject.GetDecalManager).SetShaderLODListMaxDist(maxdist);
end;
{ @end $6B63F4 }

{ @routine $6B6410 DScriptGetUseZLib }
function DScriptGetUseZLib: Boolean; stdcall;
begin
  Result := DMScript.FProject.FUseZLib;
end;
{ @end $6B6410 }

{ @routine $6B6420 DScriptSetUseZLib }
procedure DScriptSetUseZLib(val: Boolean); stdcall;
begin
  DMScript.FProject.FUseZLib := val;
end;
{ @end $6B6420 }

{ @routine $6B6438 DScriptGetFormatMap }
function DScriptGetFormatMap: Integer; stdcall;
begin
  Result := DMScript.FProject.FFormatMap;
end;
{ @end $6B6438 }

{ @routine $6B6448 DScriptSetFormatMap }
procedure DScriptSetFormatMap(val: Integer); stdcall;
begin
  DMScript.FProject.FFormatMap := val;
end;
{ @end $6B6448 }

function GetSafeTopologyWorld: TXWorld; {$IFDEF FPC}inline;{$ENDIF}
begin
  if (DMScript <> nil) and (DMScript.FProject <> nil) and (DMScript.FProject.FMap <> nil) then
    Result := DMScript.FProject.FMap.FWorld
  else
    Result := nil;
end;

function GetSafeTopology: TXTopology; {$IFDEF FPC}inline;{$ENDIF}
var
  World: TXWorld;
begin
  World := GetSafeTopologyWorld;
  if World <> nil then
    Result := World.FTopology
  else
    Result := nil;
end;

function GetSafeTopologyZone(Topology: TXTopology; Index: Integer): TXTopZone; {$IFDEF FPC}inline;{$ENDIF}
begin
  if (Topology <> nil) and (Index >= 0) and (Index <= High(Topology.FZones)) then
    Result := Topology.FZones[Index]
  else
    Result := nil;
end;

{ @routine $6B6460 DScriptTopologyCreate }
procedure DScriptTopologyCreate; stdcall;
var
  World: TXWorld;
begin
  World := GetSafeTopologyWorld;
  if World <> nil then
    World.FTopology := TXTopology.Create(World, World.Width, World.Height);
end;
{ @end $6B6460 }

{ @routine $6B64A8 DScriptIsTopologyExist }
function DScriptIsTopologyExist: Boolean; stdcall;
begin
  Result := GetSafeTopology <> nil;
end;
{ @end $6B64A8 }

{ @routine $6B64C0 DScriptTopologyAddPathGameObjectByHandle }
procedure DScriptTopologyAddPathGameObjectByHandle(gohandle: Integer); stdcall;
var
  Item: TXGameObject;
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
  begin
    Item := DMScript.GetGameObjectByHandle(gohandle);
    if Item <> nil then
      Topology.AddPathGameObject(Item);
  end;
end;
{ @end $6B64C0 }

{ @routine $6B6508 DScriptTopologyClearPathGameObjects }
procedure DScriptTopologyClearPathGameObjects; stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Topology.ClearPathGameObjects;
end;
{ @end $6B6508 }

{ @routine $6B6534 DScriptTopologyAddPathGroupByHandle }
procedure DScriptTopologyAddPathGroupByHandle(grhandle: Integer); stdcall;
var
  Item: TXGroup;
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
  begin
    Item := DMScript.GetGroupByHandle(grhandle);
    if Item <> nil then
      Topology.AddPathGroup(Item);
  end;
end;
{ @end $6B6534 }

{ @routine $6B657C DScriptTopologyClearPathGroups }
procedure DScriptTopologyClearPathGroups; stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Topology.ClearPathGroups;
end;
{ @end $6B657C }

{ @routine $6B65A8 DScriptTopologyGetPath }
procedure DScriptTopologyGetPath; stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Topology.GetPath;
end;
{ @end $6B65A8 }

{ @routine $6B65D4 DScriptTopologyGetPathExt }
procedure DScriptTopologyGetPathExt(quadtree, prior: Integer; tpo: AnsiString); stdcall;
var
  Mode: Integer;
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if (Topology <> nil) and (Topology.DefCollisionInterface <> nil) then
  begin
    Mode := GetEnumByName(cTXCollisionTestPriorityOption, tpo, Ord(Topology.DefCollisionInterface.PriorityComparison));
    Topology.GetPath(quadtree, prior, TXCollisionTestPriorityOption(Mode));
  end;
end;
{ @end $6B65D4 }

{ @routine $6B6670 DScriptTopologyBuild }
procedure DScriptTopologyBuild; stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Topology.BuildTopology;
end;
{ @end $6B6670 }

{ @routine $6B669C DScriptTopologyRecalcAllQuadTrees }
procedure DScriptTopologyRecalcAllQuadTrees; stdcall;
var
  World: TXWorld;
begin
  World := GetSafeTopologyWorld;
  if World <> nil then
  begin
    World.FTrackPriorityChanges := True;
    World.RecalcAllQuadTrees;
  end;
end;
{ @end $6B669C }

{ @routine $6B66D4 DScriptTopologyUpdate }
procedure DScriptTopologyUpdate(minx, miny, maxx, maxy: Single); stdcall;
var
  Topology: TXTopology;
  MinI, MinJ, MaxI, MaxJ: Integer;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
  begin
    MinI := Floor(2 * minx + Topology.Width / 2);
    MinJ := Floor(2 * miny + Topology.Height / 2);
    MaxI := Floor(2 * maxx + Topology.Width / 2);
    MaxJ := Floor(2 * maxy + Topology.Height / 2);
    Topology.UpdateTopology(MinI, MinJ, MaxI, MaxJ);
  end;
end;
{ @end $6B66D4 }

{ @routine $6B67B8 DScriptTopologyGetZoneSize }
function DScriptTopologyGetZoneSize: Integer; stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Result := Topology.ZoneSize
  else
    Result := 0;
end;
{ @end $6B67B8 }

{ @routine $6B67E4 DScriptTopologySetZoneSize }
procedure DScriptTopologySetZoneSize(val: Integer); stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Topology.ZoneSize := val;
end;
{ @end $6B67E4 }

{ @routine $6B6818 DScriptTopologyGetMaxZoneSize }
function DScriptTopologyGetMaxZoneSize: Integer; stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Result := Topology.MaxZoneSize
  else
    Result := 0;
end;
{ @end $6B6818 }

{ @routine $6B6844 DScriptTopologySetMaxZoneSize }
procedure DScriptTopologySetMaxZoneSize(val: Integer); stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Topology.MaxZoneSize := val;
end;
{ @end $6B6844 }

{ @routine $6B6878 DScriptTopologyGetTopologyQuadTree }
function DScriptTopologyGetTopologyQuadTree: Integer; stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Result := Topology.TopologyQTIndex
  else
    Result := -1;
end;
{ @end $6B6878 }

{ @routine $6B68A8 DScriptTopologySetTopologyQuadTree }
procedure DScriptTopologySetTopologyQuadTree(val: Integer); stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Topology.TopologyQTIndex := val;
end;
{ @end $6B68A8 }

{ @routine $6B68DC DScriptTopologyGetPathQuadTree }
function DScriptTopologyGetPathQuadTree: Integer; stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Result := Topology.PathQTIndex
  else
    Result := -1;
end;
{ @end $6B68DC }

{ @routine $6B690C DScriptTopologySetPathQuadTree }
procedure DScriptTopologySetPathQuadTree(val: Integer); stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Topology.PathQTIndex := val;
end;
{ @end $6B690C }

{ @routine $6B6940 DScriptTopologyGetTopologyPriority }
function DScriptTopologyGetTopologyPriority: Integer; stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Result := Topology.TopologyPriority
  else
    Result := 0;
end;
{ @end $6B6940 }

{ @routine $6B696C DScriptTopologySetTopologyPriority }
procedure DScriptTopologySetTopologyPriority(val: Integer); stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Topology.SetTopologyPriority(val);
end;
{ @end $6B696C }

{ @routine $6B69A0 DScriptTopologyGetPathPriority }
function DScriptTopologyGetPathPriority: Integer; stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Result := Topology.PathPriority
  else
    Result := -1;
end;
{ @end $6B69A0 }

{ @routine $6B69D0 DScriptTopologySetPathPriority }
procedure DScriptTopologySetPathPriority(val: Integer); stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Topology.SetPathPriority(val);
end;
{ @end $6B69D0 }

{ @routine $6B6A04 DScriptTopologyGetPosSearchRadius }
function DScriptTopologyGetPosSearchRadius: Integer; stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Result := Topology.PosSearchRadius
  else
    Result := -1;
end;
{ @end $6B6A04 }

{ @routine $6B6A34 DScriptTopologySetPosSearchRadius }
procedure DScriptTopologySetPosSearchRadius(val: Integer); stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Topology.PosSearchRadius := val;
end;
{ @end $6B6A34 }

{ @routine $6B6A68 DScriptTopologyGetBypassMap }
procedure DScriptTopologyGetBypassMap(i, j: Integer; var index, val: Integer); stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if (Topology <> nil) and (i >= 0) and (i <= High(Topology.FZonePairs)) and
     (j >= 0) and (j <= High(Topology.FZonePairs[i])) then
  begin
    index := Topology.FZonePairs[i, j].First;
    val := Topology.FZonePairs[i, j].Second;
  end
  else
  begin
    index := -1;
    val := -1;
  end;
end;
{ @end $6B6A68 }

{ @routine $6B6AE0 DScriptTopologyGetPathDistance }
function DScriptTopologyGetPathDistance(stx, sty, endx, endy: Single; birregular: Boolean): Single; stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Result := Topology.GetPathDistance(stx, sty, endx, endy, birregular)
  else
    Result := -1.0;
end;
{ @end $6B6AE0 }

{ @routine $6B6B34 DScriptTopologyGetBufferSize }
function DScriptTopologyGetBufferSize: Integer; stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Result := Topology.BufferSize
  else
    Result := 0;
end;
{ @end $6B6B34 }

{ @routine $6B6B60 DScriptTopologySetBufferSize }
procedure DScriptTopologySetBufferSize(val: Integer); stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Topology.SetBufferSize(val);
end;
{ @end $6B6B60 }

{ @routine $6B6B94 DScriptTopologyGetConnectionRadius }
function DScriptTopologyGetConnectionRadius: Integer; stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Result := Topology.ConnectionRadius
  else
    Result := 0;
end;
{ @end $6B6B94 }

{ @routine $6B6BC0 DScriptTopologySetConnectionRadius }
procedure DScriptTopologySetConnectionRadius(val: Integer); stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Topology.SetConnectionRadius(val);
end;
{ @end $6B6BC0 }

{ @routine $6B6BF4 DScriptTopologyGetZoneIndex }
function DScriptTopologyGetZoneIndex(x, y: Single): Integer; stdcall;
var
  World: TXWorld;
  Topology: TXTopology;
  I, J: Integer;
begin
  World := GetSafeTopologyWorld;
  if World <> nil then
  begin
    Topology := World.FTopology;
    if Topology <> nil then
    begin
      I := OSWGeometry.FastFloor(2 * x + World.Width div 2);
      J := OSWGeometry.FastFloor(2 * y + World.Height div 2);
      if (Cardinal(I) < Cardinal(Length(Topology.FZoneIndex))) and
         (Cardinal(J) < Cardinal(Length(Topology.FZoneIndex[I]))) then
        Result := Topology.FZoneIndex[I, J]
      else
        Result := -1;
      Exit;
    end;
  end;
  Result := -1;
end;
{ @end $6B6BF4 }

{ @routine $6B6C88 DScriptTopologyGetZoneIndexByArrayIndices }
function DScriptTopologyGetZoneIndexByArrayIndices(i, j: Integer): Integer; stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if (Topology <> nil) and (i >= 0) and (i < Topology.Width) and (j >= 0) and (j < Topology.Height) then
    Result := Topology.GetTopZonesMap(i, j)
  else
    Result := -1;
end;
{ @end $6B6C88 }

{ @routine $6B6CE4 DScriptTopologyGetZonesCount }
function DScriptTopologyGetZonesCount: Integer; stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Result := Length(Topology.FZones)
  else
    Result := 0;
end;
{ @end $6B6CE4 }

{ @routine $6B6D18 DScriptTopologyGetZoneCenterByIndex }
procedure DScriptTopologyGetZoneCenterByIndex(ind: Integer; var x, y: Single); stdcall;
var
  Zone: TXTopZone;
begin
  Zone := GetSafeTopologyZone(GetSafeTopology, ind);
  if Zone <> nil then
  begin
    x := Zone.FCenterX;
    y := Zone.FCenterY;
  end
  else
  begin
    x := 0;
    y := 0;
  end;
end;
{ @end $6B6D18 }

{ @routine $6B6DC8 DScriptTopologyGetZoneTrackPointsCountByIndex }
function DScriptTopologyGetZoneTrackPointsCountByIndex(ind: Integer): Integer; stdcall;
var
  Zone: TXTopZone;
begin
  Zone := GetSafeTopologyZone(GetSafeTopology, ind);
  if Zone <> nil then
    Result := Length(Zone.FTrackPoints)
  else
    Result := 0;
end;
{ @end $6B6DC8 }

{ @routine $6B6E50 DScriptTopologyGetZoneTrackPointCoordsByIndex }
procedure DScriptTopologyGetZoneTrackPointCoordsByIndex(tzind, tpind: Integer; var x, y: Single); stdcall;
var
  Zone: TXTopZone;
begin
  Zone := GetSafeTopologyZone(GetSafeTopology, tzind);
  if (Zone <> nil) and (tpind >= 0) and (tpind <= High(Zone.FTrackPoints)) then
  begin
    x := Zone.FTrackPoints[tpind].X;
    y := Zone.FTrackPoints[tpind].Y;
  end
  else
  begin
    x := 0;
    y := 0;
  end;
end;
{ @end $6B6E50 }

{ @routine $6B6F3C DScriptTopologyGetZoneWeightByIndex }
function DScriptTopologyGetZoneWeightByIndex(ind: Integer): Single; stdcall;
var
  Zone: TXTopZone;
begin
  Zone := GetSafeTopologyZone(GetSafeTopology, ind);
  if Zone <> nil then
    Result := Zone.FWeight
  else
    Result := 0;
end;
{ @end $6B6F3C }

{ @routine $6B6FC8 DScriptTopologySetZoneWeightByIndex }
procedure DScriptTopologySetZoneWeightByIndex(ind: Integer; val: Single); stdcall;
var
  Zone: TXTopZone;
begin
  Zone := GetSafeTopologyZone(GetSafeTopology, ind);
  if Zone <> nil then
    Zone.FWeight := val;
end;
{ @end $6B6FC8 }

{ @routine $6B7048 DScriptTopologyGetZoneBufferByIndex }
function DScriptTopologyGetZoneBufferByIndex(ind: Integer): Pointer; stdcall;
var
  Zone: TXTopZone;
begin
  Zone := GetSafeTopologyZone(GetSafeTopology, ind);
  if Zone <> nil then
    Result := Zone.FBuffer
  else
    Result := nil;
end;
{ @end $6B7048 }

{ @routine $6B70CC DScriptTopologyGetZoneConnectionsCountByIndex }
function DScriptTopologyGetZoneConnectionsCountByIndex(zone: Integer): Integer; stdcall;
var
  TopZone: TXTopZone;
begin
  TopZone := GetSafeTopologyZone(GetSafeTopology, zone);
  if TopZone <> nil then
    Result := Length(TopZone.FConnections)
  else
    Result := 0;
end;
{ @end $6B70CC }

{ @routine $6B7154 DScriptTopologyGetZoneConnectionByIndex }
function DScriptTopologyGetZoneConnectionByIndex(zone, ind: Integer): Integer; stdcall;
var
  TopZone: TXTopZone;
begin
  TopZone := GetSafeTopologyZone(GetSafeTopology, zone);
  if (TopZone <> nil) and (ind >= 0) and (ind <= High(TopZone.FConnections)) then
    Result := TopZone.FConnections[ind].Zone
  else
    Result := -1;
end;
{ @end $6B7154 }

{ @routine $6B7228 DScriptTopologyGetZoneConnectionDistByIndex }
function DScriptTopologyGetZoneConnectionDistByIndex(zone, ind: Integer): Integer; stdcall;
var
  TopZone: TXTopZone;
begin
  TopZone := GetSafeTopologyZone(GetSafeTopology, zone);
  if (TopZone <> nil) and (ind >= 0) and (ind <= High(TopZone.FConnections)) then
    Result := TopZone.FConnections[ind].Distance
  else
    Result := -1;
end;
{ @end $6B7228 }

{ @routine $6B72FC DScriptTopologyGetZoneNeighboursCountByIndex }
function DScriptTopologyGetZoneNeighboursCountByIndex(zone: Integer): Integer; stdcall;
var
  TopZone: TXTopZone;
begin
  TopZone := GetSafeTopologyZone(GetSafeTopology, zone);
  if TopZone <> nil then
    Result := Length(TopZone.FNeighbours)
  else
    Result := 0;
end;
{ @end $6B72FC }

{ @routine $6B7384 DScriptTopologyGetZoneNeighbourByIndex }
function DScriptTopologyGetZoneNeighbourByIndex(zone, ind: Integer): Integer; stdcall;
var
  TopZone: TXTopZone;
begin
  TopZone := GetSafeTopologyZone(GetSafeTopology, zone);
  if (TopZone <> nil) and (ind >= 0) and (ind <= High(TopZone.FNeighbours)) then
    Result := TopZone.FNeighbours[ind].Zone
  else
    Result := -1;
end;
{ @end $6B7384 }

{ @routine $6B7460 DScriptTopologyGetZoneNeedPathByIndex }
function DScriptTopologyGetZoneNeedPathByIndex(zone: Integer): Boolean; stdcall;
var
  TopZone: TXTopZone;
begin
  TopZone := GetSafeTopologyZone(GetSafeTopology, zone);
  if TopZone <> nil then
    Result := TopZone.FNeedPath
  else
    Result := False;
end;
{ @end $6B7460 }

{ @routine $6B74E4 DScriptTopologySetZoneNeedPathByIndex }
procedure DScriptTopologySetZoneNeedPathByIndex(zone: Integer; needpath: Boolean); stdcall;
var
  TopZone: TXTopZone;
begin
  TopZone := GetSafeTopologyZone(GetSafeTopology, zone);
  if TopZone <> nil then
    TopZone.FNeedPath := needpath;
end;
{ @end $6B74E4 }

{ @routine $6B7564 DScriptTopologyGetZoneExtents }
procedure DScriptTopologyGetZoneExtents(zone: Integer; var imin, jmin, imax, jmax: Integer); stdcall;
var
  TopZone: TXTopZone;
begin
  TopZone := GetSafeTopologyZone(GetSafeTopology, zone);
  if TopZone <> nil then
  begin
    imin := TopZone.FMinI;
    jmin := TopZone.FMinJ;
    imax := TopZone.FMaxI;
    jmax := TopZone.FMaxJ;
  end
  else
  begin
    imin := -1;
    jmin := -1;
    imax := -1;
    jmax := -1;
  end;
end;
{ @end $6B7564 }

{ @routine $6B7624 DScriptTopologyGetZoneCheckedByIndex }
function DScriptTopologyGetZoneCheckedByIndex(ind: Integer): Boolean; stdcall;
var
  Zone: TXTopZone;
begin
  Zone := GetSafeTopologyZone(GetSafeTopology, ind);
  if Zone <> nil then
    Result := Zone.FChecked
  else
    Result := False;
end;
{ @end $6B7624 }

{ @routine $6B76A8 DScriptTopologySetZoneCheckedByIndex }
procedure DScriptTopologySetZoneCheckedByIndex(ind: Integer; val: Boolean); stdcall;
var
  Zone: TXTopZone;
begin
  Zone := GetSafeTopologyZone(GetSafeTopology, ind);
  if Zone <> nil then
    Zone.FChecked := val;
end;
{ @end $6B76A8 }

{ @routine $6B7728 DScriptTopologyGetZoneRegionByIndex }
function DScriptTopologyGetZoneRegionByIndex(ind: Integer): Integer; stdcall;
var
  Zone: TXTopZone;
begin
  Zone := GetSafeTopologyZone(GetSafeTopology, ind);
  if Zone <> nil then
    Result := Zone.FRegion
  else
    Result := -1;
end;
{ @end $6B7728 }

{ @routine $6B77AC DScriptTopologySetZoneRegionByIndex }
procedure DScriptTopologySetZoneRegionByIndex(ind: Integer; val: Integer); stdcall;
var
  Zone: TXTopZone;
begin
  Zone := GetSafeTopologyZone(GetSafeTopology, ind);
  if Zone <> nil then
    Zone.FRegion := val;
end;
{ @end $6B77AC }

{ @routine $6B782C DScriptTopologyGetPositionInRegion }
function DScriptTopologyGetPositionInRegion(x, y: Single; region, rad: Integer; var resX, resY: Single): Boolean; stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Result := Topology.GetPositionInRegion(x, y, region, rad, resX, resY)
  else
  begin
    Result := False;
    resX := 0;
    resY := 0;
  end;
end;
{ @end $6B782C }

{ @routine $6B7884 DScriptTopologyGetDistValue }
function DScriptTopologyGetDistValue(x, y: Single): Integer; stdcall;
var
  Topology: TXTopology;
  I, J: Integer;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
  begin
    I := OSWGeometry.Floor(2 * x + Topology.Width div 2);
    J := OSWGeometry.Floor(2 * y + Topology.Height div 2);
    Result := Topology.GetTopDistMap(I, J);
  end
  else
    Result := -1;
end;
{ @end $6B7884 }

{ @routine $6B791C DScriptTopologyGetZonesPath }
function DScriptTopologyGetZonesPath(stind, endind: Integer): Boolean; stdcall;
var
  Topology: TXTopology;
  I: Integer;
begin
  Result := False;
  Topology := GetSafeTopology;
  if (Topology <> nil) and
     (stind >= 0) and (stind <= High(Topology.FZones)) and (Topology.FZones[stind] <> nil) and
     (endind >= 0) and (endind <= High(Topology.FZones)) and (Topology.FZones[endind] <> nil) then
  begin
    for I := 0 to High(Topology.FZones) do
      if Topology.FZones[I] <> nil then
        Topology.FZones[I].FNeedPath := False;
    Topology.FZones[endind].FNeedPath := True;
    Topology.GetGraphWavePath(stind, False);
    Result := Length(Topology.FZones[endind].FTrackPoints) > 0;
  end;
end;
{ @end $6B791C }

{ @routine $6B79FC DScriptTopologyGetPathToZone }
procedure DScriptTopologyGetPathToZone(zone: Integer); stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if (Topology <> nil) and (zone >= 0) and (zone <= High(Topology.FZones)) and (Topology.FZones[zone] <> nil) then
    Topology.GetGraphWavePath(zone, False);
end;
{ @end $6B79FC }

{ @routine $6B7A7C DScriptTopologyGetZonesWeightPath }
function DScriptTopologyGetZonesWeightPath(stind, endind: Integer): Boolean; stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if (Topology <> nil) and
     (stind >= 0) and (stind <= High(Topology.FZones)) and (Topology.FZones[stind] <> nil) and
     (endind >= 0) and (endind <= High(Topology.FZones)) and (Topology.FZones[endind] <> nil) then
    Result := Topology.GetDeikstraPath(stind, endind)
  else
    Result := False;
end;
{ @end $6B7A7C }

{ @routine $6B7B10 DScriptTopologyGetWeightPathFromZone }
function DScriptTopologyGetWeightPathFromZone(zone: Integer; onlyNearest: Boolean): Integer; stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if (Topology <> nil) and (zone >= 0) and (zone <= High(Topology.FZones)) and (Topology.FZones[zone] <> nil) then
    Result := Topology.GetDeikstraPath(zone, onlyNearest)
  else
    Result := -1;
end;
{ @end $6B7B10 }

{ @routine $6B7B78 DScriptTopologyGetZonesGraphDist }
function DScriptTopologyGetZonesGraphDist(stind, endind, maxdist: Integer): Integer; stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Result := Topology.GetGraphDistance(stind, endind, maxdist)
  else
    Result := -1;
end;
{ @end $6B7B78 }

{ @routine $6B7BB8 DScriptTopologyGetPathAroundCollision }
procedure DScriptTopologyGetPathAroundCollision(xStart, yStart, xEnd, yEnd: Single); stdcall;
var
  World: TXWorld;
  SavedPriority: Integer;
  Points: TXTopTrackPoints;
begin
  World := GetSafeTopologyWorld;
  if (World <> nil) and (World.FTopology <> nil) and (World.FPriorityProbe <> nil) then
  begin
    SavedPriority := World.FPriorityProbe.Priority;
    World.FPriorityProbe.Priority := World.FTopology.PathPriority;
    World.FTopology.GetPathAroundCollision(xStart, yStart, xEnd, yEnd, Points);
    World.FPriorityProbe.Priority := SavedPriority;
  end;
end;
{ @end $6B7BB8 }

{ @routine $6B7C48 DScriptTopologySaveToFile }
procedure DScriptTopologySaveToFile(const filename: AnsiString); stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Topology.SaveToBinFile(filename);
end;
{ @end $6B7C48 }

{ @routine $6B7C7C DScriptTopologyLoadFromFile }
procedure DScriptTopologyLoadFromFile(const filename: AnsiString); stdcall;
var
  Topology: TXTopology;
begin
  Topology := GetSafeTopology;
  if Topology <> nil then
    Topology.LoadFromBinFile(filename);
end;
{ @end $6B7C7C }

{ @routine $6B7CB0 DScriptWorldAddQuadTree }
procedure DScriptWorldAddQuadTree(prior: Integer; testoption: AnsiString); stdcall;
var
  Option: TXCollisionTestPriorityOption;
begin
  if DMScript.FProject.FMap.FWorld <> nil then
  begin
    Option := StringToTestCollisionPriorityOption(testoption);
    DMScript.FProject.FMap.FWorld.AddQuadTree(prior, Option);
  end;
end;
{ @end $6B7CB0 }

{ @routine $6B7D3C DScriptGetCountEditManagerPickedObjects }
function DScriptGetCountEditManagerPickedObjects: Integer; stdcall;
begin
  Result := DMScript.FProject.FEditManager.FPickedObjects.CountOfPickedObjects;
end;
{ @end $6B7D3C }

{ @routine $6B7D54 DScriptGetHandleEditManagerPickedObjects }
function DScriptGetHandleEditManagerPickedObjects(const index: Integer): Integer; stdcall;
begin
  if (DMScript.FProject.FEditManager.FPickedObjects.GetPickedObject(index) <> nil) and
    (DMScript.FProject.FEditManager.FPickedObjects.GetPickedObject(index) is TXGroup) then
    Result := GetScriptHandleByGroup(TXGroup(DMScript.FProject.FEditManager.FPickedObjects.GetPickedObject(index)))
  else Result := ProjectObjToScriptHandle(DMScript.FProject.FEditManager.FPickedObjects.GetPickedObject(index));
end;
{ @end $6B7D54 }

{ @routine $6B7DDC DScriptGetCountGameManagerPickedObjects }
function DScriptGetCountGameManagerPickedObjects: Integer; stdcall;
begin
  Result := DMScript.FProject.FGameManager.FPickedObjects.CountOfPickedObjects;
end;
{ @end $6B7DDC }

{ @routine $6B7DF4 DScriptGetHandleGameManagerPickedObjects }
function DScriptGetHandleGameManagerPickedObjects(const index: Integer): Integer; stdcall;
begin
  if (DMScript.FProject.FGameManager.FPickedObjects.GetPickedObject(index) <> nil) and
    (DMScript.FProject.FGameManager.FPickedObjects.GetPickedObject(index) is TXGroup) then
    Result := GetScriptHandleByGroup(TXGroup(DMScript.FProject.FGameManager.FPickedObjects.GetPickedObject(index)))
  else Result := ProjectObjToScriptHandle(DMScript.FProject.FGameManager.FPickedObjects.GetPickedObject(index));
end;
{ @end $6B7DF4 }

{ @routine $6B7E7C DScriptSetGameManagerSelectionSettings }
procedure DScriptSetGameManagerSelectionSettings(const pickgroups, pickgamemanagerplayer, pickplayableObject, pickfrustum: Boolean); stdcall;
begin
  DMScript.FProject.FGameManager.FPickedObjects.FPickGroups := pickgroups;
  DMScript.FProject.FGameManager.FPickedObjects.FCurrentPlayerOnly := pickgamemanagerplayer;
  DMScript.FProject.FGameManager.FPickedObjects.FPlayableOnly := pickplayableObject;
  DMScript.FProject.FGameManager.FAllowSelectDecals := pickfrustum;
end;
{ @end $6B7E7C }

{ @routine $6B7EDC DScriptGetGameManagerSelectionSettings }
procedure DScriptGetGameManagerSelectionSettings(var pickgroups, pickgamemanagerplayer, pickplayableObject, pickfrustum: Boolean); stdcall;
begin
  pickgroups := DMScript.FProject.FGameManager.FPickedObjects.FPickGroups;
  pickgamemanagerplayer := DMScript.FProject.FGameManager.FPickedObjects.FCurrentPlayerOnly;
  pickplayableObject := DMScript.FProject.FGameManager.FPickedObjects.FPlayableOnly;
  pickfrustum := DMScript.FProject.FGameManager.FAllowSelectDecals;
end;
{ @end $6B7EDC }

{ @routine $6B7F44 DScriptSetGameManagerSelectionRebuildGUICommands }
procedure DScriptSetGameManagerSelectionRebuildGUICommands(const rebuild: Boolean); stdcall;
begin
  DMScript.FProject.FGameManager.FSelectionRebuildGUICommands := rebuild;
end;
{ @end $6B7F44 }

{ @routine $6B7F60 DScriptGetGameManagerSelectionRebuildGUICommands }
function DScriptGetGameManagerSelectionRebuildGUICommands: Boolean; stdcall;
begin
  Result := DMScript.FProject.FGameManager.FSelectionRebuildGUICommands;
end;
{ @end $6B7F60 }

{ @routine $6B7F74 DScriptDoGameManagerSelectionRebuildGUI }
procedure DScriptDoGameManagerSelectionRebuildGUI; stdcall;
begin
  DMScript.FProject.FGameManager.BuildGUI;
end;
{ @end $6B7F74 }

{ @routine $6B7F88 DScriptTraceLineQuadTree }
function DScriptTraceLineQuadTree(stx, stz, endx, endz: Single; prior, quadtree: Integer): Boolean; stdcall;
var
  SavedPriority: Integer;
  Start, Finish: TAffineVector;
begin
  with DMScript.FProject.FMap.FWorld do
    if IsInRangeI(quadtree, 0, High(FPriorityLevels)) then
    begin
      SavedPriority := FPriorityProbe.Priority;
      FPriorityProbe.Priority := prior;
      Start := AffineVectorMake(stx, 0, stz);
      Finish := AffineVectorMake(endx, 0, endz);
      Result := FPriorityProbe.TraceLineQuadTree(quadtree, Start, Finish);
      FPriorityProbe.Priority := SavedPriority;
    end
    else Result := False;
end;
{ @end $6B7F88 }

{ @routine $6B8010 DScriptTraceLineQuadTreeExt }
function DScriptTraceLineQuadTreeExt(stx, stz, endx, endz: Single; prior, quadtree: Integer; var resnearx, resnearz, resfarx, resfarz: Single): Boolean; stdcall;
var
  SavedPriority: Integer;
  Start, Finish, NearPoint, FarPoint: TAffineVector;
begin
  with DMScript.FProject.FMap.FWorld do
    if IsInRangeI(quadtree, 0, High(FPriorityLevels)) then
    begin
      SavedPriority := FPriorityProbe.Priority;
      FPriorityProbe.Priority := prior;
      Start := AffineVectorMake(stx, 0, stz);
      Finish := AffineVectorMake(endx, 0, endz);
      Result := FPriorityProbe.TraceLineQuadTree(quadtree, Start, Finish, True, NearPoint, FarPoint);
      resnearx := NearPoint[0];
      resnearz := NearPoint[2];
      resfarx := FarPoint[0];
      resfarz := FarPoint[2];
      FPriorityProbe.Priority := SavedPriority;
    end
    else
    begin
      Result := False;
      resnearx := 0;
      resnearz := 0;
      resfarx := 0;
      resfarz := 0;
    end;
end;
{ @end $6B8010 }

{ @routine $6B80DC DScriptGetPatternPlayerName }
function DScriptGetPatternPlayerName: AnsiString; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := DMScript.FProject.FPatternPlayerName
  else
    Result := '';
end;
{ @end $6B80DC }

{ @routine $6B8110 DScriptSetPatternPlayerName }
procedure DScriptSetPatternPlayerName(name: AnsiString); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.FPatternPlayerName := name;
end;
{ @end $6B8110 }

{ @routine $6B8168 DScriptGetFOWEnable }
function DScriptGetFOWEnable: Boolean; stdcall;
begin
  Result := DMScript.FProject.RenderTree.GetFOWEnable;
end;
{ @end $6B8168 }

{ @routine $6B817C DScriptSetFOWEnable }
procedure DScriptSetFOWEnable(val: Boolean); stdcall;
begin
  DMScript.FProject.RenderTree.SetFOWEnable(val);
end;
{ @end $6B817C }

{ @routine $6B8198 DScriptGetFOWElevation }
function DScriptGetFOWElevation: Single; stdcall;
begin
  Result := DMScript.FProject.RenderTree.FFogOfWar.FFOWElevation;
end;
{ @end $6B8198 }

{ @routine $6B81BC DScriptSetFOWElevation }
procedure DScriptSetFOWElevation(val: Single); stdcall;
begin
  DMScript.FProject.RenderTree.FFogOfWar.FFOWElevation := val;
end;
{ @end $6B81BC }

{ @routine $6B81E0 DScriptGetFOWLerpFactor }
function DScriptGetFOWLerpFactor: Single; stdcall;
begin
  Result := DMScript.FProject.RenderTree.FFogOfWar.FFOWLerpFactor;
end;
{ @end $6B81E0 }

{ @routine $6B8204 DScriptSetFOWLerpFactor }
procedure DScriptSetFOWLerpFactor(val: Single); stdcall;
begin
  DMScript.FProject.RenderTree.FFogOfWar.FFOWLerpFactor := val;
end;
{ @end $6B8204 }

{ @routine $6B8228 DScriptGetFOWTextured }
function DScriptGetFOWTextured: Boolean; stdcall;
begin
  Result := DMScript.FProject.RenderTree.FFogOfWar.FFOWTextured;
end;
{ @end $6B8228 }

{ @routine $6B8244 DScriptSetFOWTextured }
procedure DScriptSetFOWTextured(val: Boolean); stdcall;
begin
  DMScript.FProject.RenderTree.FFogOfWar.FFOWTextured := val;
end;
{ @end $6B8244 }

{ @routine $6B8268 DScriptAddFOWPlayers }
procedure DScriptAddFOWPlayers(hnd: Integer); stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  Player: TXPlayer;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Player := DMScript.GetPlayerByHandle(hnd);
  if (Player <> nil) and (DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.FPlayers.IndexOf(Player) = -1) then
    DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.FPlayers.Add(Player);
  {$ELSE}
  if DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.FPlayers.IndexOf(Pointer(PtrInt(hnd))) = -1 then
    DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.FPlayers.Add(Pointer(PtrInt(hnd)));
  {$ENDIF}{$ELSE}
  if DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.FPlayers.IndexOf(Pointer(PtrInt(hnd))) = -1 then
    DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.FPlayers.Add(Pointer(PtrInt(hnd)));
  {$ENDIF}
end;
{ @end $6B8268 }

{ @routine $6B82C4 DScriptClearFOWPlayers }
procedure DScriptClearFOWPlayers; stdcall;
begin
  DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.FPlayers.Clear;
end;
{ @end $6B82C4 }

{ @routine $6B82E8 DScriptAddFOWObjects }
procedure DScriptAddFOWObjects(hnd: Integer); stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  Obj: TObject;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Obj := ScriptHandleToObj(hnd, TOSWBaseSceneObject);
  if (Obj <> nil) and (DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.FObjects.IndexOf(Obj) = -1) then
    DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.FObjects.Add(Obj);
  {$ELSE}
  if DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.FObjects.IndexOf(Pointer(PtrInt(hnd))) = -1 then
    DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.FObjects.Add(Pointer(PtrInt(hnd)));
  {$ENDIF}{$ELSE}
  if DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.FObjects.IndexOf(Pointer(PtrInt(hnd))) = -1 then
    DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.FObjects.Add(Pointer(PtrInt(hnd)));
  {$ENDIF}
end;
{ @end $6B82E8 }

{ @routine $6B8344 DScriptDelFOWObjects }
procedure DScriptDelFOWObjects(hnd: Integer); stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  Obj: TObject;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Obj := ScriptHandleToObj(hnd, TOSWBaseSceneObject);
  if Obj <> nil then
    DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.FObjects.Remove(Obj);
  {$ELSE}
  DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.FObjects.Remove(Pointer(PtrInt(hnd)));
  {$ENDIF}{$ELSE}
  DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.FObjects.Remove(Pointer(PtrInt(hnd)));
  {$ENDIF}
end;
{ @end $6B8344 }

{ @routine $6B8370 DScriptClearFOWObjects }
procedure DScriptClearFOWObjects; stdcall;
begin
  DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.FObjects.Clear;
end;
{ @end $6B8370 }

{ @routine $6B8394 DScriptGetFOWDovFunc }
function DScriptGetFOWDovFunc: AnsiString; stdcall;
begin
  Result := DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.GetDOVName;
end;
{ @end $6B8394 }

{ @routine $6B83BC DScriptSetFOWDovFunc }
procedure DScriptSetFOWDovFunc(val: AnsiString); stdcall;
begin
  DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.SetDOVName(val);
end;
{ @end $6B83BC }

{ @routine $6B8418 DScriptGetFOWDefDov }
function DScriptGetFOWDefDov: Integer; stdcall;
begin
  Result := DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.FFOWDefDov;
end;
{ @end $6B8418 }

{ @routine $6B8438 DScriptSetFOWDefDov }
procedure DScriptSetFOWDefDov(val: Integer); stdcall;
begin
  DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.FFOWDefDov := val;
end;
{ @end $6B8438 }

{ @routine $6B8460 DScriptGetFOWColor }
procedure DScriptGetFOWColor(var r, g, b, a: Single); stdcall;
begin
  r := DMScript.FProject.RenderTree.FFogOfWar.FFOWColor[0];
  g := DMScript.FProject.RenderTree.FFogOfWar.FFOWColor[1];
  b := DMScript.FProject.RenderTree.FFogOfWar.FFOWColor[2];
  a := DMScript.FProject.RenderTree.FFogOfWar.FFOWColor[3];
end;
{ @end $6B8460 }

{ @routine $6B84E0 DScriptSetFOWColor }
procedure DScriptSetFOWColor(r, g, b, a: Single); stdcall;
begin
  DMScript.FProject.RenderTree.FFogOfWar.FFOWColor := VectorMake(r, g, b, a);
end;
{ @end $6B84E0 }

{ @routine $6B8524 DScriptGetFOWLOSData }
function DScriptGetFOWLOSData(x, z: Single): Integer; stdcall;
var
  Cell: TLOSInfo;
begin
  Cell := DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.GetAbs(x, z);
  if Cell <> nil then
    Result := Cell.FVisibility
  else
    Result := 0;
end;
{ @end $6B8524 }

{ @routine $6B855C DScriptSetFOWFillMaxNum }
procedure DScriptSetFOWFillMaxNum(val: Integer); stdcall;
begin
  DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.FFOWFillMaxNum := val;
end;
{ @end $6B855C }

{ @routine $6B8584 DScriptGetFOWFillMaxNum }
function DScriptGetFOWFillMaxNum: Integer; stdcall;
begin
  Result := DMScript.FProject.RenderTree.FFogOfWar.FLineOfSight.FFOWFillMaxNum;
end;
{ @end $6B8584 }

{ @routine $6B85A4 DScriptGetFOWDateTime }
function DScriptGetFOWDateTime: Boolean; stdcall;
begin
  Result := DMScript.FProject.RenderTree.FFogOfWar.FFOWDateTime;
end;
{ @end $6B85A4 }

{ @routine $6B85C0 DScriptSetFOWDateTime }
procedure DScriptSetFOWDateTime(val: Boolean); stdcall;
begin
  DMScript.FProject.RenderTree.FFogOfWar.FFOWDateTime := val;
end;
{ @end $6B85C0 }

{ @routine $6B85E4 DScriptFOWBuildFull }
procedure DScriptFOWBuildFull; stdcall;
begin
  DMScript.FProject.RenderTree.FFogOfWar.BuildFull;
end;
{ @end $6B85E4 }

{ @routine $6B8600 DScriptGetFOWSmooth }
procedure DScriptGetFOWSmooth(var pcfsmooth: Boolean; var pcffactor: Single; var aasmooth: Boolean; var aafactor: Single); stdcall;
begin
  PCFSmooth := DMScript.FProject.RenderTree.FFogOfWar.FPCFSmooth;
  PCFFactor := DMScript.FProject.RenderTree.FFogOfWar.FPCFFactor;
  AASmooth := DMScript.FProject.RenderTree.FFogOfWar.FAASmooth;
  AAFactor := DMScript.FProject.RenderTree.FFogOfWar.FAAFactor;
end;
{ @end $6B8600 }

{ @routine $6B8680 DScriptSetFOWSmooth }
procedure DScriptSetFOWSmooth(pcfsmooth: Boolean; pcffactor: Single; aasmooth: Boolean; aafactor: Single); stdcall;
begin
  DMScript.FProject.RenderTree.FFogOfWar.FPCFSmooth := PCFSmooth;
  DMScript.FProject.RenderTree.FFogOfWar.FPCFFactor := PCFFactor;
  DMScript.FProject.RenderTree.FFogOfWar.FAASmooth := AASmooth;
  DMScript.FProject.RenderTree.FFogOfWar.FAAFactor := AAFactor;
end;
{ @end $6B8680 }

{ @routine $6B86F8 DScriptGetResourceExtDDSBuffEnable }
function DScriptGetResourceExtDDSBuffEnable: Boolean; stdcall;
begin
  Result := GetEXTDDSBuffEnable;
end;
{ @end $6B86F8 }

{ @routine $6B8700 DScriptSetResourceExtDDSBuffEnable }
procedure DScriptSetResourceExtDDSBuffEnable(const val: Boolean); stdcall;
begin
  SetEXTDDSBuffEnable(val);
end;
{ @end $6B8700 }

{ @routine $6B8710 DScriptGetResourceExtOSMFileEnable }
function DScriptGetResourceExtOSMFileEnable: Boolean; stdcall;
begin
  Result := GetExtOSMFileEnable;
end;
{ @end $6B8710 }

{ @routine $6B8718 DScriptSetResourceExtOSMFileEnable }
procedure DScriptSetResourceExtOSMFileEnable(const val: Boolean); stdcall;
begin
  SetExtOSMFileEnable(val);
end;
{ @end $6B8718 }

{ @routine $6B8728 DScriptGetAppParamExist }
function DScriptGetAppParamExist: Boolean; stdcall;
begin
  Result := GetAppParamExist;
end;
{ @end $6B8728 }

{ @routine $6B8730 DScriptGetAppParamCom }
function DScriptGetAppParamCom(cmd: AnsiString; first: Integer): Integer; stdcall;
begin
  if first < 1 then first := 1;
  Result := GetAppParamCom(cmd, first);
end;
{ @end $6B8730 }

{ @routine $6B8788 DScriptGetAppParamVal }
function DScriptGetAppParamVal(ind: Integer; offset: Integer): AnsiString; stdcall;
begin
  if offset < 1 then offset := 1;
  Result := GetAppParamVal(ind, offset);
end;
{ @end $6B8788 }

{ @routine $6B87AC DScriptGetAppParamDef }
function DScriptGetAppParamDef(cmd, def: AnsiString): AnsiString; stdcall;
begin
  Result := GetAppParamDef(cmd, def);
end;
{ @end $6B87AC }

{ @routine $6B8804 DScriptSetClipCursor }
procedure DScriptSetClipCursor(const val: Boolean); stdcall;
begin
  DMScript.FProject.SetClipCursor(val);
end;
{ @end $6B8804 }

{ @routine $6B881C DScriptGetClipCursor }
function DScriptGetClipCursor: Boolean; stdcall;
begin
  Result := DMScript.FProject.FClipCursor;
end;
{ @end $6B881C }

{ @routine $6B882C DScriptOpenURL }
procedure DScriptOpenURL(const url: AnsiString); stdcall;
begin
  try
    {$IFDEF LINUX}
    ShowHTMLURL(url);
    {$ELSE}
    ShellExecute(Application.Handle, 'open', PChar(url), nil, nil, 1);
    {$ENDIF}
  except
  end;
end;
{ @end $6B882C }

{ @routine $6B8888 DScriptSetUseProgressPlayersThread }
procedure DScriptSetUseProgressPlayersThread(const val: Boolean); stdcall;
begin
  DMScript.FProject.SetUseProgressPlayersThread(val);
end;
{ @end $6B8888 }

{ @routine $6B88A0 DScriptGetUseProgressPlayersThread }
function DScriptGetUseProgressPlayersThread: Boolean; stdcall;
begin
  Result := DMScript.FProject.FUseProgressPlayersThread;
end;
{ @end $6B88A0 }

{ @routine $6B88B0 DScriptSetUseProgressControlThread }
procedure DScriptSetUseProgressControlThread(const val: Boolean); stdcall;
begin
  DMScript.FProject.SetUseProgressControlThread(val);
end;
{ @end $6B88B0 }

{ @routine $6B88C8 DScriptGetUseProgressControlThread }
function DScriptGetUseProgressControlThread: Boolean; stdcall;
begin
  Result := DMScript.FProject.FUseProgressControlThread;
end;
{ @end $6B88C8 }

{ @routine $6B88D8 DScriptSetUseMultithreadedMode }
procedure DScriptSetUseMultithreadedMode(const val: Boolean); stdcall;
begin
  DMScript.FProject.SetUseMultithreadedMode(val);
end;
{ @end $6B88D8 }

{ @routine $6B88F0 DScriptGetUseMultithreadedMode }
function DScriptGetUseMultithreadedMode: Boolean; stdcall;
begin
  Result := DMScript.FProject.FUseMultithreadedMode;
end;
{ @end $6B88F0 }

{ @routine $6B8900 DScriptGetPerfTotal }
function DScriptGetPerfTotal(index: Integer): Single; stdcall;
begin
  Result := DMScript.FProject.RenderTree.PerfView.GetPerformance(index);
end;
{ @end $6B8900 }

{ @routine $6B892C DScriptGetPerfRender }
function DScriptGetPerfRender(index: Integer): Single; stdcall;
begin
  Result := DMScript.FProject.RenderTree.PerfViewRender.GetPerformance(index);
end;
{ @end $6B892C }

{ @routine $6B8958 DScriptGetPerfProgress }
function DScriptGetPerfProgress(index: Integer): Single; stdcall;
begin
  Result := DMScript.FProject.RenderTree.PerfViewProgress.GetPerformance(index);
end;
{ @end $6B8958 }

{ @routine $6B8984 DScriptGetPerfLanSend }
function DScriptGetPerfLanSend(index: Integer): Single; stdcall;
begin
  Result := DMScript.FProject.RenderTree.PerfViewLanSend.GetPerformance(index);
end;
{ @end $6B8984 }

{ @routine $6B89B0 DScriptGetPerfLanRecv }
function DScriptGetPerfLanRecv(index: Integer): Single; stdcall;
begin
  Result := DMScript.FProject.RenderTree.PerfViewLanRecv.GetPerformance(index);
end;
{ @end $6B89B0 }

{ @routine $6B89DC DScriptModLibraryGetParser }
procedure DScriptModLibraryGetParser(const parser: Integer; full: Boolean); stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  ParserObj: TOSWParserStruct;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  ParserObj := DMScript.GetParserStructByHandle(parser);
  if ParserObj <> nil then
    vApplicationFileIO.FMods.SaveToParser(ParserObj, full);
  {$ELSE}
  vApplicationFileIO.FMods.SaveToParser(TOSWParserStruct(PtrInt(parser)), full);
  {$ENDIF}{$ELSE}
  vApplicationFileIO.FMods.SaveToParser(TOSWParserStruct(PtrInt(parser)), full);
  {$ENDIF}
end;
{ @end $6B89DC }

{ @routine $6B89F8 DScriptModLibraryGetIniFile }
function DScriptModLibraryGetIniFile: AnsiString; stdcall;
begin
  Result := vApplicationFileIO.FMods.FIniFile;
end;
{ @end $6B89F8 }

{ @routine $6B8A18 DScriptModLibraryGetRootDir }
function DScriptModLibraryGetRootDir: AnsiString; stdcall;
begin
  Result := vApplicationFileIO.FMods.FRootDir;
end;
{ @end $6B8A18 }

{ @routine $6B8A38 DScriptModLibraryGetDatFile }
function DScriptModLibraryGetDatFile: AnsiString; stdcall;
begin
  Result := vApplicationFileIO.FMods.FDatFile;
end;
{ @end $6B8A38 }

{ @routine $6B8A58 DScriptModLibraryGetCountOfFiles }
function DScriptModLibraryGetCountOfFiles: Integer; stdcall;
begin
  Result := vApplicationFileIO.FMods.FFileCount;
end;
{ @end $6B8A58 }

{ @routine $6B8A68 DScriptModLibraryGetFileExists }
function DScriptModLibraryGetFileExists(const f: AnsiString): Boolean; stdcall;
begin
  Result := vApplicationFileIO.FMods.FileExists(f);
end;
{ @end $6B8A68 }

{ @routine $6B8A84 DScriptModLibraryGetCount }
function DScriptModLibraryGetCount: Integer; stdcall;
begin
  Result := vApplicationFileIO.FMods.GetCount;
end;
{ @end $6B8A84 }

{ @routine $6B8A94 DScriptModLibraryGetData }
procedure DScriptModLibraryGetData(libind: Integer; var tag, dir, last, tit, ownid, desc, tags, url, note: AnsiString; var numf, vis: Integer; var dis, acc, ban, root: Boolean); stdcall;
var
  Item: TOSWModLib;
begin
  Item := vApplicationFileIO.FMods.GetMod(libind);
  if Item <> nil then
  begin
    tag := SysUtils.IntToStr(Int64(Item.FFileID));
    dir := Item.FDirectory;
    last := Item.GetModLastDir;
    numf := Item.GetCountOfFiles;
    dis := Item.FDisabled;
    root := Item.IsRoot;
    if Item.FData <> nil then
    begin
      tit := Item.FData.FTitle;
      ownid := SysUtils.IntToStr(Int64(Item.FData.FOwnerID));
      desc := Item.FData.FDescription;
      tags := Item.FData.FTags.CommaText;
      url := Item.FData.FURL;
      note := Item.FData.FNote;
      vis := Item.FData.FVisibility;
      acc := Item.FData.FAccepted;
      ban := Item.FData.FBanned;
    end;
  end;
end;
{ @end $6B8A94 }

{ @routine $6B8BF8 DScriptModLibGetFileExist }
function DScriptModLibGetFileExist(libind: Integer; const f: AnsiString): Boolean; stdcall;
var
  Item: TOSWModLib;
begin
  Item := vApplicationFileIO.FMods.GetMod(libind);
  if Item <> nil then
    Result := Item.FileExist(f)
  else
    Result := False;
end;
{ @end $6B8BF8 }

{ @routine $6B8C24 DScriptDlcLibraryGetParser }
procedure DScriptDlcLibraryGetParser(const parser: Integer; full: Boolean); stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  ParserObj: TOSWParserStruct;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  ParserObj := DMScript.GetParserStructByHandle(parser);
  if ParserObj <> nil then
    vApplicationFileIO.FDlc.SaveToParser(ParserObj, full);
  {$ELSE}
  vApplicationFileIO.FDlc.SaveToParser(TOSWParserStruct(PtrInt(parser)), full);
  {$ENDIF}{$ELSE}
  vApplicationFileIO.FDlc.SaveToParser(TOSWParserStruct(PtrInt(parser)), full);
  {$ENDIF}
end;
{ @end $6B8C24 }

{ @routine $6B8C40 DScriptDlcLibraryGetIniFile }
function DScriptDlcLibraryGetIniFile: AnsiString; stdcall;
begin
  Result := vApplicationFileIO.FDlc.FIniFile;
end;
{ @end $6B8C40 }

{ @routine $6B8C60 DScriptDlcLibraryGetRootDir }
function DScriptDlcLibraryGetRootDir: AnsiString; stdcall;
begin
  Result := vApplicationFileIO.FDlc.FRootDir;
end;
{ @end $6B8C60 }

{ @routine $6B8C80 DScriptDlcLibraryGetDatFile }
function DScriptDlcLibraryGetDatFile: AnsiString; stdcall;
begin
  Result := vApplicationFileIO.FDlc.FDatFile;
end;
{ @end $6B8C80 }

{ @routine $6B8CA0 DScriptDlcLibraryGetCountOfFiles }
function DScriptDlcLibraryGetCountOfFiles: Integer; stdcall;
begin
  Result := vApplicationFileIO.FDlc.FFileCount;
end;
{ @end $6B8CA0 }

{ @routine $6B8CB0 DScriptDlcLibraryGetFileExists }
function DScriptDlcLibraryGetFileExists(const f: AnsiString): Boolean; stdcall;
begin
  Result := vApplicationFileIO.FDlc.FileExists(f);
end;
{ @end $6B8CB0 }

{ @routine $6B8CCC DScriptDlcLibraryGetCount }
function DScriptDlcLibraryGetCount: Integer; stdcall;
begin
  Result := vApplicationFileIO.FDlc.GetCount;
end;
{ @end $6B8CCC }

{ @routine $6B8CDC DScriptDlcLibraryGetData }
procedure DScriptDlcLibraryGetData(libind: Integer; var tag, dir, last, tit, ownid, desc, tags, url, note: AnsiString; var numf, vis: Integer; var dis, acc, ban, root: Boolean); stdcall;
var
  Item: TOSWModLib;
begin
  Item := vApplicationFileIO.FDlc.GetMod(libind);
  if Item <> nil then
  begin
    tag := SysUtils.IntToStr(Int64(Item.FFileID));
    dir := Item.FDirectory;
    last := Item.GetModLastDir;
    numf := Item.GetCountOfFiles;
    dis := Item.FDisabled;
    root := Item.IsRoot;
    if Item.FData <> nil then
    begin
      tit := Item.FData.FTitle;
      ownid := SysUtils.IntToStr(Int64(Item.FData.FOwnerID));
      desc := Item.FData.FDescription;
      tags := Item.FData.FTags.CommaText;
      url := Item.FData.FURL;
      note := Item.FData.FNote;
      vis := Item.FData.FVisibility;
      acc := Item.FData.FAccepted;
      ban := Item.FData.FBanned;
    end;
  end;
end;
{ @end $6B8CDC }

{ @routine $6B8E40 DScriptDlcLibGetFileExist }
function DScriptDlcLibGetFileExist(libind: Integer; const f: AnsiString): Boolean; stdcall;
var
  Item: TOSWModLib;
begin
  Item := vApplicationFileIO.FDlc.GetMod(libind);
  if Item <> nil then
    Result := Item.FileExist(f)
  else
    Result := False;
end;
{ @end $6B8E40 }

{ @routine $6B8E6C DScriptReloadProjectNeeded }
procedure DScriptReloadProjectNeeded; stdcall;
begin
  DMScript.FProject.FReloadProjectNeeded := True;
end;
{ @end $6B8E6C }

// @unit-initialization $6B8EAC
// @unit-finalization $6B8E7C
initialization
finalization
end.
