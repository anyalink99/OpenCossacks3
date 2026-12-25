unit XDScriptProject;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, dsUnit, OSWVectorTypes;

function RegisterUnit(AValue: TDSUnit): Boolean; // @007654E8
procedure DScriptSetYear(year: Integer); stdcall; // @00773E3C
procedure DScriptSetMonth(month: Integer); stdcall; // @00773E88
procedure DScriptSetDay(day: Integer); stdcall; // @00773ED4
procedure DScriptSetHour(hour: Integer); stdcall; // @00773F20
procedure DScriptSetMinute(minute: Integer); stdcall; // @00773F6C
procedure DScriptSetSecond(second: Integer); stdcall; // @00773FB8
procedure DScriptSetAIRegionManager(enabled: Boolean); stdcall; // @00774064
function DScriptGetCurrentAIRegionName: string; // @0077408C ?
function DScriptGetAIRegionNameByIndex(index: Integer): string; // @00774B60 ?
function DScriptGetAIRegionEnabled(const name: string): Boolean; stdcall; // @00774BB0
procedure DScriptSetAIRegionEnabled(const name: string; enabled: Boolean); stdcall; // @00774BEC
function DScriptGetAIRegionCountOfGameObjects(const name: string): Integer; stdcall; // @00774C24
function DScriptGetAIRegionPlayerNameByIndex(const name: string; index: Integer): string; // @00774C60 ?
function DScriptGetAIRegionCustomNameByIndex(const Name: string; Index: Integer): string; // @00774CC0 ?
function DScriptAIRegionDoScanObjects(const name: string): Integer; stdcall; // @00774D20
procedure DScriptAIRegionDoClearObjects(const name: string); stdcall; // @00774D6C
function DScriptGetArrowAngle(X0, Y0, Z0, X1, Y1, Z1, Speed: Single): Single; // @00774DA4
function DScriptGetAIRegionCountOfGroups(const name: string): Integer; stdcall; // @00774DF0
function DScriptGetAIRegionPlayerNameByGroupIndex(const name: string; index: Integer): string; // @00774E2C ?
function DScriptGetAIRegionGroupNameByGroupIndex(const name: string; index: Integer): string; // @00774E8C ?
function DScriptGetAIRegionGRHandleByGroupIndex(const name: string; groupindex: Integer): Integer; stdcall; // @00774EEC
function DScriptGetAIRegionObjectExists(const name, playername: string): Boolean; stdcall; // @00774F38
function DScriptGetAIRegionObjectExists2(const name, playername, basename: string): Boolean; stdcall; // @00774F78
function DScriptGetAIRegionObjectIndex(const name, playername, basename: string): Integer; stdcall; // @00774FBC
function DScriptGetAIRegionGroupExists(const name, playername: string): Boolean; stdcall; // @00775000
function DScriptGetAIRegionGroupExists2(const name, playername, groupname: string): Boolean; stdcall; // @00775040
function DScriptGetAIRegionGroupIndex(const name, playername, groupname: string): Integer; stdcall; // @00775084
function DScriptGetAIRegionNotifyStateName(const name: string): string; // @007750C8 ?
procedure DScriptGetAIRegionExtends(const Name: string; var MinX, MinY, MaxX, MaxY: Single); stdcall; // @00775118
function DScriptGetProjectMode: string; // @007751C8 ?
procedure DScriptSetProjectMode(const Value: string); stdcall; // @00775218
procedure DScriptSetProjectModeInt(Value: Integer); stdcall; // @00775304
procedure DScriptMapWorldUpdateTerrainData(tag: Integer; deltaheight: Single); // @007753A8 ?
function DScriptGetCountOfRaces: Integer; // @007753DC
function DScriptGetRaceNameByIndex(index: Integer): string; // @00775400 ?
function DScriptGetCountOfObjectsByRaceName(const racename: string): Integer; stdcall; // @0077543C
function DScriptGetBaseNameOfObjectByIndex(const racename: string; index: Integer): string; // @00775468 ?
function DScriptGetRadiusBoxOfObjectByIndex(const RaceName: string; Index: Integer): Single; stdcall; // @007754A8
function DScriptGetCountMeshesOfObjectByIndex(const RaceName: string; Index: Integer): Integer; stdcall; // @00775598
function DScriptGetIndexOfObjectByBaseName(const racename, basename: string): Integer; stdcall; // @007755F0
function DScriptGetMeshNameOfObjectByIndex(const RaceName: string; Index, MeshIndex: Integer): string; // @00775620 ?
function DScriptGetMeshUseableOfObjectByIndex(const RaceName: string; Index, MeshIndex: Integer): Boolean; stdcall; // @00775690
function DScriptGetCountUseableMaterialsOfObjectByIndex(const RaceName: string; Index, MeshIndex: Integer): Integer; stdcall; // @007756F0
function DScriptGetUseableMaterialNameOfObjectByIndex(const RaceName: string; Index, MeshIndex, MaterialIndex: Integer): string; // @00775770 ?
function DScriptGetVisibleAtDesignTimeOfObjectByIndex(const RaceName: string; Index: Integer): Boolean; stdcall; // @00775824
function DScriptGameObjectRayCast(Value, Value2: Single): Integer; // @00775884
function DScriptGameObjectRayCastByRadius(Value, Value2, radius: Single): Integer; // @007758C8
procedure DScriptScreenToWorldRayCast(Index, Index2: Integer; var HitX, HitY, HitZ: Single); stdcall; // @007759B0
function DScriptGetGameObjectRayCastByIndex(index: Integer): Integer; stdcall; // @00775B50
function DScriptGetRayCastIntersectGameObject(X0, Y0, Z0, X1, Y1, Z1: Single; var HitX, HitY, HitZ: Single): Integer; // @00775CB4 ?
procedure DScriptGetStretchCoord(var Value, Value2, Value3: Single); stdcall; // @00775D88
procedure DScriptSetStretchBrushFadeIn(value: Boolean); stdcall; // @00775DEC
procedure DScriptSetStretchBrushFadeTime(value: Single); // @00775E2C
procedure DScriptSetStretchBrushFadeInTime(value: Single); // @00775E6C
procedure DScriptSetStretchBrushUseGrid(value: Boolean); stdcall; // @00775EA4
procedure DScriptGetStretchBrushDirection(var dirx, diry, dirz: Single); stdcall; // @00775EC4
function DScriptGetStretchBrushAngleByDir(Value, Value2: Single): Single; // @00775F08
procedure DScriptGetStretchBrushDirByAngle(Angle: Single; var Value, Value2: Single); // @00775F60 ?
procedure DScriptSetStretchBrushCollisionPriority(val: Integer); stdcall; // @00775FEC
function DScriptGetStretchBrushTestPriorityOption: string; // @00776024 ?
function DScriptGetStretchGridValueByGroupHandle(grhandle, row, col: Integer): Boolean; stdcall; // @007760FC
procedure DScriptSetStretchGridValueByGroupHandle(grhandle, row, col: Integer; value: Boolean); stdcall; // @007761D8
procedure DScriptSetStretchBrushLocked(value: Boolean); stdcall; // @007762BC
procedure DScriptSetStretchBrushLockedStart(startx, starty, startz: Single); // @007762D8
procedure DScriptSetStretchBrushLockedEnd(endx, endy, endz: Single); // @0077631C
procedure DScriptSetStretchBrushLockedOffset(value: Single); // @00776360
procedure DScriptSetStretchBrushLockedOffsetDir(dirx, diry, dirz: Single); // @0077637C
function DScriptGetUserStretchGroupByIndex(index: Integer): Integer; stdcall; // @007763D8
function DScriptGetUserStretchIntGameObjectHandleByIndex(index: Integer): Integer; stdcall; // @0077642C
procedure DScriptGetUserStretchIntCoordByIndex(index: Integer; var Value, Value2, Value3: Single); stdcall; // @00776478
procedure DScriptDeleteUserStretchGroupByGroupHandle(grhandle: Integer); stdcall; // @00776510
procedure DScriptSetPickedObjectsTargetPosition(Value, Value2, Value3: Single); // @007765A4
procedure DScriptLoadMapNeeded(const filename: string); stdcall; // @007765EC
procedure DScriptGenerateMapNeeded(const FileName, ZoneName, PresetName: string; AValue, AValue2, AValue3, K0, K1, SeasInd, WatInd: Integer; const MapInfFile, TrigFile, SndVolFile, AmbSndFile, IniMachFile, IniMachState, GuiFile, GuiState, LightName: string); stdcall; // @00776618
procedure DScriptGenerateMapNeededExt(const FileName, ZoneName, PresetName: string; AValue, AValue2, AValue3, K0, K1, SetInd, SeasInd, WatInd: Integer; const MapInfFile, TrigFile, SndVolFile, AmbSndFile, IniMachFile, IniMachState, GuiFile, GuiState, LightName, CastType: string); stdcall; // @007767F4
procedure DScriptGenerateMapNeededExtBorder(const FileName, ZoneName, PresetName: string; AValue, AValue2, AValue3, K0, K1, SetInd, SeasInd, WatInd: Integer; const MapInfFile, TrigFile, SndVolFile, AmbSndFile, IniMachFile, IniMachState, GuiFile, GuiState, LightName, CastType, PostState: string; Border: Boolean); stdcall; // @007769C4
procedure DScriptGetMapNeeded(var FileName, ZoneName, PresetName: string; var AValue, AValue2, AValue3, K0, K1, SetInd, SeasInd, WatInd: Integer; var MapInfFile, TrigFile, SndVolFile, AmbSndFile, IniMachFile, IniMachState, GuiFile, GuiState, LightName, CastType, PostState: string; var Border, Needed: Boolean); stdcall; // @00776B98
procedure DScriptGenerateMapRandKey(var K0, K1: Integer); stdcall; // @00777020
procedure DScriptGetMapGeneratorRandomKey(Index, Index2: Integer); stdcall; // @00777040
procedure DScriptSetMapGeneratorRandomKey(Index, Index2: Integer); stdcall; // @00777068
procedure DScriptGetGlobalMapGeneratorRandomKey(Index, Index2: Integer); stdcall; // @00777090
procedure DScriptSetGlobalMapGeneratorRandomKey(Index, Index2: Integer); stdcall; // @007770BC
procedure DScriptSwitchApplication(const S, S2: string); stdcall; // @007770FC
procedure DScriptRestartApplicationParam(const S: string); stdcall; // @00777154
procedure DScriptSetShadowEnabled(enabled: Boolean); stdcall; // @00777200
procedure DScriptSetShadowMapSize(size: Integer); stdcall; // @00777244
procedure DScriptSetShadowMapScaleHeight(val: Single); // @007772A8
procedure DScriptSetShadowMapAddHeight(val: Single); // @007772F0
procedure DScriptSetShadowMapLightDepth(val: Single); // @00777338
procedure DScriptGetShadowMapPolygonOffset(var scale, bias: Single); stdcall; // @0077735C
procedure DScriptSetShadowMapPolygonOffset(scale, bias: Single); // @007773A0
procedure DScriptSetTimeSpeedFactor(Factor: Single); // @007773E0
procedure DScriptGetPickPosition(var Value, Value2, Value3: Single); stdcall; // @00777438
function DScriptIsPositionInMapWorld(Value, Value2, Value3: Single): Boolean; // @0077747C
procedure DScriptSetGameTime(Value: Single); // @0077760C
procedure DScriptSetSeasonType(Index: Integer); stdcall; // @00777678
procedure DScriptPlayerSwitchToByHandle(plhandle: Integer; const state: string); stdcall; // @007776E0
procedure DScriptProjectLoadLodActor(const lodactorname: string); stdcall; // @00777700
procedure DScriptProjectLoadDecalMaterial(const libmat: string); stdcall; // @00777864
procedure DScriptProjectLoadPFXMaterial(const Name: string); stdcall; // @00777890
procedure DScriptSetCurrentScenarioName(const name: string); stdcall; // @00777910
procedure DScriptSetCurrentScenarioIndex(index: Integer); stdcall; // @0077793C
procedure DScriptSetProgressingPauseMode(value: Boolean); stdcall; // @00777A6C
function DScriptSetProjectOptionAsString(const A0, A1: string): Boolean; stdcall; // @00777CA8
function DScriptGetProjectOptionAsString(const Name: string): string; // @0077885C ?
procedure DScriptSetGameManagerStretchTargetMode(btargetmode: Boolean); stdcall; // @007792F8
procedure DScriptGameManagerStartSelection(const smode: string); stdcall; // @00779314
function DScriptGetGameManagerPickingMode: string; // @00779388 ?
procedure DScriptSetGameManagerRestrictSelection(value: Boolean); stdcall; // @007793BC
procedure DScriptSetGameManagerSelectionUseStep(value: Boolean); stdcall; // @007793F4
function DScriptGetLocaleTableFileName: string; // @00779418 ?
procedure DScriptSetLocaleTableFileName(const val: string); stdcall; // @00779434
function DScriptGetLocaleTableListFileName: string; // @00779450 ?
procedure DScriptSetLocaleTableListFileName(const val: string); stdcall; // @0077946C
function DScriptGetLocaleTableItem(const skey: string): string; // @00779488 ?
function DScriptGetLocaleTableListItemByIndex(Index: Integer; const Key: string): string; // @007794AC ?
function DScriptGetLocaleTableListItemByID(const Id, Key: string): string; // @007794E8 ?
procedure DScriptSetLocaleTableListUseTags(val: Boolean); stdcall; // @0077953C
function DScriptAddLocaleTableList(const id, filename: string): Integer; stdcall; // @00779574
procedure DScriptDeleteLocaleTableList(ind: Integer); stdcall; // @007795B4
function DScriptIndexOfLocaleTableList(const id: string): Integer; stdcall; // @007795F8
function DScriptIndexOfLocaleTableListByFile(const filename: string): Integer; stdcall; // @00779618
procedure DScriptSetCurrentGameMapType(val: Integer); stdcall; // @007797A8
procedure DScriptImportSnapShotToCurrentMap(const S: string); stdcall; // @007797C0
function DScriptGetAvailableResolutionsToActiveParser(Value: Boolean; Index, Index2: Integer): Boolean; stdcall; // @0077989C
procedure DScriptSetFullScreenMode(amode: Integer); stdcall;
function DScriptGetCurrentResolutionMode: Integer; stdcall;
procedure DScriptSetDisplayMode(const Value: string); stdcall; // @00779BAC
function DScriptGetDisplayMode: string; // @00779BEC ?
procedure DScriptCleanRecordManager; // @00779C18
procedure DScriptClearRecordManager; // @00779C2C
procedure DScriptEnvironmentLoadLensFlareFromFile(const afile: string); stdcall; // @00779C44
procedure DScriptEnvironmentSetSkyDomeMaterial(const amatname: string); stdcall; // @00779C60
function DScriptEnvironmentGetSkyDomeMaterial: string; // @00779C88 ?
procedure DScriptEnvironmentSetFogDensity(avalue: Single); // @00779CB4
function DScriptGetCurrentAIRegionHandle: Integer; // @00779CD8
procedure DScriptSetAIRegionNameByHandle(reghnd: Integer; name: string); stdcall; // @00779CFC
function DScriptGetAIRegionNameByHandle(reghnd: Integer): string; // @00779D58 ?
function DScriptGetAIRegionHandleByName(const name: string): Integer; stdcall; // @00779D8C
function DScriptGetAIRegionHandleByIndex(index: Integer): Integer; stdcall; // @00779DA8
function DScriptGetAIRegionIndexByHandle(reghnd: Integer): Integer; stdcall; // @00779DC4
function DScriptCreateAIRegion(const name: string): Integer; stdcall; // @00779DE8
function DScriptGetAIRegionEnabledByHandle(reghnd: Integer): Boolean; stdcall; // @00779E14
procedure DScriptSetAIRegionEnabledByHandle(reghnd: Integer; enabled: Boolean); stdcall; // @00779E34
function DScriptGetAIRegionCountOfGroupsByHandle(reghnd: Integer): Integer; stdcall; // @00779E54
function DScriptGetAIRegionGRHandleByGroupIndexByHandle(reghnd, groupindex: Integer): Integer; stdcall; // @00779E78
function DScriptGetAIRegionCountOfGameObjectsByHandle(reghnd: Integer): Integer; stdcall; // @00779EAC
function DScriptGetAIRegionGOHandleByGOIndexByHandle(Handle, Index: Integer): Integer; stdcall; // @00779ED0
function DScriptAIRegionDoScanObjectsByHandle(reghnd: Integer): Integer; stdcall; // @00779EFC
function DScriptAIRegionDoScanObjectsExtByHandle(reghnd: Integer; clear, notify: Boolean): Integer; stdcall; // @00779F30
procedure DScriptAIRegionDoUpdateObject(reghnd, gohnd: Integer; notify: Boolean); stdcall; // @00779F64
procedure DScriptAIRegionDoClearObjectsByHandle(reghnd: Integer); stdcall; // @00779FB0
function DScriptGetAIRegionNotifyStateNameByHandle(reghnd: Integer): string; // @00779FD0 ?
procedure DScriptSetAIRegionNotifyStateNameByHandle(reghnd: Integer; state: string); stdcall; // @0077A004
procedure DScriptGetAIRegionExtendsByHandle(Handle: Integer; var MinX, MinY, MaxX, MaxY: Single); stdcall; // @0077A060
procedure DScriptSetAIRegionExtendsByHandle(reghnd: Integer; minx, miny, maxx, maxy: Single); // @0077A0B4 ?
procedure DScriptDeleteAIRegionByHandle(reghnd: Integer); stdcall; // @0077A0F8
procedure DScriptDeleteAIRegionByIndex(airegind: Integer); stdcall; // @0077A130
procedure DScriptAIRegionSaveToTextFile(const filename: string); stdcall; // @0077A14C
procedure DScriptAIRegionLoadFromTextFile(const filename: string); stdcall; // @0077A168
procedure DScriptAIRegionFromParserStruct(parser: Integer); stdcall; // @0077A184
procedure DScriptAIRegionToParserStruct(parser: Integer); stdcall; // @0077A1A0
function DScriptGetAIRegionStateMachineHandle(reghnd: Integer): Integer; stdcall; // @0077A1BC
function DScriptGetAIRegionStateMachineHandleByName(const regname: string): Integer; stdcall; // @0077A1DC
function DScriptGetAIRegionScanObjectsByHandle(reghnd: Integer): Boolean; stdcall; // @0077A204
procedure DScriptSetAIRegionScanObjectsByHandle(reghnd: Integer; scanobj: Boolean); stdcall; // @0077A224
function DScriptGetAIRegionOnProgressByHandle(reghnd: Integer): string; // @0077A244 ?
procedure DScriptSetAIRegionOnProgressByHandle(reghnd: Integer; const onprogress: string); stdcall; // @0077A278
function DScriptGetAIRegionIntervalByHandle(reghnd: Integer): Integer; stdcall; // @0077A298
procedure DScriptSetAIRegionIntervalByHandle(reghnd, interval: Integer); stdcall; // @0077A2B8
function DScriptGetAIRegionScanPlayerByHandle(reghnd: Integer): Integer; stdcall; // @0077A2D8
procedure DScriptSetAIRegionScanPlayerByHandle(reghnd, plhnd: Integer); stdcall; // @0077A2F8
function DScriptGetAIRegionScanModeByHandle(reghnd: Integer): Integer; stdcall; // @0077A32C
procedure DScriptSetAIRegionScanModeByHandle(reghnd, scanmode: Integer); stdcall; // @0077A34C
function DScriptGetAIRegionOnIncludeByHandle(reghnd: Integer): string; // @0077A36C ?
procedure DScriptSetAIRegionOnIncludeByHandle(reghnd: Integer; const oninclude: string); stdcall; // @0077A3A0
function DScriptGetAIRegionOnDecludeByHandle(reghnd: Integer): string; // @0077A3C0 ?
procedure DScriptSetAIRegionOnDecludeByHandle(reghnd: Integer; const ondeclude: string); stdcall; // @0077A3F4
function DScriptGetAIRegionOnNotifyByHandle(reghnd: Integer): string; // @0077A414 ?
procedure DScriptSetAIRegionOnNotifyByHandle(reghnd: Integer; const onnotify: string); stdcall; // @0077A448
function DScriptGetAIRegionExecuteAsFuncByHandle(reghnd: Integer): Boolean; stdcall; // @0077A470
procedure DScriptSetAIRegionExecuteAsFuncByHandle(reghnd: Integer; execasfunc: Boolean); stdcall; // @0077A490
function DScriptGetAIRegionUseCollisionByHandle(reghnd: Integer): Boolean; stdcall; // @0077A4B0
procedure DScriptSetAIRegionUseCollisionByHandle(reghnd: Integer; val: Boolean); stdcall; // @0077A4D0
function DScriptGetAIRegionUseScanPlayerByHandle(reghnd: Integer): Boolean; stdcall; // @0077A4F0
procedure DScriptSetAIRegionUseScanPlayerByHandle(reghnd: Integer; val: Boolean); stdcall; // @0077A510
function DScriptGetAIRegionUseInitializedByHandle(reghnd: Integer): Boolean; stdcall; // @0077A530
procedure DScriptSetAIRegionUseInitializedByHandle(reghnd: Integer; val: Boolean); stdcall; // @0077A550
function DScriptGetAIRegionUsePlayableObjByHandle(reghnd: Integer): Boolean; stdcall; // @0077A570
procedure DScriptSetAIRegionUsePlayableObjByHandle(reghnd: Integer; val: Boolean); stdcall; // @0077A590
function DScriptGetAIRegionUseVisibleByHandle(reghnd: Integer): Boolean; stdcall; // @0077A5B0
procedure DScriptSetAIRegionUseVisibleByHandle(reghnd: Integer; val: Boolean); stdcall; // @0077A5D0
procedure DScriptSetTerrainBordersStep(step: Single); // @0077A5F0
function DScriptGetTerrainBordersStep: Single; // @0077A614
procedure DScriptTerrainBordersSmooth; // @0077A638
procedure DScriptTerrainBordersNormalize; // @0077A66C
procedure DScriptSetTerrainBordersEnabled(enabled: Boolean); stdcall; // @0077A688
function DScriptGetTerrainBordersEnabled: Boolean; // @0077A6AC
procedure DScriptSetCurrentHDRIndex(hdrindex: Integer); stdcall; // @0077A6C8
function DScriptGetCurrentHDRIndex: Integer; // @0077A6F0
procedure DScriptSetCurrentPHDRIndex(phdrindex: Integer); stdcall; // @0077A70C
function DScriptGetCurrentPHDRIndex: Integer; // @0077A734
procedure DScriptSetDateTimeManagerEnabled(Enabled: Boolean); stdcall; // @0077A750
function DScriptGetDateTimeManagerEnabled: Boolean; // @0077A764
procedure DScriptImportCameras(const S: string; Value: Boolean); stdcall; // @0077A770
procedure DScriptExportCameras(const S: string); stdcall; // @0077A7CC
procedure DScriptImportTextCameras(const S: string; Value: Boolean); stdcall; // @0077A828
procedure DScriptExportTextCameras(const S: string); stdcall; // @0077A86C
function DScriptGetDOFEnable: Boolean; // @0077A8AC
procedure DScriptSetDOFEnable(val: Boolean); stdcall; // @0077A8D0
function DScriptGetSSAOEnable: Boolean; // @0077A8F8
procedure DScriptSetSSAOEnable(val: Boolean); stdcall; // @0077A91C
function DScriptGetFXAAEnable: Boolean; // @0077A944
procedure DScriptSetFXAAEnable(val: Boolean); stdcall; // @0077A968
procedure DScriptSetTextureFilteringQuality(const Value: string); stdcall; // @0077A990
procedure DScriptSetAntiAliasing(const Value: string); stdcall; // @0077AA04
function DScriptGetTextureFilteringQuality: string; // @0077AA3C ?
function DScriptGetAntiAliasing: string; // @0077AA88 ?
procedure DScriptSetVSyncMode(const Value: string); stdcall; // @0077AAD0
function DScriptGetVSyncMode: string; // @0077AB08 ?
function DScriptRayCastHeight(Value, Value2: Single): Single; // @0077AB54
function DScriptRayCastTerrain(X1, Y1, Z1, X2, Y2, Z2: Single; var RX, RY, RZ: Single): Boolean; // @0077AB78 ?
function DScriptRayCastWater(Value, Value2: Single; var Height: Single): Boolean; // @0077AC30 ?
function DScriptGetMapMostFrequentTile(Index, Index2: Integer; Radius: Single): string; // @0077ACA4 ?
function DScriptGetMapAverageHeight(Index, Index2: Integer; Radius: Single): Single; // @0077B018 ?
function DScriptGetMapMinHeight(Index, Index2: Integer; Radius: Single): Single; // @0077B27C ?
function DScriptGetMapMaxHeight(Index, Index2: Integer; Radius: Single): Single; // @0077B4E8 ?
procedure DScriptGetMapMinMaxHeight(Index, Index2: Integer; Radius: Single; var MinH, MaxH: Single); // @0077B754 ?
function DScriptGetMapAverageAngle(Index, Index2: Integer; Radius: Single): Single; // @0077BA1C ?
function DScriptGetMapAverageHeightInRect(MinX, MinY, MaxX, MaxY: Single): Single; // @0077BE5C
function DScriptGetMapMinHeightInRect(MinX, MinY, MaxX, MaxY: Single): Single; // @0077C004
function DScriptGetMapMaxHeightInRect(MinX, MinY, MaxX, MaxY: Single): Single; // @0077C1E4
procedure DScriptGetMapMinMaxHeightInRect(MinX, MinY, MaxX, MaxY: Single; var MinH, MaxH: Single); // @0077C3C4 ?
function DScriptGetClimaticZoneIndexByParams(tile: Integer): Integer; stdcall; // @0077C64C
procedure DScriptGetGameObjectsInArea(Index, Index2: Integer; Radius: Single; PlayerName: string); // @0077C67C ?
procedure DScriptGetGameObjectsInAreaFloat(Value, Value2, rad: Single; playername: string); // @0077C730 ?
procedure DScriptGetGameObjectsInAreaByHandle(Value, Value2, rad: Single; plhnd: Integer); // @0077C7BC ?
procedure DScriptGetGameObjectsInRadius(AValue, AValue2, AValue3: Single; justcollision, justvisible: Boolean; justplayerhnd, justracetag, justsrcplayerhnd: Integer; justenemy, justfriend, justneutral, justnotenemy, justnotfriend, justnotneutral: Boolean); // @0077C810 ?
function DScriptGetGameObjectListByIndex(index: Integer): Integer; stdcall; // @0077C890
function DScriptGetGameObjectListCount: Integer; // @0077C8C0
procedure DScriptGetDecalsInArea(Index, Index2: Integer; Radius: Single); // @0077C8CC ?
function DScriptIsChildInCircle(Value, Value2, Radius: Single; const PlayerName, Base: string): Boolean; // @0077C99C ?
function DScriptIsDecalInCircle(Value, Value2, Radius: Single; const Material: string): Boolean; // @0077C9F8 ?
function DScriptGetPresetByParams(zoneindex: Integer; minheight, maxheight, angle: Single): Integer; // @0077CA3C ?
function DScriptGetDecalMaterialNameByHandle(handle: Integer): string; // @0077CA84 ?
function DScriptGetTileIndex(Index, Index2: Integer): Integer; stdcall; // @0077CABC
procedure DScriptSetTileIndex(Index, Index2, tile: Integer); stdcall; // @0077CB00
function DScriptGetTileName(Index, Index2: Integer): string; // @0077CB34 ?
function DScriptGetWater(Index, Index2: Integer): Boolean; stdcall; // @0077CBA8
function DScriptGetWaterExt(Value, Value2: Single; var Offset: Single): Boolean; // @0077CDF8 ?
function DScriptGetRiverMapValue(Index, Index2: Integer): Boolean; stdcall; // @0077D034
function DScriptGetPointDecalDistance(Handle: Integer; Value, Value2: Single): Single; // @0077D0A0 ?
procedure DScriptBreakWallByGOHandle(Index: Integer); stdcall; // @0077D19C
procedure DScriptPrepareSpaceChildren; // @0077D214
function DScriptGetWallCount: Integer; // @0077D234
function DScriptGetWallExtentsByIndex(Index: Integer; var LX, LZ, RX, RZ: Single): Boolean; stdcall; // @0077D258
function DScriptIsSegmentWallsIntersect(X0, Y0, X1, Y1: Single; var RX, RY: Single): Boolean; // @0077D324 ?
procedure DScriptGetWallNearestPoint(Value, Value2: Single; var RX, RY: Single); // @0077D390 ?
procedure DScriptGetWallNearestPointAndIndex(Value, Value2: Single; var RX, RY: Single; var Index: Integer); // @0077D468 ?
function DScriptIsPointInsideCastle(Value, Value2: Single): Boolean; // @0077D550
procedure DScriptLoadPatterns(binload, objload: Boolean); stdcall; // @0077D594
procedure DScriptUnloadPatterns(binunload, objunload: Boolean); stdcall; // @0077D5C4
procedure DScriptMapGeneratorSmoothTiles; // @0077D5F4
procedure DScriptStandPatternWithAngle(Handle: Integer; const PatternName: string; Value, Value2, Angle, MinAngle, MaxAngle: Single); // @0077D628 ?
procedure DScriptStandPattern(plhandle: Integer; const patternname: string; standx, standz, rotangle: Single); // @0077D688 ?
function DScriptStandPatternAdv(Handle: Integer; const PatternName: string; AValue, AValue2, Angle: Single; MakeGroup, MoveToParent: Boolean; const GroupName, ParentBase: string; ParentIndex: Integer): Integer; // @0077D6E0 ?
function DScriptStandPatternWithAngleAdv(Handle: Integer; const PatternName: string; AValue, AValue2, Angle, MinAngle, MaxAngle: Single; MakeGroup, MoveToParent: Boolean; const GroupName, ParentBase: string; ParentIndex: Integer): Integer; // @0077D910 ?
function DScriptGetPatternMaskWidth(const patternname: string): Integer; stdcall; // @0077DB48
function DScriptGetPatternMaskHeight(const patternname: string): Integer; stdcall; // @0077DB84
function DScriptGetPatternMaskValue(const patternname: string; Index, Index2: Integer): Boolean; stdcall; // @0077DBC0
function DScriptGetPatternOffsetX(const patternname: string): Single; stdcall; // @0077DC04
function DScriptGetPatternOffsetZ(const patternname: string): Single; stdcall; // @0077DC4C
function DScriptGetPatternMaskStand(const patternname: string): Boolean; stdcall; // @0077DC94
function DScriptGetPatternInvMaskStand(const patternname: string): Boolean; stdcall; // @0077DCD4
function DScriptGetPatternMapValue(Index, Index2: Integer): Boolean; stdcall; // @0077DD14
procedure DScriptResetPatternMap(Value: Boolean); stdcall; // @0077DD4C
procedure DScriptMapGeneratorSmoothTerrain(Index, Index2, passes: Integer; radius: Single); // @0077DDC0 ?
procedure DScriptRaiseTerrain(Index, Index2: Integer; round: Boolean; mb: Integer; delta: Single); // @0077DDF4 ?
procedure DScriptLowerTerrain(Index, Index2: Integer; round: Boolean; mb: Integer; delta: Single); // @0077DE2C ?
procedure DScriptPlateauTerrain(Index, Index2: Integer; round: Boolean; mb: Integer; reproduce: Boolean); stdcall; // @0077DE64
procedure DScriptSmoothTerrain(Index, Index2: Integer; round: Boolean; mb: Integer); stdcall; // @0077DE9C
procedure DScriptRandomHeightTerrain(Index, Index2: Integer; round: Boolean; mb: Integer; delta: Single); // @0077DED0 ?
procedure DScriptPaintTerrain(AValue, AValue2: Single; Tile, Cliff, Water: Integer; Ramp: Boolean; CliffApply, Level, Size: Integer; Round, Reproduce: Boolean); // @0077DF08 ?
function DScriptGetHeightData(Index, Index2: Integer): Single; stdcall; // @0077DF74
procedure DScriptSetHeightData(Index, Index2: Integer; Value: Single); // @0077E0B0 ?
function DScriptGetTerrainColorMode: Integer; // @0077E1D8
procedure DScriptSetTerrainColorMode(mode: Integer); stdcall; // @0077E204
procedure DScriptGetTerrainColorData(Index, Index2: Integer; var Value, Value2, Value3, Value4: Single); stdcall; // @0077E234
procedure DScriptSetTerrainColorData(Index, Index2: Integer; Value, Value2, Value3, Value4: Single); // @0077E388 ?
procedure DScriptTerrainUpdate(terrainupdate, horizontexture: Boolean); stdcall; // @0077E4D0
function DScriptFindUniqIdByGameObject(gohnd: Integer): Integer; stdcall; // @0077E55C
function DScriptFindGameObjectByUniqId(id: Integer): Integer; stdcall; // @0077E578
function DScriptPutDecalByName(Value, Value2: Single; const Name: string): Integer; // @0077E594 ?
procedure DScriptDestroyDecalByHandle(Handle: Integer); stdcall; // @0077E5DC
procedure DScriptSetVisibilityCulling(val: Boolean); stdcall; // @0077E5FC
function DScriptGetVisibilityCulling: Boolean; // @0077E634
procedure DScriptSetObjectBasedVisibilityCulling(val: Boolean); stdcall; // @0077E64C
function DScriptGetObjectBasedVisibilityCulling: Boolean; // @0077E684
procedure DScriptSetTerrainBordersVisible(val: Boolean); stdcall; // @0077E69C
function DScriptGetTerrainBordersVisible: Boolean; // @0077E6C0
procedure DScriptSetTerrainVisible(val: Boolean); stdcall; // @0077E6D8
function DScriptGetTerrainVisible: Boolean; // @0077E76C
procedure DScriptSetTerrainRayCastPrecison(val: Single); // @0077E784
function DScriptGetTerrainRayCastPrecison: Single; // @0077E7A4
procedure DScriptViewerBufferRender; // @0077E7C0
procedure DScriptViewerBufferInvalidate; // @0077E818
procedure DScriptViewerBufferUpdate; // @0077E870
procedure DScriptCadencerProgressDeltaTime; // @0077E8C8
procedure DScriptCadencerReset; // @0077E920
procedure DScriptCadencerProgress; // @0077E978
function DScriptGetCadencerSleepLength: Integer; // @0077E9D0
procedure DScriptSetCadencerSleepLength(Index: Integer); stdcall; // @0077E9F0
function DScriptGetCadencerTimeMultiplier: Single; // @0077EA14
procedure DScriptSetCadencerTimeMultiplier(Value: Single); // @0077EA40
function DScriptGetCadencerMode: Integer; // @0077EA6C
procedure DScriptSetCadencerMode(Index: Integer); stdcall; // @0077EA90
procedure DScriptCadencerRestart; // @0077EAB8
function DScriptASAPCadencerCount: Integer; // @0077EAD4
procedure DScriptUnlockUpdating; // @0077EADC
function DScriptFramesPerSecond: Single; // @0077EAF8
function DScriptFramesPerSecondText(decimals: Integer): string; // @0077EB24 ?
procedure DScriptGetPerformanceView(var OutTotal, OutRender, OutProgress, OutSend, OutReceive: Boolean); stdcall; // @0077EB5C
procedure DScriptSetPerformanceView(atotal, arender, aprogress, alansend, alanrecv: Boolean); stdcall; // @0077EBD0
procedure DScriptDecalSetManagerBuildConnections(Name: string; Switched, ModifyPattern, UpdateHorizon: Boolean; Key: Integer); stdcall; // @0077EBF8
procedure DScriptDecalSetManagerBuildConnections64(Name: string; Switched, ModifyPattern, UpdateHorizon: Boolean; Low, High: Integer); stdcall; // @0077ECAC
function DScriptAddNewDecalByLibName(Index: Integer; Value, Value2, Value3: Single; const S, S2: string): Integer; // @0077ED70 ?
procedure DScriptGetDecalDataByHandle(Handle: Integer; var AValue, AValue2, OutX, OutZ, OffsetX, OffsetY, ScaleX, ScaleY, TextureX, TextureY, Angle, Epsilon: Single; var Rotate, Scaling, Offset, OffsetRotation: Boolean; var MaterialName, Name: string); stdcall; // @0077EE1C
procedure DScriptSetDecalDataByHandle(Handle: Integer; AValue, AValue2, AValue3, AValue4, OffsetX, OffsetY, ScaleX, ScaleY, TextureX, TextureY, Angle, Epsilon: Single; Rotate, Scaling, Offset, OffsetRotation: Boolean; MaterialName, Name: string); // @0077EF0C ?
function DScriptGetDecalNameByHandle(dechnd: Integer): string; // @0077F074 ?
procedure DScriptSetDecalNameByHandle(dechnd: Integer; decname: string); stdcall; // @0077F0AC
procedure DScriptGetDecalPositionByHandle(Handle: Integer; var OutX, OutZ: Single); stdcall; // @0077F10C
procedure DScriptSetDecalPositionByHandle(Handle: Integer; Value, Value2: Single); // @0077F13C ?
function DScriptGetDecalTexRollAngleByHandle(dechnd: Integer): Single; stdcall; // @0077F180
procedure DScriptSetDecalTexRollAngleByHandle(dechnd: Integer; texrollangle: Single); // @0077F1B0 ?
function DScriptGetDecalTexFlipVerticalByHandle(dechnd: Integer): Boolean; stdcall; // @0077F1D0
procedure DScriptSetDecalTexFlipVerticalByHandle(dechnd: Integer; texflipvertical: Boolean); stdcall; // @0077F1F4
function DScriptGetDecalParentHndByHandle(dechnd: Integer): Integer; stdcall; // @0077F218
procedure DScriptSetDecalParentHndByHandle(Handle, ParentHandle: Integer); stdcall; // @0077F238
procedure DScriptDoDecalPositionChangedByHandle(dechnd: Integer); stdcall; // @0077F290
procedure DScriptDoDecalSeasonChangedByHandle(dechnd: Integer); stdcall; // @0077F2B4
function DScriptDecalManagerGetDecalIndexByHandle(dechnd: Integer): Integer; stdcall; // @0077F2D4
function DScriptDecalManagerGetDecalHandleByName(decname: string): Integer; stdcall; // @0077F30C
function DScriptDecalManagerGetDecalHandleByNameExt(decname, libmatname: string): Integer; stdcall; // @0077F364
function DScriptDecalManagerGetDecalHandleByIndex(decindex: Integer): Integer; stdcall; // @0077F3CC
function DScriptDecalManagerGetDecalCount: Integer; // @0077F3E8
procedure DScriptDecalManagerClear; // @0077F3FC
procedure DScriptAddObjectToDestroyList(handle: Integer); stdcall; // @0077F410
function DScriptIsEngine: Boolean; stdcall;
function DScriptIsEditorAIX: Boolean; stdcall;
function DScriptApplicationInvalidate(FramesPerSecond: Single): Boolean; // @0077F438
function DScriptGetAppSaveDirectoryPath: string; // @0077F4E4 ?
procedure DScriptSetFogEnable(val: Boolean); stdcall; // @0077F50C
procedure DScriptResourceLODActorLibraryFullRequestPools; // @0077F52C
procedure DScriptResourceLODActorLibraryFullReload; // @0077F5B4
function DScriptGetResourceLODActorLibraryLibActorNameByIndex(index: Integer): string; // @0077F730 ?
function DScriptGetResourceLODActorLibraryLibActorHandleByIndex(index: Integer): Integer; stdcall; // @0077F770
procedure DScriptSetOGLTextureLODBias(bias: Single); // @0077F9A4
procedure DScriptLibActorReloadByHandle(Handle: Integer); stdcall; // @0077FA1C
procedure DScriptLibActorRequestPoolsByHandle(Handle: Integer); stdcall; // @0077FB34
procedure DScriptLibActorGetMeshPoolDistIMByHandle(libactorhandle: Integer); stdcall; // @0077FDE4
procedure DScriptLibActorPrepareDistanceMaxByHandle(libactorhandle: Integer); stdcall; // @0077FE04
procedure DScriptLibActorDestroyImposterHandlesByHandle(libactorhandle: Integer); stdcall; // @0077FE24
procedure DScriptLibActorShaderLODListCalcMinMaxByHandle(libactorhandle: Integer; var min, max, minim, maxim: Single); stdcall; // @0077FE44
function DScriptGetLibActorDistanceMaxByHandle(libactorhandle: Integer): Single; stdcall; // @0077FE68
procedure DScriptSetLibActorDistanceMaxByHandle(libactorhandle: Integer; distmax: Single); // @0077FE98 ?
procedure DScriptGetLibActorMeshPoolDataByHandle(Handle: Integer; var Pooled: Boolean; var ChildPooled: Integer; var MinDistance, MaxDistance, ChildMaxDistance: Single); stdcall; // @0077FEB8
procedure DScriptSetLibActorMeshPoolDataByHandle(Handle: Integer; Pooled: Boolean; ChildPooled: Integer; MinDistance, MaxDistance, ChildMaxDistance: Single); // @0077FF0C ?
procedure DScriptGetLibActorShaderLODListDataByHandle(Handle: Integer; var OutEnabled: Boolean; var OutChildPooled: Integer; var OutChildMaxDistance: Single); stdcall; // @00780040
procedure DScriptSetLibActorShaderLODListDataByHandle(Handle: Integer; Enabled: Boolean; ChildPooled: Integer; ChildMaxDistance: Single); // @0078007C ?
procedure DScriptLibActorShaderLODListClearByHandle(libactorhandle: Integer); stdcall; // @00780194
function DScriptLibActorShaderLODListAddByHandle(Handle: Integer): Integer; stdcall; // @007801B8
function DScriptGetLibActorShaderLODListCountByHandle(libactorhandle: Integer): Integer; stdcall; // @007801F0
procedure DScriptGetLibActorShaderLODDataByHandleByIndex(Handle, Index: Integer; var ShaderID, ShaderIDNoBones, ShaderIDIm: Integer; var MaterialDisabled, NoRender: Boolean; var MinDistance, MaxDistance, MinImDistance, MaxImDistance: Single); stdcall; // @00780218
procedure DScriptSetLibActorShaderLODDataByHandleByIndex(Handle, Index: Integer; var ShaderID, ShaderIDNoBones, ShaderIDIm: Integer; var MaterialDisabled, NoRender: Boolean; var MinDistance, MaxDistance, MinImDistance, MaxImDistance: Single); stdcall; // @007802A4
procedure DScriptLibActorDynamicUniformsClearByHandle(Handle: Integer); stdcall; // @0078044C
function DScriptLibActorDynamicUniformsAddByHandle(Handle: Integer): Integer; stdcall; // @00780478
function DScriptGetLibActorDynamicUniformsCountByHandle(Handle: Integer): Integer; stdcall; // @007804BC
procedure DScriptGetLibActorDynamicUniformsDataByHandleByIndex(Handle, Index: Integer; var UniformIndex: Integer; var V0X, V0Y, V0Z, V0W, V1X, V1Y, V1Z, V1W, V2X, V2Y, V2Z, V2W, V3X, V3Y, V3Z, V3W: Single); stdcall; // @007804EC
procedure DScriptSetLibActorDynamicUniformsDataByHandleByIndex(Handle, Index, UniformIndex: Integer; V0X, V0Y, V0Z, V0W, V1X, V1Y, V1Z, V1W, V2X, V2Y, V2Z, V2W, V3X, V3Y, V3Z, V3W: Single); // @007805D0 ?
function DScriptGetLibActorLODActorCollectionCountByHandle(libactorhandle: Integer): Integer; stdcall; // @00780694
function DScriptGetLibActorLODActorCollectionImpostoredByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Boolean; stdcall; // @007806B8
procedure DScriptSetLibActorLODActorCollectionImpostoredByHandleByIndex(Handle, Index: Integer; Impostored: Boolean); stdcall; // @007806F8
procedure DScriptGetLibActorImpDataByHndByInd(Handle, Index: Integer; var OutFrequency, OutSampleSize, OutLighting, OutReflection, OutCompression, OutMagnification, OutMinification: Integer; var OutBlend, OutAlpha, OutPerspective, OutRotation: Boolean; var OutSampleRatioBias, OutSampleAlphaScale, OutBackgroundR, OutBackgroundG, OutBackgroundB, OutBackgroundA, OutOffsetX, OutOffsetY, OutOffsetZ, OutAlphaThreshold, OutMinDistance: Single); stdcall; // @00780820
procedure DScriptSetLibActorImpDataByHndByInd(Handle, Index, Frequency, SampleSize, Lighting, Reflection, InputCompression, InputMagnification, InputMinification: Integer; Blend, Alpha, Perspective, Rotation: Boolean; SampleRatioBias, SampleAlphaScale, BackgroundR, BackgroundG, BackgroundB, BackgroundA, OffsetX, OffsetY, OffsetZ, AlphaThreshold, MinDistance: Single); // @0078095C ?
function DScriptGetLibActorImpCoronasAddByHandleByIndex(Handle, Index: Integer): Integer; stdcall; // @00780CAC
function DScriptGetLibActorImpCoronasCountByHandleByIndex(Handle, Index: Integer): Integer; stdcall; // @00780D14
procedure DScriptGetLibActorImpCoronasDataByHandleByIndex(Handle, Index, CoronaIndex: Integer; var Elevation: Single; var Samples: Integer); stdcall; // @00780D6C
procedure DScriptSetLibActorImpCoronasDataByHandleByIndex(Handle, Index, CoronaIndex: Integer; Elevation: Single; Samples: Integer); // @00780DF8 ?
function DScriptGetLibActorLODActorCollectionImposterTextureFillRatioByHandleByIndex(Handle, Index: Integer): Single; stdcall; // @00780E84
procedure DScriptGetLibActorLODActorCollectionImposterTextureSizeByHandleByIndex(Handle, Index: Integer; var Index2, Index3: Integer); stdcall; // @00780EE8
procedure DScriptGetLibActorLODActorCollectionImposterSamplesPerAxisByHandleByIndex(Handle, Index: Integer; var Index2, Index3: Integer); stdcall; // @00780F48
function DScriptGetLibActorLODActorCollectionCountLODByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Integer; stdcall; // @00780FA8
function DScriptGetLibActorLODActorCollectionDistanceMinByHandleByIndex(Handle, Index, LODIndex: Integer): Single; stdcall; // @00780FEC
function DScriptGetLibActorLODActorCollectionDistanceMaxByHandleByIndex(Handle, Index, LODIndex: Integer): Single; stdcall; // @00781060
procedure DScriptSetLibActorLODActorCollectionDistanceMinmaxByHandleByIndex(Handle, Index, LODIndex: Integer; MinDistance, MaxDistance: Single); // @007810D4 ?
function DScriptGetDecalVisibleByHandle(dechnd: Integer): Boolean; stdcall; // @00781148
procedure DScriptSetDecalVisibleByHandle(dechnd: Integer; visible: Boolean); stdcall; // @00781168
procedure DScriptDecalManagerSetDecalMaxDist(maxdist: Single); // @007811A4
procedure DScriptSetUseZLib(val: Boolean); stdcall; // @007811D0
procedure DScriptSetFormatMap(val: Integer); stdcall; // @007811F8
procedure DScriptTopologyCreate; // @00781210
procedure DScriptTopologyAddPathGameObjectByHandle(Handle: Integer); stdcall; // @00781270
procedure DScriptTopologyAddPathGroupByHandle(Handle: Integer); stdcall; // @007812E4
procedure DScriptTopologyUpdate(X0, Y0, X1, Y1: Single); // @00781484
procedure DScriptTopologySetZoneSize(Value: Integer); stdcall; // @00781594
procedure DScriptTopologySetMaxZoneSize(Value: Integer); stdcall; // @007815F4
procedure DScriptTopologySetTopologyQuadTree(Value: Integer); stdcall; // @00781658
procedure DScriptTopologySetPathQuadTree(Value: Integer); stdcall; // @007816BC
procedure DScriptTopologySetTopologyPriority(Value: Integer); stdcall; // @0078171C
procedure DScriptTopologySetPathPriority(Value: Integer); stdcall; // @00781780
procedure DScriptTopologySetPosSearchRadius(Value: Integer); stdcall; // @007817E4
procedure DScriptTopologyGetBypassMap(Index, Index2: Integer; var Zone, Path: Integer); stdcall; // @00781818
function DScriptTopologyGetPathDistance(X0, Y0, X1, Y1: Single; Special: Boolean): Single; // @00781890 ?
procedure DScriptTopologySetBufferSize(Value: Integer); stdcall; // @00781910
procedure DScriptTopologySetConnectionRadius(Value: Integer); stdcall; // @00781970
function DScriptTopologyGetZoneIndex(Value, Value2: Single): Integer; // @007819A4
function DScriptTopologyGetZoneIndexByArrayIndices(Index, Index2: Integer): Integer; stdcall; // @00781A38
procedure DScriptTopologyGetZoneCenterByIndex(Index: Integer; var Value, Value2: Single); stdcall; // @00781AC8
function DScriptTopologyGetZoneTrackPointsCountByIndex(Index: Integer): Integer; stdcall; // @00781B78
procedure DScriptTopologyGetZoneTrackPointCoordsByIndex(Index, PointIndex: Integer; var Value, Value2: Single); stdcall; // @00781C00
function DScriptTopologyGetZoneWeightByIndex(Index: Integer): Single; stdcall; // @00781CEC
procedure DScriptTopologySetZoneWeightByIndex(Index: Integer; Value: Single); // @00781D78 ?
function DScriptTopologyGetZoneBufferByIndex(Index: Integer): Pointer; stdcall; // @00781DF8
function DScriptTopologyGetZoneConnectionsCountByIndex(Index: Integer): Integer; stdcall; // @00781E7C
function DScriptTopologyGetZoneConnectionByIndex(Index, Item: Integer): Integer; stdcall; // @00781F04
function DScriptTopologyGetZoneConnectionDistByIndex(Index, Item: Integer): Integer; stdcall; // @00781FD8
function DScriptTopologyGetZoneNeighboursCountByIndex(Index: Integer): Integer; stdcall; // @007820AC
function DScriptTopologyGetZoneNeighbourByIndex(Index, Item: Integer): Integer; stdcall; // @00782134
function DScriptTopologyGetZoneNeedPathByIndex(Index: Integer): Boolean; stdcall; // @00782210
procedure DScriptTopologySetZoneNeedPathByIndex(Index: Integer; Value: Boolean); stdcall; // @00782294
procedure DScriptTopologyGetZoneExtents(Index: Integer; var Left, Top, Right, Bottom: Integer); stdcall; // @00782314
function DScriptTopologyGetZoneCheckedByIndex(Index: Integer): Boolean; stdcall; // @007823D4
procedure DScriptTopologySetZoneCheckedByIndex(Index: Integer; Value: Boolean); stdcall; // @00782458
function DScriptTopologyGetZoneRegionByIndex(Index: Integer): Integer; stdcall; // @007824D8
procedure DScriptTopologySetZoneRegionByIndex(Index, Value: Integer); stdcall; // @0078255C
function DScriptTopologyGetPositionInRegion(Value, Value2: Single; Region, Radius: Integer; var AX, AY: Single): Boolean; // @007825DC ?
function DScriptTopologyGetDistValue(Value, Value2: Single): Integer; // @00782634
function DScriptTopologyGetZonesPath(Start, Goal: Integer): Boolean; stdcall; // @007826CC
procedure DScriptTopologyGetPathToZone(Index: Integer); stdcall; // @007827AC
function DScriptTopologyGetZonesWeightPath(Start, Goal: Integer): Boolean; stdcall; // @0078282C
function DScriptTopologyGetWeightPathFromZone(Start: Integer; Expand: Boolean): Integer; stdcall; // @007828C0
function DScriptTopologyGetZonesGraphDist(Start, Goal, Limit: Integer): Integer; stdcall; // @00782928
procedure DScriptTopologySaveToFile(const Name: string); stdcall; // @007829F8
procedure DScriptTopologyLoadFromFile(const Name: string); stdcall; // @00782A2C
function DScriptGetHandleEditManagerPickedObjects(index: Integer): Integer; stdcall; // @00782B04
function DScriptGetHandleGameManagerPickedObjects(index: Integer): Integer; stdcall; // @00782BA4
procedure DScriptSetGameManagerSelectionSettings(pickgroups, pickgamemanagerplayer, pickplayableObject, pickfrustum: Boolean); stdcall; // @00782C2C
procedure DScriptGetGameManagerSelectionSettings(var pickgroups, pickgamemanagerplayer, pickplayableObject, pickfrustum: Boolean); stdcall; // @00782C8C
procedure DScriptSetGameManagerSelectionRebuildGUICommands(rebuild: Boolean); stdcall; // @00782CF4
function DScriptTraceLineQuadTree(StartX, StartZ, EndX, EndZ: Single; Priority, Tree: Integer): Boolean; // @00782D38 ?
function DScriptTraceLineQuadTreeExt(stx, stz, endx, endz: Single; prior, quadtree: Integer; var resnearx, resnearz, resfarx, resfarz: Single): Boolean; // @00782DC0 ?
function DScriptGetPatternPlayerName: string; // @00782E8C ?
procedure DScriptSetFOWEnable(val: Boolean); stdcall; // @00782F2C
procedure DScriptSetFOWElevation(val: Single); // @00782F6C
procedure DScriptSetFOWLerpFactor(val: Single); // @00782FB4
procedure DScriptSetFOWTextured(val: Boolean); stdcall; // @00782FF4
procedure DScriptAddFOWPlayers(Handle: Integer); stdcall; // @00783018
procedure DScriptAddFOWObjects(Handle: Integer); stdcall; // @00783098
procedure DScriptDelFOWObjects(hnd: Integer); stdcall; // @007830F4
function DScriptGetFOWDovFunc: string; // @00783144 ?
procedure DScriptSetFOWDefDov(val: Integer); stdcall; // @007831E8
procedure DScriptGetFOWColor(var Value, Value2, Value3, Value4: Single); stdcall; // @00783210
procedure DScriptSetFOWColor(Value, Value2, Value3, Value4: Single); // @00783290
function DScriptGetFOWLOSData(Value, Value2: Single): Integer; // @007832D4
procedure DScriptSetFOWFillMaxNum(val: Integer); stdcall; // @0078330C
procedure DScriptSetFOWDateTime(val: Boolean); stdcall; // @00783370
procedure DScriptGetFOWSmooth(var pcfsmooth: Boolean; var pcffactor: Single; var aasmooth: Boolean; var aafactor: Single); stdcall; // @007833B0
procedure DScriptSetFOWSmooth(pcfsmooth: Boolean; pcffactor: Single; aasmooth: Boolean; aafactor: Single); // @00783430 ?
procedure DScriptSetResourceExtDDSBuffEnable(val: Boolean); stdcall; // @007834B0
procedure DScriptSetResourceExtOSMFileEnable(val: Boolean); stdcall; // @007834C8
function DScriptGetAppParamVal(ind, offset: Integer): string; // @00783538 ?
procedure DScriptSetClipCursor(val: Boolean); stdcall; // @007835B4
procedure DScriptOpenURL(const S: string); stdcall; // @007835DC
procedure DScriptSetUseProgressPlayersThread(val: Boolean); stdcall; // @00783638
procedure DScriptSetUseProgressControlThread(val: Boolean); stdcall; // @00783660
procedure DScriptSetUseMultithreadedMode(val: Boolean); stdcall; // @00783688
function DScriptGetPerfTotal(index: Integer): Single; stdcall; // @007836B0
function DScriptGetPerfRender(index: Integer): Single; stdcall; // @007836DC
function DScriptGetPerfProgress(index: Integer): Single; stdcall; // @00783708
function DScriptGetPerfLanSend(index: Integer): Single; stdcall; // @00783734
function DScriptGetPerfLanRecv(index: Integer): Single; stdcall; // @00783760
procedure DScriptModLibraryGetParser(parser: Integer; full: Boolean); stdcall; // @0078378C
function DScriptModLibraryGetIniFile: string; // @007837A8 ?
function DScriptModLibraryGetRootDir: string; // @007837C8 ?
function DScriptModLibraryGetDatFile: string; // @007837E8 ?
function DScriptModLibraryGetFileExists(const S: string): Boolean; stdcall; // @00783818
function DScriptModLibGetFileExist(libind: Integer; const S: string): Boolean; stdcall; // @007839A8
procedure DScriptDlcLibraryGetParser(parser: Integer; full: Boolean); stdcall; // @007839D4
function DScriptDlcLibraryGetIniFile: string; // @007839F0 ?
function DScriptDlcLibraryGetRootDir: string; // @00783A10 ?
function DScriptDlcLibraryGetDatFile: string; // @00783A30 ?
function DScriptDlcLibraryGetFileExists(const S: string): Boolean; stdcall; // @00783A60
function DScriptDlcLibGetFileExist(libind: Integer; const S: string): Boolean; stdcall; // @00783BF0

