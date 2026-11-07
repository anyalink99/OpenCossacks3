unit ScriptMapPlayers;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ValueViews,ValueNative;
var NativeSlot_007AF5E8:Pointer=Pointer($53590002);
var NativeSlot_00904900:Pointer=Pointer($53590019);
var NativeSlot_008625E4:Pointer=Pointer($5359001A);
var NativeSlot_008FC5EC:Pointer=Pointer($5359001B);
var NativeSlot_008FC9D8:Pointer=Pointer($5359001C);
var NativeSlot_008FCCE8:Pointer=Pointer($5359001D);
var NativeSlot_008FC160:Pointer=Pointer($5359001E);
function GetMapValue(const key:AnsiString):AnsiString;stdcall;
procedure SetMapFloatValue(const key:AnsiString;value:Single);stdcall;
function GetMapValueInd(index:Integer):AnsiString;stdcall;
procedure SetMapFloatValueInd(index:Integer;value:Single);stdcall;
procedure MapExecuteState(const state:AnsiString);stdcall;
procedure MapSetCustomMaskSize(w:Integer;h:Integer);stdcall;
procedure MapStateAdd(const state:AnsiString);stdcall;
function AddTrackNode(const group:AnsiString;x:Single;y:Single;z:Single;alayer:Integer):Integer;stdcall;
function AddTrackNodeCheckPos(const group:AnsiString;x:Single;y:Single;z:Single;alayer:Integer;checkpos:Boolean):Integer;stdcall;
procedure ConnectTrackNodesByHandle(tnhandle1:Integer;tnhandle2:Integer);stdcall;
procedure OneSideConnectTrackNodesByHandle(tnhandle1:Integer;tnhandle2:Integer);stdcall;
procedure BreakConnectionsByTrackNodes(dist:Single);stdcall;
function GetTrackNodePathByHandle(tnhandle1:Integer;tnhandle2:Integer):Boolean;stdcall;
procedure SetTrackNodePositionByHandle(tnhandle:Integer;x:Single;y:Single;z:Single);stdcall;
function TrackNodePathExistByHandle(tnhandle1:Integer;tnhandle2:Integer):Boolean;stdcall;
procedure SetTrackNodeBoundingPositionByHandle(tnhandle:Integer;posx:Single;posy:Single;posz:Single);stdcall;
procedure SetTrackNodeBoundingDirectionByHandle(tnhandle:Integer;dirx:Single;diry:Single;dirz:Single);stdcall;
function GetNearestTrackNodeHandle(x:Single;y:Single;layer:Integer):Integer;stdcall;
function GetTrackNodeIndexByHandle(tnhandle:Integer):Integer;stdcall;
function GetTrackNodeIndexByName(const name:AnsiString):Integer;stdcall;
function MapGetTileBlockByTileIndex(index:Integer):AnsiString;stdcall;
procedure NewMap(awidth:Integer;aheight:Integer;atilebrush:Integer);stdcall;
function GetPlayerEnabled(const playername:AnsiString):Boolean;stdcall;
procedure SetPlayerEnabled(const playername:AnsiString;enabled:Boolean);stdcall;
function GetPlayerStatic(const playername:AnsiString):Boolean;stdcall;
procedure SetPlayerStatic(const playername:AnsiString;Static:Boolean);stdcall;
function GetPlayerValueByHandle(plhandle:Integer;const key:AnsiString):AnsiString;stdcall;
function GetPlayerControlMode(const playername:AnsiString):AnsiString;stdcall;
procedure SetPlayerControlMode(const playername:AnsiString;const controlmode:AnsiString);stdcall;
function GetPlayerControlModeByHandle(plhandle:Integer):AnsiString;stdcall;
function GetPlayerCountOfGameObjects(const playername:AnsiString):Integer;stdcall;
function CreatePlayerGameObject(const playername:AnsiString;const racename:AnsiString;const basename:AnsiString;positionx:Single;positiony:Single;positionz:Single):AnsiString;stdcall;
function GetPlayerNameByIndex(playerindex:Integer):AnsiString;stdcall;
procedure SetPlayerNameByIndex(playerindex:Integer;const newplayername:AnsiString);stdcall;
function GetPlayerControlModeByIndex(playerindex:Integer):AnsiString;stdcall;
function GetPlayerIndexInterfaceIO():Integer;stdcall;
function CreatePlayer(const playername:AnsiString;const racename:AnsiString;const controlmode:AnsiString):Integer;stdcall;
function CreatePlayerFirst(const playername:AnsiString;const racename:AnsiString;const controlmode:AnsiString):Integer;stdcall;
function CreatePlayerInsert(const playername:AnsiString;const racename:AnsiString;const controlmode:AnsiString;index:Integer):Integer;stdcall;
function GetIsEnemyPlayers(const playername1:AnsiString;const playername2:AnsiString):Boolean;stdcall;
function GetIsFriendPlayers(const playername1:AnsiString;const playername2:AnsiString):Boolean;stdcall;
function GetIsFriendPlayersByHandle(playerhandle1:Integer;playerhandle2:Integer):Boolean;stdcall;
function GetIsEnemyPlayersByHandle(playerhandle1:Integer;playerhandle2:Integer):Boolean;stdcall;
function GetEnemyPlayerNameByIndex(const playername:AnsiString;index:Integer):AnsiString;stdcall;
function GetEnemyPlayerHandleByIndex(playerhandle:Integer;index:Integer):Integer;stdcall;
function GetFriendPlayerHandleByIndex(playerhandle:Integer;index:Integer):Integer;stdcall;
procedure AddPlayerStretchBrushGroupHandle(grhandle:Integer);stdcall;
procedure SetPlayerStretchBrushGroupHandle(grhandle:Integer);stdcall;
function GetPlayerStretchBrushGroupHandleByIndex(plhandle:Integer;index:Integer):Integer;stdcall;
function GetPlayerStretchBrushGroupCols(grhandle:Integer):Integer;stdcall;
function GetPlayerStretchBrushGroupRows(grhandle:Integer):Integer;stdcall;
function ProcessPlayerSLogicFrmAntiCover(plhandle:Integer):Boolean;stdcall;
procedure SetPlayersStretchBrushesMinDistance(mindistance:Single);stdcall;
function GetPlayerCubeRandomValue(playerhandle:Integer):Single;stdcall;
function GetPlayerNameByHandle(plhandle:Integer):AnsiString;stdcall;
function GetPlayerIndexByHandle(plhandle:Integer):Integer;stdcall;
function GetPlayerArmiesCountByHandle(plhandle:Integer;enemyarmies:Boolean):Integer;stdcall;
procedure PlayerRemoveGroupFromArmyByHandle(plhandle:Integer;armyindex:Integer;groupindex:Integer;enemyarmy:Boolean);stdcall;
function GetPlayerArmyDirectPathToArmy(plhandle:Integer;armyindex:Integer;toplhandle:Integer;toarmyindex:Integer):Boolean;stdcall;
function GetPlayerGrHandle(const playername:AnsiString;const groupname:AnsiString):Integer;stdcall;
function GetPlayerGrHandleByHandle(playerhandle:Integer;const groupname:AnsiString):Integer;stdcall;
function GetPlayerArmiesCalcNeededByHandle(plhandle:Integer;enemyarmies:Boolean):Boolean;stdcall;
function GetPlayerArmyDistToEnemyArmyByHandle(plhandle:Integer;armyindex:Integer;enemyarmyindex:Integer):Single;stdcall;
procedure AddPlayerEnemyPlayerByHandle(plhandle:Integer;enemyplhandle:Integer);stdcall;
procedure AddPlayerFriendPlayerByHandle(plhandle:Integer;friendplhandle:Integer);stdcall;
procedure DeletePlayerEnemyPlayerByHandle(plhandle:Integer;enemyplhandle:Integer);stdcall;
procedure DeletePlayerFriendPlayerByHandle(plhandle:Integer;friendplhandle:Integer);stdcall;
procedure SetPlayerRaceNameByHandle(plhnd:Integer;const racename:AnsiString);stdcall;
procedure SetPlayerRaceTagByHandle(plhnd:Integer;racetag:Integer);stdcall;
procedure SetPlayerRaceIndexByHandle(plhnd:Integer;raceindex:Integer);stdcall;
procedure SetPlayersSLogicFrmPoint(mindistance:Single;maxdistance:Single;maxangle:Single);stdcall;
procedure GetPlayersSLogicFrmPoint(var mindistance:Single;var maxdistance:Single;var maxangle:Single);stdcall;
procedure SetAllFormationLogicsMaxWidth(cmaxwidth:Single);stdcall;
procedure SetPlayerStretchLogicLinesGO(plhandle:Integer;gohandle:Integer);stdcall;
function SLogicGetTrackPointsCount():Integer;stdcall;
function GetPlayerCountOfGroupsByHandle(plhandle:Integer):Integer;stdcall;
procedure FastClearPlayers(pathdatathreadsafeclean:Boolean);stdcall;
function IsExistsGameObjectProperty(const racename:AnsiString;const basename:AnsiString):Boolean;stdcall;
procedure SetPlayerGlobalBeforeSaveStateName(plhnd:Integer;state:AnsiString);stdcall;
procedure SetPlayerGlobalAfterLoadStateName(plhnd:Integer;state:AnsiString);stdcall;
procedure SetPlayerGroupsBeforeSaveStateName(plhnd:Integer;state:AnsiString);stdcall;
procedure SetPlayerGroupsAfterLoadStateName(plhnd:Integer;state:AnsiString);stdcall;
function GetPlayerProgressSectionMaxByHandle(plhnd:Integer):Integer;stdcall;
function GetPlayerProgressSectionIndexByInterval(plhnd:Integer;psinterval:Integer):Integer;stdcall;
function GetOrAddPlayerProgressSectionByInterval(plhnd:Integer;psinterval:Integer):Integer;stdcall;
function GetProgressPlayersPerformance():Single;stdcall;
function GetMapWidth():Integer;stdcall;
function GetMapHeight():Integer;stdcall;
function GetAIRegionNameByIndex(index:Integer):AnsiString;stdcall;
function GetAIRegionEnabled(const name:AnsiString):Boolean;stdcall;
procedure SetAIRegionEnabled(const name:AnsiString;enabled:Boolean);stdcall;
function GetAIRegionCountOfGameObjects(const name:AnsiString):Integer;stdcall;
function AIRegionDoScanObjects(const name:AnsiString):Integer;stdcall;
procedure AIRegionDoClearObjects(const name:AnsiString);stdcall;
function GetAIRegionCountOfGroups(const name:AnsiString):Integer;stdcall;
function GetAIRegionGRHandleByGroupIndex(const name:AnsiString;groupindex:Integer):Integer;stdcall;
function GetAIRegionObjectExists(const name:AnsiString;const playername:AnsiString):Boolean;stdcall;
function GetAIRegionObjectExists2(const name:AnsiString;const playername:AnsiString;const basename:AnsiString):Boolean;stdcall;
function GetAIRegionObjectIndex(const name:AnsiString;const playername:AnsiString;const basename:AnsiString):Integer;stdcall;
function GetAIRegionGroupExists(const name:AnsiString;const playername:AnsiString):Boolean;stdcall;
function GetAIRegionGroupExists2(const name:AnsiString;const playername:AnsiString;const groupname:AnsiString):Boolean;stdcall;
function GetAIRegionGroupIndex(const name:AnsiString;const playername:AnsiString;const groupname:AnsiString):Integer;stdcall;
function GetAIRegionNotifyStateName(const name:AnsiString):AnsiString;stdcall;
function GetProjectMode():AnsiString;stdcall;
procedure MapWorldUpdateTerrainData(tag:Integer;deltaheight:Single);stdcall;
function GetCountOfRaces():Integer;stdcall;
function GetIndexOfObjectByBaseName(const racename:AnsiString;const basename:AnsiString):Integer;stdcall;
function GameObjectRayCast(x:Single;z:Single):Integer;stdcall;
function GameObjectRayCastByRadius(x:Single;y:Single;radius:Single):Integer;stdcall;
procedure GetStretchCoord(var x:Single;var y:Single;var z:Single);stdcall;
procedure SetStretchBrushFadeTime(value:Single);stdcall;
procedure SetStretchBrushFadeInTime(value:Single);stdcall;
procedure GetStretchBrushDirection(var dirx:Single;var diry:Single;var dirz:Single);stdcall;
procedure SetStretchBrushLockedStart(startx:Single;starty:Single;startz:Single);stdcall;
procedure SetStretchBrushLockedEnd(endx:Single;endy:Single;endz:Single);stdcall;
procedure SetStretchBrushLockedOffsetDir(dirx:Single;diry:Single;dirz:Single);stdcall;
function GetUserStretchGroupByIndex(index:Integer):Integer;stdcall;
function GetUserStretchIntGameObjectHandleByIndex(index:Integer):Integer;stdcall;
procedure GetUserStretchIntCoordByIndex(index:Integer;var x:Single;var y:Single;var z:Single);stdcall;
procedure SetPickedObjectsTargetPosition(x:Single;y:Single;z:Single);stdcall;
procedure LoadMapNeeded(const filename:AnsiString);stdcall;
procedure RestartApplication();stdcall;
procedure GetShadowMapPolygonOffset(var scale:Single;var bias:Single);stdcall;
procedure SetShadowMapPolygonOffset(scale:Single;bias:Single);stdcall;
procedure GetPickPosition(var x:Single;var y:Single;var z:Single);stdcall;
function GetCurrentTime():Single;stdcall;
procedure ProjectLoadLodActor(const lodactorname:AnsiString);stdcall;
procedure ProjectLoadDecalMaterial(const libmat:AnsiString);stdcall;
function SetProjectOptionAsInteger(const aoption:AnsiString;avalue:Integer):Boolean;stdcall;
function SetProjectOptionAsBoolean(const aoption:AnsiString;avalue:Boolean):Boolean;stdcall;
function GameManagerIsStretchBrushMode():Boolean;stdcall;
function GameManagerIsBrushMode():Boolean;stdcall;
procedure GameManagerStartBrush();stdcall;
procedure GameManagerStartSelection(const smode:AnsiString);stdcall;
procedure GameManagerCancelSelection();stdcall;
function GameManagerIsSelectionMode():Boolean;stdcall;
function GetGameManagerPickingMode():AnsiString;stdcall;
function GetLocaleTableFileName():AnsiString;stdcall;
function GetLocaleTableListFileName():AnsiString;stdcall;
function GetLocaleTableItem(const skey:AnsiString):AnsiString;stdcall;
function AddLocaleTableList(const id:AnsiString;const filename:AnsiString):Integer;stdcall;
procedure DeleteLocaleTableList(ind:Integer);stdcall;
procedure SetAIRegionNameByHandle(reghnd:Integer;name:AnsiString);stdcall;
function GetAIRegionIndexByHandle(reghnd:Integer):Integer;stdcall;
function CreateAIRegion(const name:AnsiString):Integer;stdcall;
function GetAIRegionGRHandleByGroupIndexByHandle(reghnd:Integer;groupindex:Integer):Integer;stdcall;
function AIRegionDoScanObjectsByHandle(reghnd:Integer):Integer;stdcall;
procedure AIRegionDoUpdateObject(reghnd:Integer;gohnd:Integer;notify:Boolean);stdcall;
procedure SetAIRegionNotifyStateNameByHandle(reghnd:Integer;state:AnsiString);stdcall;
procedure DeleteAIRegionByHandle(reghnd:Integer);stdcall;
procedure SetTerrainBordersStep(step:Single);stdcall;
function GetClimaticZoneIndexByParams(tile:Integer):Integer;stdcall;
procedure GetGameObjectsInAreaFloat(x:Single;y:Single;rad:Single;playername:AnsiString);stdcall;
procedure GetGameObjectsInAreaByHandle(x:Single;y:Single;rad:Single;plhnd:Integer);stdcall;
procedure GetGameObjectsInRadius(x:Single;y:Single;r:Single;justcollision:Boolean;justvisible:Boolean;justplayerhnd:Integer;justracetag:Integer;justsrcplayerhnd:Integer;justenemy:Boolean;justfriend:Boolean;justneutral:Boolean;justnotenemy:Boolean;justnotfriend:Boolean;justnotneutral:Boolean);stdcall;
function GetPresetByParams(zoneindex:Integer;minheight:Single;maxheight:Single;angle:Single):Integer;stdcall;
procedure SetTileIndex(i:Integer;j:Integer;tile:Integer);stdcall;
procedure MapGeneratorSmoothTiles();stdcall;
procedure StandPattern(plhandle:Integer;const patternname:AnsiString;standx:Single;standz:Single;rotangle:Single);stdcall;
function GetPatternMaskWidth(const patternname:AnsiString):Integer;stdcall;
function GetPatternMaskHeight(const patternname:AnsiString):Integer;stdcall;
function GetPatternMaskValue(const patternname:AnsiString;i:Integer;j:Integer):Boolean;stdcall;
function GetPatternOffsetX(const patternname:AnsiString):Single;stdcall;
function GetPatternOffsetZ(const patternname:AnsiString):Single;stdcall;
function GetPatternMaskStand(const patternname:AnsiString):Boolean;stdcall;
function GetPatternInvMaskStand(const patternname:AnsiString):Boolean;stdcall;
procedure MapGeneratorSmoothTerrain(x:Integer;y:Integer;passes:Integer;radius:Single);stdcall;
procedure RaiseTerrain(x:Integer;y:Integer;round:Boolean;mb:Integer;delta:Single);stdcall;
procedure LowerTerrain(x:Integer;y:Integer;round:Boolean;mb:Integer;delta:Single);stdcall;
procedure PlateauTerrain(x:Integer;y:Integer;round:Boolean;mb:Integer;reproduce:Boolean);stdcall;
procedure SmoothTerrain(x:Integer;y:Integer;round:Boolean;mb:Integer);stdcall;
procedure RandomHeightTerrain(x:Integer;y:Integer;round:Boolean;mb:Integer;delta:Single);stdcall;
procedure TerrainUpdate(terrainupdate:Boolean;horizontexture:Boolean);stdcall;
procedure SetVisibilityCulling(val:Boolean);stdcall;
procedure SetObjectBasedVisibilityCulling(val:Boolean);stdcall;
procedure SetTerrainVisible(val:Boolean);stdcall;
function GetCadencerSleepLength():Integer;stdcall;
procedure SetPerformanceView(atotal:Boolean;arender:Boolean;aprogress:Boolean;alansend:Boolean;alanrecv:Boolean);stdcall;
procedure SetDecalNameByHandle(dechnd:Integer;decname:AnsiString);stdcall;
function DecalManagerGetDecalIndexByHandle(dechnd:Integer):Integer;stdcall;
function DecalManagerGetDecalHandleByName(decname:AnsiString):Integer;stdcall;
function DecalManagerGetDecalHandleByNameExt(decname:AnsiString;libmatname:AnsiString):Integer;stdcall;
procedure ResourceTexturesReload();stdcall;
function GetOGLTextureLODBias():Single;stdcall;
procedure SetOGLTextureLODBias(bias:Single);stdcall;
procedure LibActorSaveByHandle(libactorhandle:Integer;filename:AnsiString);stdcall;
function GetLibActorLODActorCollectionImpostoredByHandleByIndex(libactorhandle:Integer;lodactorcollectionindex:Integer):Boolean;stdcall;
function GetLibActorLODActorCollectionCountLODByHandleByIndex(libactorhandle:Integer;lodactorcollectionindex:Integer):Integer;stdcall;
procedure DecalManagerSetDecalMaxDist(maxdist:Single);stdcall;
function GetHandleEditManagerPickedObjects(index:Integer):Integer;stdcall;
function GetHandleGameManagerPickedObjects(index:Integer):Integer;stdcall;
procedure SetGameManagerSelectionSettings(pickgroups:Boolean;pickgamemanagerplayer:Boolean;pickplayableObject:Boolean;pickfrustum:Boolean);stdcall;
procedure GetGameManagerSelectionSettings(var pickgroups:Boolean;var pickgamemanagerplayer:Boolean;var pickplayableObject:Boolean;var pickfrustum:Boolean);stdcall;
procedure SetPatternPlayerName(name:AnsiString);stdcall;
function GetFOWDovFunc():AnsiString;stdcall;
procedure SetFOWDovFunc(val:AnsiString);stdcall;
procedure GetFOWColor(var r:Single;var g:Single;var b:Single;var a:Single);stdcall;
function GetFOWLOSData(x:Single;z:Single):Integer;stdcall;
procedure GetFOWSmooth(var pcfsmooth:Boolean;var pcffactor:Single;var aasmooth:Boolean;var aafactor:Single);stdcall;
procedure SetFOWSmooth(pcfsmooth:Boolean;pcffactor:Single;aasmooth:Boolean;aafactor:Single);stdcall;
function GetAppParamVal(ind:Integer;offset:Integer):AnsiString;stdcall;
function GetAppParamDef(cmd:AnsiString;def:AnsiString):AnsiString;stdcall;
procedure ModLibraryGetParser(parser:Integer;full:Boolean);stdcall;
function ModLibraryGetIniFile():AnsiString;stdcall;
function ModLibraryGetRootDir():AnsiString;stdcall;
function ModLibraryGetDatFile():AnsiString;stdcall;
function ModLibraryGetCountOfFiles():Integer;stdcall;
function ModLibraryGetFileExists(const f:AnsiString):Boolean;stdcall;
function ModLibraryGetCount():Integer;stdcall;
function ModLibGetFileExist(libind:Integer;const f:AnsiString):Boolean;stdcall;
procedure DlcLibraryGetParser(parser:Integer;full:Boolean);stdcall;
function DlcLibraryGetIniFile():AnsiString;stdcall;
function DlcLibraryGetRootDir():AnsiString;stdcall;
function DlcLibraryGetDatFile():AnsiString;stdcall;
function DlcLibraryGetCountOfFiles():Integer;stdcall;
function DlcLibraryGetFileExists(const f:AnsiString):Boolean;stdcall;
function DlcLibraryGetCount():Integer;stdcall;
function DlcLibGetFileExist(libind:Integer;const f:AnsiString):Boolean;stdcall;
implementation
{  function GetMapValue(const key: String): String }
function GetMapValue(const key:AnsiString):AnsiString;stdcall;
begin
 Result:=N00863FB4_AnsiString_Pointer_AnsiString(PField58_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,key);
 ;
