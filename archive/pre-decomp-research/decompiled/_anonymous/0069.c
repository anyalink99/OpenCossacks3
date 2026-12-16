// =============================================================== //
// Anonymous bucket: 0x0069xxxx  (1 functions)
// =============================================================== //
//
// Table of contents:
//   FUN_0069a70c             @ 0069a70c  body=10872, c=1/0
//
// =============================================================== //

// --- FUN_0069a70c  @0069a70c  body=10872  c=1/0 ---
//   callers: FUN_00706880


undefined4 FUN_0069a70c(int *param_1)

{
  (**(code **)(*param_1 + 0x30))(param_1," function GetYear(): Integer",GetYear);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetYear(year: Integer)",SetYear);
  (**(code **)(*param_1 + 0x30))(param_1," function GetMonth(): Integer",GetMonth);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetMonth(month: Integer)",SetMonth);
  (**(code **)(*param_1 + 0x30))(param_1," function GetDay(): Integer",GetDay);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetDay(day: Integer)",SetDay);
  (**(code **)(*param_1 + 0x30))(param_1," function GetHour(): Integer",GetHour);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetHour(hour: Integer)",SetHour);
  (**(code **)(*param_1 + 0x30))(param_1," function GetMinute(): Integer",GetMinute);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetMinute(minute: Integer)",SetMinute);
  (**(code **)(*param_1 + 0x30))(param_1," function GetSecond(): Integer",GetSecond);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetSecond(second: Integer)",SetSecond);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ClearEditManagerPickedObjects()",ClearEditManagerPickedObjects);
  (**(code **)(*param_1 + 0x30))(param_1," function GetMapWidth(): Integer",GetMapWidth);
  (**(code **)(*param_1 + 0x30))(param_1," function GetMapHeight(): Integer",GetMapHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionManagerEnabled(): Boolean",GetAIRegionManagerEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetAIRegionManager(enabled: Boolean)",SetAIRegionManager);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetCurrentAIRegionName:String",GetCurrentAIRegionName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetCurrentAIRegionIncludeEvent:Boolean",
             GetCurrentAIRegionIncludeEvent);
  (**(code **)(*param_1 + 0x30))
            (param_1," function AutoScanAIRegionEvadePortal(const sonnotify: String): Integer",
             AutoScanAIRegionEvadePortal);
  (**(code **)(*param_1 + 0x30))(param_1," function CountOfAIRegions(): Integer",CountOfAIRegions);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionNameByIndex(index: Integer): String",
             GetAIRegionNameByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionEnabled(const name: String): Boolean",GetAIRegionEnabled)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetAIRegionEnabled(const name: String; enabled: Boolean)",
             SetAIRegionEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionCountOfGameObjects(const name: String): Integer",
             GetAIRegionCountOfGameObjects);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetAIRegionPlayerNameByIndex(const name: String; index: Integer): String",
             GetAIRegionPlayerNameByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetAIRegionCustomNameByIndex(const name: String; index: Integer): String",
             GetAIRegionCustomNameByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function AIRegionDoScanObjects(const name: String): Integer",
             AIRegionDoScanObjects);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure AIRegionDoClearObjects(const name: String)",AIRegionDoClearObjects);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetArrowAngle(startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordsx: Float; targetcoordsy: Float; targetcoordsz: Float; speed: Float): Float"
             ,GetArrowAngle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionCountOfGroups(const name: String): Integer",
             GetAIRegionCountOfGroups);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetAIRegionPlayerNameByGroupIndex(const name: String; groupindex: Integer): String"
             ,GetAIRegionPlayerNameByGroupIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetAIRegionGroupNameByGroupIndex(const name: String; groupindex: Integer): String"
             ,GetAIRegionGroupNameByGroupIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetAIRegionGRHandleByGroupIndex(const name: String; groupindex: Integer): Integer"
             ,GetAIRegionGRHandleByGroupIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetAIRegionObjectExists(const name: String; const playername: String): Boolean"
             ,GetAIRegionObjectExists);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetAIRegionObjectExists2(const name: String; const playername: String; const basename: String): Boolean"
             ,GetAIRegionObjectExists2);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetAIRegionObjectIndex(const name: String; const playername: String; const basename: String): Integer"
             ,GetAIRegionObjectIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetAIRegionGroupExists(const name: String; const playername: String): Boolean"
             ,GetAIRegionGroupExists);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetAIRegionGroupExists2(const name: String; const playername: String; const groupname: String): Boolean"
             ,GetAIRegionGroupExists2);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetAIRegionGroupIndex(const name: String; const playername: String; const groupname: String): Integer"
             ,GetAIRegionGroupIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionNotifyStateName(const name: String):String",
             GetAIRegionNotifyStateName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetAIRegionExtends(const name: String; var minx, miny, maxx, maxy: Float)",
             GetAIRegionExtends);
  (**(code **)(*param_1 + 0x30))(param_1," function GetViewerWidth(): Integer",GetViewerWidth);
  (**(code **)(*param_1 + 0x30))(param_1," function GetViewerHeight(): Integer",GetViewerHeight);
  (**(code **)(*param_1 + 0x30))(param_1," function GetProjectMode(): String",GetProjectMode);
  (**(code **)(*param_1 + 0x30))(param_1," function GetProjectModeInt(): Integer",GetProjectModeInt)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetProjectMode(const mode: String)",SetProjectMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetProjectModeInt(const mode: Integer)",SetProjectModeInt);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MapWorldUpdateTerrainData(tag: Integer; deltaheight: Float)",
             MapWorldUpdateTerrainData);
  (**(code **)(*param_1 + 0x30))(param_1," function GetCountOfRaces(): Integer",GetCountOfRaces);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetRaceNameByIndex(index: Integer): String",GetRaceNameByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetCountOfObjectsByRaceName(const racename: String): Integer",
             GetCountOfObjectsByRaceName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetBaseNameOfObjectByIndex(const racename: String; index: Integer): String",
             GetBaseNameOfObjectByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetRadiusBoxOfObjectByIndex(const racename: String; index: Integer): Float",
             GetRadiusBoxOfObjectByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetCountMeshesOfObjectByIndex(const racename: String; index: Integer): Integer"
             ,GetCountMeshesOfObjectByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetIndexOfObjectByBaseName(const racename: String; const basename: String): Integer"
             ,GetIndexOfObjectByBaseName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetMeshNameOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer): String"
             ,GetMeshNameOfObjectByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetMeshUseableOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer): Boolean"
             ,GetMeshUseableOfObjectByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetCountUseableMaterialsOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer): Integer"
             ,GetCountUseableMaterialsOfObjectByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetUseableMaterialNameOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer; indexmaterial: Integer): String"
             ,GetUseableMaterialNameOfObjectByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetVisibleAtDesignTimeOfObjectByIndex(const racename: String; index: Integer): Boolean"
             ,GetVisibleAtDesignTimeOfObjectByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GameObjectRayCast(x: Float; z: Float): Integer",GameObjectRayCast);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GameObjectRayCastByRadius(x, y, radius: Float): Integer",
             GameObjectRayCastByRadius);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GameObjectRayCastMouseRay: Integer",GameObjectRayCastMouseRay);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure ScreenToWorldRayCast(ascreenx, ascreeny: Integer; var arayx, arayy, arayz: Float)"
             ,ScreenToWorldRayCast);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GameObjectSortRayCastList",GameObjectSortRayCastList);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGameObjectRayCastByIndex(index: Integer): Integer",
             GetGameObjectRayCastByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGameObjectRayCastCount(): Integer",GetGameObjectRayCastCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ClearGameManagerPickedObjects()",ClearGameManagerPickedObjects);
  (**(code **)(*param_1 + 0x30))
            (param_1,"function GetRayCastIntersectGameObjectFromMouseRay(): Integer",
             GetRayCastIntersectGameObjectFromMouseRay);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "function GetRayCastIntersectGameObject(start_x, start_y, start_z: Float; end_x, end_y, end_z: Float; var int_x, int_y, int_z: Float): Integer"
             ,GetRayCastIntersectGameObject);
  (**(code **)(*param_1 + 0x30))
            (param_1,"function GetStretchGameObject: Integer",GetStretchGameObject);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GetStretchCoord(var x: Float; var y: Float; var z: Float)",
             GetStretchCoord);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetStretchBrushFadeIn(): Boolean",GetStretchBrushFadeIn);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetStretchBrushFadeIn(value: Boolean)",SetStretchBrushFadeIn);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetStretchBrushFadeTime(): Float",GetStretchBrushFadeTime);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetStretchBrushFadeTime(value: Float)",SetStretchBrushFadeTime);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetStretchBrushFadeInTime(): Float",GetStretchBrushFadeInTime);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetStretchBrushFadeInTime(value: Float)",SetStretchBrushFadeInTime);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetStretchBrushUseGrid(): Boolean",GetStretchBrushUseGrid);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetStretchBrushUseGrid(value: Boolean)",SetStretchBrushUseGrid);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetStretchBrushDirection(var dirx: Float; var diry: Float; var dirz: Float)"
             ,GetStretchBrushDirection);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetStretchBrushAngleByDir(dirx, diry: Float): Float",
             GetStretchBrushAngleByDir);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetStretchBrushDirByAngle(angle: Float; var dirx: Float; var diry: Float)",
             GetStretchBrushDirByAngle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetStretchBrushCollisionPriority: Integer",
             GetStretchBrushCollisionPriority);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetStretchBrushCollisionPriority(val: Integer)",
             SetStretchBrushCollisionPriority);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetStretchBrushTestPriorityOption: String",
             GetStretchBrushTestPriorityOption);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetStretchBrushTestPriorityOption(val: String)",
             SetStretchBrushTestPriorityOption);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetStretchGridValueByGroupHandle(grhandle, row, col: Integer): Boolean",
             GetStretchGridValueByGroupHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetStretchGridValueByGroupHandle(grhandle, row, col: Integer; val: Boolean)"
             ,SetStretchGridValueByGroupHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"function GetUserStretchGroupsCount: Integer",GetUserStretchGroupsCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,"function GetUserStretchGroupByIndex(index: integer): Integer",
             GetUserStretchGroupByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"function GetUserStretchIntGameObjectHandleByIndex(index: integer): Integer",
             GetUserStretchIntGameObjectHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GetUserStretchIntCoordByIndex(index: integer; var x,y,z: Float)",
             GetUserStretchIntCoordByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DeleteUserStretchGroupByGroupHandle(grhandle: Integer)",
             DeleteUserStretchGroupByGroupHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure UserStretchGroupsCopyToTemporary()",UserStretchGroupsCopyToTemporary
            );
  (**(code **)(*param_1 + 0x30))
            (param_1,"function GetStretchBrushLocked(): boolean",GetStretchBrushLocked);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetStretchBrushLocked(value: boolean)",SetStretchBrushLocked);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetStretchBrushLockedStart(startx, starty, startz: Float)",
             SetStretchBrushLockedStart);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetStretchBrushLockedEnd(endx, endy, endz: Float)",
             SetStretchBrushLockedEnd);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetStretchBrushLockedOffset(value: Float)",
             SetStretchBrushLockedOffset);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetStretchBrushLockedOffsetDir(dirx, diry, dirz: Float)",
             SetStretchBrushLockedOffsetDir);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPickedObjectsTargetPosition(x: Float; y: Float; z: Float)",
             SetPickedObjectsTargetPosition);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LoadMapNeeded(const filename: String)",LoadMapNeeded);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GenerateMapNeeded(const filename, zonename, presetname: String; const w, h, c, k0, k1, seasind, watind: Integer; const mapinffile, trigfile, sndvolfile, ambsndfile, inimachfile, inimachstate, guifile, guistate, lightname: String)"
             ,GenerateMapNeeded);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GenerateMapNeededExt(const filename, zonename, presetname: String; const w,h,c,k0,k1,setind,seasind,watind: Integer; const mapinffile, trigfile, sndvolfile, ambsndfile, inimachfile, inimachstate, guifile, guistate, lightname, casttype: String)"
             ,GenerateMapNeededExt);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GenerateMapNeededExtBorder(filename,zonename,presetname:String;w,h,c,k0,k1,setind,seasind,watind:Integer;mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String; border: Boolean)"
             ,GenerateMapNeededExtBorder);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetMapNeeded(var filen,zonen,presetn:String;var w,h,c,k0,k1,setind,seasind,watind:Integer;var mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String;var border,needed:Boolean)"
             ,GetMapNeeded);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetMapNeeded(filen,zonen,presetn:String;w,h,c,k0,k1,setind,seasind,watind:Integer;mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String;border,needed:Boolean)"
             ,SetMapNeeded);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure RegenerateMapNeeded()",RegenerateMapNeeded);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GenerateMapRandKey(var randkey0: Integer; var randkey1: Integer)",
             GenerateMapRandKey);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer)",
             GetMapGeneratorRandomKey);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetMapGeneratorRandomKey(const randkey0, randkey1: Integer)",
             SetMapGeneratorRandomKey);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGlobalMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer)"
             ,GetGlobalMapGeneratorRandomKey);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGlobalMapGeneratorRandomKey(const randkey0, randkey1: Integer)",
             SetGlobalMapGeneratorRandomKey);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure CloseQuery()",CloseQuery);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SwitchApplication(const app: String; const params: String)",
             SwitchApplication);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure RestartApplication",RestartApplication);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure RestartApplicationParam(const param: string)",
             RestartApplicationParam);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetCurrentMapFileName(): String",GetCurrentMapFileName);
  (**(code **)(*param_1 + 0x30))(param_1," function GetShadowEnabled(): Boolean",GetShadowEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetShadowEnabled(enabled: Boolean)",SetShadowEnabled);
  (**(code **)(*param_1 + 0x30))(param_1," function GetShadowMapSize(): Integer",GetShadowMapSize);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetShadowMapSize(size: Integer)",SetShadowMapSize);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetShadowMapScaleHeight(): Float",GetShadowMapScaleHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetShadowMapScaleHeight(val: Float)",SetShadowMapScaleHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetShadowMapAddHeight(): Float",GetShadowMapAddHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetShadowMapAddHeight(val: Float)",SetShadowMapAddHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetShadowMapLightDepth(): Float",GetShadowMapLightDepth);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetShadowMapLightDepth(val: Float)",SetShadowMapLightDepth);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GetShadowMapPolygonOffset(var scale, bias: Float)",
             GetShadowMapPolygonOffset);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetShadowMapPolygonOffset(scale, bias: Float)",
             SetShadowMapPolygonOffset);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetTimeSpeedFactor(factor: Float)",SetTimeSpeedFactor);
  (**(code **)(*param_1 + 0x30))(param_1," function GetTimeSpeedFactor(): Float",GetTimeSpeedFactor)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GetPickPosition(var x: Float; var y: Float; var z: Float)",
             GetPickPosition);
  (**(code **)(*param_1 + 0x30))
            (param_1," function IsPositionInMapWorld(x: Float; y: Float; z: Float): Boolean",
             IsPositionInMapWorld);
  (**(code **)(*param_1 + 0x30))(param_1," function GetCurrentTime(): Float",GetCurrentTime);
  (**(code **)(*param_1 + 0x30))(param_1," function GetTotalTime(): Float",GetTotalTime);
  (**(code **)(*param_1 + 0x30))(param_1," function GetGameTime(): Float",GetGameTime);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetGameTime(val: Float)",SetGameTime);
  (**(code **)(*param_1 + 0x30))(param_1," function GetRealTime(): Float",GetRealTime);
  (**(code **)(*param_1 + 0x30))(param_1," function GetSeasonType(): Integer",GetSeasonType);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetSeasonType(index: integer)",SetSeasonType);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure PlayerSwitchToByHandle(plhandle: Integer; const state: String)",
             PlayerSwitchToByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ProjectLoadLodActor(const lodactorname: String)",ProjectLoadLodActor
            );
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ProjectLoadLodActorsAndMaterials(const race, base: String)",
             ProjectLoadLodActorsAndMaterials);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ProjectLoadDecalMaterial(const libmat: String)",
             ProjectLoadDecalMaterial);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ProjectLoadPFXMaterial(const libmat: String)",ProjectLoadPFXMaterial
            );
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetCurrentScenarioName(const name: String)",SetCurrentScenarioName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetCurrentScenarioIndex(index: Integer)",SetCurrentScenarioIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure BeginPlayingCurrentScenario()",BeginPlayingCurrentScenario);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure EndPlayingCurrentScenario()",EndPlayingCurrentScenario);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure PlayCurrentScenarioImmediately()",PlayCurrentScenarioImmediately);
  (**(code **)(*param_1 + 0x30))
            (param_1," function IsPlayingCurrentScenarioImmediately(): Boolean",
             IsPlayingCurrentScenarioImmediately);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DestroyEditManagerPickedObjects()",DestroyEditManagerPickedObjects);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DestroyGameManagerPickedObjects()",DestroyGameManagerPickedObjects);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetProgressingPauseMode(value: Boolean)",SetProgressingPauseMode);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetProgressingPauseMode:Boolean",GetProgressingPauseMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SetProjectOptionAsString(const aoption: String; const avalue: String): Boolean"
             ,SetProjectOptionAsString);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SetProjectOptionAsInteger(const aoption: String; const avalue: Integer): Boolean"
             ,SetProjectOptionAsInteger);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SetProjectOptionAsBoolean(const aoption: String; const avalue: Boolean): Boolean"
             ,SetProjectOptionAsBoolean);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SetProjectOptionAsFloat(const aoption: String; const avalue: Float): Boolean"
             ,SetProjectOptionAsFloat);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetProjectOptionAsString(const aoption: String):String",
             GetProjectOptionAsString);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetProjectOptionAsInteger(const aoption: String):Integer",
             GetProjectOptionAsInteger);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetProjectOptionAsBoolean(const aoption: String):Boolean",
             GetProjectOptionAsBoolean);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetProjectOptionAsFloat(const aoption: String):Float",
             GetProjectOptionAsFloat);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure ProjectSaveOptions",ProjectSaveOptions);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure GameManagerStartBrush",GameManagerStartBrush);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGameManagerStretchTargetMode(btargetmode: Boolean)",
             SetGameManagerStretchTargetMode);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure GameManagerCancelBrush",GameManagerCancelBrush);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GameManagerIsBrushMode:Boolean",GameManagerIsBrushMode);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GameManagerIsStretchBrushMode:Boolean",GameManagerIsStretchBrushMode
            );
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GameManagerStartSelection(const smode: String)",
             GameManagerStartSelection);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GameManagerCancelSelection",GameManagerCancelSelection);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GameManagerIsSelectionMode:Boolean",GameManagerIsSelectionMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GameManagerBeginSelection",GameManagerBeginSelection);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GameManagerEndSelection",GameManagerEndSelection);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGameManagerPickingMode: String",GetGameManagerPickingMode);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGameManagerRestrictSelection(): boolean",
             GetGameManagerRestrictSelection);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGameManagerRestrictSelection(value: boolean)",
             SetGameManagerRestrictSelection);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGameManagerSelectionUseStep(): boolean",
             GetGameManagerSelectionUseStep);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGameManagerSelectionUseStep(value: boolean)",
             SetGameManagerSelectionUseStep);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetLocaleTableFileName: String",GetLocaleTableFileName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetLocaleTableFileName(const val: String)",SetLocaleTableFileName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetLocaleTableListFileName: String",GetLocaleTableListFileName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetLocaleTableListFileName(const val: String)",
             SetLocaleTableListFileName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetLocaleTableItem(const skey: String): String",GetLocaleTableItem);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetLocaleTableListItemByIndex(const ind: Integer; const skey: String): String"
             ,GetLocaleTableListItemByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetLocaleTableListItemByID(const sid, skey: String): String",
             GetLocaleTableListItemByID);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetLocaleTableListUseTags: Boolean",GetLocaleTableListUseTags);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetLocaleTableListUseTags(const val: Boolean)",
             SetLocaleTableListUseTags);
  (**(code **)(*param_1 + 0x30))
            (param_1," function CountLocaleTableList: Integer",CountLocaleTableList);
  (**(code **)(*param_1 + 0x30))
            (param_1," function AddLocaleTableList(const id, filename: String): Integer",
             AddLocaleTableList);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DeleteLocaleTableList(const ind: Integer)",DeleteLocaleTableList);
  (**(code **)(*param_1 + 0x30))
            (param_1," function IndexOfLocaleTableList(const id: String): Integer",
             IndexOfLocaleTableList);
  (**(code **)(*param_1 + 0x30))
            (param_1," function IndexOfLocaleTableListByFile(const filename: String): Integer",
             IndexOfLocaleTableListByFile);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SaveLocaleTableList(const ind: Integer; const filename: String)",
             SaveLocaleTableList);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetCurrentGameMapType: Integer",GetCurrentGameMapType);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetCurrentGameMapType(const val: Integer)",SetCurrentGameMapType);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ImportSnapShotToCurrentMap(const sfile: String)",
             ImportSnapShotToCurrentMap);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ExprotSnapShotFromCurrentMap(const sfile: String)",
             ExprotSnapShotFromCurrentMap);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetAvailableResolutionsToActiveParser(awide: Boolean; aminwidth, aminheight: Integer): Boolean"
             ,GetAvailableResolutionsToActiveParser);
  (**(code **)(*param_1 + 0x30))
            (param_1," procedure SetFullScreenMode(const amode: integer);",SetFullScreenMode);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetCurrentResolutionMode: Integer",GetCurrentResolutionMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetDisplayMode(const mode: String)",SetDisplayMode);
  (**(code **)(*param_1 + 0x30))(param_1," function GetDisplayMode: String",GetDisplayMode);
  (**(code **)(*param_1 + 0x30))(param_1," procedure CleanRecordManager",CleanRecordManager);
  (**(code **)(*param_1 + 0x30))(param_1," procedure ClearRecordManager",ClearRecordManager);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure EnvironmentLoadLensFlareFromFile(const afile: String)",
             EnvironmentLoadLensFlareFromFile);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure EnvironmentSetSkyDomeMaterial(const amatname: String)",
             EnvironmentSetSkyDomeMaterial);
  (**(code **)(*param_1 + 0x30))
            (param_1,"function  EnvironmentGetSkyDomeMaterial: String",EnvironmentGetSkyDomeMaterial
            );
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure EnvironmentSetFogDensity(avalue: Float)",EnvironmentSetFogDensity);
  (**(code **)(*param_1 + 0x30))
            (param_1,"function GetCurrentAIRegionHandle: Integer)",GetCurrentAIRegionHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetAIRegionNameByHandle(const reghnd: Integer; name: String)",
             SetAIRegionNameByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionNameByHandle(const reghnd: Integer): String",
             GetAIRegionNameByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionHandleByName(const name: String): Integer",
             GetAIRegionHandleByName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionHandleByIndex(const index: Integer): Integer",
             GetAIRegionHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionIndexByHandle(const reghnd: Integer): Integer",
             GetAIRegionIndexByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function CreateAIRegion(const name: String): Integer",CreateAIRegion);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionEnabledByHandle(const reghnd: Integer): Boolean",
             GetAIRegionEnabledByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetAIRegionEnabledByHandle(const reghnd: Integer; enabled: Boolean)"
             ,SetAIRegionEnabledByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionCountOfGroupsByHandle(const reghnd: Integer): Integer",
             GetAIRegionCountOfGroupsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetAIRegionGRHandleByGroupIndexByHandle(const reghnd: Integer; groupindex: Integer): Integer"
             ,GetAIRegionGRHandleByGroupIndexByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetAIRegionCountOfGameObjectsByHandle(const reghnd: Integer): Integer",
             GetAIRegionCountOfGameObjectsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetAIRegionGOHandleByGOIndexByHandle(const reghnd, index: Integer): Integer"
             ,GetAIRegionGOHandleByGOIndexByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function AIRegionDoScanObjectsByHandle(const reghnd: Integer): Integer",
             AIRegionDoScanObjectsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function AIRegionDoScanObjectsExtByHandle(const reghnd: Integer; const clear, notify: boolean): Integer"
             ,AIRegionDoScanObjectsExtByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure AIRegionDoUpdateObject(const reghnd, gohnd: Integer; const notify: boolean)"
             ,AIRegionDoUpdateObject);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure AIRegionDoClearObjectsByHandle(const reghnd: Integer)",
             AIRegionDoClearObjectsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionNotifyStateNameByHandle(const reghnd: Integer): String",
             GetAIRegionNotifyStateNameByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetAIRegionNotifyStateNameByHandle(const reghnd: Integer; state: String)",
             SetAIRegionNotifyStateNameByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetAIRegionExtendsByHandle(const reghnd: Integer; var minx, miny, maxx, maxy: Float)"
             ,GetAIRegionExtendsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetAIRegionExtendsByHandle(const reghnd: Integer; minx, miny, maxx, maxy: Float)"
             ,SetAIRegionExtendsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DeleteAIRegionByHandle(const reghnd: Integer)",
             DeleteAIRegionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DeleteAIRegionByIndex(const airegind: Integer)",
             DeleteAIRegionByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure AIRegionSaveToTextFile(const filename: String)",
             AIRegionSaveToTextFile);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure AIRegionLoadFromTextFile(const filename: String)",
             AIRegionLoadFromTextFile);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure AIRegionFromParserStruct(const parser: Integer)",
             AIRegionFromParserStruct);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure AIRegionToParserStruct(const parser: Integer)",
             AIRegionToParserStruct);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionStateMachineHandle(const reghnd: Integer): Integer",
             GetAIRegionStateMachineHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionStateMachineHandleByName(const regname: String): Integer"
             ,GetAIRegionStateMachineHandleByName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionScanObjectsByHandle(const reghnd: Integer): Boolean",
             GetAIRegionScanObjectsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetAIRegionScanObjectsByHandle(const reghnd: Integer; const scanobj: Boolean)"
             ,SetAIRegionScanObjectsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionOnProgressByHandle(const reghnd: Integer): String",
             GetAIRegionOnProgressByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetAIRegionOnProgressByHandle(const reghnd: Integer; const onprogress: String)"
             ,SetAIRegionOnProgressByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionIntervalByHandle(const reghnd: Integer): Integer",
             GetAIRegionIntervalByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetAIRegionIntervalByHandle(const reghnd, interval: Integer)",
             SetAIRegionIntervalByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionScanPlayerByHandle(const reghnd: Integer): Integer",
             GetAIRegionScanPlayerByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetAIRegionScanPlayerByHandle(const reghnd, plhnd: Integer)",
             SetAIRegionScanPlayerByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionScanModeByHandle(const reghnd: Integer): Integer",
             GetAIRegionScanModeByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetAIRegionScanModeByHandle(const reghnd, scanmode: Integer)",
             SetAIRegionScanModeByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionOnIncludeByHandle(const reghnd: Integer): String",
             GetAIRegionOnIncludeByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetAIRegionOnIncludeByHandle(const reghnd: Integer; const oninclude: String)"
             ,SetAIRegionOnIncludeByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionOnDecludeByHandle(const reghnd: Integer): String",
             GetAIRegionOnDecludeByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetAIRegionOnDecludeByHandle(const reghnd: Integer; const ondeclude: String)"
             ,SetAIRegionOnDecludeByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionOnNotifyByHandle(const reghnd: Integer): String",
             GetAIRegionOnNotifyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetAIRegionOnNotifyByHandle(const reghnd: Integer; const onnotify: String)",
             SetAIRegionOnNotifyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionExecuteAsFuncByHandle(const reghnd: Integer): Boolean",
             GetAIRegionExecuteAsFuncByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetAIRegionExecuteAsFuncByHandle(const reghnd: Integer; const execasfunc: Boolean)"
             ,SetAIRegionExecuteAsFuncByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionUseCollisionByHandle(const reghnd: Integer): Boolean",
             GetAIRegionUseCollisionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetAIRegionUseCollisionByHandle(const reghnd: Integer; const val: Boolean)",
             SetAIRegionUseCollisionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionUseScanPlayerByHandle(const reghnd: Integer): Boolean",
             GetAIRegionUseScanPlayerByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetAIRegionUseScanPlayerByHandle(const reghnd: Integer; const val: Boolean)"
             ,SetAIRegionUseScanPlayerByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionUseInitializedByHandle(const reghnd: Integer): Boolean",
             GetAIRegionUseInitializedByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetAIRegionUseInitializedByHandle(const reghnd: Integer; const val: Boolean)"
             ,SetAIRegionUseInitializedByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionUsePlayableObjByHandle(const reghnd: Integer): Boolean",
             GetAIRegionUsePlayableObjByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetAIRegionUsePlayableObjByHandle(const reghnd: Integer; const val: Boolean)"
             ,SetAIRegionUsePlayableObjByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAIRegionUseVisibleByHandle(const reghnd: Integer): Boolean",
             GetAIRegionUseVisibleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetAIRegionUseVisibleByHandle(const reghnd: Integer; const val: Boolean)",
             SetAIRegionUseVisibleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetTerrainBordersStep(step: Float)",SetTerrainBordersStep);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTerrainBordersStep: Float",GetTerrainBordersStep);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure TerrainBordersSmooth",TerrainBordersSmooth);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TerrainBordersNormalize",TerrainBordersNormalize);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetTerrainBordersEnabled(enabled: Boolean)",SetTerrainBordersEnabled
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTerrainBordersEnabled: Boolean",GetTerrainBordersEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetCurrentHDRIndex(hdrindex: Integer)",SetCurrentHDRIndex);
  (**(code **)(*param_1 + 0x30))(param_1," function GetCurrentHDRIndex: Integer",GetCurrentHDRIndex)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetCurrentPHDRIndex(phdrindex: Integer)",SetCurrentPHDRIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetCurrentPHDRIndex: Integer",GetCurrentPHDRIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetDateTimeManagerEnabled(enabled: Boolean)",
             SetDateTimeManagerEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetDateTimeManagerEnabled: Boolean",GetDateTimeManagerEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ImportCameras(const filename: String; clear: Boolean)",ImportCameras
            );
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ExportCameras(const filename: String)",ExportCameras);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ImportTextCameras(const filename: String; clear: Boolean)",
             ImportTextCameras);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ExportTextCameras(const filename: String)",ExportTextCameras);
  (**(code **)(*param_1 + 0x30))(param_1," function GetDOFEnable(): Boolean",GetDOFEnable);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetDOFEnable(const val: Boolean)",SetDOFEnable);
  (**(code **)(*param_1 + 0x30))(param_1," function GetSSAOEnable(): Boolean",GetSSAOEnable);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetSSAOEnable(const val: Boolean)",SetSSAOEnable);
  (**(code **)(*param_1 + 0x30))(param_1," function GetFXAAEnable(): Boolean",GetFXAAEnable);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetFXAAEnable(const val: Boolean)",SetFXAAEnable);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetTextureFilteringQuality(const val: String)",
             SetTextureFilteringQuality);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetAntiAliasing(const val: String)",SetAntiAliasing);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTextureFilteringQuality: String",GetTextureFilteringQuality);
  (**(code **)(*param_1 + 0x30))(param_1," function GetAntiAliasing: String",GetAntiAliasing);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetVSyncMode(const val: String)",SetVSyncMode);
  (**(code **)(*param_1 + 0x30))(param_1," function GetVSyncMode: String",GetVSyncMode);
  (**(code **)(*param_1 + 0x30))
            (param_1," function RayCastHeight(x, y: Float): Float",RayCastHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function RayCastTerrain(x1, y1, z1, x2, y2, z2: Float; var xres, yres, zres: Float): Boolean"
             ,RayCastTerrain);
  (**(code **)(*param_1 + 0x30))
            (param_1," function RayCastWater(x, y: Float; var h: Float): Boolean",RayCastWater);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetMapMostFrequentTile(const x, y: Integer; const rad: Float): String",
             GetMapMostFrequentTile);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetMapAverageHeight(const x, y: Integer; const rad: Float): Float",
             GetMapAverageHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetMapMinHeight(const x, y: Integer; const rad: Float): Float",
             GetMapMinHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetMapMaxHeight(const x, y: Integer; const rad: Float): Float",
             GetMapMaxHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetMapMinMaxHeight(const x, y: Integer; const rad: Float; var minh, maxh: Float)"
             ,GetMapMinMaxHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetMapAverageAngle(const x, y: Integer; const rad: Float): Float",
             GetMapAverageAngle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetMapAverageHeightInRect(const minx, miny, maxx, maxy: Float): Float",
             GetMapAverageHeightInRect);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetMapMinHeightInRect(const minx, miny, maxx, maxy: Float): Float",
             GetMapMinHeightInRect);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetMapMaxHeightInRect(const minx, miny, maxx, maxy: Float): Float",
             GetMapMaxHeightInRect);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetMapMinMaxHeightInRect(const minx, miny, maxx, maxy: Float; var minh, maxh: Float)"
             ,GetMapMinMaxHeightInRect);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetClimaticZoneIndexByParams(const tile: Integer): Integer",
             GetClimaticZoneIndexByParams);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGameObjectsInArea(const x, y: Integer; const rad: Float; playername: String)"
             ,GetGameObjectsInArea);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGameObjectsInAreaFloat(const x, y: Float; const rad: Float; playername: String)"
             ,GetGameObjectsInAreaFloat);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGameObjectsInAreaByHandle(const x, y, rad: Float; plhnd: Integer)",
             GetGameObjectsInAreaByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGameObjectsInRadius(x, y, r: Float; justcollision, justvisible: Boolean; justplayerhnd, justracetag, justsrcplayerhnd: Integer; justenemy, justfriend, justneutral, justnotenemy, justnotfriend, justnotneutral: Boolean)"
             ,GetGameObjectsInRadius);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGameObjectListByIndex(index: Integer): Integer",
             GetGameObjectListByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGameObjectListCount(): Integer",GetGameObjectListCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GetDecalsInArea(const x, y: Integer; const rad: Float)",
             GetDecalsInArea);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function IsChildInCircle(const centerx, centery, radius: Float; const playername, basename: String): Boolean"
             ,IsChildInCircle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function IsDecalInCircle(const centerx, centery, radius: Float; const materialname: String): Boolean"
             ,IsDecalInCircle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPresetByParams(const zoneindex: Integer; const minheight, maxheight, angle: Float): Integer"
             ,GetPresetByParams);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetDecalMaterialNameByHandle(const handle: Integer): String",
             GetDecalMaterialNameByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTileIndex(const i, j: Integer): Integer",GetTileIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetTileIndex(const i, j, tile: Integer)",SetTileIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTileName(const i, j: Integer): String",GetTileName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetWater(const i, j: Integer): Boolean",GetWater);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetWaterExt(const x, y: Float; var woffset: Float): Boolean",
             GetWaterExt);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetRiverMapValue(const i, j: Integer): Boolean",GetRiverMapValue);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPointDecalDistance(const dhandle: Integer; const x, y: Float): Float",
             GetPointDecalDistance);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure BreakWallByGOHandle(const gohandle: Integer)",BreakWallByGOHandle);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure PrepareSpaceChildren",PrepareSpaceChildren);
  (**(code **)(*param_1 + 0x30))(param_1," function GetWallCount: Integer",GetWallCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetWallExtentsByIndex(wallindex: Integer; var leftx, leftz, rightx, rightz: Float): Boolean"
             ,GetWallExtentsByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function IsSegmentWallsIntersect(const x0, y0, x1, y1: Float; var xres, yres: Float): Boolean"
             ,IsSegmentWallsIntersect);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GetWallNearestPoint(const posx, posy: Float; var resx, resy: Float)"
             ,GetWallNearestPoint);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetWallNearestPointAndIndex(const posx, posy: Float; var resx, resy: Float; var index: Integer)"
             ,GetWallNearestPointAndIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function IsPointInsideCastle(const posx, posy: Float): Boolean",
             IsPointInsideCastle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LoadPatterns(const binload, objload: Boolean)",LoadPatterns);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure UnloadPatterns(const binunload, objunload: Boolean)",UnloadPatterns)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MapGeneratorSmoothTiles()",MapGeneratorSmoothTiles);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StandPatternWithAngle(const plhandle: Integer; const patternname: String; const standx, standz, rotangle, minangle, maxangle: Float)"
             ,StandPatternWithAngle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure StandPattern(const plhandle: Integer; const patternname: String; const standx, standz, rotangle: Float)"
             ,StandPattern);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StandPatternAdv(const plhandle: Integer; const patternname: String; const standx, standz, rotangle: Float; makegr, movetopar: Boolean; grname, parbase: String; parind: Integer): Integer"
             ,StandPatternAdv);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function StandPatternWithAngleAdv(const plhandle: Integer; const patternname: String; const standx, standz, rotangle, minangle, maxangle: Float; makegr, movetopar: Boolean; grname, parbase: String; parind: Integer): Integer"
             ,StandPatternWithAngleAdv);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPatternMaskWidth(const patternname: String): Integer",
             GetPatternMaskWidth);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPatternMaskHeight(const patternname: String): Integer",
             GetPatternMaskHeight);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPatternMaskValue(const patternname: String; i, j: Integer): Boolean",
             GetPatternMaskValue);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPatternOffsetX(const patternname: String): Float",
             GetPatternOffsetX);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPatternOffsetZ(const patternname: String): Float",
             GetPatternOffsetZ);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPatternMaskStand(const patternname: String): Boolean",
             GetPatternMaskStand);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPatternInvMaskStand(const patternname: String): Boolean",
             GetPatternInvMaskStand);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPatternMapValue(const i, j: Integer): Boolean",GetPatternMapValue
            );
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ResetPatternMap(const val: Boolean)",ResetPatternMap);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure MapGeneratorSmoothTerrain(const x, y, passes: Integer; const radius: Float)"
             ,MapGeneratorSmoothTerrain);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure RaiseTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Float)"
             ,RaiseTerrain);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure LowerTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Float)"
             ,LowerTerrain);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure PlateauTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const reproduce: Boolean)"
             ,PlateauTerrain);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SmoothTerrain(const x, y: Integer; const round: Boolean; const mb: Integer)"
             ,SmoothTerrain);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure RandomHeightTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Float)"
             ,RandomHeightTerrain);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure PaintTerrain(const x, y: Float; const tilebrush, cliffbrush, waterbrush: Integer; const ramp: Boolean; const cliffapply, level, size: Integer; const round, reproduce: Boolean)"
             ,PaintTerrain);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetHeightData(const x, y: Integer): Float",GetHeightData);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetHeightData(const x, y: Integer; const cheightvalue: Float)",
             SetHeightData);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTerrainColorMode: Integer",GetTerrainColorMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetTerrainColorMode(const mode: Integer)",SetTerrainColorMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetTerrainColorData(const x, y: Integer; var r: Float; var g: Float; var b: Float; var a: Float)"
             ,GetTerrainColorData);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetTerrainColorData(const x, y: Integer; const r, g, b, a: Float)",
             SetTerrainColorData);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TerrainUpdate(const terrainupdate, horizontexture: Boolean)",
             TerrainUpdate);
  (**(code **)(*param_1 + 0x30))
            (param_1," function FindUniqIdByGameObject(const gohnd: Integer): Integer",
             FindUniqIdByGameObject);
  (**(code **)(*param_1 + 0x30))
            (param_1," function FindGameObjectByUniqId(const id: Integer): Integer",
             FindGameObjectByUniqId);
  (**(code **)(*param_1 + 0x30))
            (param_1," function PutDecalByName(const x, y: Float; const decalname: String): Integer"
             ,PutDecalByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DestroyDecalByHandle(const dhandle: Integer)",DestroyDecalByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetVisibilityCulling(const val: Boolean)",SetVisibilityCulling);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetVisibilityCulling: Boolean",GetVisibilityCulling);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetObjectBasedVisibilityCulling(const val: Boolean)",
             SetObjectBasedVisibilityCulling);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetObjectBasedVisibilityCulling: Boolean",
             GetObjectBasedVisibilityCulling);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetTerrainBordersVisible(const val: Boolean)",
             SetTerrainBordersVisible);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTerrainBordersVisible: Boolean",GetTerrainBordersVisible);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetTerrainVisible(const val: Boolean)",SetTerrainVisible);
  (**(code **)(*param_1 + 0x30))(param_1," function GetTerrainVisible: Boolean",GetTerrainVisible);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetTerrainRayCastPrecison(const val: Float)",
             SetTerrainRayCastPrecison);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTerrainRayCastPrecison: Float",GetTerrainRayCastPrecison);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure ViewerBufferRender",ViewerBufferRender);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure ViewerBufferInvalidate",ViewerBufferInvalidate);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure ViewerBufferUpdate",ViewerBufferUpdate);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure CadencerProgressDeltaTime",CadencerProgressDeltaTime);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure CadencerReset",CadencerReset);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure CadencerProgress",CadencerProgress);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetCadencerSleepLength: Integer",GetCadencerSleepLength);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetCadencerSleepLength(v: Integer)",SetCadencerSleepLength);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetCadencerTimeMultiplier: Float",GetCadencerTimeMultiplier);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetCadencerTimeMultiplier(v: Float)",SetCadencerTimeMultiplier);
  (**(code **)(*param_1 + 0x30))(param_1," function GetCadencerMode: Integer",GetCadencerMode);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetCadencerMode(v: Integer)",SetCadencerMode);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure CadencerRestart",CadencerRestart);
  (**(code **)(*param_1 + 0x30))(param_1," function ASAPCadencerCount: Integer",ASAPCadencerCount);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure UnlockUpdating",UnlockUpdating);
  (**(code **)(*param_1 + 0x30))(param_1," function FramesPerSecond: Float",FramesPerSecond);
  (**(code **)(*param_1 + 0x30))
            (param_1," function FramesPerSecondText(decimals: Integer): String",FramesPerSecondText)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPerformanceView(var atotal, arender, aprogress, alansend, alanrecv: Boolean)"
             ,GetPerformanceView);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPerformanceView(atotal, arender, aprogress, alansend, alanrecv: Boolean)"
             ,SetPerformanceView);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure DecalSetManagerBuildConnections(decalsetname: String; switched, modifypatternmap, updatehorizontexture: Boolean; randkey: Integer)"
             ,DecalSetManagerBuildConnections);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure DecalSetManagerBuildConnections64(decalsetname: String; switched, modifypatternmap, updatehorizontexture: Boolean; randkey0, randkey1: Integer)"
             ,DecalSetManagerBuildConnections64);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function AddNewDecalByLibName(const parenthnd: Integer; const x, z, texrollangle: Float; const libdecalname, decalname: String): Integer"
             ,AddNewDecalByLibName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetDecalDataByHandle(dechnd: Integer; var w, h, x, z, texoff0, texoff1, scale0, scale1, texscale0, texscale1, texang, eps: Float; var texrot, texscale, texoff, texoffrot: Boolean; var libmat, decname: String)"
             ,GetDecalDataByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetDecalDataByHandle(dechnd: Integer; w, h, x, z, texoff0, texoff1, scale0, scale1, texscale0, texscale1, texang, eps: Float; texrot, texscale, texoff, texoffrot: Boolean; libmat, decname: String)"
             ,SetDecalDataByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetDecalNameByHandle(dechnd: Integer): String",GetDecalNameByHandle)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetDecalNameByHandle(dechnd: Integer; decname: String)",
             SetDecalNameByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GetDecalPositionByHandle(dechnd: Integer; var x, z: Float)",
             GetDecalPositionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetDecalPositionByHandle(dechnd: Integer; x, z: Float)",
             SetDecalPositionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetDecalTexRollAngleByHandle(dechnd: Integer): Float",
             GetDecalTexRollAngleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetDecalTexRollAngleByHandle(dechnd: Integer; texrollangle: Float)",
             SetDecalTexRollAngleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetDecalTexFlipVerticalByHandle(dechnd: Integer): Boolean",
             GetDecalTexFlipVerticalByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetDecalTexFlipVerticalByHandle(dechnd: Integer; texflipvertical: Boolean)",
             SetDecalTexFlipVerticalByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetDecalParentHndByHandle(dechnd: Integer): Integer",
             GetDecalParentHndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetDecalParentHndByHandle(dechnd, parenthnd: Integer)",
             SetDecalParentHndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DoDecalPositionChangedByHandle(dechnd: Integer)",
             DoDecalPositionChangedByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DoDecalSeasonChangedByHandle(dechnd: Integer)",
             DoDecalSeasonChangedByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function DecalManagerGetDecalIndexByHandle(dechnd: Integer): Integer",
             DecalManagerGetDecalIndexByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function DecalManagerGetDecalHandleByName(decname: String): Integer",
             DecalManagerGetDecalHandleByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function DecalManagerGetDecalHandleByNameExt(decname, libmatname: String): Integer",
             DecalManagerGetDecalHandleByNameExt);
  (**(code **)(*param_1 + 0x30))
            (param_1," function DecalManagerGetDecalHandleByIndex(decindex: Integer): Integer",
             DecalManagerGetDecalHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function DecalManagerGetDecalCount: Integer",DecalManagerGetDecalCount);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure DecalManagerClear",DecalManagerClear);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure AddObjectToDestroyList(handle: Integer)",AddObjectToDestroyList);
  (**(code **)(*param_1 + 0x30))(param_1," function IsEditor: Boolean",IsEditor);
  (**(code **)(*param_1 + 0x30))(param_1," function IsEngine: Boolean",IsEngine);
  (**(code **)(*param_1 + 0x30))(param_1," function IsEditorAIX: Boolean",IsEditorAIX);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ApplicationInvalidate(const framespersecond: Float): Boolean",
             ApplicationInvalidate);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ApplicationProcessMessages",ApplicationProcessMessages);
  (**(code **)(*param_1 + 0x30))(param_1," function FrameCount: Integer",FrameCount);
  (**(code **)(*param_1 + 0x30))(param_1," function LastFrameTime: Float",LastFrameTime);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ResetPerformanceMonitor",ResetPerformanceMonitor);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAppSaveDirectoryPath: String",GetAppSaveDirectoryPath);
  (**(code **)(*param_1 + 0x30))(param_1," function GetFogEnable: Boolean",GetFogEnable);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetFogEnable(const val: Boolean)",SetFogEnable);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ResourceLODActorLibraryFullRequestPools",
             ResourceLODActorLibraryFullRequestPools);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ResourceLODActorLibraryFullReload",ResourceLODActorLibraryFullReload
            );
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ResourceLODActorLibraryDestroyImposterHandles",
             ResourceLODActorLibraryDestroyImposterHandles);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetResourceLODActorLibraryCount: Integer",
             GetResourceLODActorLibraryCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetResourceLODActorLibraryLibActorNameByIndex(index: integer): String",
             GetResourceLODActorLibraryLibActorNameByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetResourceLODActorLibraryLibActorHandleByIndex(index: integer): Integer",
             GetResourceLODActorLibraryLibActorHandleByIndex);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure ResourceTexturesReload",ResourceTexturesReload);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetResourceTexturesLODBias(matname, matlib: String; gohnd: Integer; var enabled: Boolean; var min, max: Float; var baselevel, maxlevel: Integer)"
             ,GetResourceTexturesLODBias);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetResourceTexturesLODBias(matname, matlib: String; gohnd: Integer; enabled: Boolean; min, max: Float; baselevel, maxlevel: Integer)"
             ,SetResourceTexturesLODBias);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetOGLTextureLODBias: Float",GetOGLTextureLODBias);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetOGLTextureLODBias(bias: Float)",SetOGLTextureLODBias);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetLibActorHandleByLibActorName(libactorname: String): Integer",
             GetLibActorHandleByLibActorName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LibActorReloadByHandle(libactorhandle: Integer)",
             LibActorReloadByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LibActorRequestPoolsByHandle(libactorhandle: Integer)",
             LibActorRequestPoolsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LibActorLoadByHandle(libactorhandle: Integer; filename: String)",
             LibActorLoadByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LibActorSaveByHandle(libactorhandle: Integer; filename: String)",
             LibActorSaveByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LibActorGetMeshPoolDistIMByHandle(libactorhandle: Integer)",
             LibActorGetMeshPoolDistIMByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LibActorPrepareDistanceMaxByHandle(libactorhandle: Integer)",
             LibActorPrepareDistanceMaxByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LibActorDestroyImposterHandlesByHandle(libactorhandle: Integer)",
             LibActorDestroyImposterHandlesByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure LibActorShaderLODListCalcMinMaxByHandle(libactorhandle: Integer; var min, max, minim, maxim: Float)"
             ,LibActorShaderLODListCalcMinMaxByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetLibActorDistanceMaxByHandle(libactorhandle: Integer): Float",
             GetLibActorDistanceMaxByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetLibActorDistanceMaxByHandle(libactorhandle: Integer; distmax: Float)",
             SetLibActorDistanceMaxByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetLibActorMeshPoolDataByHandle(libactorhandle: Integer; var pooled: Boolean; var childpooled: Integer; var poolmindist: Float; var poolmaxdist: Float; var childpoolmaxdist: Float)"
             ,GetLibActorMeshPoolDataByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetLibActorMeshPoolDataByHandle(libactorhandle: Integer; pooled: Boolean; childpooled: Integer; poolmindist, poolmaxdist, childpoolmaxdist: Float)"
             ,SetLibActorMeshPoolDataByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetLibActorShaderLODListDataByHandle(libactorhandle: Integer; var enabled: Boolean; var childpooled: Integer; var childpoolmax: Float)"
             ,GetLibActorShaderLODListDataByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetLibActorShaderLODListDataByHandle(libactorhandle: Integer; enabled: Boolean; childpooled: Integer; childpoolmax: Float)"
             ,SetLibActorShaderLODListDataByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LibActorShaderLODListClearByHandle(libactorhandle: Integer)",
             LibActorShaderLODListClearByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function LibActorShaderLODListAddByHandle(libactorhandle: Integer): Integer",
             LibActorShaderLODListAddByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetLibActorShaderLODListCountByHandle(libactorhandle: Integer): Integer",
             GetLibActorShaderLODListCountByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetLibActorShaderLODDataByHandleByIndex(libactorhnd, shaderlodlistind: Integer; var shaderid, shaderidnobones, shaderidim: Integer; var matdisableinimmode, norenderinimmode: Boolean; var mindist, maxdist, mindistim, maxdistim: Float)"
             ,GetLibActorShaderLODDataByHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetLibActorShaderLODDataByHandleByIndex(libactorhnd, shaderlodlistind: Integer; var shaderid, shaderidnobones, shaderidim: Integer; var matdisableinimmode, norenderinimmode: Boolean; var mindist, maxdist, mindistim, maxdistim: Float)"
             ,SetLibActorShaderLODDataByHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LibActorDynamicUniformsClearByHandle(libactorhandle: Integer)",
             LibActorDynamicUniformsClearByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LibActorDynamicUniformsAddByHandle(libactorhandle: Integer): Integer",
             LibActorDynamicUniformsAddByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetLibActorDynamicUniformsCountByHandle(libactorhandle: Integer): Integer",
             GetLibActorDynamicUniformsCountByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetLibActorDynamicUniformsDataByHandleByIndex(libactorhandle, dynuniind: Integer; var ui: Integer; var uv0x, uv0y, uv0z, uv0w, uv1x, uv1y, uv1z, uv1w, uv2x, uv2y, uv2z, uv2w, uv3x, uv3y, uv3z, uv3w: Float)"
             ,GetLibActorDynamicUniformsDataByHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetLibActorDynamicUniformsDataByHandleByIndex(libactorhandle, dynuniind: Integer; ui: Integer; uv0x, uv0y, uv0z, uv0w, uv1x, uv1y, uv1z, uv1w, uv2x, uv2y, uv2z, uv2w, uv3x, uv3y, uv3z, uv3w: Float)"
             ,SetLibActorDynamicUniformsDataByHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetLibActorLODActorCollectionCountByHandle(libactorhandle: Integer): Integer"
             ,GetLibActorLODActorCollectionCountByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetLibActorLODActorCollectionImpostoredByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Boolean"
             ,GetLibActorLODActorCollectionImpostoredByHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetLibActorLODActorCollectionImpostoredByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer; impostored: Boolean)"
             ,SetLibActorLODActorCollectionImpostoredByHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetLibActorImpDataByHndByInd(hnd,ind: Integer; var fr,smpsz,light,ref,comp,magf,minf: Integer; var imblend,imalpha,impers,imrot: Boolean; var smpratbias,smpalpscale, bckr,bckg,bckb,bcka, boffx,boffy,boffz, alptresh, mindist: Float)"
             ,GetLibActorImpDataByHndByInd);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetLibActorImpDataByHndByInd(hnd,ind: Integer; fr,smpsz,light,ref,comp,magf,minf: Integer; imblend,imalpha,impers,imrot: Boolean; smpratbias,smpalpscale, bckr,bckg,bckb,bcka, boffx,boffy,boffz, alptresh, mindist: Float)"
             ,SetLibActorImpDataByHndByInd);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetLibActorImpCoronasAddByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Integer"
             ,GetLibActorImpCoronasAddByHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetLibActorImpCoronasCountByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Integer"
             ,GetLibActorImpCoronasCountByHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetLibActorImpCoronasDataByHandleByIndex(libactorhandle, lodactorcollectionindex, coronasindex: Integer; var elevation: Float; var samples: Integer)"
             ,GetLibActorImpCoronasDataByHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetLibActorImpCoronasDataByHandleByIndex(libactorhandle, lodactorcollectionindex, coronasindex: Integer; elevation: Float; samples: Integer)"
             ,SetLibActorImpCoronasDataByHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetLibActorLODActorCollectionImposterTextureFillRatioByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Float"
             ,GetLibActorLODActorCollectionImposterTextureFillRatioByHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetLibActorLODActorCollectionImposterTextureSizeByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer; var x: Integer; var y: Integer)"
             ,GetLibActorLODActorCollectionImposterTextureSizeByHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetLibActorLODActorCollectionImposterSamplesPerAxisByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer; var x: Integer; var y: Integer)"
             ,GetLibActorLODActorCollectionImposterSamplesPerAxisByHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetLibActorLODActorCollectionCountLODByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Integer"
             ,GetLibActorLODActorCollectionCountLODByHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetLibActorLODActorCollectionDistanceMinByHandleByIndex(libactorhandle, lodactorcollectionindex, lodindex: Integer): Float"
             ,GetLibActorLODActorCollectionDistanceMinByHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetLibActorLODActorCollectionDistanceMaxByHandleByIndex(libactorhandle, lodactorcollectionindex, lodindex: Integer): Float"
             ,GetLibActorLODActorCollectionDistanceMaxByHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetLibActorLODActorCollectionDistanceMinMaxByHandleByIndex(libactorhandle, lodactorcollectionindex, lodindex: Integer; min, max: Float)"
             ,SetLibActorLODActorCollectionDistanceMinMaxByHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetDecalVisibleByHandle(dechnd: Integer): Boolean",
             GetDecalVisibleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetDecalVisibleByHandle(dechnd: Integer; visible: Boolean)",
             SetDecalVisibleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function DecalManagerGetDecalMaxDist: Float",DecalManagerGetDecalMaxDist);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DecalManagerSetDecalMaxDist(maxdist: Float)",
             DecalManagerSetDecalMaxDist);
  (**(code **)(*param_1 + 0x30))(param_1," function GetUseZLib: Boolean",GetUseZLib);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetUseZLib(val: Boolean)",SetUseZLib);
  (**(code **)(*param_1 + 0x30))(param_1," function GetFormatMap: Integer",GetFormatMap);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetFormatMap(val: Integer)",SetFormatMap);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure TopologyCreate",TopologyCreate);
  (**(code **)(*param_1 + 0x30))(param_1," function IsTopologyExist: Boolean",IsTopologyExist);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologyAddPathGameObjectByHandle(gohandle: Integer)",
             TopologyAddPathGameObjectByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologyClearPathGameObjects",TopologyClearPathGameObjects);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologyAddPathGroupByHandle(grhandle: Integer)",
             TopologyAddPathGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologyClearPathGroups",TopologyClearPathGroups);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure TopologyGetPath",TopologyGetPath);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologyGetPathExt(quadtree, prior: Integer; tpo: String)",
             TopologyGetPathExt);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure TopologyBuild",TopologyBuild);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologyRecalcAllQuadTrees",TopologyRecalcAllQuadTrees);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologyUpdate(minx, miny, maxx, maxy: Float)",TopologyUpdate);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetZoneSize: Integer",TopologyGetZoneSize);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologySetZoneSize(val: Integer)",TopologySetZoneSize);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetMaxZoneSize: Integer",TopologyGetMaxZoneSize);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologySetMaxZoneSize(val: Integer)",TopologySetMaxZoneSize);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetTopologyQuadTree: Integer",TopologyGetTopologyQuadTree);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologySetTopologyQuadTree(val: Integer)",
             TopologySetTopologyQuadTree);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetPathQuadTree: Integer",TopologyGetPathQuadTree);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologySetPathQuadTree(val: Integer)",TopologySetPathQuadTree);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetTopologyPriority: Integer",TopologyGetTopologyPriority);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologySetTopologyPriority(val: Integer)",
             TopologySetTopologyPriority);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetPathPriority: Integer",TopologyGetPathPriority);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologySetPathPriority(val: Integer)",TopologySetPathPriority);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetPosSearchRadius: Integer",TopologyGetPosSearchRadius);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologySetPosSearchRadius(val: Integer)",TopologySetPosSearchRadius
            );
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologyGetBypassMap(i, j: Integer; var index, val: Integer)",
             TopologyGetBypassMap);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function TopologyGetPathDistance(stx, sty, endx, endy: Float; birregular: Boolean): Float"
             ,TopologyGetPathDistance);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetBufferSize: Integer",TopologyGetBufferSize);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologySetBufferSize(val: Integer)",TopologySetBufferSize);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetConnectionRadius: Integer",TopologyGetConnectionRadius);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologySetConnectionRadius(val: Integer)",
             TopologySetConnectionRadius);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetZoneIndex(x, y: Float): Integer",TopologyGetZoneIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetZoneIndexByArrayIndices(i, j: Integer): Integer",
             TopologyGetZoneIndexByArrayIndices);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetZonesCount: Integer",TopologyGetZonesCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologyGetZoneCenterByIndex(ind: Integer; var x, y: Float)",
             TopologyGetZoneCenterByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetZoneTrackPointsCountByIndex(ind: Integer): Integer",
             TopologyGetZoneTrackPointsCountByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure TopologyGetZoneTrackPointCoordsByIndex(tzind, tpind: Integer; var x, y: Float)"
             ,TopologyGetZoneTrackPointCoordsByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetZoneWeightByIndex(ind: Integer): Float",
             TopologyGetZoneWeightByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologySetZoneWeightByIndex(ind: Integer; val: Float)",
             TopologySetZoneWeightByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetZoneBufferByIndex(ind: Integer): Pointer",
             TopologyGetZoneBufferByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetZoneConnectionsCountByIndex(zone: Integer): Integer",
             TopologyGetZoneConnectionsCountByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetZoneConnectionByIndex(zone, ind: Integer): Integer",
             TopologyGetZoneConnectionByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetZoneConnectionDistByIndex(zone, ind: Integer): Integer",
             TopologyGetZoneConnectionDistByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetZoneNeighboursCountByIndex(zone: Integer): Integer",
             TopologyGetZoneNeighboursCountByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetZoneNeighbourByIndex(zone, ind: Integer): Integer",
             TopologyGetZoneNeighbourByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetZoneNeedPathByIndex(zone: Integer): Boolean",
             TopologyGetZoneNeedPathByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologySetZoneNeedPathByIndex(zone: Integer; needpath: Boolean)",
             TopologySetZoneNeedPathByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure TopologyGetZoneExtents(zone: Integer; var imin, jmin, imax, jmax: Integer)",
             TopologyGetZoneExtents);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetZoneCheckedByIndex(ind: Integer): Boolean",
             TopologyGetZoneCheckedByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologySetZoneCheckedByIndex(ind: Integer; val: Boolean)",
             TopologySetZoneCheckedByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetZoneRegionByIndex(ind: Integer): Integer",
             TopologyGetZoneRegionByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologySetZoneRegionByIndex(ind: Integer; val: Integer)",
             TopologySetZoneRegionByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function TopologyGetPositionInRegion(x, y : Float; region, rad : Integer; var resX, resY : Float) : Boolean"
             ,TopologyGetPositionInRegion);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetDistValue(x, y: Float): Integer",TopologyGetDistValue);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetZonesPath(stind, endind: Integer): Boolean",
             TopologyGetZonesPath);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologyGetPathToZone(zone: Integer)",TopologyGetPathToZone);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetZonesWeightPath(stind, endind: Integer): Boolean",
             TopologyGetZonesWeightPath);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function TopologyGetWeightPathFromZone(zone: Integer; onlyNearest: Boolean): Integer"
             ,TopologyGetWeightPathFromZone);
  (**(code **)(*param_1 + 0x30))
            (param_1," function TopologyGetZonesGraphDist(stind, endind, maxdist: Integer): Integer"
             ,TopologyGetZonesGraphDist);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologyGetPathAroundCollision(xStart, yStart, xEnd, yEnd: Float)",
             TopologyGetPathAroundCollision);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologySaveToFile(const filename: String)",TopologySaveToFile);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure TopologyLoadFromFile(const filename: String)",TopologyLoadFromFile);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure WorldAddQuadTree(prior : Integer; testoption : String)",
             WorldAddQuadTree);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetCountEditManagerPickedObjects(): Integer",
             GetCountEditManagerPickedObjects);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetHandleEditManagerPickedObjects(const index: Integer): Integer",
             GetHandleEditManagerPickedObjects);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetCountGameManagerPickedObjects(): Integer",
             GetCountGameManagerPickedObjects);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetHandleGameManagerPickedObjects(const index: Integer): Integer",
             GetHandleGameManagerPickedObjects);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGameManagerSelectionSettings(const pickgroups, pickgamemanagerplayer, pickplayableObject, pickfrustum: Boolean)"
             ,SetGameManagerSelectionSettings);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGameManagerSelectionSettings(var pickgroups, pickgamemanagerplayer, pickplayableObject, pickfrustum: Boolean)"
             ,GetGameManagerSelectionSettings);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGameManagerSelectionRebuildGUICommands(const rebuild: Boolean)",
             SetGameManagerSelectionRebuildGUICommands);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGameManagerSelectionRebuildGUICommands(): Boolean",
             GetGameManagerSelectionRebuildGUICommands);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DoGameManagerSelectionRebuildGUI()",DoGameManagerSelectionRebuildGUI
            );
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function TraceLineQuadTree(stx, stz, endx, endz: Float; prior, quadtree: Integer): Boolean"
             ,TraceLineQuadTree);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function TraceLineQuadTreeExt(stx, stz, endx, endz: Float; prior, quadtree: Integer; var resnearx, resnearz, resfarx, resfarz: Float): Boolean"
             ,TraceLineQuadTreeExt);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPatternPlayerName: String",GetPatternPlayerName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPatternPlayerName(name: String)",SetPatternPlayerName);
  (**(code **)(*param_1 + 0x30))(param_1," function GetFOWEnable: Boolean",GetFOWEnable);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetFOWEnable(val: Boolean)",SetFOWEnable);
  (**(code **)(*param_1 + 0x30))(param_1," function GetFOWElevation: Float",GetFOWElevation);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetFOWElevation(val: Float)",SetFOWElevation);
  (**(code **)(*param_1 + 0x30))(param_1," function GetFOWLerpFactor: Float",GetFOWLerpFactor);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetFOWLerpFactor(val: Float)",SetFOWLerpFactor);
  (**(code **)(*param_1 + 0x30))(param_1," function GetFOWTextured: Boolean",GetFOWTextured);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetFOWTextured(val: Boolean)",SetFOWTextured);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure AddFOWPlayers(hnd: Integer)",AddFOWPlayers);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure ClearFOWPlayers",ClearFOWPlayers);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure AddFOWObjects(hnd: Integer)",AddFOWObjects);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure DelFOWObjects(hnd: Integer)",DelFOWObjects);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure ClearFOWObjects",ClearFOWObjects);
  (**(code **)(*param_1 + 0x30))(param_1," function GetFOWDovFunc: String",GetFOWDovFunc);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetFOWDovFunc(val: String)",SetFOWDovFunc);
  (**(code **)(*param_1 + 0x30))(param_1," function GetFOWDefDov: Integer",GetFOWDefDov);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetFOWDefDov(val: Integer)",SetFOWDefDov);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure GetFOWColor(var r, g, b, a: Float)",GetFOWColor)
  ;
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetFOWColor(r, g, b, a: Float)",SetFOWColor);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetFOWLOSData(x, z: Float): Integer",GetFOWLOSData);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetFOWFillMaxNum(val: Integer)",SetFOWFillMaxNum);
  (**(code **)(*param_1 + 0x30))(param_1," function GetFOWFillMaxNum: Integer",GetFOWFillMaxNum);
  (**(code **)(*param_1 + 0x30))(param_1," function GetFOWDateTime: Boolean",GetFOWDateTime);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetFOWDateTime(val: Boolean)",SetFOWDateTime);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure FOWBuildFull",FOWBuildFull);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetFOWSmooth(var pcfsmooth: boolean; var pcffactor: float; var aasmooth: boolean; var aafactor: float)"
             ,GetFOWSmooth);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetFOWSmooth(pcfsmooth: boolean; pcffactor: float; aasmooth: boolean; aafactor: float)"
             ,SetFOWSmooth);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetResourceExtDDSBuffEnable: Boolean",GetResourceExtDDSBuffEnable);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetResourceExtDDSBuffEnable(const val: Boolean)",
             SetResourceExtDDSBuffEnable);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetResourceExtOSMFileEnable: Boolean",GetResourceExtOSMFileEnable);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetResourceExtOSMFileEnable(const val: Boolean)",
             SetResourceExtOSMFileEnable);
  (**(code **)(*param_1 + 0x30))(param_1," function GetAppParamExist: Boolean",GetAppParamExist);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAppParamCom(cmd: String; first: Integer): Integer",GetAppParamCom
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAppParamVal(ind: Integer; offset: Integer): String",
             GetAppParamVal);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAppParamDef(cmd, def: String): String",GetAppParamDef);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetClipCursor(const val: boolean)",SetClipCursor);
  (**(code **)(*param_1 + 0x30))(param_1," function GetClipCursor: boolean",GetClipCursor);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure OpenURL(const url: string)",OpenURL);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetUseProgressPlayersThread(const val: boolean)",
             SetUseProgressPlayersThread);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetUseProgressPlayersThread: boolean",GetUseProgressPlayersThread);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetUseProgressControlThread(const val: boolean)",
             SetUseProgressControlThread);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetUseProgressControlThread: boolean",GetUseProgressControlThread);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetUseMultithreadedMode(const val: boolean)",SetUseMultithreadedMode
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetUseMultithreadedMode: boolean",GetUseMultithreadedMode);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPerfTotal(index: integer): Float",GetPerfTotal);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPerfRender(index: integer): Float",GetPerfRender);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPerfProgress(index: integer): Float",GetPerfProgress);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPerfLanSend(index: integer): Float",GetPerfLanSend);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPerfLanRecv(index: integer): Float",GetPerfLanRecv);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ModLibraryGetParser(const parser: integer; full: boolean)",
             ModLibraryGetParser);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ModLibraryGetIniFile: string",ModLibraryGetIniFile);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ModLibraryGetRootDir: string",ModLibraryGetRootDir);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ModLibraryGetDatFile: string",ModLibraryGetDatFile);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ModLibraryGetCountOfFiles: integer",ModLibraryGetCountOfFiles);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ModLibraryGetFileExists(const f: string): boolean",
             ModLibraryGetFileExists);
  (**(code **)(*param_1 + 0x30))(param_1," function ModLibraryGetCount: integer",ModLibraryGetCount)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure ModLibraryGetData(libind: integer; var tag, dir, last, tit, ownid, desc, tags, url, note: string; var numf, vis: integer; var dis, acc, ban, root: boolean)"
             ,ModLibraryGetData);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ModLibGetFileExist(libind: integer; const f: string): boolean",
             ModLibGetFileExist);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DlcLibraryGetParser(const parser: integer; full: boolean)",
             DlcLibraryGetParser);
  (**(code **)(*param_1 + 0x30))
            (param_1," function DlcLibraryGetIniFile: string",DlcLibraryGetIniFile);
  (**(code **)(*param_1 + 0x30))
            (param_1," function DlcLibraryGetRootDir: string",DlcLibraryGetRootDir);
  (**(code **)(*param_1 + 0x30))
            (param_1," function DlcLibraryGetDatFile: string",DlcLibraryGetDatFile);
  (**(code **)(*param_1 + 0x30))
            (param_1," function DlcLibraryGetCountOfFiles: integer",DlcLibraryGetCountOfFiles);
  (**(code **)(*param_1 + 0x30))
            (param_1," function DlcLibraryGetFileExists(const f: string): boolean",
             DlcLibraryGetFileExists);
  (**(code **)(*param_1 + 0x30))(param_1," function DlcLibraryGetCount: integer",DlcLibraryGetCount)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure DlcLibraryGetData(libind: integer; var tag, dir, last, tit, ownid, desc, tags, url, note: string; var numf, vis: integer; var dis, acc, ban, root: boolean)"
             ,DlcLibraryGetData);
  (**(code **)(*param_1 + 0x30))
            (param_1," function DlcLibGetFileExist(libind: integer; const f: string): boolean",
             DlcLibGetFileExist);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure ReloadProjectNeeded()",ReloadProjectNeeded);
  return 1;
}