implementation

function RegisterUnit(AValue: TDSUnit): Boolean; {@007654E8}
begin
end;

procedure DScriptSetYear(year: Integer); stdcall; {@00773E3C}
begin
end;

procedure DScriptSetMonth(month: Integer); stdcall; {@00773E88}
begin
end;

procedure DScriptSetDay(day: Integer); stdcall; {@00773ED4}
begin
end;

procedure DScriptSetHour(hour: Integer); stdcall; {@00773F20}
begin
end;

procedure DScriptSetMinute(minute: Integer); stdcall; {@00773F6C}
begin
end;

procedure DScriptSetSecond(second: Integer); stdcall; {@00773FB8}
begin
end;

procedure DScriptSetAIRegionManager(enabled: Boolean); stdcall; {@00774064}
begin
end;

function DScriptGetCurrentAIRegionName: string; {@0077408C}
begin
end;

function DScriptGetAIRegionNameByIndex(index: Integer): string; {@00774B60}
begin
end;

function DScriptGetAIRegionEnabled(const name: string): Boolean; stdcall; {@00774BB0}
begin
end;

procedure DScriptSetAIRegionEnabled(const name: string; enabled: Boolean); stdcall; {@00774BEC}
begin
end;

function DScriptGetAIRegionCountOfGameObjects(const name: string): Integer; stdcall; {@00774C24}
begin
end;