end;

{ procedure SetMapFloatValue(const key: String; value: Float) }
procedure SetMapFloatValue(const key:AnsiString;value:Single);stdcall;
begin
 N00864040_Void_Pointer_AnsiString_Single(PField58_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,key,value);
 ;
end;

{  function GetMapValueInd(index: Integer): String }
function GetMapValueInd(index:Integer):AnsiString;stdcall;
begin
 Result:=N00864210_AnsiString_Pointer_Integer(PField58_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,index);
 ;
end;

{ procedure SetMapFloatValueInd(index: Integer; value: Float) }
procedure SetMapFloatValueInd(index:Integer;value:Single);stdcall;
begin
 N0086429C_Void_Pointer_Integer_Single(PField58_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,index,value);
 ;
end;

{ procedure MapExecuteState(const state: String) }
procedure MapExecuteState(const state:AnsiString);stdcall;
var Text1:AnsiString;
begin
 Text1:=state;
 N008638E0_Void_Pointer_AnsiString(PField58_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Text1);
 ;
end;

{ procedure MapSetCustomMaskSize(w, h : Integer) }
procedure MapSetCustomMaskSize(w:Integer;h:Integer);stdcall;
begin
 N0084A1C8_Void_Pointer_Integer_Integer(NativeSlot_00904900,h,w);
 N0084A188_Void_Pointer(NativeSlot_00904900);
 ;
end;

{ procedure MapStateAdd(const state: String) }
procedure MapStateAdd(const state:AnsiString);stdcall;
var Owner0:TBorrowed_Keeper_68A2F8_Owner0;
begin
 Owner0:=TBorrowed_Keeper_68A2F8_Owner0(N00864914_Pointer_Pointer_Byte(NativeSlot_008625E4,Byte(1)));
 Owner0.Field8:=state;
 N00863B5C_Void_Pointer_Pointer(PField58_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0);
 ;
end;

{  function AddTrackNode(const group: String; const x, y, z : Float; const alayer : Integer) : Integer }
function AddTrackNode(const group:AnsiString;x:Single;y:Single;z:Single;alayer:Integer):Integer;stdcall;
begin
 Result:=N007E4BA4_Integer_Pointer_AnsiString_Integer_Single_Single_Single_Integer(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value),group,alayer,x,y,z,1);
 ;
end;

{  function AddTrackNodeCheckPos(const group: String; const x, y, z : Float; const alayer : Integer; const checkpos : Boolean) : Integer }
function AddTrackNodeCheckPos(const group:AnsiString;x:Single;y:Single;z:Single;alayer:Integer;checkpos:Boolean):Integer;stdcall;
begin
 Result:=N007E4BA4_Integer_Pointer_AnsiString_Integer_Single_Single_Single_Boolean(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value),group,alayer,x,y,z,checkpos);
 ;
end;

{ procedure ConnectTrackNodesByHandle(const tnhandle1, tnhandle2 : Integer) }
procedure ConnectTrackNodesByHandle(tnhandle1:Integer;tnhandle2:Integer);stdcall;
label Missing;
var Owner0:PKeeper_68A7BC_Owner0;Owner1:PKeeper_68A7BC_Owner1;Value2:Pointer;
begin
 Owner0:=PKeeper_68A7BC_Owner0(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value));
 Owner1:=PKeeper_68A7BC_Owner1(N007063AC_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,tnhandle1));
 Value2:=N007063AC_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,tnhandle2);
 if Owner1=nil then goto Missing;
 if (Value2=nil) then goto Missing;
 N007E5C58_Void_Pointer_Pointer_Pointer(Owner0,Owner1,Value2);
 Missing:
 ;
end;

{ procedure OneSideConnectTrackNodesByHandle(const tnhandle1, tnhandle2 : Integer) }
procedure OneSideConnectTrackNodesByHandle(tnhandle1:Integer;tnhandle2:Integer);stdcall;
label Missing;
var Owner0:PKeeper_68A810_Owner0;Owner1:PKeeper_68A810_Owner1;Value2:Pointer;
begin
 Owner0:=PKeeper_68A810_Owner0(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value));
 Owner1:=PKeeper_68A810_Owner1(N007063AC_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,tnhandle1));
 Value2:=N007063AC_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,tnhandle2);
 if Owner1=nil then goto Missing;
 if (Value2=nil) then goto Missing;
 N007E5CB0_Void_Pointer_Pointer_Pointer(Owner0,Owner1,Value2);
 Missing:
 ;
end;

{ procedure BreakConnectionsByTrackNodes(dist: Float) }
procedure BreakConnectionsByTrackNodes(dist:Single);stdcall;
begin
 N007E4FF8_Void_Pointer_Single(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value),dist);
 ;
end;

{  function GetTrackNodePathByHandle(const tnhandle1, tnhandle2 : Integer) : Boolean }
function GetTrackNodePathByHandle(tnhandle1:Integer;tnhandle2:Integer):Boolean;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_68A98C_Owner0;Owner1:PKeeper_68A98C_Owner1;Value2:Pointer;Selected3:Pointer;
begin
 Owner0:=PKeeper_68A98C_Owner0(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value));
 Owner1:=PKeeper_68A98C_Owner1(N007063AC_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,tnhandle1));
 Value2:=N007063AC_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,tnhandle2);
 if Owner1=nil then goto Missing;
 if (Value2=nil) then goto Missing;
 Selected3:=N007E56BC_Pointer_Pointer_Pointer_Pointer_Integer(Owner0,Owner1,Value2,1);
 Result:=Boolean(Cardinal(Selected3));
 goto Branch1;
 Missing:
 Selected3:=nil;
 Result:=Boolean(Cardinal(Selected3));
 Branch1:
 ;
end;

{ procedure SetTrackNodePositionByHandle(const tnhandle : Integer; x, y, z : Float) }
procedure SetTrackNodePositionByHandle(tnhandle:Integer;x:Single;y:Single;z:Single);stdcall;
label Missing;
var Owner0:PKeeper_68AA04_Owner0;Vector1:TVector3;
begin
 Owner0:=PKeeper_68AA04_Owner0(N007063AC_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,tnhandle));
 if Owner0=nil then goto Missing;
 N004A2144_Void_Pointer_Single_Single_Single(@Vector1,x,y,z);
 N007E4758_Void_Pointer_Pointer(Owner0,@Vector1);
 Missing:
 ;
end;

{  function TrackNodePathExistByHandle(const tnhandle1, tnhandle2 : Integer) : Boolean }
function TrackNodePathExistByHandle(tnhandle1:Integer;tnhandle2:Integer):Boolean;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_68AA40_Owner0;Owner1:PKeeper_68AA40_Owner1;Value2:Pointer;Selected3:Pointer;
begin
 Owner0:=PKeeper_68AA40_Owner0(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value));
 Owner1:=PKeeper_68AA40_Owner1(N007063AC_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,tnhandle1));
 Value2:=N007063AC_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,tnhandle2);
 if Owner1=nil then goto Missing;
 if (Value2=nil) then goto Missing;
 Selected3:=N007E56FC_Pointer_Pointer_Pointer_Pointer(Owner0,Owner1,Value2);
 Result:=Boolean(Cardinal(Selected3));
 goto Branch1;
 Missing:
 Selected3:=nil;
 Result:=Boolean(Cardinal(Selected3));
 Branch1:
 ;
end;

{ procedure SetTrackNodeBoundingPositionByHandle(const tnhandle : Integer; const posx, posy, posz : Float) }
procedure SetTrackNodeBoundingPositionByHandle(tnhandle:Integer;posx:Single;posy:Single;posz:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_68AB60_Owner0;Vector1:TVector3;Vector1Bits:TVector3Bits absolute Vector1;
begin
 N007E5FA8_Void_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value);
 Owner0:=TBorrowed_Keeper_68AB60_Owner0(N007063AC_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,tnhandle));
 if Owner0<>nil then with Owner0 do begin
 N004A2144_Void_Pointer_Single_Single_Single(@Vector1,posx,posy,posz);
 Owner0.Field30:=Vector1Bits.X;
 Owner0.Field34:=Vector1Bits.Y;
 Owner0.Field38:=Vector1Bits.Z;
 end;
 Missing:
 ;
end;

{ procedure SetTrackNodeBoundingDirectionByHandle(const tnhandle : Integer; const dirx, diry, dirz : Float) }
procedure SetTrackNodeBoundingDirectionByHandle(tnhandle:Integer;dirx:Single;diry:Single;dirz:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_68ABBC_Owner0;Vector1:TVector3;Vector1Bits:TVector3Bits absolute Vector1;
begin
 N007E5FA8_Void_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value);
 Owner0:=TBorrowed_Keeper_68ABBC_Owner0(N007063AC_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,tnhandle));
 if Owner0<>nil then with Owner0 do begin
 N004A2144_Void_Pointer_Single_Single_Single(@Vector1,dirx,diry,dirz);
 Owner0.Field3C:=Vector1Bits.X;
 Owner0.Field40:=Vector1Bits.Y;
 Owner0.Field44:=Vector1Bits.Z;
 end;
 Missing:
 ;
end;

{  function GetNearestTrackNodeHandle(const x, y : Float; layer : Integer) : Integer }
function GetNearestTrackNodeHandle(x:Single;y:Single;layer:Integer):Integer;stdcall;
begin
 Result:=N007E5890_Integer_Pointer_Integer_Single_Single(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value),layer,x,y);
 ;
end;

{  function GetTrackNodeIndexByHandle(const tnhandle : Integer) : Integer }
function GetTrackNodeIndexByHandle(tnhandle:Integer):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 N007E5FA8_Void_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value);
 Value0:=N007063AC_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,tnhandle);
 if (Value0=nil) then goto Missing;
 Result:=PField4_Integer(Value0)^.Value;
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function GetTrackNodeIndexByName(const name : String) : Integer }
function GetTrackNodeIndexByName(const name:AnsiString):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N007E4CA8_Pointer_Pointer_AnsiString(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value),name);
 if (Value0=nil) then goto Missing;
 Result:=PField4_Integer(Value0)^.Value;
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function MapGetTileBlockByTileIndex(const index : Integer) : String }
function MapGetTileBlockByTileIndex(index:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Input0:Integer;
begin
 Input0:=index;
 if (Input0<0) then goto Missing;
 if (Input0>=N0082E3DC_Integer_Pointer(N00576E34_Pointer_Pointer(PField18_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value))) then goto Missing;
 Result:=PField18_AnsiString(N0082E2F4_Pointer_Pointer_Integer(N00576E34_Pointer_Pointer(PField18_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value),Input0))^.Value;
 goto Branch1;
 Missing:
 Result:='';
 Branch1:
 ;
end;

{ procedure NewMap(const awidth, aheight, atilebrush: Integer) }
procedure NewMap(awidth:Integer;aheight:Integer;atilebrush:Integer);stdcall;
begin
 PField154_Byte(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value:=Byte(1);
 PField158_Integer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value:=awidth;
 PField15C_Integer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value:=aheight;
 PField160_Integer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value:=atilebrush;
 ;
end;

{  function GetPlayerEnabled(const playername: String): Boolean }
function GetPlayerEnabled(const playername:AnsiString):Boolean;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Selected1:Pointer;Selected2:Pointer;
begin
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N0078F90C_Pointer_Pointer_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),playername);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2:=N0078E2F8_Pointer_Pointer(Selected1);
 Result:=Boolean(Cardinal(Selected2));
 goto Branch3;
 Branch2:
 Selected2:=nil;
 Result:=Boolean(Cardinal(Selected2));
 Branch3:
 ;
end;

{ procedure SetPlayerEnabled(const playername: String; enabled: Boolean) }
procedure SetPlayerEnabled(const playername:AnsiString;enabled:Boolean);stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;Selected1:Pointer;
begin
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N0078F90C_Pointer_Pointer_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),playername);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 PField44_Byte(Selected1)^.Value:=Byte(enabled);
 Branch2:
 ;