function DScriptGetAIRegionPlayerNameByIndex(const name: string; index: Integer): string; {@00774C60}
begin
end;

function DScriptGetAIRegionCustomNameByIndex(const Name: string; Index: Integer): string; {@00774CC0}
begin
end;

function DScriptAIRegionDoScanObjects(const name: string): Integer; stdcall; {@00774D20}
begin
end;

procedure DScriptAIRegionDoClearObjects(const name: string); stdcall; {@00774D6C}
begin
end;

function DScriptGetArrowAngle(X0, Y0, Z0, X1, Y1, Z1, Speed: Single): Single; {@00774DA4}
begin
end;

function DScriptGetAIRegionCountOfGroups(const name: string): Integer; stdcall; {@00774DF0}
begin
end;

function DScriptGetAIRegionPlayerNameByGroupIndex(const name: string; index: Integer): string; {@00774E2C}
begin
end;

function DScriptGetAIRegionGroupNameByGroupIndex(const name: string; index: Integer): string; {@00774E8C}
begin
end;

function DScriptGetAIRegionGRHandleByGroupIndex(const name: string; groupindex: Integer): Integer; stdcall; {@00774EEC}
begin
end;

function DScriptGetAIRegionObjectExists(const name, playername: string): Boolean; stdcall; {@00774F38}
begin
end;

function DScriptGetAIRegionObjectExists2(const name, playername, basename: string): Boolean; stdcall; {@00774F78}
begin
end;

function DScriptGetAIRegionObjectIndex(const name, playername, basename: string): Integer; stdcall; {@00774FBC}
begin
end;

function DScriptGetAIRegionGroupExists(const name, playername: string): Boolean; stdcall; {@00775000}
begin
end;

function DScriptGetAIRegionGroupExists2(const name, playername, groupname: string): Boolean; stdcall; {@00775040}
begin
end;

function DScriptGetAIRegionGroupIndex(const name, playername, groupname: string): Integer; stdcall; {@00775084}
begin
end;

function DScriptGetAIRegionNotifyStateName(const name: string): string; {@007750C8}
begin
end;

procedure DScriptGetAIRegionExtends(const Name: string; var MinX, MinY, MaxX, MaxY: Single); stdcall; {@00775118}
begin
end;

function DScriptGetProjectMode: string; {@007751C8}
begin
end;

procedure DScriptSetProjectMode(const Value: string); stdcall; {@00775218}
begin
end;

procedure DScriptSetProjectModeInt(Value: Integer); stdcall; {@00775304}
begin
end;

procedure DScriptMapWorldUpdateTerrainData(tag: Integer; deltaheight: Single); {@007753A8}
begin
end;