end;

{  function GetPlayerStatic(const playername: String): Boolean }
function GetPlayerStatic(const playername:AnsiString):Boolean;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Selected1:Pointer;Selected2:Boolean;
begin
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N0078F90C_Pointer_Pointer_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),playername);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2:=PField7C_Boolean(Selected1)^.Value;
 Result:=Selected2;
 goto Branch3;
 Branch2:
 Selected2:=False;
 Result:=Selected2;
 Branch3:
 ;
end;

{ procedure SetPlayerStatic(const playername: String; Static: Boolean) }
procedure SetPlayerStatic(const playername:AnsiString;Static:Boolean);stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;Selected1:Pointer;
begin
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N0078F90C_Pointer_Pointer_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),playername);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 PField7C_Byte(Selected1)^.Value:=Byte(Static);
 Branch2:
 ;
end;

{  function GetPlayerValueByHandle(plhandle: Integer; const key: String): String }
function GetPlayerValueByHandle(plhandle:Integer;const key:AnsiString):AnsiString;stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_694210_Owner0;
begin
 Owner0:=TBorrowed_Keeper_694210_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 Result:='';
 if Owner0=nil then goto Missing;
 Result:=N00863FB4_AnsiString_Pointer_AnsiString(Owner0.Field24,key);
 Missing:
 ;
end;

{  function GetPlayerControlMode(const playername: String): String }
function GetPlayerControlMode(const playername:AnsiString):AnsiString;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Owner1:TBorrowed_Keeper_6944FC_Owner1;
begin
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Owner1:=TBorrowed_Keeper_6944FC_Owner1(N0078F90C_Pointer_Pointer_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),playername));
 goto Branch1;
 Missing:
 Owner1:=TBorrowed_Keeper_6944FC_Owner1(nil);
 Branch1:
 if Owner1=nil then goto Branch2;
 Result:=N00846DC4_AnsiString_Byte(Owner1.Field1C);
 goto Branch3;
 Branch2:
 Result:=N00846DC4_AnsiString_Integer(0);
 Branch3:
 ;
end;

{ procedure SetPlayerControlMode(const playername: String; const controlmode: String) }
procedure SetPlayerControlMode(const playername:AnsiString;const controlmode:AnsiString);stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;Owner1:PKeeper_69454C_Owner1;
begin
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Owner1:=PKeeper_69454C_Owner1(N0078F90C_Pointer_Pointer_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),playername));
 goto Branch1;
 Missing:
 Owner1:=PKeeper_69454C_Owner1(nil);
 Branch1:
 if Owner1=nil then goto Branch2;
 N0078E444_Void_Pointer_Pointer(Owner1,N00846DE4_Pointer_AnsiString(controlmode));
 Branch2:
 ;
end;

{  function GetPlayerControlModeByHandle(plhandle: Integer): String }
function GetPlayerControlModeByHandle(plhandle:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_694590_Owner0;
begin
 Owner0:=TBorrowed_Keeper_694590_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Owner0=nil then goto Missing;
 Result:=N00846DC4_AnsiString_Byte(Owner0.Field1C);
 goto Branch1;
 Missing:
 Result:=N00846DC4_AnsiString_Integer(0);
 Branch1:
 ;
end;

{  function GetPlayerCountOfGameObjects(const playername: String): Integer }
function GetPlayerCountOfGameObjects(const playername:AnsiString):Integer;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Selected1:Pointer;Selected2:Pointer;
begin
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N0078F90C_Pointer_Pointer_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),playername);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2:=N0078EDEC_Pointer_Pointer(Selected1);
 Result:=Integer(Selected2);
 goto Branch3;
 Branch2:
 Selected2:=nil;
 Result:=Integer(Selected2);
 Branch3:
 ;
end;

{  function CreatePlayerGameObject(const playername: String; const racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float): String }
function CreatePlayerGameObject(const playername:AnsiString;const racename:AnsiString;const basename:AnsiString;positionx:Single;positiony:Single;positionz:Single):AnsiString;stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;Owner1:PKeeper_694790_Owner1;Vector2:TVector3;
begin
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Owner1:=PKeeper_694790_Owner1(N0078F90C_Pointer_Pointer_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),playername));
 goto Branch1;
 Missing:
 Owner1:=PKeeper_694790_Owner1(nil);
 Branch1:
 Result:='';
 if Owner1=nil then goto Branch2;
 Vector2.X:=positionx;
 Vector2.Y:=positiony;
 Vector2.Z:=positionz;
 Owner1:=PKeeper_694790_Owner1(N0078EC3C_Pointer_Pointer_AnsiString_AnsiString_Pointer_Integer_Integer_Integer_Integer_Integer_Integer_Integer(Owner1,racename,basename,@Vector2,0,0,0,0,0,0,0));
 if (Owner1=nil) then goto Branch2;
 Result:=N007C7D48_AnsiString_Pointer(Owner1);
 Branch2:
 ;
end;

{  function GetPlayerNameByIndex(playerindex: Integer): String }
function GetPlayerNameByIndex(playerindex:Integer):AnsiString;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Owner1:TBorrowed_Keeper_694814_Owner1;
begin
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Owner1:=TBorrowed_Keeper_694814_Owner1(N0078F8E4_Pointer_Pointer_Integer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),playerindex));
 goto Branch1;
 Missing:
 Owner1:=TBorrowed_Keeper_694814_Owner1(nil);
 Branch1:
 if Owner1=nil then goto Branch2;
 Result:=Owner1.FieldC;
 goto Branch3;
 Branch2:
 Result:='';
 Branch3:
 ;
end;

{ procedure SetPlayerNameByIndex(playerindex: Integer; const newplayername: String) }
procedure SetPlayerNameByIndex(playerindex:Integer;const newplayername:AnsiString);stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;Owner1:TBorrowed_Keeper_694860_Owner1;
begin
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Owner1:=TBorrowed_Keeper_694860_Owner1(N0078F8E4_Pointer_Pointer_Integer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),playerindex));
 goto Branch1;
 Missing:
 Owner1:=TBorrowed_Keeper_694860_Owner1(nil);
 Branch1:
 if Owner1=nil then goto Branch2;
 Owner1.FieldC:=newplayername;
 Branch2:
 ;
end;

{  function GetPlayerControlModeByIndex(playerindex: Integer): String }
function GetPlayerControlModeByIndex(playerindex:Integer):AnsiString;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Owner1:TBorrowed_Keeper_6948D4_Owner1;
begin
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Owner1:=TBorrowed_Keeper_6948D4_Owner1(N0078F8E4_Pointer_Pointer_Integer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),playerindex));
 goto Branch1;
 Missing:
 Owner1:=TBorrowed_Keeper_6948D4_Owner1(nil);
 Branch1:
 if Owner1=nil then goto Branch2;
 Result:=N00846DC4_AnsiString_Byte(Owner1.Field1C);
 goto Branch3;
 Branch2:
 Result:='';
 Branch3:
 ;
end;

{  function GetPlayerIndexInterfaceIO(): Integer }
function GetPlayerIndexInterfaceIO():Integer;stdcall;
label Missing;
begin
 if (PField68_Cardinal(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value=0) then goto Missing;
 Result:=N0078E2B0_Integer_Pointer(PField108_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
 Exit;
 Missing:
 Result:=-1;
 ;
end;

{  function CreatePlayer(const playername, racename, controlmode: String): Integer }
function CreatePlayer(const playername:AnsiString;const racename:AnsiString;const controlmode:AnsiString):Integer;stdcall;
var Owner0:TBorrowed_Keeper_694A88_Owner0;
begin
 Owner0:=TBorrowed_Keeper_694A88_Owner0(N0078FE38_Pointer_Pointer(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value));
 N0078E320_Void_Pointer_Pointer(Owner0,N00572DF0_Pointer_Pointer_AnsiString(N00710068_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),racename));
 Owner0.FieldC:=playername;
 N0078E444_Void_Pointer_Pointer(Owner0,N00846DE4_Pointer_AnsiString(controlmode));
 Result:=Integer(Owner0);
 ;
end;

{  function CreatePlayerFirst(const playername, racename, controlmode: String): Integer }
function CreatePlayerFirst(const playername:AnsiString;const racename:AnsiString;const controlmode:AnsiString):Integer;stdcall;
var Owner0:TBorrowed_Keeper_694AE0_Owner0;
begin
 Owner0:=TBorrowed_Keeper_694AE0_Owner0(N0078FE5C_Pointer_Pointer(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value));
 N0078E320_Void_Pointer_Pointer(Owner0,N00572DF0_Pointer_Pointer_AnsiString(N00710068_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),racename));
 Owner0.FieldC:=playername;
 N0078E444_Void_Pointer_Pointer(Owner0,N00846DE4_Pointer_AnsiString(controlmode));
 Result:=Integer(Owner0);
 ;
end;

{  function CreatePlayerInsert(const playername, racename, controlmode: String; const index: Integer): Integer }
function CreatePlayerInsert(const playername:AnsiString;const racename:AnsiString;const controlmode:AnsiString;index:Integer):Integer;stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_694B38_Owner0;
begin
 Owner0:=TBorrowed_Keeper_694B38_Owner0(N0078FE84_Pointer_Pointer_Integer(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,index));
 if Owner0=nil then goto Missing;
 N0078E320_Void_Pointer_Pointer(Owner0,N00572DF0_Pointer_Pointer_AnsiString(N00710068_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),racename));
 Owner0.FieldC:=playername;
 N0078E444_Void_Pointer_Pointer(Owner0,N00846DE4_Pointer_AnsiString(controlmode));
 Missing:
 Result:=Integer(Owner0);
 ;
end;

{  function GetIsEnemyPlayers(const playername1: String; const playername2: String): Boolean }
function GetIsEnemyPlayers(const playername1:AnsiString;const playername2:AnsiString):Boolean;stdcall;
label Missing;
var Value0:Pointer;Owner1:PKeeper_694C64_Owner1;Value2:Pointer;
begin
 Result:=False;
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Owner1:=PKeeper_694C64_Owner1(N0078F90C_Pointer_Pointer_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),playername1));
 Value2:=N0078F90C_Pointer_Pointer_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),playername2);
 if Owner1=nil then goto Missing;
 Result:=N0078EBD8_Boolean_Pointer_Pointer(Owner1,Value2);
 Missing:
 ;
end;

{  function GetIsFriendPlayers(const playername1: String; const playername2: String): Boolean }
function GetIsFriendPlayers(const playername1:AnsiString;const playername2:AnsiString):Boolean;stdcall;
label Missing;
var Value0:Pointer;Owner1:PKeeper_694CB8_Owner1;Value2:Pointer;
begin
 Result:=False;
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Owner1:=PKeeper_694CB8_Owner1(N0078F90C_Pointer_Pointer_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),playername1));
 Value2:=N0078F90C_Pointer_Pointer_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),playername2);
 if Owner1=nil then goto Missing;
 Result:=N0078EB78_Boolean_Pointer_Pointer(Owner1,Value2);
 Missing:
 ;
end;

{  function GetIsFriendPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer): Boolean }
function GetIsFriendPlayersByHandle(playerhandle1:Integer;playerhandle2:Integer):Boolean;stdcall;
label Missing;
var Value0:Pointer;Owner1:PKeeper_694D0C_Owner1;Value2:Pointer;
begin
 Result:=False;
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Owner1:=PKeeper_694D0C_Owner1(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,playerhandle1));
 Value2:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,playerhandle2);
 if Owner1=nil then goto Missing;
 Result:=N0078EB78_Boolean_Pointer_Pointer(Owner1,Value2);
 Missing:
 ;
end;

{  function GetIsEnemyPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer): Boolean }
function GetIsEnemyPlayersByHandle(playerhandle1:Integer;playerhandle2:Integer):Boolean;stdcall;
label Missing;
var Value0:Pointer;Owner1:PKeeper_694D54_Owner1;Value2:Pointer;
begin
 Result:=False;
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Owner1:=PKeeper_694D54_Owner1(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,playerhandle1));
 Value2:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,playerhandle2);
 if Owner1=nil then goto Missing;
 Result:=N0078EBD8_Boolean_Pointer_Pointer(Owner1,Value2);
 Missing:
 ;
end;

{  function GetEnemyPlayerNameByIndex(const playername: String; index: Integer): String }
function GetEnemyPlayerNameByIndex(const playername:AnsiString;index:Integer):AnsiString;stdcall;
label Missing;
var Owner0:PKeeper_694EFC_Owner0;Value1:Integer;
begin
 Owner0:=PKeeper_694EFC_Owner0(N0078F90C_Pointer_Pointer_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),playername));
 Value1:=index;
 Result:='';
 if Owner0=nil then goto Missing;
 if (Value1<0) then goto Missing;
 if (Value1>=N0078EBD0_Integer_Pointer(Owner0)) then goto Missing;
 Result:=PFieldC_AnsiString(N0078E3A8_Pointer_Pointer_Integer(Owner0,Value1))^.Value;
 Missing:
 ;
end;

{  function GetEnemyPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer }
function GetEnemyPlayerHandleByIndex(playerhandle:Integer;index:Integer):Integer;stdcall;
label Missing;
var Value0:Pointer;Owner1:PKeeper_694F50_Owner1;Value2:Integer;
begin
 Result:=0;
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Owner1:=PKeeper_694F50_Owner1(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,playerhandle));
 Value2:=index;
 if Owner1=nil then goto Missing;
 if (Value2<0) then goto Missing;
 if (Value2>=N0078EBD0_Integer_Pointer(Owner1)) then goto Missing;
 Result:=N0078F90C_Integer_Pointer_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),PFieldC_Pointer(N0078E3A8_Pointer_Pointer_Integer(Owner1,Value2))^.Value);
 Missing:
 ;
end;

{  function GetFriendPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer }
function GetFriendPlayerHandleByIndex(playerhandle:Integer;index:Integer):Integer;stdcall;
label Missing;
var Value0:Pointer;Owner1:PKeeper_694FD8_Owner1;Value2:Integer;
begin
 Result:=0;
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Owner1:=PKeeper_694FD8_Owner1(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,playerhandle));
 Value2:=index;
 if Owner1=nil then goto Missing;
 if (Value2<0) then goto Missing;
 if (Value2>=N0078EB70_Integer_Pointer(Owner1)) then goto Missing;
 Result:=N0078F90C_Integer_Pointer_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),PFieldC_Pointer(N0078E380_Pointer_Pointer_Integer(Owner1,Value2))^.Value);
 Missing:
 ;
end;

{ procedure AddPlayerStretchBrushGroupHandle(grhandle: Integer) }
procedure AddPlayerStretchBrushGroupHandle(grhandle:Integer);stdcall;
label Missing;
var Owner0:PKeeper_6950C8_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_6950C8_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Owner0=nil then goto Missing;
 Value1:=N0079B014_Pointer_Pointer_Pointer(PField48_Pointer(N007B049C_Pointer_Pointer(Owner0))^.Value,Owner0);
 if (Integer(Value1)>=0) then goto Missing;
 TDispatch8_Void_Pointer(PField48_Pointer(N007B049C_Pointer_Pointer(Owner0))^.Value).Invoke(Owner0);
 Missing:
 ;
end;

{ procedure SetPlayerStretchBrushGroupHandle(grhandle: Integer) }
procedure SetPlayerStretchBrushGroupHandle(grhandle:Integer);stdcall;
label Missing;
var Owner0:PKeeper_69510C_Owner0;
begin
 Owner0:=PKeeper_69510C_Owner0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Owner0=nil then goto Missing;
 TDispatch14_Void_NoArgs(PField48_Pointer(N007B049C_Pointer_Pointer(Owner0))^.Value).Invoke;
 TDispatch8_Void_Pointer(PField48_Pointer(N007B049C_Pointer_Pointer(Owner0))^.Value).Invoke(Owner0);
 Missing:
 ;
end;

{  function GetPlayerStretchBrushGroupHandleByIndex(plhandle: Integer; index: Integer): Integer }
function GetPlayerStretchBrushGroupHandleByIndex(plhandle:Integer;index:Integer):Integer;stdcall;
label Missing,Branch1,Branch2;
var Owner0:TBorrowed_Keeper_695228_Owner0;Value1:Integer;Selected2:Integer;
begin
 Owner0:=TBorrowed_Keeper_695228_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Owner0<>nil then with Owner0 do begin
 Value1:=index;
 if (Value1<0) then goto Missing;
 if (Value1>=N0079AF6C_Integer_Pointer(Owner0.Field48)) then goto Missing;
 Result:=N007B03C0_Integer_Pointer(N0079AF38_Pointer_Pointer_Integer(Owner0.Field48,Value1));
 goto Branch2;
 Missing:
 Selected2:=0;
 Result:=Selected2;
 goto Branch2;
 end;
 Branch1:
 Selected2:=0;
 Result:=Selected2;
 Branch2:
 ;
end;