function DScriptGetCountOfRaces: Integer; {@007753DC}
begin
end;

function DScriptGetRaceNameByIndex(index: Integer): string; {@00775400}
begin
end;

function DScriptGetCountOfObjectsByRaceName(const racename: string): Integer; stdcall; {@0077543C}
begin
end;

function DScriptGetBaseNameOfObjectByIndex(const racename: string; index: Integer): string; {@00775468}
begin
end;

function DScriptGetRadiusBoxOfObjectByIndex(const RaceName: string; Index: Integer): Single; stdcall; {@007754A8}
begin
end;

function DScriptGetCountMeshesOfObjectByIndex(const RaceName: string; Index: Integer): Integer; stdcall; {@00775598}
begin
end;

function DScriptGetIndexOfObjectByBaseName(const racename, basename: string): Integer; stdcall; {@007755F0}
begin
end;

function DScriptGetMeshNameOfObjectByIndex(const RaceName: string; Index, MeshIndex: Integer): string; {@00775620}
begin
end;

function DScriptGetMeshUseableOfObjectByIndex(const RaceName: string; Index, MeshIndex: Integer): Boolean; stdcall; {@00775690}
begin
end;

function DScriptGetCountUseableMaterialsOfObjectByIndex(const RaceName: string; Index, MeshIndex: Integer): Integer; stdcall; {@007756F0}
begin
end;

function DScriptGetUseableMaterialNameOfObjectByIndex(const RaceName: string; Index, MeshIndex, MaterialIndex: Integer): string; {@00775770}
begin
end;

function DScriptGetVisibleAtDesignTimeOfObjectByIndex(const RaceName: string; Index: Integer): Boolean; stdcall; {@00775824}
begin
end;

function DScriptGameObjectRayCast(Value, Value2: Single): Integer; {@00775884}
begin
end;

function DScriptGameObjectRayCastByRadius(Value, Value2, radius: Single): Integer; {@007758C8}
begin
end;

procedure DScriptScreenToWorldRayCast(Index, Index2: Integer; var HitX, HitY, HitZ: Single); stdcall; {@007759B0}
begin
end;

function DScriptGetGameObjectRayCastByIndex(index: Integer): Integer; stdcall; {@00775B50}
begin
end;

function DScriptGetRayCastIntersectGameObject(X0, Y0, Z0, X1, Y1, Z1: Single; var HitX, HitY, HitZ: Single): Integer; {@00775CB4}
begin
end;

procedure DScriptGetStretchCoord(var Value, Value2, Value3: Single); stdcall; {@00775D88}
begin
end;

procedure DScriptSetStretchBrushFadeIn(value: Boolean); stdcall; {@00775DEC}
begin
end;

procedure DScriptSetStretchBrushFadeTime(value: Single); {@00775E2C}
begin
end;

procedure DScriptSetStretchBrushFadeInTime(value: Single); {@00775E6C}
begin
end;

procedure DScriptSetStretchBrushUseGrid(value: Boolean); stdcall; {@00775EA4}
begin
end;

procedure DScriptGetStretchBrushDirection(var dirx, diry, dirz: Single); stdcall; {@00775EC4}
begin
end;

function DScriptGetStretchBrushAngleByDir(Value, Value2: Single): Single; {@00775F08}
begin
end;

procedure DScriptGetStretchBrushDirByAngle(Angle: Single; var Value, Value2: Single); {@00775F60}
begin
end;

procedure DScriptSetStretchBrushCollisionPriority(val: Integer); stdcall; {@00775FEC}
begin
end;

function DScriptGetStretchBrushTestPriorityOption: string; {@00776024}
begin
end;

function DScriptGetStretchGridValueByGroupHandle(grhandle, row, col: Integer): Boolean; stdcall; {@007760FC}
begin
end;

procedure DScriptSetStretchGridValueByGroupHandle(grhandle, row, col: Integer; value: Boolean); stdcall; {@007761D8}
begin
end;

procedure DScriptSetStretchBrushLocked(value: Boolean); stdcall; {@007762BC}
begin
end;

procedure DScriptSetStretchBrushLockedStart(startx, starty, startz: Single); {@007762D8}
begin
end;

procedure DScriptSetStretchBrushLockedEnd(endx, endy, endz: Single); {@0077631C}
begin
end;

procedure DScriptSetStretchBrushLockedOffset(value: Single); {@00776360}
begin
end;

procedure DScriptSetStretchBrushLockedOffsetDir(dirx, diry, dirz: Single); {@0077637C}
begin
end;

function DScriptGetUserStretchGroupByIndex(index: Integer): Integer; stdcall; {@007763D8}
begin
end;

function DScriptGetUserStretchIntGameObjectHandleByIndex(index: Integer): Integer; stdcall; {@0077642C}
begin
end;

procedure DScriptGetUserStretchIntCoordByIndex(index: Integer; var Value, Value2, Value3: Single); stdcall; {@00776478}
begin
end;

procedure DScriptDeleteUserStretchGroupByGroupHandle(grhandle: Integer); stdcall; {@00776510}
begin
end;

procedure DScriptSetPickedObjectsTargetPosition(Value, Value2, Value3: Single); {@007765A4}
begin
end;

procedure DScriptLoadMapNeeded(const filename: string); stdcall; {@007765EC}
begin
end;

procedure DScriptGenerateMapNeeded(const FileName, ZoneName, PresetName: string; AValue, AValue2, AValue3, K0, K1, SeasInd, WatInd: Integer; const MapInfFile, TrigFile, SndVolFile, AmbSndFile, IniMachFile, IniMachState, GuiFile, GuiState, LightName: string); stdcall; {@00776618}
begin
end;

procedure DScriptGenerateMapNeededExt(const FileName, ZoneName, PresetName: string; AValue, AValue2, AValue3, K0, K1, SetInd, SeasInd, WatInd: Integer; const MapInfFile, TrigFile, SndVolFile, AmbSndFile, IniMachFile, IniMachState, GuiFile, GuiState, LightName, CastType: string); stdcall; {@007767F4}
begin
end;

procedure DScriptGenerateMapNeededExtBorder(const FileName, ZoneName, PresetName: string; AValue, AValue2, AValue3, K0, K1, SetInd, SeasInd, WatInd: Integer; const MapInfFile, TrigFile, SndVolFile, AmbSndFile, IniMachFile, IniMachState, GuiFile, GuiState, LightName, CastType, PostState: string; Border: Boolean); stdcall; {@007769C4}
begin
end;

procedure DScriptGetMapNeeded(var FileName, ZoneName, PresetName: string; var AValue, AValue2, AValue3, K0, K1, SetInd, SeasInd, WatInd: Integer; var MapInfFile, TrigFile, SndVolFile, AmbSndFile, IniMachFile, IniMachState, GuiFile, GuiState, LightName, CastType, PostState: string; var Border, Needed: Boolean); stdcall; {@00776B98}
begin
end;

procedure DScriptGenerateMapRandKey(var K0, K1: Integer); stdcall; {@00777020}
begin
end;

procedure DScriptGetMapGeneratorRandomKey(Index, Index2: Integer); stdcall; {@00777040}
begin
end;

procedure DScriptSetMapGeneratorRandomKey(Index, Index2: Integer); stdcall; {@00777068}
begin
end;

procedure DScriptGetGlobalMapGeneratorRandomKey(Index, Index2: Integer); stdcall; {@00777090}
begin
end;

procedure DScriptSetGlobalMapGeneratorRandomKey(Index, Index2: Integer); stdcall; {@007770BC}
begin
end;

procedure DScriptSwitchApplication(const S, S2: string); stdcall; {@007770FC}
begin
end;

procedure DScriptRestartApplicationParam(const S: string); stdcall; {@00777154}
begin
end;

procedure DScriptSetShadowEnabled(enabled: Boolean); stdcall; {@00777200}
begin
end;

procedure DScriptSetShadowMapSize(size: Integer); stdcall; {@00777244}
begin
end;

procedure DScriptSetShadowMapScaleHeight(val: Single); {@007772A8}
begin
end;

procedure DScriptSetShadowMapAddHeight(val: Single); {@007772F0}
begin
end;

procedure DScriptSetShadowMapLightDepth(val: Single); {@00777338}
begin
end;

procedure DScriptGetShadowMapPolygonOffset(var scale, bias: Single); stdcall; {@0077735C}
begin
end;

procedure DScriptSetShadowMapPolygonOffset(scale, bias: Single); {@007773A0}
begin
end;

procedure DScriptSetTimeSpeedFactor(Factor: Single); {@007773E0}
begin
end;

procedure DScriptGetPickPosition(var Value, Value2, Value3: Single); stdcall; {@00777438}
begin
end;

function DScriptIsPositionInMapWorld(Value, Value2, Value3: Single): Boolean; {@0077747C}
begin
end;

procedure DScriptSetGameTime(Value: Single); {@0077760C}
begin
end;

procedure DScriptSetSeasonType(Index: Integer); stdcall; {@00777678}
begin
end;

procedure DScriptPlayerSwitchToByHandle(plhandle: Integer; const state: string); stdcall; {@007776E0}
begin
end;

procedure DScriptProjectLoadLodActor(const lodactorname: string); stdcall; {@00777700}
begin
end;

procedure DScriptProjectLoadDecalMaterial(const libmat: string); stdcall; {@00777864}
begin
end;

procedure DScriptProjectLoadPFXMaterial(const Name: string); stdcall; {@00777890}
begin
end;

procedure DScriptSetCurrentScenarioName(const name: string); stdcall; {@00777910}
begin
end;

procedure DScriptSetCurrentScenarioIndex(index: Integer); stdcall; {@0077793C}
begin
end;

procedure DScriptSetProgressingPauseMode(value: Boolean); stdcall; {@00777A6C}
begin
end;

function DScriptSetProjectOptionAsString(const A0, A1: string): Boolean; stdcall; {@00777CA8}
begin
end;

function DScriptGetProjectOptionAsString(const Name: string): string; {@0077885C}
begin
end;

procedure DScriptSetGameManagerStretchTargetMode(btargetmode: Boolean); stdcall; {@007792F8}
begin
end;

procedure DScriptGameManagerStartSelection(const smode: string); stdcall; {@00779314}
begin
end;

function DScriptGetGameManagerPickingMode: string; {@00779388}
begin
end;

procedure DScriptSetGameManagerRestrictSelection(value: Boolean); stdcall; {@007793BC}
begin
end;

procedure DScriptSetGameManagerSelectionUseStep(value: Boolean); stdcall; {@007793F4}
begin
end;

function DScriptGetLocaleTableFileName: string; {@00779418}
begin
end;

procedure DScriptSetLocaleTableFileName(const val: string); stdcall; {@00779434}
begin
end;

function DScriptGetLocaleTableListFileName: string; {@00779450}
begin
end;

procedure DScriptSetLocaleTableListFileName(const val: string); stdcall; {@0077946C}
begin
end;

function DScriptGetLocaleTableItem(const skey: string): string; {@00779488}
begin
end;

function DScriptGetLocaleTableListItemByIndex(Index: Integer; const Key: string): string; {@007794AC}
begin
end;

function DScriptGetLocaleTableListItemByID(const Id, Key: string): string; {@007794E8}
begin
end;

procedure DScriptSetLocaleTableListUseTags(val: Boolean); stdcall; {@0077953C}
begin
end;

function DScriptAddLocaleTableList(const id, filename: string): Integer; stdcall; {@00779574}
begin
end;

procedure DScriptDeleteLocaleTableList(ind: Integer); stdcall; {@007795B4}
begin
end;

function DScriptIndexOfLocaleTableList(const id: string): Integer; stdcall; {@007795F8}
begin
end;

function DScriptIndexOfLocaleTableListByFile(const filename: string): Integer; stdcall; {@00779618}
begin
end;

procedure DScriptSetCurrentGameMapType(val: Integer); stdcall; {@007797A8}
begin
end;

procedure DScriptImportSnapShotToCurrentMap(const S: string); stdcall; {@007797C0}
begin
end;

function DScriptGetAvailableResolutionsToActiveParser(Value: Boolean; Index, Index2: Integer): Boolean; stdcall; {@0077989C}
begin
end;

procedure DScriptSetFullScreenMode(amode: Integer); stdcall;
begin
end;

function DScriptGetCurrentResolutionMode: Integer; stdcall;
begin
  Result := 0;
end;

procedure DScriptSetDisplayMode(const Value: string); stdcall; {@00779BAC}
begin
end;

function DScriptGetDisplayMode: string; {@00779BEC}
begin
end;

procedure DScriptCleanRecordManager; {@00779C18}
begin
end;

procedure DScriptClearRecordManager; {@00779C2C}
begin
end;

procedure DScriptEnvironmentLoadLensFlareFromFile(const afile: string); stdcall; {@00779C44}
begin
end;

procedure DScriptEnvironmentSetSkyDomeMaterial(const amatname: string); stdcall; {@00779C60}
begin
end;

function DScriptEnvironmentGetSkyDomeMaterial: string; {@00779C88}
begin
end;

procedure DScriptEnvironmentSetFogDensity(avalue: Single); {@00779CB4}
begin
end;

function DScriptGetCurrentAIRegionHandle: Integer; {@00779CD8}
begin
end;

procedure DScriptSetAIRegionNameByHandle(reghnd: Integer; name: string); stdcall; {@00779CFC}
begin
end;

function DScriptGetAIRegionNameByHandle(reghnd: Integer): string; {@00779D58}
begin
end;

function DScriptGetAIRegionHandleByName(const name: string): Integer; stdcall; {@00779D8C}
begin
end;

function DScriptGetAIRegionHandleByIndex(index: Integer): Integer; stdcall; {@00779DA8}
begin
end;

function DScriptGetAIRegionIndexByHandle(reghnd: Integer): Integer; stdcall; {@00779DC4}
begin
end;

function DScriptCreateAIRegion(const name: string): Integer; stdcall; {@00779DE8}
begin
end;

function DScriptGetAIRegionEnabledByHandle(reghnd: Integer): Boolean; stdcall; {@00779E14}
begin
end;

procedure DScriptSetAIRegionEnabledByHandle(reghnd: Integer; enabled: Boolean); stdcall; {@00779E34}
begin
end;

function DScriptGetAIRegionCountOfGroupsByHandle(reghnd: Integer): Integer; stdcall; {@00779E54}
begin
end;

function DScriptGetAIRegionGRHandleByGroupIndexByHandle(reghnd, groupindex: Integer): Integer; stdcall; {@00779E78}
begin
end;

function DScriptGetAIRegionCountOfGameObjectsByHandle(reghnd: Integer): Integer; stdcall; {@00779EAC}
begin
end;

function DScriptGetAIRegionGOHandleByGOIndexByHandle(Handle, Index: Integer): Integer; stdcall; {@00779ED0}
begin
end;

function DScriptAIRegionDoScanObjectsByHandle(reghnd: Integer): Integer; stdcall; {@00779EFC}
begin
end;

function DScriptAIRegionDoScanObjectsExtByHandle(reghnd: Integer; clear, notify: Boolean): Integer; stdcall; {@00779F30}
begin
end;

procedure DScriptAIRegionDoUpdateObject(reghnd, gohnd: Integer; notify: Boolean); stdcall; {@00779F64}
begin
end;

procedure DScriptAIRegionDoClearObjectsByHandle(reghnd: Integer); stdcall; {@00779FB0}
begin
end;

function DScriptGetAIRegionNotifyStateNameByHandle(reghnd: Integer): string; {@00779FD0}
begin
end;

procedure DScriptSetAIRegionNotifyStateNameByHandle(reghnd: Integer; state: string); stdcall; {@0077A004}
begin
end;

procedure DScriptGetAIRegionExtendsByHandle(Handle: Integer; var MinX, MinY, MaxX, MaxY: Single); stdcall; {@0077A060}
begin
end;

procedure DScriptSetAIRegionExtendsByHandle(reghnd: Integer; minx, miny, maxx, maxy: Single); {@0077A0B4}
begin
end;

procedure DScriptDeleteAIRegionByHandle(reghnd: Integer); stdcall; {@0077A0F8}
begin
end;

procedure DScriptDeleteAIRegionByIndex(airegind: Integer); stdcall; {@0077A130}
begin
end;

procedure DScriptAIRegionSaveToTextFile(const filename: string); stdcall; {@0077A14C}
begin
end;

procedure DScriptAIRegionLoadFromTextFile(const filename: string); stdcall; {@0077A168}
begin
end;

procedure DScriptAIRegionFromParserStruct(parser: Integer); stdcall; {@0077A184}
begin
end;

procedure DScriptAIRegionToParserStruct(parser: Integer); stdcall; {@0077A1A0}
begin
end;

function DScriptGetAIRegionStateMachineHandle(reghnd: Integer): Integer; stdcall; {@0077A1BC}
begin
end;

function DScriptGetAIRegionStateMachineHandleByName(const regname: string): Integer; stdcall; {@0077A1DC}
begin
end;

function DScriptGetAIRegionScanObjectsByHandle(reghnd: Integer): Boolean; stdcall; {@0077A204}
begin
end;

procedure DScriptSetAIRegionScanObjectsByHandle(reghnd: Integer; scanobj: Boolean); stdcall; {@0077A224}
begin
end;

function DScriptGetAIRegionOnProgressByHandle(reghnd: Integer): string; {@0077A244}
begin
end;

procedure DScriptSetAIRegionOnProgressByHandle(reghnd: Integer; const onprogress: string); stdcall; {@0077A278}
begin
end;

function DScriptGetAIRegionIntervalByHandle(reghnd: Integer): Integer; stdcall; {@0077A298}
begin
end;

procedure DScriptSetAIRegionIntervalByHandle(reghnd, interval: Integer); stdcall; {@0077A2B8}
begin
end;

function DScriptGetAIRegionScanPlayerByHandle(reghnd: Integer): Integer; stdcall; {@0077A2D8}
begin
end;

procedure DScriptSetAIRegionScanPlayerByHandle(reghnd, plhnd: Integer); stdcall; {@0077A2F8}
begin
end;

function DScriptGetAIRegionScanModeByHandle(reghnd: Integer): Integer; stdcall; {@0077A32C}
begin
end;

procedure DScriptSetAIRegionScanModeByHandle(reghnd, scanmode: Integer); stdcall; {@0077A34C}
begin
end;

function DScriptGetAIRegionOnIncludeByHandle(reghnd: Integer): string; {@0077A36C}
begin
end;

procedure DScriptSetAIRegionOnIncludeByHandle(reghnd: Integer; const oninclude: string); stdcall; {@0077A3A0}
begin
end;

function DScriptGetAIRegionOnDecludeByHandle(reghnd: Integer): string; {@0077A3C0}
begin
end;

procedure DScriptSetAIRegionOnDecludeByHandle(reghnd: Integer; const ondeclude: string); stdcall; {@0077A3F4}
begin
end;

function DScriptGetAIRegionOnNotifyByHandle(reghnd: Integer): string; {@0077A414}
begin
end;

procedure DScriptSetAIRegionOnNotifyByHandle(reghnd: Integer; const onnotify: string); stdcall; {@0077A448}
begin
end;

function DScriptGetAIRegionExecuteAsFuncByHandle(reghnd: Integer): Boolean; stdcall; {@0077A470}
begin
end;

procedure DScriptSetAIRegionExecuteAsFuncByHandle(reghnd: Integer; execasfunc: Boolean); stdcall; {@0077A490}
begin
end;

function DScriptGetAIRegionUseCollisionByHandle(reghnd: Integer): Boolean; stdcall; {@0077A4B0}
begin
end;

procedure DScriptSetAIRegionUseCollisionByHandle(reghnd: Integer; val: Boolean); stdcall; {@0077A4D0}
begin
end;

function DScriptGetAIRegionUseScanPlayerByHandle(reghnd: Integer): Boolean; stdcall; {@0077A4F0}
begin
end;

procedure DScriptSetAIRegionUseScanPlayerByHandle(reghnd: Integer; val: Boolean); stdcall; {@0077A510}
begin
end;

function DScriptGetAIRegionUseInitializedByHandle(reghnd: Integer): Boolean; stdcall; {@0077A530}
begin
end;

procedure DScriptSetAIRegionUseInitializedByHandle(reghnd: Integer; val: Boolean); stdcall; {@0077A550}
begin
end;

function DScriptGetAIRegionUsePlayableObjByHandle(reghnd: Integer): Boolean; stdcall; {@0077A570}
begin
end;

procedure DScriptSetAIRegionUsePlayableObjByHandle(reghnd: Integer; val: Boolean); stdcall; {@0077A590}
begin
end;

function DScriptGetAIRegionUseVisibleByHandle(reghnd: Integer): Boolean; stdcall; {@0077A5B0}
begin
end;

procedure DScriptSetAIRegionUseVisibleByHandle(reghnd: Integer; val: Boolean); stdcall; {@0077A5D0}
begin
end;

procedure DScriptSetTerrainBordersStep(step: Single); {@0077A5F0}
begin
end;

function DScriptGetTerrainBordersStep: Single; {@0077A614}
begin
end;

procedure DScriptTerrainBordersSmooth; {@0077A638}
begin
end;

procedure DScriptTerrainBordersNormalize; {@0077A66C}
begin
end;

procedure DScriptSetTerrainBordersEnabled(enabled: Boolean); stdcall; {@0077A688}
begin
end;

function DScriptGetTerrainBordersEnabled: Boolean; {@0077A6AC}
begin
end;

procedure DScriptSetCurrentHDRIndex(hdrindex: Integer); stdcall; {@0077A6C8}
begin
end;

function DScriptGetCurrentHDRIndex: Integer; {@0077A6F0}
begin
end;

procedure DScriptSetCurrentPHDRIndex(phdrindex: Integer); stdcall; {@0077A70C}
begin
end;

function DScriptGetCurrentPHDRIndex: Integer; {@0077A734}
begin
end;

procedure DScriptSetDateTimeManagerEnabled(Enabled: Boolean); stdcall; {@0077A750}
begin
end;

function DScriptGetDateTimeManagerEnabled: Boolean; {@0077A764}
begin
end;

procedure DScriptImportCameras(const S: string; Value: Boolean); stdcall; {@0077A770}
begin
end;

procedure DScriptExportCameras(const S: string); stdcall; {@0077A7CC}
begin
end;

procedure DScriptImportTextCameras(const S: string; Value: Boolean); stdcall; {@0077A828}
begin
end;

procedure DScriptExportTextCameras(const S: string); stdcall; {@0077A86C}
begin
end;

function DScriptGetDOFEnable: Boolean; {@0077A8AC}
begin
end;

procedure DScriptSetDOFEnable(val: Boolean); stdcall; {@0077A8D0}
begin
end;

function DScriptGetSSAOEnable: Boolean; {@0077A8F8}
begin
end;

procedure DScriptSetSSAOEnable(val: Boolean); stdcall; {@0077A91C}
begin
end;

function DScriptGetFXAAEnable: Boolean; {@0077A944}
begin
end;

procedure DScriptSetFXAAEnable(val: Boolean); stdcall; {@0077A968}
begin
end;

procedure DScriptSetTextureFilteringQuality(const Value: string); stdcall; {@0077A990}
begin
end;

procedure DScriptSetAntiAliasing(const Value: string); stdcall; {@0077AA04}
begin
end;

function DScriptGetTextureFilteringQuality: string; {@0077AA3C}
begin
end;

function DScriptGetAntiAliasing: string; {@0077AA88}
begin
end;

procedure DScriptSetVSyncMode(const Value: string); stdcall; {@0077AAD0}
begin
end;

function DScriptGetVSyncMode: string; {@0077AB08}
begin
end;

function DScriptRayCastHeight(Value, Value2: Single): Single; {@0077AB54}
begin
end;

function DScriptRayCastTerrain(X1, Y1, Z1, X2, Y2, Z2: Single; var RX, RY, RZ: Single): Boolean; {@0077AB78}
begin
end;

function DScriptRayCastWater(Value, Value2: Single; var Height: Single): Boolean; {@0077AC30}
begin
end;

function DScriptGetMapMostFrequentTile(Index, Index2: Integer; Radius: Single): string; {@0077ACA4}
begin
end;

function DScriptGetMapAverageHeight(Index, Index2: Integer; Radius: Single): Single; {@0077B018}
begin
end;

function DScriptGetMapMinHeight(Index, Index2: Integer; Radius: Single): Single; {@0077B27C}
begin
end;

function DScriptGetMapMaxHeight(Index, Index2: Integer; Radius: Single): Single; {@0077B4E8}
begin
end;

procedure DScriptGetMapMinMaxHeight(Index, Index2: Integer; Radius: Single; var MinH, MaxH: Single); {@0077B754}
begin
end;

function DScriptGetMapAverageAngle(Index, Index2: Integer; Radius: Single): Single; {@0077BA1C}
begin
end;

function DScriptGetMapAverageHeightInRect(MinX, MinY, MaxX, MaxY: Single): Single; {@0077BE5C}
begin
end;

function DScriptGetMapMinHeightInRect(MinX, MinY, MaxX, MaxY: Single): Single; {@0077C004}
begin
end;

function DScriptGetMapMaxHeightInRect(MinX, MinY, MaxX, MaxY: Single): Single; {@0077C1E4}
begin
end;

procedure DScriptGetMapMinMaxHeightInRect(MinX, MinY, MaxX, MaxY: Single; var MinH, MaxH: Single); {@0077C3C4}
begin
end;

function DScriptGetClimaticZoneIndexByParams(tile: Integer): Integer; stdcall; {@0077C64C}
begin
end;

procedure DScriptGetGameObjectsInArea(Index, Index2: Integer; Radius: Single; PlayerName: string); {@0077C67C}
begin
end;

procedure DScriptGetGameObjectsInAreaFloat(Value, Value2, rad: Single; playername: string); {@0077C730}
begin
end;

procedure DScriptGetGameObjectsInAreaByHandle(Value, Value2, rad: Single; plhnd: Integer); {@0077C7BC}
begin
end;

procedure DScriptGetGameObjectsInRadius(AValue, AValue2, AValue3: Single; justcollision, justvisible: Boolean; justplayerhnd, justracetag, justsrcplayerhnd: Integer; justenemy, justfriend, justneutral, justnotenemy, justnotfriend, justnotneutral: Boolean); {@0077C810}
begin
end;

function DScriptGetGameObjectListByIndex(index: Integer): Integer; stdcall; {@0077C890}
begin
end;

function DScriptGetGameObjectListCount: Integer; {@0077C8C0}
begin
end;

procedure DScriptGetDecalsInArea(Index, Index2: Integer; Radius: Single); {@0077C8CC}
begin
end;

function DScriptIsChildInCircle(Value, Value2, Radius: Single; const PlayerName, Base: string): Boolean; {@0077C99C}
begin
end;

function DScriptIsDecalInCircle(Value, Value2, Radius: Single; const Material: string): Boolean; {@0077C9F8}
begin
end;

function DScriptGetPresetByParams(zoneindex: Integer; minheight, maxheight, angle: Single): Integer; {@0077CA3C}
begin
end;

function DScriptGetDecalMaterialNameByHandle(handle: Integer): string; {@0077CA84}
begin
end;

function DScriptGetTileIndex(Index, Index2: Integer): Integer; stdcall; {@0077CABC}
begin
end;

procedure DScriptSetTileIndex(Index, Index2, tile: Integer); stdcall; {@0077CB00}
begin
end;

function DScriptGetTileName(Index, Index2: Integer): string; {@0077CB34}
begin
end;

function DScriptGetWater(Index, Index2: Integer): Boolean; stdcall; {@0077CBA8}
begin
end;

function DScriptGetWaterExt(Value, Value2: Single; var Offset: Single): Boolean; {@0077CDF8}
begin
end;

function DScriptGetRiverMapValue(Index, Index2: Integer): Boolean; stdcall; {@0077D034}
begin
end;

function DScriptGetPointDecalDistance(Handle: Integer; Value, Value2: Single): Single; {@0077D0A0}
begin
end;

procedure DScriptBreakWallByGOHandle(Index: Integer); stdcall; {@0077D19C}
begin
end;

procedure DScriptPrepareSpaceChildren; {@0077D214}
begin
end;

function DScriptGetWallCount: Integer; {@0077D234}
begin
end;

function DScriptGetWallExtentsByIndex(Index: Integer; var LX, LZ, RX, RZ: Single): Boolean; stdcall; {@0077D258}
begin
end;

function DScriptIsSegmentWallsIntersect(X0, Y0, X1, Y1: Single; var RX, RY: Single): Boolean; {@0077D324}
begin
end;

procedure DScriptGetWallNearestPoint(Value, Value2: Single; var RX, RY: Single); {@0077D390}
begin
end;

procedure DScriptGetWallNearestPointAndIndex(Value, Value2: Single; var RX, RY: Single; var Index: Integer); {@0077D468}
begin
end;

function DScriptIsPointInsideCastle(Value, Value2: Single): Boolean; {@0077D550}
begin
end;

procedure DScriptLoadPatterns(binload, objload: Boolean); stdcall; {@0077D594}
begin
end;

procedure DScriptUnloadPatterns(binunload, objunload: Boolean); stdcall; {@0077D5C4}
begin
end;

procedure DScriptMapGeneratorSmoothTiles; {@0077D5F4}
begin
end;

procedure DScriptStandPatternWithAngle(Handle: Integer; const PatternName: string; Value, Value2, Angle, MinAngle, MaxAngle: Single); {@0077D628}
begin
end;

procedure DScriptStandPattern(plhandle: Integer; const patternname: string; standx, standz, rotangle: Single); {@0077D688}
begin
end;

function DScriptStandPatternAdv(Handle: Integer; const PatternName: string; AValue, AValue2, Angle: Single; MakeGroup, MoveToParent: Boolean; const GroupName, ParentBase: string; ParentIndex: Integer): Integer; {@0077D6E0}
begin
end;

function DScriptStandPatternWithAngleAdv(Handle: Integer; const PatternName: string; AValue, AValue2, Angle, MinAngle, MaxAngle: Single; MakeGroup, MoveToParent: Boolean; const GroupName, ParentBase: string; ParentIndex: Integer): Integer; {@0077D910}
begin
end;

function DScriptGetPatternMaskWidth(const patternname: string): Integer; stdcall; {@0077DB48}
begin
end;

function DScriptGetPatternMaskHeight(const patternname: string): Integer; stdcall; {@0077DB84}
begin
end;