{  function GetPlayerStretchBrushGroupCols(grhandle: Integer): Integer }
function GetPlayerStretchBrushGroupCols(grhandle:Integer):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if (Value0=nil) then goto Missing;
 Result:=PFieldE4_Integer(Value0)^.Value;
 goto Branch1;
 Missing:
 Result:=1;
 Branch1:
 ;
end;

{  function GetPlayerStretchBrushGroupRows(grhandle: Integer): Integer }
function GetPlayerStretchBrushGroupRows(grhandle:Integer):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if (Value0=nil) then goto Missing;
 Result:=N007B4F2C_Integer_Pointer(Value0);
 goto Branch1;
 Missing:
 Result:=1;
 Branch1:
 ;
end;

{  function ProcessPlayerSLogicFrmAntiCover(plhandle: Integer): Boolean }
function ProcessPlayerSLogicFrmAntiCover(plhandle:Integer):Boolean;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_695F38_Owner0;Selected1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_695F38_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Owner0=nil then goto Missing;
 TDispatch4_Void_Pointer(PField6C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value).Invoke(Owner0.Field48);
 Selected1:=PField8_Boolean(Owner0.Field48)^.Value;
 Result:=Selected1;
 goto Branch1;
 Missing:
 Selected1:=False;
 Result:=Selected1;
 Branch1:
 ;
end;

{ procedure SetPlayersStretchBrushesMinDistance(mindistance: Float) }
procedure SetPlayersStretchBrushesMinDistance(mindistance:Single);stdcall;
var Bits0:Integer absolute mindistance;
begin
 PField4_Integer(PField48_Pointer(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value:=Bits0;
 PField4_Integer(PField4C_Pointer(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value:=Bits0;
 PField4_Integer(PField50_Pointer(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value:=Bits0;
 PField4_Integer(PField54_Pointer(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value:=Bits0;
 PField4_Integer(PField58_Pointer(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value:=Bits0;
 PField4_Integer(PField5C_Pointer(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value:=Bits0;
 PField4_Integer(PField60_Pointer(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value:=Bits0;
 PField4_Integer(PField64_Pointer(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value:=Bits0;
 PField4_Integer(PField68_Pointer(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value:=Bits0;
 PField4_Integer(PField6C_Pointer(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value:=Bits0;
 PField4_Integer(PField70_Pointer(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value:=Bits0;
 PField4C_Integer(PField74_Pointer(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value:=Bits0;
 PField4_Integer(PField78_Pointer(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value:=Bits0;
 ;
end;

{  function GetPlayerCubeRandomValue(playerhandle: Integer): Float }
function GetPlayerCubeRandomValue(playerhandle:Integer):Single;stdcall;
label Missing;
var Value0:Pointer;Value1:Pointer;
begin
 Result:=0.0;
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Value1:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,playerhandle);
 if (Value1=nil) then goto Missing;
 Result:=N0078E2BC_Single_Pointer(Value1);
 Missing:
 ;
end;

{  function GetPlayerNameByHandle(plhandle: Integer): String }
function GetPlayerNameByHandle(plhandle:Integer):AnsiString;stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_6962C8_Owner0;
begin
 Result:='';
 Owner0:=TBorrowed_Keeper_6962C8_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Owner0=nil then goto Missing;
 Result:=Owner0.FieldC;
 Missing:
 ;
end;

{  function GetPlayerIndexByHandle(plhandle: Integer): Integer }
function GetPlayerIndexByHandle(plhandle:Integer):Integer;stdcall;
label Missing;
var Value0:Pointer;
begin
 Result:=-1;
 Value0:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if (Value0=nil) then goto Missing;
 Result:=N0078E2B0_Integer_Pointer(Value0);
 Missing:
 ;
end;

{  function GetPlayerArmiesCountByHandle(plhandle: Integer; enemyarmies: Boolean): Integer }
function GetPlayerArmiesCountByHandle(plhandle:Integer;enemyarmies:Boolean):Integer;stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;Selected1:Pointer;
begin
 Value0:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if (Value0=nil) then goto Branch1;
 if (enemyarmies<>False) then goto Missing;
 Result:=N0078A374_Integer_Pointer(PField68_Pointer(Value0)^.Value);
 goto Branch2;
 Missing:
 Selected1:=N0078A374_Pointer_Pointer(PField6C_Pointer(Value0)^.Value);
 Result:=Integer(Selected1);
 goto Branch2;
 Branch1:
 Selected1:=nil;
 Result:=Integer(Selected1);
 Branch2:
 ;
end;

{ procedure PlayerRemoveGroupFromArmyByHandle(plhandle: Integer; armyindex: Integer; groupindex: Integer; enemyarmy: Boolean) }
procedure PlayerRemoveGroupFromArmyByHandle(plhandle:Integer;armyindex:Integer;groupindex:Integer;enemyarmy:Boolean);stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_6966E4_Owner0;Value1:Integer;Value2:Integer;
begin
 Owner0:=TBorrowed_Keeper_6966E4_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 Value1:=armyindex;
 Value2:=groupindex;
 if Owner0<>nil then with Owner0 do begin
 if (enemyarmy<>False) then goto Missing;
 N0089DE54_Void_Pointer_Integer(PField8_Pointer(N0078A03C_Pointer_Pointer_Integer(Owner0.Field68,Value1))^.Value,Value2);
 goto Branch1;
 Missing:
 N0089DE54_Void_Pointer_Integer(PField8_Pointer(N0078A03C_Pointer_Pointer_Integer(Owner0.Field6C,Value1))^.Value,Value2);
 end;
 Branch1:
 ;
end;

{  function GetPlayerArmyDirectPathToArmy(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Boolean }
function GetPlayerArmyDirectPathToArmy(plhandle:Integer;armyindex:Integer;toplhandle:Integer;toarmyindex:Integer):Boolean;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_6972E8_Owner0;Value1:Integer;Value2:Pointer;Selected3:Pointer;
begin
 Owner0:=TBorrowed_Keeper_6972E8_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 Value1:=armyindex;
 Value2:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,toplhandle);
 if Owner0=nil then goto Missing;
 if (Value2=nil) then goto Missing;
 Selected3:=N0078D494_Pointer_Pointer_Integer_Pointer_Integer(Owner0.Field68,Value1,Value2,toarmyindex);
 Result:=Boolean(Cardinal(Selected3));
 goto Branch1;
 Missing:
 Selected3:=nil;
 Result:=Boolean(Cardinal(Selected3));
 Branch1:
 ;
end;

{  function GetPlayerGrHandle(const playername: String; const groupname: String): Integer }
function GetPlayerGrHandle(const playername:AnsiString;const groupname:AnsiString):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;Selected1:Pointer;
begin
 Value0:=N00705EA4_Pointer_Pointer_AnsiString_AnsiString(N00705944_Pointer_NoArgs,playername,groupname);
 if (Value0=nil) then goto Missing;
 Selected1:=N007B03C0_Pointer_Pointer(Value0);
 Result:=Integer(Selected1);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Result:=Integer(Selected1);
 Branch1:
 ;
end;

{  function GetPlayerGrHandleByHandle(const playerhandle: Integer; const groupname: String): Integer }
function GetPlayerGrHandleByHandle(playerhandle:Integer;const groupname:AnsiString):Integer;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_6973F8_Owner0;
begin
 Owner0:=TBorrowed_Keeper_6973F8_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,playerhandle));
 if (Owner0<>nil) then goto Missing;
 Result:=0;
 goto Branch1;
 Missing:
 Result:=N007B03C0_Integer_Pointer(N007C0104_Pointer_Pointer_AnsiString(Owner0.Field30,groupname));
 Branch1:
 ;
end;

{  function GetPlayerArmiesCalcNeededByHandle(plhandle: Integer; enemyarmies: Boolean): Boolean }
function GetPlayerArmiesCalcNeededByHandle(plhandle:Integer;enemyarmies:Boolean):Boolean;stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;Selected1:Pointer;
begin
 Value0:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if (Value0=nil) then goto Branch1;
 if (enemyarmies<>False) then goto Missing;
 Result:=N0078D808_Boolean_Pointer(PField68_Pointer(Value0)^.Value);
 goto Branch2;
 Missing:
 Selected1:=N0078D808_Pointer_Pointer(PField6C_Pointer(Value0)^.Value);
 Result:=Boolean(Cardinal(Selected1));
 goto Branch2;
 Branch1:
 Selected1:=nil;
 Result:=Boolean(Cardinal(Selected1));
 Branch2:
 ;
end;

{  function GetPlayerArmyDistToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Float }
function GetPlayerArmyDistToEnemyArmyByHandle(plhandle:Integer;armyindex:Integer;enemyarmyindex:Integer):Single;stdcall;
label Missing,Branch1,Branch2;
var Owner0:TBorrowed_Keeper_69787C_Owner0;Owner1:PKeeper_69787C_Owner1;Value2:Pointer;ResultBits:Integer absolute Result;
begin
 Owner0:=TBorrowed_Keeper_69787C_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Owner0<>nil then with Owner0 do begin
 Owner1:=PKeeper_69787C_Owner1(N0078A03C_Pointer_Pointer_Integer(Owner0.Field68,armyindex));
 Value2:=N0078A03C_Pointer_Pointer_Integer(Owner0.Field6C,enemyarmyindex);
 if Owner1<>nil then with Owner1^ do begin
 if (Value2=nil) then goto Missing;
 Result:=N0078C60C_Single_Pointer_Integer_Integer(Owner0.Field68,armyindex,enemyarmyindex);
 goto Branch2;
 end;
 Missing:
 ResultBits:=0;
 goto Branch2;
 end;
 Branch1:
 ResultBits:=0;
 Branch2:
 ;
end;

{ procedure AddPlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer) }
procedure AddPlayerEnemyPlayerByHandle(plhandle:Integer;enemyplhandle:Integer);stdcall;
label Missing;
var Owner0:PKeeper_6981D0_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_6981D0_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 Value1:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,enemyplhandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 N0078EBA4_Void_Pointer_Pointer(Owner0,Value1);
 Missing:
 ;
end;

{ procedure AddPlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer) }
procedure AddPlayerFriendPlayerByHandle(plhandle:Integer;friendplhandle:Integer);stdcall;
label Missing;
var Owner0:PKeeper_698208_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_698208_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 Value1:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,friendplhandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 N0078EB44_Void_Pointer_Pointer(Owner0,Value1);
 Missing:
 ;
end;

{ procedure DeletePlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer) }
procedure DeletePlayerEnemyPlayerByHandle(plhandle:Integer;enemyplhandle:Integer);stdcall;
label Missing;
var Owner0:PKeeper_698240_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_698240_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 Value1:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,enemyplhandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 N0078EBC4_Void_Pointer_Pointer(Owner0,Value1);
 Missing:
 ;
end;

{ procedure DeletePlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer) }
procedure DeletePlayerFriendPlayerByHandle(plhandle:Integer;friendplhandle:Integer);stdcall;
label Missing;
var Owner0:PKeeper_698278_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_698278_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 Value1:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,friendplhandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 N0078EB64_Void_Pointer_Pointer(Owner0,Value1);
 Missing:
 ;
end;

{ procedure SetPlayerRaceNameByHandle(const plhnd: Integer; const racename: String) }
procedure SetPlayerRaceNameByHandle(plhnd:Integer;const racename:AnsiString);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_698370_Owner0;Value1:Pointer;
begin
 Owner0:=TBorrowed_Keeper_698370_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd));
 if Owner0=nil then goto Missing;
 Value1:=N00572DF0_Pointer_Pointer_AnsiString(N00710068_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),racename);
 if (Value1=nil) then goto Missing;
 if (Value1=Owner0.Field8) then goto Missing;
 N0078E320_Void_Pointer_Pointer(Owner0,Value1);
 Missing:
 ;
end;

{ procedure SetPlayerRaceTagByHandle(const plhnd, racetag: Integer) }
procedure SetPlayerRaceTagByHandle(plhnd:Integer;racetag:Integer);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_6983B4_Owner0;Value1:Pointer;
begin
 Owner0:=TBorrowed_Keeper_6983B4_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd));
 if Owner0=nil then goto Missing;
 Value1:=N00572DD4_Pointer_Pointer_Integer(N00710068_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),racetag);
 if (Value1=nil) then goto Missing;
 if (Value1=Owner0.Field8) then goto Missing;
 N0078E320_Void_Pointer_Pointer(Owner0,Value1);
 Missing:
 ;
end;

{ procedure SetPlayerRaceIndexByHandle(const plhnd, raceindex: Integer) }
procedure SetPlayerRaceIndexByHandle(plhnd:Integer;raceindex:Integer);stdcall;
label Missing,Branch1,Branch2;
var Input0:Integer;Owner1:TBorrowed_Keeper_6983F8_Owner1;Selected2:Pointer;
begin
 Input0:=raceindex;
 Owner1:=TBorrowed_Keeper_6983F8_Owner1(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd));
 if Owner1<>nil then with Owner1 do begin
 if (Input0<0) then goto Missing;
 if (Input0>=N00425DDC_Integer_Pointer(N00710068_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))) then goto Missing;
 Selected2:=N00572DDC_Pointer_Pointer_Integer(N00710068_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),Input0);
 goto Branch1;
 Missing:
 Selected2:=nil;
 Branch1:
 if (Selected2=nil) then goto Branch2;
 if (Selected2=Owner1.Field8) then goto Branch2;
 N0078E320_Void_Pointer_Pointer(Owner1,Selected2);
 end;
 Branch2:
 ;
end;

{ procedure SetPlayersSLogicFrmPoint(mindistance, maxdistance, maxangle: Float) }
procedure SetPlayersSLogicFrmPoint(mindistance:Single;maxdistance:Single;maxangle:Single);stdcall;
var Bits0:Integer absolute mindistance;Bits1:Integer absolute maxdistance;Bits2:Integer absolute maxangle;
begin
 PField4C_Integer(PField74_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=Bits0;
 PField48_Integer(PField74_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=Bits1;
 PField50_Integer(PField74_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=Bits2;
 ;
end;

{ procedure GetPlayersSLogicFrmPoint(var mindistance: Float; var maxdistance: Float; var maxangle: Float) }
procedure GetPlayersSLogicFrmPoint(var mindistance:Single;var maxdistance:Single;var maxangle:Single);stdcall;
var Bits0:Integer absolute mindistance;Bits1:Integer absolute maxdistance;Bits2:Integer absolute maxangle;
begin
 Bits0:=PField4C_Integer(PField74_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
 Bits1:=PField48_Integer(PField74_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
 Bits2:=PField50_Integer(PField74_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
 ;
end;

{ procedure SetAllFormationLogicsMaxWidth(cmaxwidth: Float) }
procedure SetAllFormationLogicsMaxWidth(cmaxwidth:Single);stdcall;
var Bits0:Integer absolute cmaxwidth;
begin
 PField3C_Integer(PField4C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=Bits0;
 PField3C_Integer(PField50_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=Bits0;
 PField3C_Integer(PField54_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=Bits0;
 PField3C_Integer(PField58_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=Bits0;
 PField3C_Integer(PField5C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=Bits0;
 PField3C_Integer(PField60_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=Bits0;
 PField3C_Integer(PField64_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=Bits0;
 PField3C_Integer(PField68_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=Bits0;
 ;
end;

{ procedure SetPlayerStretchLogicLinesGO(plhandle: Integer; gohandle: Integer) }
procedure SetPlayerStretchLogicLinesGO(plhandle:Integer;gohandle:Integer);stdcall;
label Missing;
var Value0:Pointer;Owner1:PKeeper_6992C8_Owner1;
begin
 Value0:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if (Value0=nil) then goto Missing;
 Owner1:=PKeeper_6992C8_Owner1(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 PField4C_Pointer(PField48_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=Owner1;
 Missing:
 ;
end;

{  function SLogicGetTrackPointsCount: Integer }
function SLogicGetTrackPointsCount():Integer;stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Result:=PField8_Integer(PField24_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value)^.Value;
 Exit;
 Missing:
 Result:=-1;
 ;
end;

{  function GetPlayerCountOfGroupsByHandle(plhandle: Integer): Integer }
function GetPlayerCountOfGroupsByHandle(plhandle:Integer):Integer;stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;Value1:Pointer;Selected2:Integer;
begin
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Branch1;
 Value1:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if (Value1=nil) then goto Missing;
 Result:=N00425DDC_Integer_Pointer(PField30_Pointer(Value1)^.Value);
 goto Branch2;
 Missing:
 Selected2:=0;
 Result:=Selected2;
 goto Branch2;
 Branch1:
 Selected2:=0;
 Result:=Selected2;
 Branch2:
 ;
end;

{ procedure FastClearPlayers(const pathdatathreadsafeclean: Boolean) }
procedure FastClearPlayers(pathdatathreadsafeclean:Boolean);stdcall;
label Missing;
begin
 if (pathdatathreadsafeclean=False) then goto Missing;
 N007D75B8_Void_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
 Missing:
 ;
end;

{  function IsExistsGameObjectProperty(const racename: String; const basename: String): Boolean }
function IsExistsGameObjectProperty(const racename:AnsiString;const basename:AnsiString):Boolean;stdcall;
label Missing,Branch1,Branch2,Branch3,Branch4,Branch5;
var Value0:Pointer;Selected1:Pointer;Selected2:Pointer;Selected3:Byte;
begin
 Value0:=N00572DF0_Pointer_Pointer_AnsiString(N00710068_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),racename);
 if (Value0=nil) then goto Missing;
 Selected1:=PField34_Pointer(Value0)^.Value;
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2:=N00573F58_Pointer_Pointer_AnsiString(Selected1,basename);
 goto Branch3;
 Branch2:
 Selected2:=nil;
 Branch3:
 if (Selected2=nil) then goto Branch4;
 Selected3:=Byte(1);
 Result:=Boolean(Selected3);
 goto Branch5;
 Branch4:
 Selected3:=Byte(0);
 Result:=Boolean(Selected3);
 Branch5:
 ;
end;

{ procedure SetPlayerGlobalBeforeSaveStateName(plhnd: Integer; state: String) }
procedure SetPlayerGlobalBeforeSaveStateName(plhnd:Integer;state:AnsiString);stdcall;
label Missing;
var Owner0:PKeeper_69A0E8_Owner0;
begin
 Owner0:=PKeeper_69A0E8_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd));
 if Owner0<>nil then with Owner0^ do begin
 PField58_AnsiString(Owner0)^.Value:=state;
 end;
 Missing:
 ;
end;

{ procedure SetPlayerGlobalAfterLoadStateName(plhnd: Integer; state: String) }
procedure SetPlayerGlobalAfterLoadStateName(plhnd:Integer;state:AnsiString);stdcall;
label Missing;
var Owner0:PKeeper_69A178_Owner0;
begin
 Owner0:=PKeeper_69A178_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd));
 if Owner0<>nil then with Owner0^ do begin
 PField5C_AnsiString(Owner0)^.Value:=state;
 end;
 Missing:
 ;
end;

{ procedure SetPlayerGroupsBeforeSaveStateName(plhnd: Integer; state: String) }
procedure SetPlayerGroupsBeforeSaveStateName(plhnd:Integer;state:AnsiString);stdcall;
label Missing;
var Owner0:PKeeper_69A208_Owner0;
begin
 Owner0:=PKeeper_69A208_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd));
 if Owner0<>nil then with Owner0^ do begin
 PField60_AnsiString(Owner0)^.Value:=state;
 end;
 Missing:
 ;
end;

{ procedure SetPlayerGroupsAfterLoadStateName(plhnd: Integer; state: String) }
procedure SetPlayerGroupsAfterLoadStateName(plhnd:Integer;state:AnsiString);stdcall;
label Missing;
var Owner0:PKeeper_69A298_Owner0;
begin
 Owner0:=PKeeper_69A298_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd));
 if Owner0<>nil then with Owner0^ do begin
 PField64_AnsiString(Owner0)^.Value:=state;
 end;
 Missing:
 ;
end;

{  function GetPlayerProgressSectionMaxByHandle(plhnd: Integer): Integer }
function GetPlayerProgressSectionMaxByHandle(plhnd:Integer):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd);
 if (Value0=nil) then goto Missing;
 Result:=PField20_Integer(PField18_Pointer(Value0)^.Value)^.Value;
 goto Branch1;
 Missing:
 Result:=PField0_Integer(NativeSlot_008FC5EC)^.Value;
 Branch1:
 ;
end;

{  function GetPlayerProgressSectionIndexByInterval(plhnd, psinterval: Integer): Integer }
function GetPlayerProgressSectionIndexByInterval(plhnd:Integer;psinterval:Integer):Integer;stdcall;
label Missing,Branch1;
var Value0:TBorrowed_69A4D0_Value0;
begin
 Value0:=TBorrowed_69A4D0_Value0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd));
 if (Value0=nil) then goto Missing;
 Result:=N0078DE6C_Integer_Pointer_Integer(Value0.Field18,psinterval);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function GetOrAddPlayerProgressSectionByInterval(plhnd, psinterval: Integer): Integer }
function GetOrAddPlayerProgressSectionByInterval(plhnd:Integer;psinterval:Integer):Integer;stdcall;
label Missing,Branch1;
var Value0:TBorrowed_69A4F8_Value0;
begin
 Value0:=TBorrowed_69A4F8_Value0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd));
 if (Value0=nil) then goto Missing;
 Result:=N0078DD40_Integer_Pointer_Integer(Value0.Field18,psinterval);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function GetProgressPlayersPerformance: Float }
function GetProgressPlayersPerformance():Single;stdcall;
begin
 Result:=PField90_Double(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
 ;
end;

{  function GetMapWidth(): Integer }
function GetMapWidth():Integer;stdcall;
label Missing;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 Result:=PField8_Integer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
 Exit;
 Missing:
 Result:=1;
 ;
end;

{  function GetMapHeight(): Integer }
function GetMapHeight():Integer;stdcall;
label Missing;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 Result:=PFieldC_Integer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
 Exit;
 Missing:
 Result:=1;
 ;
end;

{  function GetAIRegionNameByIndex(index: Integer): String }
function GetAIRegionNameByIndex(index:Integer):AnsiString;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Owner1:TBorrowed_Keeper_6A9D84_Owner1;
begin
 Value0:=N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Owner1:=TBorrowed_Keeper_6A9D84_Owner1(N00768D30_Pointer_Pointer_Integer(PField34_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,index));
 goto Branch1;
 Missing:
 Owner1:=TBorrowed_Keeper_6A9D84_Owner1(nil);
 Branch1:
 if Owner1=nil then goto Branch2;
 Result:=Owner1.FieldC;
 goto Branch3;
 Branch2:
 Result:='';
 Branch3:
 ;
end;

{  function GetAIRegionEnabled(const name: String): Boolean }
function GetAIRegionEnabled(const name:AnsiString):Boolean;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Selected1:Pointer;Selected2:Boolean;
begin
 Value0:=N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N00768E04_Pointer_Pointer_AnsiString(PField34_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2:=PField10_Boolean(Selected1)^.Value;
 Result:=Selected2;
 goto Branch3;
 Branch2:
 Selected2:=False;
 Result:=Selected2;
 Branch3:
 ;
end;

{ procedure SetAIRegionEnabled(const name: String; enabled: Boolean) }
procedure SetAIRegionEnabled(const name:AnsiString;enabled:Boolean);stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;Selected1:Pointer;
begin
 Value0:=N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N00768E04_Pointer_Pointer_AnsiString(PField34_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 PField10_Byte(Selected1)^.Value:=Byte(enabled);
 Branch2:
 ;
end;

{  function GetAIRegionCountOfGameObjects(const name: String): Integer }
function GetAIRegionCountOfGameObjects(const name:AnsiString):Integer;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Selected1:Pointer;Selected2:Pointer;
begin
 Value0:=N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N00768E04_Pointer_Pointer_AnsiString(PField34_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2:=N00767FF0_Pointer_Pointer(Selected1);
 Result:=Integer(Selected2);
 goto Branch3;
 Branch2:
 Selected2:=nil;
 Result:=Integer(Selected2);
 Branch3:
 ;
end;

{  function AIRegionDoScanObjects(const name: String): Integer }
function AIRegionDoScanObjects(const name:AnsiString):Integer;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Owner1:PKeeper_6A9F44_Owner1;Selected2:Pointer;
begin
 Value0:=N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Owner1:=PKeeper_6A9F44_Owner1(N00768E04_Pointer_Pointer_AnsiString(PField34_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name));
 goto Branch1;
 Missing:
 Owner1:=PKeeper_6A9F44_Owner1(nil);
 Branch1:
 if Owner1=nil then goto Branch2;
 N00768824_Void_Pointer_Byte_Integer(Owner1,Byte(1),0);
 Selected2:=N00767FF0_Pointer_Pointer(Owner1);
 Result:=Integer(Selected2);
 goto Branch3;
 Branch2:
 Selected2:=nil;
 Result:=Integer(Selected2);
 Branch3:
 ;
end;

{ procedure AIRegionDoClearObjects(const name: String) }
procedure AIRegionDoClearObjects(const name:AnsiString);stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;Selected1:Pointer;
begin
 Value0:=N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N00768E04_Pointer_Pointer_AnsiString(PField34_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 N00767FDC_Void_Pointer(Selected1);
 Branch2:
 ;
end;

{  function GetAIRegionCountOfGroups(const name: String): Integer }
function GetAIRegionCountOfGroups(const name:AnsiString):Integer;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Selected1:Pointer;Selected2:Pointer;
begin
 Value0:=N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N00768E04_Pointer_Pointer_AnsiString(PField34_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2:=N007680CC_Pointer_Pointer(Selected1);
 Result:=Integer(Selected2);
 goto Branch3;
 Branch2:
 Selected2:=nil;
 Result:=Integer(Selected2);
 Branch3:
 ;
end;

{  function GetAIRegionGRHandleByGroupIndex(const name: String; groupindex: Integer): Integer }
function GetAIRegionGRHandleByGroupIndex(const name:AnsiString;groupindex:Integer):Integer;stdcall;
label Missing,Branch1,Branch2,Branch3,Branch4,Branch5;
var Value0:Pointer;Selected1:Pointer;Selected2:Pointer;Selected3:Pointer;
begin
 Value0:=N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N00768E04_Pointer_Pointer_AnsiString(PField34_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2:=N00766CFC_Pointer_Pointer_Integer(Selected1,groupindex);
 goto Branch3;
 Branch2:
 Selected2:=nil;
 Branch3:
 if (Selected2=nil) then goto Branch4;
 Selected3:=N007B03C0_Pointer_Pointer(Selected2);
 Result:=Integer(Selected3);
 goto Branch5;
 Branch4:
 Selected3:=nil;
 Result:=Integer(Selected3);
 Branch5:
 ;
end;

{  function GetAIRegionObjectExists(const name: String; const playername: String): Boolean }
function GetAIRegionObjectExists(const name:AnsiString;const playername:AnsiString):Boolean;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Selected1:Pointer;Selected2:Pointer;
begin
 Value0:=N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N00768E04_Pointer_Pointer_AnsiString(PField34_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2:=N00768AB4_Pointer_Pointer_AnsiString(Selected1,playername);
 Result:=Boolean(Cardinal(Selected2));
 goto Branch3;
 Branch2:
 Selected2:=nil;
 Result:=Boolean(Cardinal(Selected2));
 Branch3:
 ;
end;

{  function GetAIRegionObjectExists2(const name: String; const playername: String; const basename: String): Boolean }
function GetAIRegionObjectExists2(const name:AnsiString;const playername:AnsiString;const basename:AnsiString):Boolean;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Selected1:Pointer;Selected2:Pointer;
begin
 Value0:=N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N00768E04_Pointer_Pointer_AnsiString(PField34_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2:=N00768ACC_Pointer_Pointer_AnsiString_AnsiString(Selected1,playername,basename);
 Result:=Boolean(Cardinal(Selected2));
 goto Branch3;
 Branch2:
 Selected2:=nil;
 Result:=Boolean(Cardinal(Selected2));
 Branch3:
 ;
end;

{  function GetAIRegionObjectIndex(const name: String; const playername: String; const basename: String): Integer }
function GetAIRegionObjectIndex(const name:AnsiString;const playername:AnsiString;const basename:AnsiString):Integer;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Selected1:Pointer;
begin
 Value0:=N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N00768E04_Pointer_Pointer_AnsiString(PField34_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Result:=N00768B18_Integer_Pointer_AnsiString_AnsiString(Selected1,playername,basename);
 goto Branch3;
 Branch2:
 Result:=-1;
 Branch3:
 ;
end;

{  function GetAIRegionGroupExists(const name: String; const playername: String): Boolean }
function GetAIRegionGroupExists(const name:AnsiString;const playername:AnsiString):Boolean;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Selected1:Pointer;Selected2:Pointer;
begin
 Value0:=N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N00768E04_Pointer_Pointer_AnsiString(PField34_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2:=N00768C08_Pointer_Pointer_AnsiString(Selected1,playername);
 Result:=Boolean(Cardinal(Selected2));
 goto Branch3;
 Branch2:
 Selected2:=nil;
 Result:=Boolean(Cardinal(Selected2));
 Branch3:
 ;
end;

{  function GetAIRegionGroupExists2(const name: String; const playername: String; const groupname: String): Boolean }
function GetAIRegionGroupExists2(const name:AnsiString;const playername:AnsiString;const groupname:AnsiString):Boolean;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Selected1:Pointer;Selected2:Pointer;
begin
 Value0:=N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N00768E04_Pointer_Pointer_AnsiString(PField34_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2:=N00768C20_Pointer_Pointer_AnsiString_AnsiString(Selected1,playername,groupname);
 Result:=Boolean(Cardinal(Selected2));
 goto Branch3;
 Branch2:
 Selected2:=nil;
 Result:=Boolean(Cardinal(Selected2));
 Branch3:
 ;
end;

{  function GetAIRegionGroupIndex(const name: String; const playername: String; const groupname: String): Integer }
function GetAIRegionGroupIndex(const name:AnsiString;const playername:AnsiString;const groupname:AnsiString):Integer;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Selected1:Pointer;
begin
 Value0:=N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected1:=N00768E04_Pointer_Pointer_AnsiString(PField34_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Result:=N00768C6C_Integer_Pointer_AnsiString_AnsiString(Selected1,playername,groupname);
 goto Branch3;
 Branch2:
 Result:=-1;
 Branch3:
 ;
end;

{  function GetAIRegionNotifyStateName(const name: String):String }
function GetAIRegionNotifyStateName(const name:AnsiString):AnsiString;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Owner1:TBorrowed_Keeper_6AA2EC_Owner1;
begin
 Value0:=N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Owner1:=TBorrowed_Keeper_6AA2EC_Owner1(N00768E04_Pointer_Pointer_AnsiString(PField34_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name));
 goto Branch1;
 Missing:
 Owner1:=TBorrowed_Keeper_6AA2EC_Owner1(nil);
 Branch1:
 if Owner1=nil then goto Branch2;
 Result:=Owner1.Field60;
 goto Branch3;
 Branch2:
 Result:='';
 Branch3:
 ;
end;

{  function GetProjectMode(): String }
function GetProjectMode():AnsiString;stdcall;
label Missing,Branch1;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 Result:=N00789B54_AnsiString_Byte(PField74_Byte(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
 goto Branch1;
 Missing:
 Result:=N00789B54_AnsiString_Integer(0);
 Branch1:
 ;
end;

{ procedure MapWorldUpdateTerrainData(tag: Integer; deltaheight: Float) }
procedure MapWorldUpdateTerrainData(tag:Integer;deltaheight:Single);stdcall;
label Missing;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 N007D8A14_Void_Pointer_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
 Missing:
 ;
end;

{  function GetCountOfRaces(): Integer }
function GetCountOfRaces():Integer;stdcall;
label Missing;
var Value0:Integer;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 Value0:=N00572EE0_Integer_Pointer(N00710068_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
 Missing:
 Result:=Value0;
 ;
end;

{  function GetIndexOfObjectByBaseName(const racename: String; const basename: String): Integer }
function GetIndexOfObjectByBaseName(const racename:AnsiString;const basename:AnsiString):Integer;stdcall;
label Missing,Branch1;
var Value0:TBorrowed_6AA814_Value0;
begin
 Value0:=TBorrowed_6AA814_Value0(N00572DF0_Pointer_Pointer_AnsiString(N00710068_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),racename));
 if (Value0=nil) then goto Missing;
 Result:=N00573F18_Integer_Pointer_AnsiString(Value0.Field34,basename);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function GameObjectRayCast(x: Float; z: Float): Integer }
function GameObjectRayCast(x:Single;z:Single):Integer;stdcall;
begin
 TDispatch48_Void_NoArgs(PField5C_Pointer(N00705944_Pointer_NoArgs)^.Value).Invoke;
 N008233F4_Void_Pointer_Pointer_Single_Single(N00710238_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),PField5C_Pointer(N00705944_Pointer_NoArgs)^.Value,x,z);
 Result:=PFieldC_Integer(PField5C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
 ;
end;

{  function GameObjectRayCastByRadius(x, y, radius: Float): Integer }
function GameObjectRayCastByRadius(x:Single;y:Single;radius:Single):Integer;stdcall;
begin
 TDispatch48_Void_NoArgs(PField5C_Pointer(N00705944_Pointer_NoArgs)^.Value).Invoke;
 N008231C0_Void_Pointer_Pointer_Single_Single_Single(N00710238_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),PField5C_Pointer(N00705944_Pointer_NoArgs)^.Value,x,y,radius);
 Result:=PFieldC_Integer(PField5C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
 ;
end;

{ procedure GetStretchCoord(var x: Float; var y: Float; var z: Float) }
procedure GetStretchCoord(var x:Single;var y:Single;var z:Single);stdcall;
var Bits0:Integer absolute x;Bits1:Integer absolute y;Bits2:Integer absolute z;
begin
 Bits0:=PField154_Integer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
 Bits1:=PField158_Integer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
 Bits2:=PField15C_Integer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
 ;
end;

{ procedure SetStretchBrushFadeTime(value: Float) }
procedure SetStretchBrushFadeTime(value:Single);stdcall;
begin
 N00795D64_Void_Pointer_Single(N00742070_Pointer_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value),value);
 ;
end;

{ procedure SetStretchBrushFadeInTime(value: Float) }
procedure SetStretchBrushFadeInTime(value:Single);stdcall;
begin
 N00795DC0_Void_Pointer_Single(N00742070_Pointer_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value),value);
 ;
end;

{ procedure GetStretchBrushDirection(var dirx: Float; var diry: Float; var dirz: Float) }
procedure GetStretchBrushDirection(var dirx:Single;var diry:Single;var dirz:Single);stdcall;
label Missing;
var Data0:TBorrowed_6AB0E8_Data0;Bits0:Integer absolute dirx;Bits1:Integer absolute diry;Bits2:Integer absolute dirz;
begin
 if (PField120_Cardinal(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value=0) then goto Missing;
 Data0:=TBorrowed_6AB0E8_Data0(PField120_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
 Bits0:=Data0.Field10;
 Bits1:=Data0.Field14;
 Bits2:=Data0.Field18;
 Missing:
 ;
end;

{ procedure SetStretchBrushLockedStart(startx, starty, startz: Float) }
procedure SetStretchBrushLockedStart(startx:Single;starty:Single;startz:Single);stdcall;
var Vector0:TVector3;Data1:TBorrowed_6AB4FC_Data1;Vector0Bits:TVector3Bits absolute Vector0;
begin
 N004A2144_Void_Pointer_Single_Single_Single(@Vector0,startx,starty,startz);
 Data1:=TBorrowed_6AB4FC_Data1(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
 Data1.Field164:=Vector0Bits.X;
 Data1.Field168:=Vector0Bits.Y;
 Data1.Field16C:=Vector0Bits.Z;
 ;
end;

{ procedure SetStretchBrushLockedEnd(endx, endy, endz: Float) }
procedure SetStretchBrushLockedEnd(endx:Single;endy:Single;endz:Single);stdcall;
var Vector0:TVector3;Data1:TBorrowed_6AB540_Data1;Vector0Bits:TVector3Bits absolute Vector0;
begin
 N004A2144_Void_Pointer_Single_Single_Single(@Vector0,endx,endy,endz);
 Data1:=TBorrowed_6AB540_Data1(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
 Data1.Field170:=Vector0Bits.X;
 Data1.Field174:=Vector0Bits.Y;
 Data1.Field178:=Vector0Bits.Z;
 ;
end;

{ procedure SetStretchBrushLockedOffsetDir(dirx, diry, dirz: Float) }
procedure SetStretchBrushLockedOffsetDir(dirx:Single;diry:Single;dirz:Single);stdcall;
var Vector0:TVector3;Data1:TBorrowed_6AB5A0_Data1;Vector0Bits:TVector3Bits absolute Vector0;
begin
 N004A2144_Void_Pointer_Single_Single_Single(@Vector0,dirx,diry,dirz);
 Data1:=TBorrowed_6AB5A0_Data1(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
 Data1.Field180:=Vector0Bits.X;
 Data1.Field184:=Vector0Bits.Y;
 Data1.Field188:=Vector0Bits.Z;
 ;
end;

{ function GetUserStretchGroupByIndex(index: integer): Integer }
function GetUserStretchGroupByIndex(index:Integer):Integer;stdcall;
label Missing,Branch1;
var Input0:Integer;Selected1:Pointer;
begin
 Input0:=index;
 if (Input0<0) then goto Missing;
 if (Input0>=N0079AF6C_Integer_Pointer(PField130_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)) then goto Missing;
 Selected1:=N007B03C0_Pointer_Pointer(PField4_Pointer(N0079AC88_Pointer_Pointer_Integer(PField4_Pointer(PField130_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value,Input0))^.Value);
 Result:=Integer(Selected1);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Result:=Integer(Selected1);
 Branch1:
 ;
end;

{ function GetUserStretchIntGameObjectHandleByIndex(index: integer): Integer }
function GetUserStretchIntGameObjectHandleByIndex(index:Integer):Integer;stdcall;
label Missing,Branch1;
var Input0:Integer;Selected1:Pointer;
begin
 Input0:=index;
 if (Input0<0) then goto Missing;
 if (Input0>=N0079AF6C_Integer_Pointer(PField130_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)) then goto Missing;
 Selected1:=PField54_Pointer(N0079AC88_Pointer_Pointer_Integer(PField4_Pointer(PField130_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value,Input0))^.Value;
 Result:=Integer(Selected1);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Result:=Integer(Selected1);
 Branch1:
 ;
end;

{ procedure GetUserStretchIntCoordByIndex(index: integer; var x,y,z: Float) }
procedure GetUserStretchIntCoordByIndex(index:Integer;var x:Single;var y:Single;var z:Single);stdcall;
label Missing;
var Input0:Integer;Bits1:Integer absolute x;Bits2:Integer absolute y;Bits3:Integer absolute z;
begin
 Input0:=index;
 if (Input0<0) then goto Missing;
 if (Input0>=N0079AF6C_Integer_Pointer(PField130_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)) then goto Missing;
 Bits1:=PField58_Integer(N0079AC88_Pointer_Pointer_Integer(PField4_Pointer(PField130_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value,Input0))^.Value;
 Bits2:=PField5C_Integer(N0079AC88_Pointer_Pointer_Integer(PField4_Pointer(PField130_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value,Input0))^.Value;
 Bits3:=PField60_Integer(N0079AC88_Pointer_Pointer_Integer(PField4_Pointer(PField130_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value,Input0))^.Value;
 Missing:
 ;
end;

{ procedure SetPickedObjectsTargetPosition(x: Float; y: Float; z: Float) }
procedure SetPickedObjectsTargetPosition(x:Single;y:Single;z:Single);stdcall;
label Missing;
var Vector0:TVector3;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 Vector0.X:=x;
 Vector0.Y:=y;
 Vector0.Z:=z;
 N005F2A70_Void_Pointer_Pointer(PField8_Pointer(PFieldF0_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value,@Vector0);
 Missing:
 ;
end;

{ procedure LoadMapNeeded(const filename: String) }
procedure LoadMapNeeded(const filename:AnsiString);stdcall;
begin
 PFieldEC_AnsiString(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value:=filename;
 PFieldEA_Byte(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value:=Byte(1);
 ;
end;

{ procedure RestartApplication }
procedure RestartApplication();stdcall;
begin
 PField0_Byte(NativeSlot_008FC9D8)^.Value:=Byte(1);
 PFieldF0_Byte(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value:=Byte(1);
 ;
end;

{ procedure GetShadowMapPolygonOffset(var scale, bias: Float) }
procedure GetShadowMapPolygonOffset(var scale:Single;var bias:Single);stdcall;
var Bits0:Integer absolute scale;Bits1:Integer absolute bias;
begin
 Bits0:=PFieldCC_Integer(PFieldC4_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
 Bits1:=PFieldD0_Integer(PFieldC4_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
 ;
end;

{ procedure SetShadowMapPolygonOffset(scale, bias: Float) }
procedure SetShadowMapPolygonOffset(scale:Single;bias:Single);stdcall;
var Bits0:Integer absolute scale;Bits1:Integer absolute bias;
begin
 PFieldCC_Integer(PFieldC4_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=Bits0;
 PFieldD0_Integer(PFieldC4_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=Bits1;
 ;
end;

{ procedure GetPickPosition(var x: Float; var y: Float; var z: Float) }
procedure GetPickPosition(var x:Single;var y:Single;var z:Single);stdcall;
var Bits0:Integer absolute x;Bits1:Integer absolute y;
begin
 Bits0:=PFieldC4_Integer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
 Bits1:=PFieldCC_Integer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
 z:=-(PFieldC8_Single(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
 ;
end;

{  function GetCurrentTime(): Float }
function GetCurrentTime():Single;stdcall;
label Missing;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 Result:=PField50_Double(PField70_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
 Missing:
 ;
end;

{ procedure ProjectLoadLodActor(const lodactorname: String) }
procedure ProjectLoadLodActor(const lodactorname:AnsiString);stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N00567E5C_Pointer_Pointer_AnsiString(PFieldA0_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,lodactorname);
 if (Value0=nil) then goto Missing;
 N00567A88_Void_Pointer_Byte(Value0,Byte(1));
 Missing:
 ;
end;

{ procedure ProjectLoadDecalMaterial(const libmat: String) }
procedure ProjectLoadDecalMaterial(const libmat:AnsiString);stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N00870B20_Pointer_Pointer_AnsiString(PField1C_Pointer(PField5C_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value,libmat);
 if (Value0=nil) then goto Missing;
 N004F08F8_Void_Pointer_Byte(Value0,Byte(1));
 Missing:
 ;
end;

{  function SetProjectOptionAsInteger(const aoption: String; const avalue: Integer): Boolean }
function SetProjectOptionAsInteger(const aoption:AnsiString;avalue:Integer):Boolean;stdcall;
var Text1:AnsiString;Value1:Boolean;
begin
 Text1:=N0040C758_AnsiString_Integer(avalue);
 Value1:=N006ACECC_Boolean_AnsiString_AnsiString_Stdcall(aoption,Text1);
 Result:=Value1;
 ;
end;

{  function SetProjectOptionAsBoolean(const aoption: String; const avalue: Boolean): Boolean }
function SetProjectOptionAsBoolean(const aoption:AnsiString;avalue:Boolean):Boolean;stdcall;
var Text1:AnsiString;Value1:Boolean;
begin
 Text1:=N0040CBFC_AnsiString_Boolean_Integer(avalue,0);
 Value1:=N006ACECC_Boolean_AnsiString_AnsiString_Stdcall(aoption,Text1);
 Result:=Value1;
 ;
end;

{  function GameManagerIsStretchBrushMode:Boolean }
function GameManagerIsStretchBrushMode():Boolean;stdcall;
label Missing,Branch1;
var Value0:Boolean;Value1:Boolean;
begin
 Value0:=N007415A0_Boolean_Pointer_Byte(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,Byte(2));
 if not (Value0) then goto Missing;
 Value1:=N00742A48_Boolean_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
 if (Value1) then goto Branch1;
 Missing:
 Result:=False;
 Exit;
 Branch1:
 Result:=Boolean(Byte(1));
 ;
end;

{  function GameManagerIsBrushMode:Boolean }
function GameManagerIsBrushMode():Boolean;stdcall;
label Missing;
var Value0:Boolean;Value1:Boolean;
begin
 Value0:=N007415A0_Boolean_Pointer_Byte(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,Byte(2));
 if (Value0) then goto Missing;
 Value1:=N007415A0_Boolean_Pointer_Byte(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,Byte(1));
 if (Value1) then goto Missing;
 Result:=False;
 Exit;
 Missing:
 Result:=Boolean(Byte(1));
 ;
end;

{ procedure GameManagerStartBrush }
procedure GameManagerStartBrush();stdcall;
begin
 N00742A2C_Void_Pointer_Integer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,0);
 N00742688_Void_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
 ;
end;

{ procedure GameManagerStartSelection(const smode: String) }
procedure GameManagerStartSelection(const smode:AnsiString);stdcall;
begin
 N00742518_Void_Pointer_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,N00846F5C_Pointer_AnsiString(smode));
 ;
end;

{ procedure GameManagerCancelSelection }
procedure GameManagerCancelSelection();stdcall;
begin
 N00742628_Void_Pointer_Byte(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,Byte(1));
 ;
end;

{  function GameManagerIsSelectionMode:Boolean }
function GameManagerIsSelectionMode():Boolean;stdcall;
begin
 Result:=N007415A0_Boolean_Pointer_Byte(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,Byte(3));
 ;
end;

{  function GetGameManagerPickingMode: String }
function GetGameManagerPickingMode():AnsiString;stdcall;
begin
 Result:=N00846F3C_AnsiString_Byte(PField119_Byte(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
 ;
end;

{  function GetLocaleTableFileName: String }
function GetLocaleTableFileName():AnsiString;stdcall;
begin
 Result:=N00753D44_AnsiString_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
 ;
end;

{  function GetLocaleTableListFileName: String }
function GetLocaleTableListFileName():AnsiString;stdcall;
begin
 Result:=N00753CA0_AnsiString_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
 ;
end;

{  function GetLocaleTableItem(const skey: String): String }
function GetLocaleTableItem(const skey:AnsiString):AnsiString;stdcall;
begin
 Result:=N005DDBE8_AnsiString_Pointer_AnsiString(PField138_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,skey);
 ;
end;

{  function AddLocaleTableList(const id, filename: String): Integer }
function AddLocaleTableList(const id:AnsiString;const filename:AnsiString):Integer;stdcall;
var Owner0:PKeeper_6AE798_Owner0;
begin
 Owner0:=PKeeper_6AE798_Owner0(N005DE0BC_Pointer_Pointer(PField13C_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value));
 N005DDFD0_Void_Pointer_AnsiString_AnsiString(PField13C_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,id,filename);
 Result:=Integer(Owner0);
 ;
end;

{ procedure DeleteLocaleTableList(const ind: Integer) }
procedure DeleteLocaleTableList(ind:Integer);stdcall;
label Missing;
var Input0:Integer;
begin
 Input0:=ind;
 if (Input0<0) then goto Missing;
 if (Input0>=N005DE0BC_Integer_Pointer(PField13C_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)) then goto Missing;
 N005DE0B0_Void_Pointer_Integer(PField13C_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0);
 Missing:
 ;
end;

{ procedure SetAIRegionNameByHandle(const reghnd: Integer; name: String) }
procedure SetAIRegionNameByHandle(reghnd:Integer;name:AnsiString);stdcall;
label Missing;
var Owner0:PKeeper_6AEF4C_Owner0;
begin
 Owner0:=PKeeper_6AEF4C_Owner0(N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd));
 if Owner0<>nil then with Owner0^ do begin
 PFieldC_AnsiString(Owner0)^.Value:=name;
 end;
 Missing:
 ;
end;

{  function GetAIRegionIndexByHandle(const reghnd: Integer): Integer }
function GetAIRegionIndexByHandle(reghnd:Integer):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if (Value0=nil) then goto Missing;
 Result:=N00425A7C_Integer_Pointer(Value0);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function CreateAIRegion(const name: String): Integer }
function CreateAIRegion(const name:AnsiString):Integer;stdcall;
var Owner0:TBorrowed_Keeper_6AF038_Owner0;
begin
 Owner0:=TBorrowed_Keeper_6AF038_Owner0(N00768DEC_Pointer_Pointer(PField34_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value));
 Owner0.FieldC:=name;
 Result:=Integer(Owner0);
 ;
end;

{  function GetAIRegionGRHandleByGroupIndexByHandle(const reghnd: Integer; groupindex: Integer): Integer }
function GetAIRegionGRHandleByGroupIndexByHandle(reghnd:Integer;groupindex:Integer):Integer;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0:Pointer;Selected1:Pointer;Selected2:Pointer;
begin
 Value0:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if (Value0=nil) then goto Missing;
 Selected1:=N00766CFC_Pointer_Pointer_Integer(Value0,groupindex);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2:=N007B03C0_Pointer_Pointer(Selected1);
 Result:=Integer(Selected2);
 goto Branch3;
 Branch2:
 Selected2:=nil;
 Result:=Integer(Selected2);
 Branch3:
 ;
end;

{  function AIRegionDoScanObjectsByHandle(const reghnd: Integer): Integer }
function AIRegionDoScanObjectsByHandle(reghnd:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_6AF14C_Owner0;Selected1:Pointer;
begin
 Owner0:=PKeeper_6AF14C_Owner0(N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd));
 if Owner0=nil then goto Missing;
 N00768824_Void_Pointer_Byte_Integer(Owner0,Byte(1),0);
 Selected1:=N00767FF0_Pointer_Pointer(Owner0);
 Result:=Integer(Selected1);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Result:=Integer(Selected1);
 Branch1:
 ;
end;

{ procedure AIRegionDoUpdateObject(const reghnd, gohnd: Integer; const notify: boolean) }
procedure AIRegionDoUpdateObject(reghnd:Integer;gohnd:Integer;notify:Boolean);stdcall;
label Missing,Branch1;
var Input0:Integer;Owner1:PKeeper_6AF1B4_Owner1;Value1:Pointer;Bits2:Integer absolute notify;
begin
 Input0:=Bits2;
 Owner1:=PKeeper_6AF1B4_Owner1(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 Value1:=N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd);
 if (Value1=nil) then goto Missing;
 N0076857C_Void_Pointer_Pointer_Integer(Value1,Owner1,Input0);
 goto Branch1;
 Missing:
 N007693AC_Void_Pointer_Pointer_Integer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs),Owner1,Input0);
 Branch1:
 ;
end;

{ procedure SetAIRegionNotifyStateNameByHandle(const reghnd: Integer; state: String) }
procedure SetAIRegionNotifyStateNameByHandle(reghnd:Integer;state:AnsiString);stdcall;
label Missing;
var Owner0:PKeeper_6AF254_Owner0;
begin
 Owner0:=PKeeper_6AF254_Owner0(N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd));
 if Owner0<>nil then with Owner0^ do begin
 PField60_AnsiString(Owner0)^.Value:=state;
 end;
 Missing:
 ;
end;

{ procedure DeleteAIRegionByHandle(const reghnd: Integer) }
procedure DeleteAIRegionByHandle(reghnd:Integer);stdcall;
label Missing;
var Owner0:PKeeper_6AF348_Owner0;
begin
 Owner0:=PKeeper_6AF348_Owner0(N0070631C_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,reghnd));
 if Owner0=nil then goto Missing;
 N004260DC_Void_Pointer_Pointer(PField34_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,N00425A7C_Pointer_Pointer(Owner0));
 Missing:
 ;
end;

{ procedure SetTerrainBordersStep(step: Float) }
procedure SetTerrainBordersStep(step:Single);stdcall;
begin
 N007790BC_Void_Pointer_Single(PFieldE8_Pointer(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,step);
 ;
end;

{  function GetClimaticZoneIndexByParams(const tile: Integer): Integer }
function GetClimaticZoneIndexByParams(tile:Integer):Integer;stdcall;
label Missing,Branch1;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 Result:=N00731C38_Integer_Pointer_Integer(PField4C_Pointer(PField1A8_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,tile);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{ procedure GetGameObjectsInAreaFloat(const x, y: Float; const rad: Float; playername: String) }
procedure GetGameObjectsInAreaFloat(x:Single;y:Single;rad:Single;playername:AnsiString);stdcall;
label Missing;
var Owner0:PKeeper_6B1980_Owner0;
begin
 TDispatch48_Void_NoArgs(PField54_Pointer(N00705944_Pointer_NoArgs)^.Value).Invoke;
 Owner0:=PKeeper_6B1980_Owner0(N0078F90C_Pointer_Pointer_AnsiString(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,playername));
 if Owner0<>nil then with Owner0^ do begin
 N00823A60_Void_Pointer_Pointer_Integer_Single_Single_Single_Integer_Pointer(N00710238_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),PField54_Pointer(N00705944_Pointer_NoArgs)^.Value,0,x,y,rad,1,Owner0);
 end;
 Missing:
 ;
end;

{ procedure GetGameObjectsInAreaByHandle(const x, y, rad: Float; plhnd: Integer) }
procedure GetGameObjectsInAreaByHandle(x:Single;y:Single;rad:Single;plhnd:Integer);stdcall;
label Missing;
var Owner0:PKeeper_6B1A0C_Owner0;
begin
 TDispatch48_Void_NoArgs(PField54_Pointer(N00705944_Pointer_NoArgs)^.Value).Invoke;
 Owner0:=PKeeper_6B1A0C_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd));
 if Owner0=nil then goto Missing;
 N00823A60_Void_Pointer_Pointer_Integer_Single_Single_Single_Integer_Pointer(N00710238_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),PField54_Pointer(N00705944_Pointer_NoArgs)^.Value,0,x,y,rad,1,Owner0);
 Missing:
 ;
end;

{ procedure GetGameObjectsInRadius(x, y, r: Float; justcollision, justvisible: Boolean; justplayerhnd, justracetag, justsrcplayerhnd: Integer; justenemy, justfriend, justneutral, justnotenemy, justnotfriend, justnotneutral: Boolean) }
procedure GetGameObjectsInRadius(x:Single;y:Single;r:Single;justcollision:Boolean;justvisible:Boolean;justplayerhnd:Integer;justracetag:Integer;justsrcplayerhnd:Integer;justenemy:Boolean;justfriend:Boolean;justneutral:Boolean;justnotenemy:Boolean;justnotfriend:Boolean;justnotneutral:Boolean);stdcall;
var Owner0:PKeeper_6B1A60_Owner0;Owner1:PKeeper_6B1A60_Owner1;
begin
 TDispatch48_Void_NoArgs(PField64_Pointer(N00705944_Pointer_NoArgs)^.Value).Invoke;
 Owner0:=PKeeper_6B1A60_Owner0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,justplayerhnd));
 Owner1:=PKeeper_6B1A60_Owner1(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,justsrcplayerhnd));
 N00823584_Void_Pointer_Pointer_Boolean_Single_Single_Single_Boolean_Pointer_Integer_Pointer_Boolean_Boolean_Boolean_Boolean_Boolean_Boolean(N00710238_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),PField64_Pointer(N00705944_Pointer_NoArgs)^.Value,justcollision,x,y,r,justvisible,Owner0,justracetag,Owner1,justenemy,justfriend,justneutral,justnotenemy,justnotfriend,justnotneutral);
 ;
end;

{  function GetPresetByParams(const zoneindex: Integer; const minheight, maxheight, angle: Float): Integer }
function GetPresetByParams(zoneindex:Integer;minheight:Single;maxheight:Single;angle:Single):Integer;stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Branch1;
 Value0:=N00731B48_Pointer_Pointer_Integer(PField4C_Pointer(PField1A8_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,zoneindex);
 if (Value0=nil) then goto Missing;
 Result:=N007319C0_Integer_Pointer_Single_Single_Single(Value0,minheight,maxheight,angle);
 goto Branch2;
 Missing:
 Result:=-1;
 goto Branch2;
 Branch1:
 Result:=-1;
 Branch2:
 ;
end;

{ procedure SetTileIndex(const i, j, tile: Integer) }
procedure SetTileIndex(i:Integer;j:Integer;tile:Integer);stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N00705944_Pointer_NoArgs;
 if (PField4C_Cardinal(Value0)^.Value=0) then goto Missing;
 N008326B8_Void_Pointer_Integer_Integer_Byte(PFieldC8_Pointer(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,i,j,tile);
 Missing:
 ;
end;

{ procedure MapGeneratorSmoothTiles() }
procedure MapGeneratorSmoothTiles();stdcall;
label Missing;
var Owner0:PKeeper_6B2844_Owner0;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 Owner0:=PKeeper_6B2844_Owner0(PField1A8_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
 N0071DE84_Void_Pointer(Owner0);
 N00722610_Void_Pointer(Owner0);
 N0071E06C_Void_Pointer(Owner0);
 Missing:
 ;
end;

{ procedure StandPattern(const plhandle: Integer; const patternname: String; const standx, standz, rotangle: Float) }
procedure StandPattern(plhandle:Integer;const patternname:AnsiString;standx:Single;standz:Single;rotangle:Single);stdcall;
label Missing;
var Owner0:PKeeper_6B28D8_Owner0;Value1:Pointer;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 Owner0:=PKeeper_6B28D8_Owner0(N0075D11C_Pointer_Pointer_AnsiString(PField168_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,patternname));
 Value1:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 N0075C228_Void_Pointer_Pointer_Integer_Single_Single_Single(Owner0,Value1,0,standx,standz,rotangle);
 Missing:
 ;
end;

{  function GetPatternMaskWidth(const patternname: String): Integer }
function GetPatternMaskWidth(const patternname:AnsiString):Integer;stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;Selected1:Integer;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Branch1;
 Value0:=N0075D11C_Pointer_Pointer_AnsiString(PField168_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,patternname);
 if (Value0=nil) then goto Missing;
 Result:=PField1C_Integer(Value0)^.Value;
 goto Branch2;
 Missing:
 Selected1:=0;
 Result:=Selected1;
 goto Branch2;
 Branch1:
 Selected1:=0;
 Result:=Selected1;
 Branch2:
 ;
end;

{  function GetPatternMaskHeight(const patternname: String): Integer }
function GetPatternMaskHeight(const patternname:AnsiString):Integer;stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;Selected1:Integer;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Branch1;
 Value0:=N0075D11C_Pointer_Pointer_AnsiString(PField168_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,patternname);
 if (Value0=nil) then goto Missing;
 Result:=PField20_Integer(Value0)^.Value;
 goto Branch2;
 Missing:
 Selected1:=0;
 Result:=Selected1;
 goto Branch2;
 Branch1:
 Selected1:=0;
 Result:=Selected1;
 Branch2:
 ;
end;

{  function GetPatternMaskValue(const patternname: String; i, j: Integer): Boolean }
function GetPatternMaskValue(const patternname:AnsiString;i:Integer;j:Integer):Boolean;stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;Selected1:Integer;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Branch1;
 Value0:=N0075D11C_Pointer_Pointer_AnsiString(PField168_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,patternname);
 if (Value0=nil) then goto Missing;
 Result:=N00755B88_Boolean_Pointer_Integer_Integer(Value0,i,j);
 goto Branch2;
 Missing:
 Selected1:=0;
 Result:=Boolean(Selected1);
 goto Branch2;
 Branch1:
 Selected1:=0;
 Result:=Boolean(Selected1);
 Branch2:
 ;
end;

{  function GetPatternOffsetX(const patternname: String): Float }
function GetPatternOffsetX(const patternname:AnsiString):Single;stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;ResultBits:Integer absolute Result;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Branch1;
 Value0:=N0075D11C_Pointer_Pointer_AnsiString(PField168_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,patternname);
 if (Value0=nil) then goto Missing;
 ResultBits:=PField74_Integer(Value0)^.Value;
 goto Branch2;
 Missing:
 ResultBits:=0;
 goto Branch2;
 Branch1:
 ResultBits:=0;
 Branch2:
 ;
end;

{  function GetPatternOffsetZ(const patternname: String): Float }
function GetPatternOffsetZ(const patternname:AnsiString):Single;stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;ResultBits:Integer absolute Result;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Branch1;
 Value0:=N0075D11C_Pointer_Pointer_AnsiString(PField168_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,patternname);
 if (Value0=nil) then goto Missing;
 ResultBits:=PField78_Integer(Value0)^.Value;
 goto Branch2;
 Missing:
 ResultBits:=0;
 goto Branch2;
 Branch1:
 ResultBits:=0;
 Branch2:
 ;
end;

{  function GetPatternMaskStand(const patternname: String): Boolean }
function GetPatternMaskStand(const patternname:AnsiString):Boolean;stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;Selected1:Integer;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Branch1;
 Value0:=N0075D11C_Pointer_Pointer_AnsiString(PField168_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,patternname);
 if (Value0=nil) then goto Missing;
 Result:=PField80_Boolean(Value0)^.Value;
 goto Branch2;
 Missing:
 Selected1:=0;
 Result:=Boolean(Selected1);
 goto Branch2;
 Branch1:
 Selected1:=0;
 Result:=Boolean(Selected1);
 Branch2:
 ;
end;

{  function GetPatternInvMaskStand(const patternname: String): Boolean }
function GetPatternInvMaskStand(const patternname:AnsiString):Boolean;stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;Selected1:Integer;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Branch1;
 Value0:=N0075D11C_Pointer_Pointer_AnsiString(PField168_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,patternname);
 if (Value0=nil) then goto Missing;
 Result:=PField81_Boolean(Value0)^.Value;
 goto Branch2;
 Missing:
 Selected1:=0;
 Result:=Boolean(Selected1);
 goto Branch2;
 Branch1:
 Selected1:=0;
 Result:=Boolean(Selected1);
 Branch2:
 ;
end;

{ procedure MapGeneratorSmoothTerrain(const x, y, passes: Integer; const radius: Float) }
procedure MapGeneratorSmoothTerrain(x:Integer;y:Integer;passes:Integer;radius:Single);stdcall;
label Missing;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 N00726AE8_Void_Pointer_Integer_Integer_Integer_Single(PField1A8_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,x,y,passes,radius);
 Missing:
 ;
end;

{ procedure RaiseTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Float) }
procedure RaiseTerrain(x:Integer;y:Integer;round:Boolean;mb:Integer;delta:Single);stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N00705944_Pointer_NoArgs;
 if (PField4C_Cardinal(Value0)^.Value=0) then goto Missing;
 N0080F4A8_Void_Pointer_Integer_Integer_Boolean_Byte_Single(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),x,y,round,mb,delta);
 Missing:
 ;
end;

{ procedure LowerTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Float) }
procedure LowerTerrain(x:Integer;y:Integer;round:Boolean;mb:Integer;delta:Single);stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N00705944_Pointer_NoArgs;
 if (PField4C_Cardinal(Value0)^.Value=0) then goto Missing;
 N0080F5DC_Void_Pointer_Integer_Integer_Boolean_Byte_Single(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),x,y,round,mb,delta);
 Missing:
 ;
end;

{ procedure PlateauTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const reproduce: Boolean) }
procedure PlateauTerrain(x:Integer;y:Integer;round:Boolean;mb:Integer;reproduce:Boolean);stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N00705944_Pointer_NoArgs;
 if (PField4C_Cardinal(Value0)^.Value=0) then goto Missing;
 N0080F710_Void_Pointer_Integer_Integer_Boolean_Byte_Boolean(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),x,y,round,mb,reproduce);
 Missing:
 ;
end;

{ procedure SmoothTerrain(const x, y: Integer; const round: Boolean; const mb: Integer) }
procedure SmoothTerrain(x:Integer;y:Integer;round:Boolean;mb:Integer);stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N00705944_Pointer_NoArgs;
 if (PField4C_Cardinal(Value0)^.Value=0) then goto Missing;
 N0080F848_Void_Pointer_Integer_Integer_Boolean_Byte(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),x,y,round,mb);
 Missing:
 ;
end;

{ procedure RandomHeightTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Float) }
procedure RandomHeightTerrain(x:Integer;y:Integer;round:Boolean;mb:Integer;delta:Single);stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N00705944_Pointer_NoArgs;
 if (PField4C_Cardinal(Value0)^.Value=0) then goto Missing;
 N0080F978_Void_Pointer_Integer_Integer_Boolean_Byte_Single(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),x,y,round,mb,delta);
 Missing:
 ;
end;

{ procedure TerrainUpdate(const terrainupdate, horizontexture: Boolean) }
procedure TerrainUpdate(terrainupdate:Boolean;horizontexture:Boolean);stdcall;
label Missing,Branch1;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Branch1;
 if (terrainupdate=False) then goto Missing;
 N0080D024_Void_Pointer(PFieldB4_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value);
 Missing:
 if (horizontexture=False) then goto Branch1;
 if (PField104_Byte(PField144_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value=0) then goto Branch1;
 PField169_Byte(PFieldCC_Pointer(PFieldB4_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value:=Byte(1);
 N00778268_Void_Pointer(PField144_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value);
 Branch1:
 ;
end;

{ procedure SetVisibilityCulling(const val: Boolean) }
procedure SetVisibilityCulling(val:Boolean);stdcall;
label Missing,Branch1;
begin
 if (val=False) then goto Missing;
 N00822024_Void_Pointer_Byte(N00710238_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),Byte(1));
 goto Branch1;
 Missing:
 N00822024_Void_Pointer_Integer(N00710238_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),0);
 Branch1:
 ;
end;

{ procedure SetObjectBasedVisibilityCulling(const val: Boolean) }
procedure SetObjectBasedVisibilityCulling(val:Boolean);stdcall;
label Missing,Branch1;
begin
 if (val=False) then goto Missing;
 N00822024_Void_Pointer_Byte(N00710238_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),Byte(2));
 goto Branch1;
 Missing:
 N00822024_Void_Pointer_Byte(N00710238_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),Byte(1));
 Branch1:
 ;
end;

{ procedure SetTerrainVisible(const val: Boolean) }
procedure SetTerrainVisible(val:Boolean);stdcall;
label Missing,Branch1;
begin
 if (val=False) then goto Missing;
 PFieldC9_Byte(PFieldCC_Pointer(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=Byte(0);
 TDispatch38_Void_Byte(PFieldCC_Pointer(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value).Invoke(Byte(1));
 goto Branch1;
 Missing:
 PField14C_Integer(PFieldCC_Pointer(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=0;
 PFieldC9_Byte(PFieldCC_Pointer(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=Byte(2);
 TDispatch38_Void_Integer(PFieldCC_Pointer(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value).Invoke(0);
 Branch1:
 ;
end;

{  function GetCadencerSleepLength: Integer }
function GetCadencerSleepLength():Integer;stdcall;
label Missing;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 Result:=PField44_Integer(PField70_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
 Exit;
 Missing:
 Result:=-1;
 ;
end;

{ procedure SetPerformanceView(atotal, arender, aprogress, alansend, alanrecv: Boolean) }
procedure SetPerformanceView(atotal:Boolean;arender:Boolean;aprogress:Boolean;alansend:Boolean;alanrecv:Boolean);stdcall;
begin
 N00717D8C_Void_Pointer_Boolean_Boolean_Boolean_Boolean_Boolean(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value,atotal,arender,aprogress,alansend,alanrecv);
 ;
end;

{ procedure SetDecalNameByHandle(dechnd: Integer; decname: String) }
procedure SetDecalNameByHandle(dechnd:Integer;decname:AnsiString);stdcall;
label Missing;
var Owner0:PKeeper_6B42FC_Owner0;
begin
 Owner0:=PKeeper_6B42FC_Owner0(N00706364_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,dechnd));
 if Owner0<>nil then with Owner0^ do begin
 PFieldA8_AnsiString(Owner0)^.Value:=decname;
 end;
 Missing:
 ;
end;

{  function DecalManagerGetDecalIndexByHandle(dechnd: Integer): Integer }
function DecalManagerGetDecalIndexByHandle(dechnd:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_6B4524_Owner0;
begin
 Owner0:=PKeeper_6B4524_Owner0(N00706364_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,dechnd));
 if Owner0=nil then goto Missing;
 Result:=N0080C9CC_Integer_Pointer_Pointer(N00710220_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),Owner0);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function DecalManagerGetDecalHandleByName(decname: String): Integer }
function DecalManagerGetDecalHandleByName(decname:AnsiString):Integer;stdcall;
var Value0:Integer;
begin
 Value0:=N0080C874_Integer_Pointer_AnsiString(N00710220_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),decname);
 Result:=Value0;
 ;
end;

{  function DecalManagerGetDecalHandleByNameExt(decname, libmatname: String): Integer }
function DecalManagerGetDecalHandleByNameExt(decname:AnsiString;libmatname:AnsiString):Integer;stdcall;
var Value0:Integer;
begin
 Value0:=N0080C904_Integer_Pointer_AnsiString_AnsiString(N00710220_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),decname,libmatname);
 Result:=Value0;
 ;
end;

{ procedure ResourceTexturesReload }
procedure ResourceTexturesReload();stdcall;
begin
 N00754088_Void_Pointer_Byte(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,Byte(1));
 ;
end;

{  function GetOGLTextureLODBias: Float }
function GetOGLTextureLODBias():Single;stdcall;
begin
 Result:=PField0_Single(NativeSlot_008FCCE8)^.Value;
 ;
end;

{ procedure SetOGLTextureLODBias(bias: Float) }
procedure SetOGLTextureLODBias(bias:Single);stdcall;
var Bits0:Integer absolute bias;
begin
 PField0_Integer(NativeSlot_008FCCE8)^.Value:=Bits0;
 ;
end;

{ procedure LibActorSaveByHandle(libactorhandle: Integer; filename: String) }
procedure LibActorSaveByHandle(libactorhandle:Integer;filename:AnsiString);stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N007063F4_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,libactorhandle);
 if (Value0=nil) then goto Missing;
 TDispatchD4_Void_AnsiString(Value0).Invoke(filename);
 Missing:
 ;
end;

{  function GetLibActorLODActorCollectionImpostoredByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Boolean }
function GetLibActorLODActorCollectionImpostoredByHandleByIndex(libactorhandle:Integer;lodactorcollectionindex:Integer):Boolean;stdcall;
label Missing,Branch1;
var Input0:Integer;Owner1:PKeeper_6B5908_Owner1;Selected2:Boolean;
begin
 Input0:=lodactorcollectionindex;
 Owner1:=PKeeper_6B5908_Owner1(N007063F4_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,libactorhandle));
 if Owner1<>nil then with Owner1^ do begin
 if (Input0<0) then goto Missing;
 if (Input0>=N0056554C_Integer_Pointer(Owner1)) then goto Missing;
 Selected2:=PField20_Boolean(N005658F4_Pointer_Pointer_Integer(Owner1,Input0))^.Value;
 Result:=Selected2;
 goto Branch1;
 end;
 Missing:
 Selected2:=False;
 Result:=Selected2;
 Branch1:
 ;
end;

{  function GetLibActorLODActorCollectionCountLODByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Integer }
function GetLibActorLODActorCollectionCountLODByHandleByIndex(libactorhandle:Integer;lodactorcollectionindex:Integer):Integer;stdcall;
label Missing,Branch1;
var Input0:Integer;Owner1:PKeeper_6B61F8_Owner1;Selected2:Pointer;
begin
 Input0:=lodactorcollectionindex;
 Owner1:=PKeeper_6B61F8_Owner1(N007063F4_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,libactorhandle));
 if Owner1<>nil then with Owner1^ do begin
 if (Input0<0) then goto Missing;
 if (Input0>=N0056554C_Integer_Pointer(Owner1)) then goto Missing;
 Selected2:=N00562434_Pointer_Pointer(N005658F4_Pointer_Pointer_Integer(Owner1,Input0));
 Result:=Integer(Selected2);
 goto Branch1;
 end;
 Missing:
 Selected2:=nil;
 Result:=Integer(Selected2);
 Branch1:
 ;
end;

{ procedure DecalManagerSetDecalMaxDist(maxdist: Float) }
procedure DecalManagerSetDecalMaxDist(maxdist:Single);stdcall;
begin
 N0080C3FC_Void_Pointer_Single(N00710220_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),maxdist);
 ;
end;

{  function GetHandleEditManagerPickedObjects(const index: Integer): Integer }
function GetHandleEditManagerPickedObjects(index:Integer):Integer;stdcall;
label Missing,Branch1;
var Input0:Integer;Value0:Pointer;Value1:Byte;
begin
 Input0:=index;
 Value0:=N0075DF14_Pointer_Pointer_Integer(PField164_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0);
 if (Value0=nil) then goto Missing;
 Value1:=N0040470C_Byte_Pointer_Pointer(N0075DF14_Pointer_Pointer_Integer(PField164_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0),NativeSlot_007AF5E8);
 if (Value1=0) then goto Missing;
 Result:=N007B03C0_Integer_Pointer(N0075DF14_Pointer_Pointer_Integer(PField164_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0));
 goto Branch1;
 Missing:
 Result:=N0075DF14_Integer_Pointer_Integer(PField164_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0);
 Branch1:
 ;
end;

{  function GetHandleGameManagerPickedObjects(const index: Integer): Integer }
function GetHandleGameManagerPickedObjects(index:Integer):Integer;stdcall;
label Missing,Branch1;
var Input0:Integer;Value0:Pointer;Value1:Byte;
begin
 Input0:=index;
 Value0:=N0075DF14_Pointer_Pointer_Integer(PFieldF0_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0);
 if (Value0=nil) then goto Missing;
 Value1:=N0040470C_Byte_Pointer_Pointer(N0075DF14_Pointer_Pointer_Integer(PFieldF0_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0),NativeSlot_007AF5E8);
 if (Value1=0) then goto Missing;
 Result:=N007B03C0_Integer_Pointer(N0075DF14_Pointer_Pointer_Integer(PFieldF0_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0));
 goto Branch1;
 Missing:
 Result:=N0075DF14_Integer_Pointer_Integer(PFieldF0_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0);
 Branch1:
 ;
end;

{ procedure SetGameManagerSelectionSettings(const pickgroups, pickgamemanagerplayer, pickplayableObject, pickfrustum: Boolean) }
procedure SetGameManagerSelectionSettings(pickgroups:Boolean;pickgamemanagerplayer:Boolean;pickplayableObject:Boolean;pickfrustum:Boolean);stdcall;
begin
 PField10_Byte(PFieldF0_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value:=Byte(pickgroups);
 PField11_Byte(PFieldF0_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value:=Byte(pickgamemanagerplayer);
 PField12_Byte(PFieldF0_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value:=Byte(pickplayableObject);
 PField11A_Byte(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value:=Byte(pickfrustum);
 ;
end;

{ procedure GetGameManagerSelectionSettings(var pickgroups, pickgamemanagerplayer, pickplayableObject, pickfrustum: Boolean) }
procedure GetGameManagerSelectionSettings(var pickgroups:Boolean;var pickgamemanagerplayer:Boolean;var pickplayableObject:Boolean;var pickfrustum:Boolean);stdcall;
begin
 pickgroups:=PField10_Boolean(PFieldF0_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value;
 pickgamemanagerplayer:=PField11_Boolean(PFieldF0_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value;
 pickplayableObject:=PField12_Boolean(PFieldF0_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value;
 pickfrustum:=PField11A_Boolean(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
 ;
end;

{ procedure SetPatternPlayerName(name: String) }
procedure SetPatternPlayerName(name:AnsiString);stdcall;
label Missing;
begin
 if (PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value=nil) then goto Missing;
 PField48_AnsiString(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value:=name;
 Missing:
 ;
end;

{  function GetFOWDovFunc: String }
function GetFOWDovFunc():AnsiString;stdcall;
begin
 Result:=N007620C4_AnsiString_Pointer(PFieldC8_Pointer(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value);
 ;
end;

{ procedure SetFOWDovFunc(val: String) }
procedure SetFOWDovFunc(val:AnsiString);stdcall;
begin
 N007620EC_Void_Pointer_AnsiString(PFieldC8_Pointer(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,val);
 ;
end;

{ procedure GetFOWColor(var r, g, b, a: Float) }
procedure GetFOWColor(var r:Single;var g:Single;var b:Single;var a:Single);stdcall;
var Bits0:Integer absolute r;Bits1:Integer absolute g;Bits2:Integer absolute b;Bits3:Integer absolute a;
begin
 Bits0:=PFieldB4_Integer(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
 Bits1:=PFieldB8_Integer(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
 Bits2:=PFieldBC_Integer(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
 Bits3:=PFieldC0_Integer(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
 ;
end;

{  function GetFOWLOSData(x, z: Float): Integer }
function GetFOWLOSData(x:Single;z:Single):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;Selected1:Pointer;
begin
 Value0:=N00762324_Pointer_Pointer_Single_Single(PFieldC8_Pointer(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value,x,z);
 if (Value0=nil) then goto Missing;
 Selected1:=PField18_Pointer(Value0)^.Value;
 Result:=Integer(Selected1);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Result:=Integer(Selected1);
 Branch1:
 ;
end;

{ procedure GetFOWSmooth(var pcfsmooth: boolean; var pcffactor: float; var aasmooth: boolean; var aafactor: float) }
procedure GetFOWSmooth(var pcfsmooth:Boolean;var pcffactor:Single;var aasmooth:Boolean;var aafactor:Single);stdcall;
var Bits1:Integer absolute pcffactor;Bits3:Integer absolute aafactor;
begin
 pcfsmooth:=PField111_Boolean(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
 Bits1:=PField114_Integer(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
 aasmooth:=PField118_Boolean(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
 Bits3:=PField11C_Integer(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
 ;
end;

{ procedure SetFOWSmooth(pcfsmooth: boolean; pcffactor: float; aasmooth: boolean; aafactor: float) }
procedure SetFOWSmooth(pcfsmooth:Boolean;pcffactor:Single;aasmooth:Boolean;aafactor:Single);stdcall;
var Bits1:Integer absolute pcffactor;Bits3:Integer absolute aafactor;
begin
 PField111_Byte(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=Byte(pcfsmooth);
 PField114_Integer(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=Bits1;
 PField118_Byte(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=Byte(aasmooth);
 PField11C_Integer(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=Bits3;
 ;
end;

{  function GetAppParamVal(ind: Integer; offset: Integer): String }
function GetAppParamVal(ind:Integer;offset:Integer):AnsiString;stdcall;
label Missing;
var Input0:Integer;
begin
 Input0:=offset;
 if (Input0>=1) then goto Missing;
 Input0:=1;
 Missing:
 Result:=N0089B5E4_AnsiString_Integer_Integer(ind,Input0);
 ;
end;

{  function GetAppParamDef(cmd, def: String): String }
function GetAppParamDef(cmd:AnsiString;def:AnsiString):AnsiString;stdcall;
begin
 Result:=N0089B5FC_AnsiString_AnsiString_AnsiString(cmd,def);
 ;
end;

{ procedure ModLibraryGetParser(const parser: integer; full: boolean) }
procedure ModLibraryGetParser(parser:Integer;full:Boolean);stdcall;
begin
 N00893AA0_Void_Pointer_Integer_Boolean(PField34_Pointer(PField0_Pointer(NativeSlot_008FC160)^.Value)^.Value,parser,full);
 ;
end;

{  function ModLibraryGetIniFile: string }
function ModLibraryGetIniFile():AnsiString;stdcall;
begin
 Result:=PField18_AnsiString(PField34_Pointer(PField0_Pointer(NativeSlot_008FC160)^.Value)^.Value)^.Value;
 ;
end;

{  function ModLibraryGetRootDir: string }
function ModLibraryGetRootDir():AnsiString;stdcall;
begin
 Result:=PField1C_AnsiString(PField34_Pointer(PField0_Pointer(NativeSlot_008FC160)^.Value)^.Value)^.Value;
 ;
end;

{  function ModLibraryGetDatFile: string }
function ModLibraryGetDatFile():AnsiString;stdcall;
begin
 Result:=PField20_AnsiString(PField34_Pointer(PField0_Pointer(NativeSlot_008FC160)^.Value)^.Value)^.Value;
 ;
end;

{  function ModLibraryGetCountOfFiles: integer }
function ModLibraryGetCountOfFiles():Integer;stdcall;
begin
 Result:=PField14_Integer(PField34_Pointer(PField0_Pointer(NativeSlot_008FC160)^.Value)^.Value)^.Value;
 ;
end;

{  function ModLibraryGetFileExists(const f: string): boolean }
function ModLibraryGetFileExists(const f:AnsiString):Boolean;stdcall;
begin
 Result:=N008941A4_Boolean_Pointer_AnsiString(PField34_Pointer(PField0_Pointer(NativeSlot_008FC160)^.Value)^.Value,f);
 ;
end;

{  function ModLibraryGetCount: integer }
function ModLibraryGetCount():Integer;stdcall;
begin
 Result:=N0089339C_Integer_Pointer(PField34_Pointer(PField0_Pointer(NativeSlot_008FC160)^.Value)^.Value);
 ;
end;

{  function ModLibGetFileExist(libind: integer; const f: string): boolean }
function ModLibGetFileExist(libind:Integer;const f:AnsiString):Boolean;stdcall;
label Missing,Branch1;
var Value0:Pointer;Selected1:Pointer;
begin
 Value0:=N008933A4_Pointer_Pointer_Integer(PField34_Pointer(PField0_Pointer(NativeSlot_008FC160)^.Value)^.Value,libind);
 if (Value0=nil) then goto Missing;
 Selected1:=N00892A9C_Pointer_Pointer_AnsiString(Value0,f);
 Result:=Boolean(Cardinal(Selected1));
 goto Branch1;
 Missing:
 Selected1:=nil;
 Result:=Boolean(Cardinal(Selected1));
 Branch1:
 ;
end;

{ procedure DlcLibraryGetParser(const parser: integer; full: boolean) }
procedure DlcLibraryGetParser(parser:Integer;full:Boolean);stdcall;
begin
 N00893AA0_Void_Pointer_Integer_Boolean(PField30_Pointer(PField0_Pointer(NativeSlot_008FC160)^.Value)^.Value,parser,full);
 ;
end;

{  function DlcLibraryGetIniFile: string }
function DlcLibraryGetIniFile():AnsiString;stdcall;
begin
 Result:=PField18_AnsiString(PField30_Pointer(PField0_Pointer(NativeSlot_008FC160)^.Value)^.Value)^.Value;
 ;
end;

{  function DlcLibraryGetRootDir: string }
function DlcLibraryGetRootDir():AnsiString;stdcall;
begin
 Result:=PField1C_AnsiString(PField30_Pointer(PField0_Pointer(NativeSlot_008FC160)^.Value)^.Value)^.Value;
 ;
end;

{  function DlcLibraryGetDatFile: string }
function DlcLibraryGetDatFile():AnsiString;stdcall;
begin
 Result:=PField20_AnsiString(PField30_Pointer(PField0_Pointer(NativeSlot_008FC160)^.Value)^.Value)^.Value;
 ;
end;

{  function DlcLibraryGetCountOfFiles: integer }
function DlcLibraryGetCountOfFiles():Integer;stdcall;
begin
 Result:=PField14_Integer(PField30_Pointer(PField0_Pointer(NativeSlot_008FC160)^.Value)^.Value)^.Value;
 ;
end;

{  function DlcLibraryGetFileExists(const f: string): boolean }
function DlcLibraryGetFileExists(const f:AnsiString):Boolean;stdcall;
begin
 Result:=N008941A4_Boolean_Pointer_AnsiString(PField30_Pointer(PField0_Pointer(NativeSlot_008FC160)^.Value)^.Value,f);
 ;
end;

{  function DlcLibraryGetCount: integer }
function DlcLibraryGetCount():Integer;stdcall;
begin
 Result:=N0089339C_Integer_Pointer(PField30_Pointer(PField0_Pointer(NativeSlot_008FC160)^.Value)^.Value);
 ;
end;

{  function DlcLibGetFileExist(libind: integer; const f: string): boolean }
function DlcLibGetFileExist(libind:Integer;const f:AnsiString):Boolean;stdcall;
label Missing,Branch1;
var Value0:Pointer;Selected1:Pointer;
begin
 Value0:=N008933A4_Pointer_Pointer_Integer(PField30_Pointer(PField0_Pointer(NativeSlot_008FC160)^.Value)^.Value,libind);
 if (Value0=nil) then goto Missing;
 Selected1:=N00892A9C_Pointer_Pointer_AnsiString(Value0,f);
 Result:=Boolean(Cardinal(Selected1));
 goto Branch1;
 Missing:
 Selected1:=nil;
 Result:=Boolean(Cardinal(Selected1));
 Branch1:
 ;
end;
end.