function DScriptGetPatternMaskValue(const patternname: string; Index, Index2: Integer): Boolean; stdcall; {@0077DBC0}
begin
end;

function DScriptGetPatternOffsetX(const patternname: string): Single; stdcall; {@0077DC04}
begin
end;

function DScriptGetPatternOffsetZ(const patternname: string): Single; stdcall; {@0077DC4C}
begin
end;

function DScriptGetPatternMaskStand(const patternname: string): Boolean; stdcall; {@0077DC94}
begin
end;

function DScriptGetPatternInvMaskStand(const patternname: string): Boolean; stdcall; {@0077DCD4}
begin
end;

function DScriptGetPatternMapValue(Index, Index2: Integer): Boolean; stdcall; {@0077DD14}
begin
end;

procedure DScriptResetPatternMap(Value: Boolean); stdcall; {@0077DD4C}
begin
end;

procedure DScriptMapGeneratorSmoothTerrain(Index, Index2, passes: Integer; radius: Single); {@0077DDC0}
begin
end;

procedure DScriptRaiseTerrain(Index, Index2: Integer; round: Boolean; mb: Integer; delta: Single); {@0077DDF4}
begin
end;

procedure DScriptLowerTerrain(Index, Index2: Integer; round: Boolean; mb: Integer; delta: Single); {@0077DE2C}
begin
end;

procedure DScriptPlateauTerrain(Index, Index2: Integer; round: Boolean; mb: Integer; reproduce: Boolean); stdcall; {@0077DE64}
begin
end;

procedure DScriptSmoothTerrain(Index, Index2: Integer; round: Boolean; mb: Integer); stdcall; {@0077DE9C}
begin
end;

procedure DScriptRandomHeightTerrain(Index, Index2: Integer; round: Boolean; mb: Integer; delta: Single); {@0077DED0}
begin
end;

procedure DScriptPaintTerrain(AValue, AValue2: Single; Tile, Cliff, Water: Integer; Ramp: Boolean; CliffApply, Level, Size: Integer; Round, Reproduce: Boolean); {@0077DF08}
begin
end;

function DScriptGetHeightData(Index, Index2: Integer): Single; stdcall; {@0077DF74}
begin
end;

procedure DScriptSetHeightData(Index, Index2: Integer; Value: Single); {@0077E0B0}
begin
end;

function DScriptGetTerrainColorMode: Integer; {@0077E1D8}
begin
end;

procedure DScriptSetTerrainColorMode(mode: Integer); stdcall; {@0077E204}
begin
end;

procedure DScriptGetTerrainColorData(Index, Index2: Integer; var Value, Value2, Value3, Value4: Single); stdcall; {@0077E234}
begin
end;

procedure DScriptSetTerrainColorData(Index, Index2: Integer; Value, Value2, Value3, Value4: Single); {@0077E388}
begin
end;

procedure DScriptTerrainUpdate(terrainupdate, horizontexture: Boolean); stdcall; {@0077E4D0}
begin
end;

function DScriptFindUniqIdByGameObject(gohnd: Integer): Integer; stdcall; {@0077E55C}
begin
end;

function DScriptFindGameObjectByUniqId(id: Integer): Integer; stdcall; {@0077E578}
begin
end;

function DScriptPutDecalByName(Value, Value2: Single; const Name: string): Integer; {@0077E594}
begin
end;

procedure DScriptDestroyDecalByHandle(Handle: Integer); stdcall; {@0077E5DC}
begin
end;

procedure DScriptSetVisibilityCulling(val: Boolean); stdcall; {@0077E5FC}
begin
end;

function DScriptGetVisibilityCulling: Boolean; {@0077E634}
begin
end;

procedure DScriptSetObjectBasedVisibilityCulling(val: Boolean); stdcall; {@0077E64C}
begin
end;

function DScriptGetObjectBasedVisibilityCulling: Boolean; {@0077E684}
begin
end;

procedure DScriptSetTerrainBordersVisible(val: Boolean); stdcall; {@0077E69C}
begin
end;

function DScriptGetTerrainBordersVisible: Boolean; {@0077E6C0}
begin
end;

procedure DScriptSetTerrainVisible(val: Boolean); stdcall; {@0077E6D8}
begin
end;

function DScriptGetTerrainVisible: Boolean; {@0077E76C}
begin
end;

procedure DScriptSetTerrainRayCastPrecison(val: Single); {@0077E784}
begin
end;

function DScriptGetTerrainRayCastPrecison: Single; {@0077E7A4}
begin
end;

procedure DScriptViewerBufferRender; {@0077E7C0}
begin
end;

procedure DScriptViewerBufferInvalidate; {@0077E818}
begin
end;

procedure DScriptViewerBufferUpdate; {@0077E870}
begin
end;

procedure DScriptCadencerProgressDeltaTime; {@0077E8C8}
begin
end;

procedure DScriptCadencerReset; {@0077E920}
begin
end;

procedure DScriptCadencerProgress; {@0077E978}
begin
end;

function DScriptGetCadencerSleepLength: Integer; {@0077E9D0}
begin
end;

procedure DScriptSetCadencerSleepLength(Index: Integer); stdcall; {@0077E9F0}
begin
end;

function DScriptGetCadencerTimeMultiplier: Single; {@0077EA14}
begin
end;

procedure DScriptSetCadencerTimeMultiplier(Value: Single); {@0077EA40}
begin
end;

function DScriptGetCadencerMode: Integer; {@0077EA6C}
begin
end;

procedure DScriptSetCadencerMode(Index: Integer); stdcall; {@0077EA90}
begin
end;

procedure DScriptCadencerRestart; {@0077EAB8}
begin
end;

function DScriptASAPCadencerCount: Integer; {@0077EAD4}
begin
end;

procedure DScriptUnlockUpdating; {@0077EADC}
begin
end;

function DScriptFramesPerSecond: Single; {@0077EAF8}
begin
end;

function DScriptFramesPerSecondText(decimals: Integer): string; {@0077EB24}
begin
end;

procedure DScriptGetPerformanceView(var OutTotal, OutRender, OutProgress, OutSend, OutReceive: Boolean); stdcall; {@0077EB5C}
begin
end;

procedure DScriptSetPerformanceView(atotal, arender, aprogress, alansend, alanrecv: Boolean); stdcall; {@0077EBD0}
begin
end;

procedure DScriptDecalSetManagerBuildConnections(Name: string; Switched, ModifyPattern, UpdateHorizon: Boolean; Key: Integer); stdcall; {@0077EBF8}
begin
end;

procedure DScriptDecalSetManagerBuildConnections64(Name: string; Switched, ModifyPattern, UpdateHorizon: Boolean; Low, High: Integer); stdcall; {@0077ECAC}
begin
end;

function DScriptAddNewDecalByLibName(Index: Integer; Value, Value2, Value3: Single; const S, S2: string): Integer; {@0077ED70}
begin
end;

procedure DScriptGetDecalDataByHandle(Handle: Integer; var AValue, AValue2, OutX, OutZ, OffsetX, OffsetY, ScaleX, ScaleY, TextureX, TextureY, Angle, Epsilon: Single; var Rotate, Scaling, Offset, OffsetRotation: Boolean; var MaterialName, Name: string); stdcall; {@0077EE1C}
begin
end;

procedure DScriptSetDecalDataByHandle(Handle: Integer; AValue, AValue2, AValue3, AValue4, OffsetX, OffsetY, ScaleX, ScaleY, TextureX, TextureY, Angle, Epsilon: Single; Rotate, Scaling, Offset, OffsetRotation: Boolean; MaterialName, Name: string); {@0077EF0C}
begin
end;

function DScriptGetDecalNameByHandle(dechnd: Integer): string; {@0077F074}
begin
end;

procedure DScriptSetDecalNameByHandle(dechnd: Integer; decname: string); stdcall; {@0077F0AC}
begin
end;

procedure DScriptGetDecalPositionByHandle(Handle: Integer; var OutX, OutZ: Single); stdcall; {@0077F10C}
begin
end;

procedure DScriptSetDecalPositionByHandle(Handle: Integer; Value, Value2: Single); {@0077F13C}
begin
end;

function DScriptGetDecalTexRollAngleByHandle(dechnd: Integer): Single; stdcall; {@0077F180}
begin
end;

procedure DScriptSetDecalTexRollAngleByHandle(dechnd: Integer; texrollangle: Single); {@0077F1B0}
begin
end;

function DScriptGetDecalTexFlipVerticalByHandle(dechnd: Integer): Boolean; stdcall; {@0077F1D0}
begin
end;

procedure DScriptSetDecalTexFlipVerticalByHandle(dechnd: Integer; texflipvertical: Boolean); stdcall; {@0077F1F4}
begin
end;

function DScriptGetDecalParentHndByHandle(dechnd: Integer): Integer; stdcall; {@0077F218}
begin
end;

procedure DScriptSetDecalParentHndByHandle(Handle, ParentHandle: Integer); stdcall; {@0077F238}
begin
end;

procedure DScriptDoDecalPositionChangedByHandle(dechnd: Integer); stdcall; {@0077F290}
begin
end;

procedure DScriptDoDecalSeasonChangedByHandle(dechnd: Integer); stdcall; {@0077F2B4}
begin
end;

function DScriptDecalManagerGetDecalIndexByHandle(dechnd: Integer): Integer; stdcall; {@0077F2D4}
begin
end;

function DScriptDecalManagerGetDecalHandleByName(decname: string): Integer; stdcall; {@0077F30C}
begin
end;

function DScriptDecalManagerGetDecalHandleByNameExt(decname, libmatname: string): Integer; stdcall; {@0077F364}
begin
end;

function DScriptDecalManagerGetDecalHandleByIndex(decindex: Integer): Integer; stdcall; {@0077F3CC}
begin
end;

function DScriptDecalManagerGetDecalCount: Integer; {@0077F3E8}
begin
end;

procedure DScriptDecalManagerClear; {@0077F3FC}
begin
end;

procedure DScriptAddObjectToDestroyList(handle: Integer); stdcall; {@0077F410}
begin
end;

function DScriptIsEngine: Boolean; stdcall;
begin
  Result := True;
end;

function DScriptIsEditorAIX: Boolean; stdcall;
begin
  Result := False;
end;

function DScriptApplicationInvalidate(FramesPerSecond: Single): Boolean; {@0077F438}
begin
end;

function DScriptGetAppSaveDirectoryPath: string; {@0077F4E4}
begin
end;

procedure DScriptSetFogEnable(val: Boolean); stdcall; {@0077F50C}
begin
end;

procedure DScriptResourceLODActorLibraryFullRequestPools; {@0077F52C}
begin
end;

procedure DScriptResourceLODActorLibraryFullReload; {@0077F5B4}
begin
end;

function DScriptGetResourceLODActorLibraryLibActorNameByIndex(index: Integer): string; {@0077F730}
begin
end;

function DScriptGetResourceLODActorLibraryLibActorHandleByIndex(index: Integer): Integer; stdcall; {@0077F770}
begin
end;

procedure DScriptSetOGLTextureLODBias(bias: Single); {@0077F9A4}
begin
end;

procedure DScriptLibActorReloadByHandle(Handle: Integer); stdcall; {@0077FA1C}
begin
end;

procedure DScriptLibActorRequestPoolsByHandle(Handle: Integer); stdcall; {@0077FB34}
begin
end;

procedure DScriptLibActorGetMeshPoolDistIMByHandle(libactorhandle: Integer); stdcall; {@0077FDE4}
begin
end;

procedure DScriptLibActorPrepareDistanceMaxByHandle(libactorhandle: Integer); stdcall; {@0077FE04}
begin
end;

procedure DScriptLibActorDestroyImposterHandlesByHandle(libactorhandle: Integer); stdcall; {@0077FE24}
begin
end;

procedure DScriptLibActorShaderLODListCalcMinMaxByHandle(libactorhandle: Integer; var min, max, minim, maxim: Single); stdcall; {@0077FE44}
begin
end;

function DScriptGetLibActorDistanceMaxByHandle(libactorhandle: Integer): Single; stdcall; {@0077FE68}
begin
end;

procedure DScriptSetLibActorDistanceMaxByHandle(libactorhandle: Integer; distmax: Single); {@0077FE98}
begin
end;

procedure DScriptGetLibActorMeshPoolDataByHandle(Handle: Integer; var Pooled: Boolean; var ChildPooled: Integer; var MinDistance, MaxDistance, ChildMaxDistance: Single); stdcall; {@0077FEB8}
begin
end;

procedure DScriptSetLibActorMeshPoolDataByHandle(Handle: Integer; Pooled: Boolean; ChildPooled: Integer; MinDistance, MaxDistance, ChildMaxDistance: Single); {@0077FF0C}
begin
end;

procedure DScriptGetLibActorShaderLODListDataByHandle(Handle: Integer; var OutEnabled: Boolean; var OutChildPooled: Integer; var OutChildMaxDistance: Single); stdcall; {@00780040}
begin
end;

procedure DScriptSetLibActorShaderLODListDataByHandle(Handle: Integer; Enabled: Boolean; ChildPooled: Integer; ChildMaxDistance: Single); {@0078007C}
begin
end;

procedure DScriptLibActorShaderLODListClearByHandle(libactorhandle: Integer); stdcall; {@00780194}
begin
end;

function DScriptLibActorShaderLODListAddByHandle(Handle: Integer): Integer; stdcall; {@007801B8}
begin
end;

function DScriptGetLibActorShaderLODListCountByHandle(libactorhandle: Integer): Integer; stdcall; {@007801F0}
begin
end;

procedure DScriptGetLibActorShaderLODDataByHandleByIndex(Handle, Index: Integer; var ShaderID, ShaderIDNoBones, ShaderIDIm: Integer; var MaterialDisabled, NoRender: Boolean; var MinDistance, MaxDistance, MinImDistance, MaxImDistance: Single); stdcall; {@00780218}
begin
end;

procedure DScriptSetLibActorShaderLODDataByHandleByIndex(Handle, Index: Integer; var ShaderID, ShaderIDNoBones, ShaderIDIm: Integer; var MaterialDisabled, NoRender: Boolean; var MinDistance, MaxDistance, MinImDistance, MaxImDistance: Single); stdcall; {@007802A4}
begin
end;

procedure DScriptLibActorDynamicUniformsClearByHandle(Handle: Integer); stdcall; {@0078044C}
begin
end;

function DScriptLibActorDynamicUniformsAddByHandle(Handle: Integer): Integer; stdcall; {@00780478}
begin
end;

function DScriptGetLibActorDynamicUniformsCountByHandle(Handle: Integer): Integer; stdcall; {@007804BC}
begin
end;

procedure DScriptGetLibActorDynamicUniformsDataByHandleByIndex(Handle, Index: Integer; var UniformIndex: Integer; var V0X, V0Y, V0Z, V0W, V1X, V1Y, V1Z, V1W, V2X, V2Y, V2Z, V2W, V3X, V3Y, V3Z, V3W: Single); stdcall; {@007804EC}
begin
end;

procedure DScriptSetLibActorDynamicUniformsDataByHandleByIndex(Handle, Index, UniformIndex: Integer; V0X, V0Y, V0Z, V0W, V1X, V1Y, V1Z, V1W, V2X, V2Y, V2Z, V2W, V3X, V3Y, V3Z, V3W: Single); {@007805D0}
begin
end;

function DScriptGetLibActorLODActorCollectionCountByHandle(libactorhandle: Integer): Integer; stdcall; {@00780694}
begin
end;

function DScriptGetLibActorLODActorCollectionImpostoredByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Boolean; stdcall; {@007806B8}
begin
end;

procedure DScriptSetLibActorLODActorCollectionImpostoredByHandleByIndex(Handle, Index: Integer; Impostored: Boolean); stdcall; {@007806F8}
begin
end;

procedure DScriptGetLibActorImpDataByHndByInd(Handle, Index: Integer; var OutFrequency, OutSampleSize, OutLighting, OutReflection, OutCompression, OutMagnification, OutMinification: Integer; var OutBlend, OutAlpha, OutPerspective, OutRotation: Boolean; var OutSampleRatioBias, OutSampleAlphaScale, OutBackgroundR, OutBackgroundG, OutBackgroundB, OutBackgroundA, OutOffsetX, OutOffsetY, OutOffsetZ, OutAlphaThreshold, OutMinDistance: Single); stdcall; {@00780820}
begin
end;

procedure DScriptSetLibActorImpDataByHndByInd(Handle, Index, Frequency, SampleSize, Lighting, Reflection, InputCompression, InputMagnification, InputMinification: Integer; Blend, Alpha, Perspective, Rotation: Boolean; SampleRatioBias, SampleAlphaScale, BackgroundR, BackgroundG, BackgroundB, BackgroundA, OffsetX, OffsetY, OffsetZ, AlphaThreshold, MinDistance: Single); {@0078095C}
begin
end;

function DScriptGetLibActorImpCoronasAddByHandleByIndex(Handle, Index: Integer): Integer; stdcall; {@00780CAC}
begin
end;

function DScriptGetLibActorImpCoronasCountByHandleByIndex(Handle, Index: Integer): Integer; stdcall; {@00780D14}
begin
end;

procedure DScriptGetLibActorImpCoronasDataByHandleByIndex(Handle, Index, CoronaIndex: Integer; var Elevation: Single; var Samples: Integer); stdcall; {@00780D6C}
begin
end;

procedure DScriptSetLibActorImpCoronasDataByHandleByIndex(Handle, Index, CoronaIndex: Integer; Elevation: Single; Samples: Integer); {@00780DF8}
begin
end;

function DScriptGetLibActorLODActorCollectionImposterTextureFillRatioByHandleByIndex(Handle, Index: Integer): Single; stdcall; {@00780E84}
begin
end;

procedure DScriptGetLibActorLODActorCollectionImposterTextureSizeByHandleByIndex(Handle, Index: Integer; var Index2, Index3: Integer); stdcall; {@00780EE8}
begin
end;

procedure DScriptGetLibActorLODActorCollectionImposterSamplesPerAxisByHandleByIndex(Handle, Index: Integer; var Index2, Index3: Integer); stdcall; {@00780F48}
begin
end;

function DScriptGetLibActorLODActorCollectionCountLODByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Integer; stdcall; {@00780FA8}
begin
end;

function DScriptGetLibActorLODActorCollectionDistanceMinByHandleByIndex(Handle, Index, LODIndex: Integer): Single; stdcall; {@00780FEC}
begin
end;

function DScriptGetLibActorLODActorCollectionDistanceMaxByHandleByIndex(Handle, Index, LODIndex: Integer): Single; stdcall; {@00781060}
begin
end;

procedure DScriptSetLibActorLODActorCollectionDistanceMinmaxByHandleByIndex(Handle, Index, LODIndex: Integer; MinDistance, MaxDistance: Single); {@007810D4}
begin
end;

function DScriptGetDecalVisibleByHandle(dechnd: Integer): Boolean; stdcall; {@00781148}
begin
end;

procedure DScriptSetDecalVisibleByHandle(dechnd: Integer; visible: Boolean); stdcall; {@00781168}
begin
end;

procedure DScriptDecalManagerSetDecalMaxDist(maxdist: Single); {@007811A4}
begin
end;

procedure DScriptSetUseZLib(val: Boolean); stdcall; {@007811D0}
begin
end;

procedure DScriptSetFormatMap(val: Integer); stdcall; {@007811F8}
begin
end;

procedure DScriptTopologyCreate; {@00781210}
begin
end;

procedure DScriptTopologyAddPathGameObjectByHandle(Handle: Integer); stdcall; {@00781270}
begin
end;

procedure DScriptTopologyAddPathGroupByHandle(Handle: Integer); stdcall; {@007812E4}
begin
end;

procedure DScriptTopologyUpdate(X0, Y0, X1, Y1: Single); {@00781484}
begin
end;

procedure DScriptTopologySetZoneSize(Value: Integer); stdcall; {@00781594}
begin
end;

procedure DScriptTopologySetMaxZoneSize(Value: Integer); stdcall; {@007815F4}
begin
end;

procedure DScriptTopologySetTopologyQuadTree(Value: Integer); stdcall; {@00781658}
begin
end;

procedure DScriptTopologySetPathQuadTree(Value: Integer); stdcall; {@007816BC}
begin
end;

procedure DScriptTopologySetTopologyPriority(Value: Integer); stdcall; {@0078171C}
begin
end;

procedure DScriptTopologySetPathPriority(Value: Integer); stdcall; {@00781780}
begin
end;

procedure DScriptTopologySetPosSearchRadius(Value: Integer); stdcall; {@007817E4}
begin
end;

procedure DScriptTopologyGetBypassMap(Index, Index2: Integer; var Zone, Path: Integer); stdcall; {@00781818}
begin
end;

function DScriptTopologyGetPathDistance(X0, Y0, X1, Y1: Single; Special: Boolean): Single; {@00781890}
begin
end;

procedure DScriptTopologySetBufferSize(Value: Integer); stdcall; {@00781910}
begin
end;

procedure DScriptTopologySetConnectionRadius(Value: Integer); stdcall; {@00781970}
begin
end;

function DScriptTopologyGetZoneIndex(Value, Value2: Single): Integer; {@007819A4}
begin
end;

function DScriptTopologyGetZoneIndexByArrayIndices(Index, Index2: Integer): Integer; stdcall; {@00781A38}
begin
end;

procedure DScriptTopologyGetZoneCenterByIndex(Index: Integer; var Value, Value2: Single); stdcall; {@00781AC8}
begin
end;

function DScriptTopologyGetZoneTrackPointsCountByIndex(Index: Integer): Integer; stdcall; {@00781B78}
begin
end;

procedure DScriptTopologyGetZoneTrackPointCoordsByIndex(Index, PointIndex: Integer; var Value, Value2: Single); stdcall; {@00781C00}
begin
end;

function DScriptTopologyGetZoneWeightByIndex(Index: Integer): Single; stdcall; {@00781CEC}
begin
end;

procedure DScriptTopologySetZoneWeightByIndex(Index: Integer; Value: Single); {@00781D78}
begin
end;

function DScriptTopologyGetZoneBufferByIndex(Index: Integer): Pointer; stdcall; {@00781DF8}
begin
end;

function DScriptTopologyGetZoneConnectionsCountByIndex(Index: Integer): Integer; stdcall; {@00781E7C}
begin
end;

function DScriptTopologyGetZoneConnectionByIndex(Index, Item: Integer): Integer; stdcall; {@00781F04}
begin
end;

function DScriptTopologyGetZoneConnectionDistByIndex(Index, Item: Integer): Integer; stdcall; {@00781FD8}
begin
end;

function DScriptTopologyGetZoneNeighboursCountByIndex(Index: Integer): Integer; stdcall; {@007820AC}
begin
end;

function DScriptTopologyGetZoneNeighbourByIndex(Index, Item: Integer): Integer; stdcall; {@00782134}
begin
end;

function DScriptTopologyGetZoneNeedPathByIndex(Index: Integer): Boolean; stdcall; {@00782210}
begin
end;

procedure DScriptTopologySetZoneNeedPathByIndex(Index: Integer; Value: Boolean); stdcall; {@00782294}
begin
end;

procedure DScriptTopologyGetZoneExtents(Index: Integer; var Left, Top, Right, Bottom: Integer); stdcall; {@00782314}
begin
end;

function DScriptTopologyGetZoneCheckedByIndex(Index: Integer): Boolean; stdcall; {@007823D4}
begin
end;

procedure DScriptTopologySetZoneCheckedByIndex(Index: Integer; Value: Boolean); stdcall; {@00782458}
begin
end;

function DScriptTopologyGetZoneRegionByIndex(Index: Integer): Integer; stdcall; {@007824D8}
begin
end;

procedure DScriptTopologySetZoneRegionByIndex(Index, Value: Integer); stdcall; {@0078255C}
begin
end;

function DScriptTopologyGetPositionInRegion(Value, Value2: Single; Region, Radius: Integer; var AX, AY: Single): Boolean; {@007825DC}
begin
end;

function DScriptTopologyGetDistValue(Value, Value2: Single): Integer; {@00782634}
begin
end;

function DScriptTopologyGetZonesPath(Start, Goal: Integer): Boolean; stdcall; {@007826CC}
begin
end;

procedure DScriptTopologyGetPathToZone(Index: Integer); stdcall; {@007827AC}
begin
end;

function DScriptTopologyGetZonesWeightPath(Start, Goal: Integer): Boolean; stdcall; {@0078282C}
begin
end;

function DScriptTopologyGetWeightPathFromZone(Start: Integer; Expand: Boolean): Integer; stdcall; {@007828C0}
begin
end;

function DScriptTopologyGetZonesGraphDist(Start, Goal, Limit: Integer): Integer; stdcall; {@00782928}
begin
end;

procedure DScriptTopologySaveToFile(const Name: string); stdcall; {@007829F8}
begin
end;

procedure DScriptTopologyLoadFromFile(const Name: string); stdcall; {@00782A2C}
begin
end;

function DScriptGetHandleEditManagerPickedObjects(index: Integer): Integer; stdcall; {@00782B04}
begin
end;

function DScriptGetHandleGameManagerPickedObjects(index: Integer): Integer; stdcall; {@00782BA4}
begin
end;

procedure DScriptSetGameManagerSelectionSettings(pickgroups, pickgamemanagerplayer, pickplayableObject, pickfrustum: Boolean); stdcall; {@00782C2C}
begin
end;

procedure DScriptGetGameManagerSelectionSettings(var pickgroups, pickgamemanagerplayer, pickplayableObject, pickfrustum: Boolean); stdcall; {@00782C8C}
begin
end;

procedure DScriptSetGameManagerSelectionRebuildGUICommands(rebuild: Boolean); stdcall; {@00782CF4}
begin
end;

function DScriptTraceLineQuadTree(StartX, StartZ, EndX, EndZ: Single; Priority, Tree: Integer): Boolean; {@00782D38}
begin
end;

function DScriptTraceLineQuadTreeExt(stx, stz, endx, endz: Single; prior, quadtree: Integer; var resnearx, resnearz, resfarx, resfarz: Single): Boolean; {@00782DC0}
begin
end;

function DScriptGetPatternPlayerName: string; {@00782E8C}
begin
end;

procedure DScriptSetFOWEnable(val: Boolean); stdcall; {@00782F2C}
begin
end;

procedure DScriptSetFOWElevation(val: Single); {@00782F6C}
begin
end;

procedure DScriptSetFOWLerpFactor(val: Single); {@00782FB4}
begin
end;

procedure DScriptSetFOWTextured(val: Boolean); stdcall; {@00782FF4}
begin
end;

procedure DScriptAddFOWPlayers(Handle: Integer); stdcall; {@00783018}
begin
end;

procedure DScriptAddFOWObjects(Handle: Integer); stdcall; {@00783098}
begin
end;

procedure DScriptDelFOWObjects(hnd: Integer); stdcall; {@007830F4}
begin
end;

function DScriptGetFOWDovFunc: string; {@00783144}
begin
end;

procedure DScriptSetFOWDefDov(val: Integer); stdcall; {@007831E8}
begin
end;

procedure DScriptGetFOWColor(var Value, Value2, Value3, Value4: Single); stdcall; {@00783210}
begin
end;

procedure DScriptSetFOWColor(Value, Value2, Value3, Value4: Single); {@00783290}
begin
end;

function DScriptGetFOWLOSData(Value, Value2: Single): Integer; {@007832D4}
begin
end;

procedure DScriptSetFOWFillMaxNum(val: Integer); stdcall; {@0078330C}
begin
end;

procedure DScriptSetFOWDateTime(val: Boolean); stdcall; {@00783370}
begin
end;

procedure DScriptGetFOWSmooth(var pcfsmooth: Boolean; var pcffactor: Single; var aasmooth: Boolean; var aafactor: Single); stdcall; {@007833B0}
begin
end;

procedure DScriptSetFOWSmooth(pcfsmooth: Boolean; pcffactor: Single; aasmooth: Boolean; aafactor: Single); {@00783430}
begin
end;

procedure DScriptSetResourceExtDDSBuffEnable(val: Boolean); stdcall; {@007834B0}
begin
end;

procedure DScriptSetResourceExtOSMFileEnable(val: Boolean); stdcall; {@007834C8}
begin
end;

function DScriptGetAppParamVal(ind, offset: Integer): string; {@00783538}
begin
end;

procedure DScriptSetClipCursor(val: Boolean); stdcall; {@007835B4}
begin
end;

procedure DScriptOpenURL(const S: string); stdcall; {@007835DC}
begin
end;

procedure DScriptSetUseProgressPlayersThread(val: Boolean); stdcall; {@00783638}
begin
end;

procedure DScriptSetUseProgressControlThread(val: Boolean); stdcall; {@00783660}
begin
end;

procedure DScriptSetUseMultithreadedMode(val: Boolean); stdcall; {@00783688}
begin
end;

function DScriptGetPerfTotal(index: Integer): Single; stdcall; {@007836B0}
begin
end;

function DScriptGetPerfRender(index: Integer): Single; stdcall; {@007836DC}
begin
end;

function DScriptGetPerfProgress(index: Integer): Single; stdcall; {@00783708}
begin
end;

function DScriptGetPerfLanSend(index: Integer): Single; stdcall; {@00783734}
begin
end;

function DScriptGetPerfLanRecv(index: Integer): Single; stdcall; {@00783760}
begin
end;

procedure DScriptModLibraryGetParser(parser: Integer; full: Boolean); stdcall; {@0078378C}
begin
end;

function DScriptModLibraryGetIniFile: string; {@007837A8}
begin
end;

function DScriptModLibraryGetRootDir: string; {@007837C8}
begin
end;

function DScriptModLibraryGetDatFile: string; {@007837E8}
begin
end;

function DScriptModLibraryGetFileExists(const S: string): Boolean; stdcall; {@00783818}
begin
end;

function DScriptModLibGetFileExist(libind: Integer; const S: string): Boolean; stdcall; {@007839A8}
begin
end;

procedure DScriptDlcLibraryGetParser(parser: Integer; full: Boolean); stdcall; {@007839D4}
begin
end;

function DScriptDlcLibraryGetIniFile: string; {@007839F0}
begin
end;

function DScriptDlcLibraryGetRootDir: string; {@00783A10}
begin
end;

function DScriptDlcLibraryGetDatFile: string; {@00783A30}
begin
end;

function DScriptDlcLibraryGetFileExists(const S: string): Boolean; stdcall; {@00783A60}
begin
end;

function DScriptDlcLibGetFileExist(libind: Integer; const S: string): Boolean; stdcall; {@00783BF0}
begin
end;

end.
