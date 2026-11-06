unit ScriptPlayersCalendar00;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptViews,NativeABI;
procedure SetPlayerValueByHandle(plhandle:Integer;const key:AnsiString;const value:AnsiString);stdcall;
procedure SetPlayerIntValueByHandle(plhandle:Integer;const key:AnsiString;value:Integer);stdcall;
function GetPlayerIntValueByHandle(plhandle:Integer;const key:AnsiString):Integer;stdcall;
procedure SetPlayerFloatValueByHandle(plhandle:Integer;const key:AnsiString;value:Single);stdcall;
function GetPlayerBoolValueByHandle(plhandle:Integer;const key:AnsiString):Boolean;stdcall;
procedure SetPlayerBoolValueByHandle(plhandle:Integer;const key:AnsiString;value:Boolean);stdcall;
procedure SetPlayerValueIndByHandle(plhandle:Integer;index:Integer;const value:AnsiString);stdcall;
function GetPlayerValueIndByHandle(plhandle:Integer;index:Integer):AnsiString;stdcall;
function GetPlayerIntValueIndByHandle(plhandle:Integer;index:Integer):Integer;stdcall;
procedure SetPlayerIntValueIndByHandle(plhandle:Integer;index:Integer;value:Integer);stdcall;
function GetPlayerFloatValueIndByHandle(plhandle:Integer;index:Integer):Single;stdcall;
procedure SetPlayerFloatValueIndByHandle(plhandle:Integer;index:Integer;value:Single);stdcall;
function GetPlayerBoolValueIndByHandle(plhandle:Integer;index:Integer):Boolean;stdcall;
procedure SetPlayerBoolValueIndByHandle(plhandle:Integer;index:Integer;value:Boolean);stdcall;
procedure SetPlayerControlModeByHandle(plhandle:Integer;const controlmode:AnsiString);stdcall;
function GetPlayerControlModeIntByHandle(plhandle:Integer):Integer;stdcall;
procedure SetPlayerControlModeIntByHandle(plhandle:Integer;controlmode:Integer);stdcall;
function GetCountOfPlayers():Integer;stdcall;
function GetPlayerNameInterfaceIO():AnsiString;stdcall;
function GetPlayerHandleInterfaceIO():Integer;stdcall;
procedure SetPlayerHandleInterfaceIO(plhandle:Integer);stdcall;
procedure ExchangePlayerIndex(index1:Integer;index2:Integer);stdcall;
procedure ClearPlayers();stdcall;
function GetCurrentPlayerName():AnsiString;stdcall;
function GetPlayerCountOfEnemyPlayers(const playername:AnsiString):Integer;stdcall;
function GetPlayerCountOfEnemyPlayersByHandle(playerhandle:Integer):Integer;stdcall;
function GetPlayerCountOfFriendPlayersByHandle(playerhandle:Integer):Integer;stdcall;
function GetPlayerHandleByName(const playername:AnsiString):Integer;stdcall;
procedure SetPlayerStretchBrushRowsCount(plhandle:Integer;count:Integer);stdcall;
function GetPlayerStretchBrushRowsCount(plhandle:Integer):Integer;stdcall;
procedure SetPlayerStretchBrushRowPriority(plhandle:Integer;row:Integer;priority:Integer);stdcall;
procedure ClearPlayerStretchBrushGroups(plhandle:Integer);stdcall;
procedure ApplyGroupStretchBrush(grhandle:Integer);stdcall;
procedure SetPlayerStretchBrushCompleted(plhandle:Integer;value:Boolean);stdcall;
procedure PlayerStretchBrushRayTrace(plhandle:Integer);stdcall;
function GetPlayerStretchBrushCompleted(plhandle:Integer):Boolean;stdcall;
function GetPlayerStretchBrushGroupsCount(plhandle:Integer):Integer;stdcall;
function GetPlayerStretchBrushGroupTargetAngle(grhandle:Integer):Single;stdcall;
procedure SetPlayerStretchBrushGroupCols(grhandle:Integer;cols:Integer);stdcall;
procedure SetPlayerStretchBrushGroupWallMode(grhandle:Integer;aval:Boolean);stdcall;
function GetPlayerStretchBrushGroupWallMode(grhandle:Integer):Boolean;stdcall;
procedure SetPlayerStretchBrushAdditiveMode(plhandle:Integer;aval:Boolean);stdcall;
function GetPlayerStretchBrushAdditiveMode(plhandle:Integer):Boolean;stdcall;
procedure PlayerCastCubes2d6ByHandle(playerhandle:Integer);stdcall;
function GetPlayerFirstCubeByHandle(playerhandle:Integer):Integer;stdcall;
function GetPlayerSecondCubeByHandle(playerhandle:Integer):Integer;stdcall;
function GetPlayerGameObjectsCountByHandle(playerhandle:Integer):Integer;stdcall;
function GetPlayerCurrentPlHandle():Integer;stdcall;
function GetPlayersInitialArmyDist():Single;stdcall;
procedure SetPlayersInitialArmyDist(value:Single);stdcall;
function GetPlayersDistKoef():Single;stdcall;
procedure SetPlayersDistKoef(value:Single);stdcall;
function GetPlayerArmyDirectPathToEnemyArmy(plhandle:Integer;armyindex:Integer;enemyarmyindex:Integer):Boolean;stdcall;
function GetPlayerArmyFrontCenterDistToEnemyArmyByHandle(plhandle:Integer;armyindex:Integer;enemyarmyindex:Integer):Single;stdcall;
procedure SetPlayersLogicPointMaxDistance(amaxdistance:Single);stdcall;
procedure SetPlayersLogicPointMaxAngle(amaxangle:Single);stdcall;
procedure DeletePlayerByHandle(plhandle:Integer);stdcall;
procedure ClearEnemyPlayersByHandle(plhandle:Integer);stdcall;
procedure ClearFriendPlayersByHandle(plhandle:Integer);stdcall;
function GetPlayerRaceNameByHandle(plhandle:Integer):AnsiString;stdcall;
function GetPlayerRaceTagByHandle(plhandle:Integer):Integer;stdcall;
function GetPlayerRaceIndexByHandle(plhnd:Integer):Integer;stdcall;
function GetPlayersGlobalStateMachineEnabled(plhandle:Integer):Boolean;stdcall;
procedure SetPlayersGlobalStateMachineEnabled(plhandle:Integer;enabled:Boolean);stdcall;
procedure SetPlayerStretchBrushRestrictMode(plhandle:Integer;value:Boolean);stdcall;
function GetPlayerStretchBrushRestrictMode(plhandle:Integer):Boolean;stdcall;
function GetPlayerArmyDistanceToPointByHandle(plhandle:Integer;armyindex:Integer;px:Single;pz:Single):Single;stdcall;
function GetPlayerEnemyArmyDistanceToPointByHandle(plhandle:Integer;armyindex:Integer;px:Single;pz:Single):Single;stdcall;
procedure SetPlayerStretchBrushUseOffset(plhandle:Integer;useoffset:Boolean;offsetx:Single;offsety:Single;offsetz:Single);stdcall;
function GetPlayerStretchLogicLinesGO(plhandle:Integer):Integer;stdcall;
function GetPlayersStretchLogicLinesWallMode():Boolean;stdcall;
procedure SetPlayersStretchLogicLinesWallMode(awallmode:Boolean);stdcall;
function GetPlayersStretchTransferDist():Single;stdcall;
procedure SetPlayersStretchTransferDist(adist:Single);stdcall;
function SLogicFrmRotateGetReactionRadius():Single;stdcall;
procedure SLogicFrmRotateSetReactionRadius(aradius:Single);stdcall;
function SLogicFrmRotateGetStretchRadius():Single;stdcall;
procedure SLogicFrmRotateSetStretchRadius(aradius:Single);stdcall;
function SLogicFrmRotateGetUseStretchRadius():Boolean;stdcall;
procedure SLogicFrmRotateSetUseStretchRadius(avalue:Boolean);stdcall;
function SLogicFrmRotateGetStretchResult():Integer;stdcall;
function SLogicFrmRotateGetAlignPosition():Boolean;stdcall;
procedure SLogicFrmRotateSetAlignPosition(avalue:Boolean);stdcall;
function SLogicFrmRotateGetAlignDefDirection():Boolean;stdcall;
procedure SLogicFrmRotateSetAlignDefDirection(avalue:Boolean);stdcall;
function SLogicFrmRotateGetBlockRadius():Single;stdcall;
procedure SLogicFrmRotateSetBlockRadius(aradius:Single);stdcall;
function SLogicFrmRotateGetSamplingDirRadius():Single;stdcall;
procedure SLogicFrmRotateSetSamplingDirRadius(aradius:Single);stdcall;
function SLogicFrmRotateGetDeltaAngle():Single;stdcall;
procedure SLogicFrmRotateSetDeltaAngle(angle:Single);stdcall;
function SLogicFrmRotateGetFindFreePosition():Boolean;stdcall;
procedure SLogicFrmRotateSetFindFreePosition(avalue:Boolean);stdcall;
function SLogicFrmRotateGetShift():Single;stdcall;
procedure SLogicFrmRotateSetShift(avalue:Single);stdcall;
function SLogicFrmRotateGetRowShift():Single;stdcall;
procedure SLogicFrmRotateSetRowShift(avalue:Single);stdcall;
function SLogicFrmRotateGetMaxWidth():Single;stdcall;
procedure SLogicFrmRotateSetMaxWidth(avalue:Single);stdcall;
function SLogicFrmRotateGetMaxGroupsDist():Single;stdcall;
procedure SLogicFrmRotateSetMaxGroupsDist(avalue:Single);stdcall;
function SLogicFrmRotateGetMaxGroupsAngle():Single;stdcall;
procedure SLogicFrmRotateSetMaxGroupsAngle(avalue:Single);stdcall;
function SLogicFrmRotateGetUseReflect():Boolean;stdcall;
procedure SLogicFrmRotateSetUseReflect(avalue:Boolean);stdcall;
function SLogicFrmRotateGetStaticDir():Boolean;stdcall;
procedure SLogicFrmRotateSetStaticDir(avalue:Boolean);stdcall;
function SLogicFrmRotateGetUsePointFormation():Boolean;stdcall;
procedure SLogicFrmRotateSetUsePointFormation(avalue:Boolean);stdcall;
function SLogicFrmRotateGetUseLinesFormation():Boolean;stdcall;
procedure SLogicFrmRotateSetUseLinesFormation(avalue:Boolean);stdcall;
procedure ClearPlayerGameObjectsByHandle(plhandle:Integer);stdcall;
function GetPlayerProgressOnLanByHandle(plhnd:Integer):Boolean;stdcall;
procedure SetPlayerProgressOnLanByHandle(plhnd:Integer;val:Boolean);stdcall;
function GetPlayerProgressOnEditByHandle(plhnd:Integer):Boolean;stdcall;
procedure SetPlayerProgressOnEditByHandle(plhnd:Integer;val:Boolean);stdcall;
function GetPlayerProgressOnceByHandle(plhnd:Integer):Boolean;stdcall;
procedure SetPlayerProgressOnceByHandle(plhnd:Integer;val:Boolean);stdcall;
function GetPlayerGlobalBeforeSaveStateName(plhnd:Integer):AnsiString;stdcall;
function GetPlayerGlobalAfterLoadStateName(plhnd:Integer):AnsiString;stdcall;
function GetPlayerGroupsBeforeSaveStateName(plhnd:Integer):AnsiString;stdcall;
function GetPlayerGroupsAfterLoadStateName(plhnd:Integer):AnsiString;stdcall;
procedure SetPlayerProgressSectionMaxByHandle(plhnd:Integer;val:Integer);stdcall;
procedure SetPlayerProgressSectionAutoClear(plhnd:Integer;val:Boolean);stdcall;
function GetPlayerProgressSectionAutoClearInterval(plhnd:Integer):Integer;stdcall;
procedure SetPlayerProgressSectionAutoClearInterval(plhnd:Integer;val:Integer);stdcall;
function GetPlayerProgressSectionCount(plhnd:Integer):Integer;stdcall;
function GetPlayerProgressSectionIntervalByIndex(plhnd:Integer;psindex:Integer):Integer;stdcall;
function GetPlayerProgressSectionCountGOByIndex(plhnd:Integer;psindex:Integer):Integer;stdcall;
function GetPlayerProgressSectionOnReachedFuncByIndex(plhnd:Integer;psindex:Integer):AnsiString;stdcall;
function GetPlayerProgressSectionGOHandleByIndex(plhnd:Integer;psindex:Integer;goindex:Integer):Integer;stdcall;
function GetProgressPlayersThread():Boolean;stdcall;
procedure SetProgressPlayersThread(v:Boolean);stdcall;
procedure SetProgressPlayersPriority(v:Integer);stdcall;
procedure SetProgressMaxDisabled(v:Boolean);stdcall;
function GetProgressMaxDisabled():Boolean;stdcall;
procedure SetYear(year:Integer);stdcall;
procedure SetMonth(month:Integer);stdcall;
procedure SetDay(day:Integer);stdcall;
procedure SetHour(hour:Integer);stdcall;
procedure SetMinute(minute:Integer);stdcall;
procedure SetSecond(second:Integer);stdcall;
procedure ClearEditManagerPickedObjects();stdcall;
function GetAIRegionManagerEnabled():Boolean;stdcall;
procedure SetAIRegionManager(enabled:Boolean);stdcall;
function GetCurrentAIRegionName():AnsiString;stdcall;
function GetCurrentAIRegionIncludeEvent():Boolean;stdcall;
function CountOfAIRegions():Integer;stdcall;
function GetViewerWidth():Integer;stdcall;
function GetViewerHeight():Integer;stdcall;
function GetProjectModeInt():Integer;stdcall;
function GetRaceNameByIndex(index:Integer):AnsiString;stdcall;
function GetCountOfObjectsByRaceName(const racename:AnsiString):Integer;stdcall;
function GetBaseNameOfObjectByIndex(const racename:AnsiString;index:Integer):AnsiString;stdcall;
function GetGameObjectRayCastCount():Integer;stdcall;
procedure ClearGameManagerPickedObjects();stdcall;
function GetStretchGameObject():Integer;stdcall;
function GetStretchBrushFadeIn():Boolean;stdcall;
procedure SetStretchBrushFadeIn(value:Boolean);stdcall;
function GetStretchBrushUseGrid():Boolean;stdcall;
implementation
{ Script: procedure SetPlayerValueByHandle(plhandle: Integer; const key: String; const value: String) }
procedure SetPlayerValueByHandle(plhandle:Integer;const key:AnsiString;const value:AnsiString);stdcall;
var Obj:PBorrowed006941E8;
begin
 Obj:=PBorrowed006941E8(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Obj<>nil then Obj^.At24.Invoke(key,value);
end;

{ Script: procedure SetPlayerIntValueByHandle(plhandle: Integer; const key: String; value: Integer) }
procedure SetPlayerIntValueByHandle(plhandle:Integer;const key:AnsiString;value:Integer);stdcall;
var Obj:PBorrowed00694248;
begin
 Obj:=PBorrowed00694248(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Obj<>nil then Obj^.At24.Invoke(key,value);
end;

{ Script:  function GetPlayerIntValueByHandle(plhandle: Integer; const key: String): Integer }
function GetPlayerIntValueByHandle(plhandle:Integer;const key:AnsiString):Integer;stdcall;
var Obj:PBorrowed00694270;
begin
 Obj:=PBorrowed00694270(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Obj<>nil then Result:=Obj^.At24.Invoke(key) else Result:=0;
end;

{ Script: procedure SetPlayerFloatValueByHandle(plhandle: Integer; const key: String; value: Float) }
procedure SetPlayerFloatValueByHandle(plhandle:Integer;const key:AnsiString;value:Single);stdcall;
var Obj:PBorrowed00694298;
begin
 Obj:=PBorrowed00694298(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Obj<>nil then Obj^.At24.Invoke(key,value);
end;

{ Script:  function GetPlayerBoolValueByHandle(plhandle: Integer; const key: String): Boolean }
function GetPlayerBoolValueByHandle(plhandle:Integer;const key:AnsiString):Boolean;stdcall;
var Obj:PBorrowed006942F4;
begin
 Obj:=PBorrowed006942F4(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Obj<>nil then Result:=Obj^.At24.Invoke(key) else Result:=False;
end;

{ Script: procedure SetPlayerBoolValueByHandle(plhandle: Integer; const key: String; value: Boolean) }
procedure SetPlayerBoolValueByHandle(plhandle:Integer;const key:AnsiString;value:Boolean);stdcall;
var Obj:PBorrowed0069431C;
begin
 Obj:=PBorrowed0069431C(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Obj<>nil then Obj^.At24.Invoke(key,value);
end;

{ Script: procedure SetPlayerValueIndByHandle(plhandle: Integer; index: Integer; const value: String) }
procedure SetPlayerValueIndByHandle(plhandle:Integer;index:Integer;const value:AnsiString);stdcall;
var Obj:PBorrowed00694344;
begin
 Obj:=PBorrowed00694344(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Obj<>nil then Obj^.At24.Invoke(index,value);
end;

{ Script:  function GetPlayerValueIndByHandle(plhandle: Integer; index: Integer): String }
function GetPlayerValueIndByHandle(plhandle:Integer;index:Integer):AnsiString;stdcall;
var Obj:PBorrowed0069436C;
begin
 Obj:=PBorrowed0069436C(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Obj<>nil then Result:=Obj^.At24.Invoke(index) else Result:='';
end;

{ Script:  function GetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer): Integer }
function GetPlayerIntValueIndByHandle(plhandle:Integer;index:Integer):Integer;stdcall;
var Obj:PBorrowed006943A4;
begin
 Obj:=PBorrowed006943A4(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Obj<>nil then Result:=Obj^.At24.Invoke(index) else Result:=0;
end;

{ Script: procedure SetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer; value: Integer) }
procedure SetPlayerIntValueIndByHandle(plhandle:Integer;index:Integer;value:Integer);stdcall;
var Obj:PBorrowed006943CC;
begin
 Obj:=PBorrowed006943CC(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Obj<>nil then Obj^.At24.Invoke(index,value);
end;

{ Script:  function GetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer): Float }
function GetPlayerFloatValueIndByHandle(plhandle:Integer;index:Integer):Single;stdcall;
var Obj:PBorrowed006943F4;
begin
 Obj:=PBorrowed006943F4(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Obj<>nil then Result:=Obj^.At24.Invoke(index) else Result:=0.0;
end;

{ Script: procedure SetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer; value: Float) }
procedure SetPlayerFloatValueIndByHandle(plhandle:Integer;index:Integer;value:Single);stdcall;
var Obj:PBorrowed00694428;
begin
 Obj:=PBorrowed00694428(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Obj<>nil then Obj^.At24.Invoke(index,value);
end;

{ Script:  function GetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer): Boolean }
function GetPlayerBoolValueIndByHandle(plhandle:Integer;index:Integer):Boolean;stdcall;
var Obj:PBorrowed00694450;
begin
 Obj:=PBorrowed00694450(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Obj<>nil then Result:=Obj^.At24.Invoke(index) else Result:=False;
end;

{ Script: procedure SetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer; value: Boolean) }
procedure SetPlayerBoolValueIndByHandle(plhandle:Integer;index:Integer;value:Boolean);stdcall;
var Obj:PBorrowed00694478;
begin
 Obj:=PBorrowed00694478(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Obj<>nil then Obj^.At24.Invoke(index,value);
end;

{ Script: procedure SetPlayerControlModeByHandle(plhandle: Integer; const controlmode: String) }
procedure SetPlayerControlModeByHandle(plhandle:Integer;const controlmode:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then N0078E444_Void_Pointer_Pointer(Obj,N00846DE4_Pointer_AnsiString(controlmode));
end;

{ Script:  function GetPlayerControlModeIntByHandle(plhandle: Integer): Integer }
function GetPlayerControlModeIntByHandle(plhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then Result:=PField1C_Byte(Obj)^.Value else Result:=0;
end;

{ Script: procedure SetPlayerControlModeIntByHandle(plhandle: Integer; controlmode: Integer) }
procedure SetPlayerControlModeIntByHandle(plhandle:Integer;controlmode:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then N0078E444_Void_Pointer_Byte(Obj,Byte(controlmode));
end;

{ Script:  function GetCountOfPlayers(): Integer }
function GetCountOfPlayers():Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=N0078FFF4_Integer_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:=0;
end;

{ Script:  function GetPlayerNameInterfaceIO(): String }
function GetPlayerNameInterfaceIO():AnsiString;stdcall;
begin

 if PField108_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value<>nil then Result:=PFieldC_AnsiString(PField108_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value else Result:='';
end;

{ Script:  function GetPlayerHandleInterfaceIO(): Integer }
function GetPlayerHandleInterfaceIO():Integer;stdcall;
begin

 if PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value<>nil then Result:=PField108_Integer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value else Result:=0;
end;

{ Script: procedure SetPlayerHandleInterfaceIO(const plhandle: Integer) }
procedure SetPlayerHandleInterfaceIO(plhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then N007408E4_Void_Pointer_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,Obj);
end;

{ Script: procedure ExchangePlayerIndex(const index1, index2: Integer) }
procedure ExchangePlayerIndex(index1:Integer;index2:Integer);stdcall;
begin

 N0078FE14_Void_Pointer_Integer_Integer(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,index1,index2);
end;

{ Script: procedure ClearPlayers() }
procedure ClearPlayers();stdcall;
begin

 N0078FFB0_Void_Pointer(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{ Script:  function GetCurrentPlayerName(): String }
function GetCurrentPlayerName():AnsiString;stdcall;
begin

 if N00705D90_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PFieldC_AnsiString(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value else Result:='';
end;

{ Script:  function GetPlayerCountOfEnemyPlayers(const playername: String): Integer }
function GetPlayerCountOfEnemyPlayers(const playername:AnsiString):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N0078F90C_Pointer_Pointer_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),playername);
 if Obj<>nil then Result:=N0078EBD0_Integer_Pointer(Obj) else Result:=0;
end;

{ Script:  function GetPlayerCountOfEnemyPlayersByHandle(playerhandle: Integer): Integer }
function GetPlayerCountOfEnemyPlayersByHandle(playerhandle:Integer):Integer;stdcall;
var Obj:Pointer;Target1:Pointer;
begin
 Result:=0;Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then begin Target1:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,playerhandle);if Target1<>nil then begin Result:=N0078EBD0_Integer_Pointer(Target1); end; end;
end;

{ Script:  function GetPlayerCountOfFriendPlayersByHandle(playerhandle: Integer): Integer }
function GetPlayerCountOfFriendPlayersByHandle(playerhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,playerhandle);
 if Obj<>nil then Result:=N0078EB70_Integer_Pointer(Obj) else Result:=0;
end;

{ Script:  function GetPlayerHandleByName(const playername: String): Integer }
function GetPlayerHandleByName(const playername:AnsiString):Integer;stdcall;
begin

 Result:=N0078F90C_Integer_Pointer_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),playername);
end;

{ Script: procedure SetPlayerStretchBrushRowsCount(plhandle: Integer; count: Integer) }
procedure SetPlayerStretchBrushRowsCount(plhandle:Integer;count:Integer);stdcall;
var Obj:PBorrowed00695058;
begin
 Obj:=PBorrowed00695058(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Obj<>nil then Obj^.At48.Invoke(count);
end;

{ Script:  function GetPlayerStretchBrushRowsCount(plhandle: Integer): Integer }
function GetPlayerStretchBrushRowsCount(plhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then Result:=N0079AFAC_Integer_Pointer(PField48_Pointer(Obj)^.Value) else Result:=0;
end;

{ Script: procedure SetPlayerStretchBrushRowPriority(plhandle: Integer; row: Integer; priority: Integer) }
procedure SetPlayerStretchBrushRowPriority(plhandle:Integer;row:Integer;priority:Integer);stdcall;
var Obj:PBorrowed006950A0;
begin
 Obj:=PBorrowed006950A0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Obj<>nil then Obj^.At48.Invoke(row,priority);
end;

{ Script: procedure ClearPlayerStretchBrushGroups(plhandle: Integer) }
procedure ClearPlayerStretchBrushGroups(plhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then TDispatch14_Void_NoArgs(PField48_Pointer(Obj)^.Value).Invoke;
end;

{ Script: procedure ApplyGroupStretchBrush(grhandle: Integer) }
procedure ApplyGroupStretchBrush(grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007B50B8_Void_Pointer(Obj);
end;

{ Script: procedure SetPlayerStretchBrushCompleted(plhandle: Integer; value: Boolean) }
procedure SetPlayerStretchBrushCompleted(plhandle:Integer;value:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then PField8_Boolean(PField48_Pointer(Obj)^.Value)^.Value:=value;
end;

{ Script: procedure PlayerStretchBrushRayTrace(plhandle: Integer) }
procedure PlayerStretchBrushRayTrace(plhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then N0073FC60_Void_Pointer_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,PField48_Pointer(Obj)^.Value);
end;

{ Script:  function GetPlayerStretchBrushCompleted(plhandle: Integer): Boolean }
function GetPlayerStretchBrushCompleted(plhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then Result:=PField8_Boolean(PField48_Pointer(Obj)^.Value)^.Value else Result:=False;
end;

{ Script:  function GetPlayerStretchBrushGroupsCount(plhandle: Integer): Integer }
function GetPlayerStretchBrushGroupsCount(plhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then Result:=N0079AF6C_Integer_Pointer(PField48_Pointer(Obj)^.Value) else Result:=0;
end;

{ Script:  function GetPlayerStretchBrushGroupTargetAngle(grhandle: Integer): Float }
function GetPlayerStretchBrushGroupTargetAngle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PFieldF4_Single(Obj)^.Value else Result:=0.0;
end;

{ Script: procedure SetPlayerStretchBrushGroupCols(grhandle: Integer; cols: Integer) }
procedure SetPlayerStretchBrushGroupCols(grhandle:Integer;cols:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PFieldE4_Integer(Obj)^.Value:=cols;
end;

{ Script: procedure SetPlayerStretchBrushGroupWallMode(grhandle: Integer; aval: Boolean) }
procedure SetPlayerStretchBrushGroupWallMode(grhandle:Integer;aval:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PField1A0_Boolean(Obj)^.Value:=aval;
end;

{ Script:  function GetPlayerStretchBrushGroupWallMode(grhandle: Integer): Boolean }
function GetPlayerStretchBrushGroupWallMode(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField1A0_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetPlayerStretchBrushAdditiveMode(plhandle: Integer; aval: Boolean) }
procedure SetPlayerStretchBrushAdditiveMode(plhandle:Integer;aval:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then PField14_Boolean(PField48_Pointer(Obj)^.Value)^.Value:=aval;
end;

{ Script:  function GetPlayerStretchBrushAdditiveMode(plhandle: Integer): Boolean }
function GetPlayerStretchBrushAdditiveMode(plhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then Result:=PField14_Boolean(PField48_Pointer(Obj)^.Value)^.Value else Result:=False;
end;

{ Script: procedure PlayerCastCubes2d6ByHandle(playerhandle: Integer) }
procedure PlayerCastCubes2d6ByHandle(playerhandle:Integer);stdcall;
var Obj:Pointer;Target1:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then begin Target1:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,playerhandle);if Target1<>nil then begin N0078EE74_Void_Pointer(Target1); end; end;
end;

{ Script:  function GetPlayerFirstCubeByHandle(playerhandle: Integer): Integer }
function GetPlayerFirstCubeByHandle(playerhandle:Integer):Integer;stdcall;
var Obj:Pointer;Target1:Pointer;
begin
 Result:=0;Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then begin Target1:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,playerhandle);if Target1<>nil then begin Result:=PField50_Integer(Target1)^.Value; end; end;
end;

{ Script:  function GetPlayerSecondCubeByHandle(playerhandle: Integer): Integer }
function GetPlayerSecondCubeByHandle(playerhandle:Integer):Integer;stdcall;
var Obj:Pointer;Target1:Pointer;
begin
 Result:=0;Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then begin Target1:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,playerhandle);if Target1<>nil then begin Result:=PField54_Integer(Target1)^.Value; end; end;
end;

{ Script:  function GetPlayerGameObjectsCountByHandle(playerhandle: Integer): Integer }
function GetPlayerGameObjectsCountByHandle(playerhandle:Integer):Integer;stdcall;
var Obj:Pointer;Target1:Pointer;
begin
 Result:=0;Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then begin Target1:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,playerhandle);if Target1<>nil then begin Result:=N0078EDEC_Integer_Pointer(Target1); end; end;
end;

{ Script:  function GetPlayerCurrentPlHandle(): Integer }
function GetPlayerCurrentPlHandle():Integer;stdcall;
begin

 if N00705D90_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N00705D38_Integer_Pointer(N00705944_Pointer_NoArgs) else Result:=0;
end;

{ Script:  function GetPlayersInitialArmyDist(): Float }
function GetPlayersInitialArmyDist():Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField80_Single(Obj)^.Value else Result:=0.0;
end;

{ Script: procedure SetPlayersInitialArmyDist(value: Float) }
procedure SetPlayersInitialArmyDist(value:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PField80_Single(Obj)^.Value:=value;
end;

{ Script:  function GetPlayersDistKoef(): Float }
function GetPlayersDistKoef():Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField84_Single(Obj)^.Value else Result:=0.0;
end;

{ Script: procedure SetPlayersDistKoef(value: Float) }
procedure SetPlayersDistKoef(value:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PField84_Single(Obj)^.Value:=value;
end;

{ Script:  function GetPlayerArmyDirectPathToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Boolean }
function GetPlayerArmyDirectPathToEnemyArmy(plhandle:Integer;armyindex:Integer;enemyarmyindex:Integer):Boolean;stdcall;
var Obj:PBorrowed00697A14;
begin
 Obj:=PBorrowed00697A14(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Obj<>nil then Result:=Obj^.At68.Invoke(armyindex,enemyarmyindex) else Result:=False;
end;

{ Script:  function GetPlayerArmyFrontCenterDistToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Float }
function GetPlayerArmyFrontCenterDistToEnemyArmyByHandle(plhandle:Integer;armyindex:Integer;enemyarmyindex:Integer):Single;stdcall;
var Obj:PBorrowed00697A40;
begin
 Obj:=PBorrowed00697A40(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Obj<>nil then Result:=Obj^.At68.Invoke(armyindex,enemyarmyindex) else Result:=0.0;
end;

{ Script: procedure SetPlayersLogicPointMaxDistance(amaxdistance: Float) }
procedure SetPlayersLogicPointMaxDistance(amaxdistance:Single);stdcall;
begin

 PField48_Single(PField74_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=amaxdistance;
end;

{ Script: procedure SetPlayersLogicPointMaxAngle(amaxangle: Float) }
procedure SetPlayersLogicPointMaxAngle(amaxangle:Single);stdcall;
begin

 PField50_Single(PField74_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=amaxangle;
end;

{ Script: procedure DeletePlayerByHandle(plhandle: Integer) }
procedure DeletePlayerByHandle(plhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then begin N005D8460_Void_Pointer(PFieldE8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value);N0078FF98_Void_Pointer_Pointer(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,Obj); end;
end;

{ Script: procedure ClearEnemyPlayersByHandle(plhandle: Integer) }
procedure ClearEnemyPlayersByHandle(plhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then N0078EB98_Void_Pointer(Obj);
end;

{ Script: procedure ClearFriendPlayersByHandle(plhandle: Integer) }
procedure ClearFriendPlayersByHandle(plhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then N0078EB38_Void_Pointer(Obj);
end;

{ Script:  function GetPlayerRaceNameByHandle(plhandle: Integer): String }
function GetPlayerRaceNameByHandle(plhandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then Result:=PField10_AnsiString(PField8_AnsiString(Obj)^.Value)^.Value else Result:='';
end;

{ Script:  function GetPlayerRaceTagByHandle(plhandle: Integer): Integer }
function GetPlayerRaceTagByHandle(plhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then Result:=PFieldC_Integer(PField8_Pointer(Obj)^.Value)^.Value else Result:=0;
end;

{ Script:  function GetPlayerRaceIndexByHandle(plhnd: Integer): Integer }
function GetPlayerRaceIndexByHandle(plhnd:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd);
 if Obj<>nil then Result:=N00425A7C_Integer_Pointer(PField8_Pointer(Obj)^.Value) else Result:=0;
end;

{ Script:  function GetPlayersGlobalStateMachineEnabled(plhandle: Integer): Boolean }
function GetPlayersGlobalStateMachineEnabled(plhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then Result:=PField2C_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetPlayersGlobalStateMachineEnabled(plhandle: Integer; enabled: boolean) }
procedure SetPlayersGlobalStateMachineEnabled(plhandle:Integer;enabled:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then PField2C_Boolean(Obj)^.Value:=enabled;
end;

{ Script: procedure SetPlayerStretchBrushRestrictMode(plhandle: Integer; value: Boolean) }
procedure SetPlayerStretchBrushRestrictMode(plhandle:Integer;value:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then PField15_Boolean(PField48_Pointer(Obj)^.Value)^.Value:=value;
end;

{ Script:  function GetPlayerStretchBrushRestrictMode(plhandle: Integer): Boolean }
function GetPlayerStretchBrushRestrictMode(plhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then Result:=PField15_Boolean(PField48_Pointer(Obj)^.Value)^.Value else Result:=False;
end;

{ Script:  function GetPlayerArmyDistanceToPointByHandle(plhandle: Integer; armyindex: Integer; px, pz: Float): Float }
function GetPlayerArmyDistanceToPointByHandle(plhandle:Integer;armyindex:Integer;px:Single;pz:Single):Single;stdcall;
var Obj:PBorrowed006985F0;
begin
 Obj:=PBorrowed006985F0(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Obj<>nil then Result:=Obj^.At68.Invoke(armyindex,px,pz) else Result:=0.0;
end;

{ Script:  function GetPlayerEnemyArmyDistanceToPointByHandle(plhandle: Integer; armyindex: Integer; px, pz: Float): Float }
function GetPlayerEnemyArmyDistanceToPointByHandle(plhandle:Integer;armyindex:Integer;px:Single;pz:Single):Single;stdcall;
var Obj:PBorrowed0069862C;
begin
 Obj:=PBorrowed0069862C(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle));
 if Obj<>nil then Result:=Obj^.At6C.Invoke(armyindex,px,pz) else Result:=0.0;
end;

{ Script: procedure SetPlayerStretchBrushUseOffset(plhandle: Integer; useoffset: Boolean; offsetx, offsety, offsetz: Float) }
procedure SetPlayerStretchBrushUseOffset(plhandle:Integer;useoffset:Boolean;offsetx:Single;offsety:Single;offsetz:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then begin PField30_Boolean(PField48_Pointer(Obj)^.Value)^.Value:=useoffset;PField34_Single(PField48_Pointer(Obj)^.Value)^.Value:=offsetx;PField38_Single(PField48_Pointer(Obj)^.Value)^.Value:=offsety;PField3C_Single(PField48_Pointer(Obj)^.Value)^.Value:=offsetz; end;
end;

{ Script:  function GetPlayerStretchLogicLinesGO(plhandle: Integer): Integer }
function GetPlayerStretchLogicLinesGO(plhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then Result:=PField4C_Integer(PField48_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0;
end;

{ Script:  function GetPlayersStretchLogicLinesWallMode: Boolean }
function GetPlayersStretchLogicLinesWallMode():Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField48_Boolean(PField48_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=False;
end;

{ Script: procedure SetPlayersStretchLogicLinesWallMode(awallmode: Boolean) }
procedure SetPlayersStretchLogicLinesWallMode(awallmode:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PField48_Boolean(PField48_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=awallmode;
end;

{ Script:  function GetPlayersStretchTransferDist: Float }
function GetPlayersStretchTransferDist():Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=N0079ABD4_Single_Pointer(PField48_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value);
end;

{ Script: procedure SetPlayersStretchTransferDist(adist: Float) }
procedure SetPlayersStretchTransferDist(adist:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then N0079ABE4_Void_Pointer(PField48_Pointer(N00705DBC_Pointer_Pointer_Single(N00705944_Pointer_NoArgs,adist))^.Value);
end;

{ Script:  function SLogicFrmRotateGetReactionRadius: Float }
function SLogicFrmRotateGetReactionRadius():Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField48_Single(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SLogicFrmRotateSetReactionRadius(aradius: Float) }
procedure SLogicFrmRotateSetReactionRadius(aradius:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PField48_Single(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=aradius;
end;

{ Script:  function SLogicFrmRotateGetStretchRadius: Float }
function SLogicFrmRotateGetStretchRadius():Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField4C_Single(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SLogicFrmRotateSetStretchRadius(aradius: Float) }
procedure SLogicFrmRotateSetStretchRadius(aradius:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PField4C_Single(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=aradius;
end;

{ Script:  function SLogicFrmRotateGetUseStretchRadius: Boolean }
function SLogicFrmRotateGetUseStretchRadius():Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField50_Boolean(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=False;
end;

{ Script: procedure SLogicFrmRotateSetUseStretchRadius(avalue: Boolean) }
procedure SLogicFrmRotateSetUseStretchRadius(avalue:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PField50_Boolean(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=avalue;
end;

{ Script:  function SLogicFrmRotateGetStretchResult: Integer }
function SLogicFrmRotateGetStretchResult():Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField54_Integer(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0;
end;

{ Script:  function SLogicFrmRotateGetAlignPosition: Boolean }
function SLogicFrmRotateGetAlignPosition():Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField58_Boolean(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=False;
end;

{ Script: procedure SLogicFrmRotateSetAlignPosition(avalue: Boolean) }
procedure SLogicFrmRotateSetAlignPosition(avalue:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PField58_Boolean(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=avalue;
end;

{ Script:  function SLogicFrmRotateGetAlignDefDirection: Boolean }
function SLogicFrmRotateGetAlignDefDirection():Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField59_Boolean(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=False;
end;

{ Script: procedure SLogicFrmRotateSetAlignDefDirection(avalue: Boolean) }
procedure SLogicFrmRotateSetAlignDefDirection(avalue:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PField59_Boolean(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=avalue;
end;

{ Script:  function SLogicFrmRotateGetBlockRadius: Float }
function SLogicFrmRotateGetBlockRadius():Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField5C_Single(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SLogicFrmRotateSetBlockRadius(aradius: Float) }
procedure SLogicFrmRotateSetBlockRadius(aradius:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PField5C_Single(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=aradius;
end;

{ Script:  function SLogicFrmRotateGetSamplingDirRadius: Float }
function SLogicFrmRotateGetSamplingDirRadius():Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField6C_Single(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SLogicFrmRotateSetSamplingDirRadius(aradius: Float) }
procedure SLogicFrmRotateSetSamplingDirRadius(aradius:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PField6C_Single(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=aradius;
end;

{ Script:  function SLogicFrmRotateGetDeltaAngle: Float }
function SLogicFrmRotateGetDeltaAngle():Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField70_Single(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SLogicFrmRotateSetDeltaAngle(angle: Float) }
procedure SLogicFrmRotateSetDeltaAngle(angle:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PField70_Single(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=angle;
end;

{ Script:  function SLogicFrmRotateGetFindFreePosition: Boolean }
function SLogicFrmRotateGetFindFreePosition():Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField74_Boolean(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=False;
end;

{ Script: procedure SLogicFrmRotateSetFindFreePosition(avalue: Boolean) }
procedure SLogicFrmRotateSetFindFreePosition(avalue:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PField74_Boolean(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=avalue;
end;

{ Script:  function SLogicFrmRotateGetShift: Float }
function SLogicFrmRotateGetShift():Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField78_Single(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SLogicFrmRotateSetShift(avalue: Float) }
procedure SLogicFrmRotateSetShift(avalue:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PField78_Single(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=avalue;
end;

{ Script:  function SLogicFrmRotateGetRowShift: Float }
function SLogicFrmRotateGetRowShift():Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField7C_Single(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SLogicFrmRotateSetRowShift(avalue: Float) }
procedure SLogicFrmRotateSetRowShift(avalue:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PField7C_Single(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=avalue;
end;

{ Script:  function SLogicFrmRotateGetMaxWidth: Float }
function SLogicFrmRotateGetMaxWidth():Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField3C_Single(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SLogicFrmRotateSetMaxWidth(avalue: Float) }
procedure SLogicFrmRotateSetMaxWidth(avalue:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PField3C_Single(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=avalue;
end;

{ Script:  function SLogicFrmRotateGetMaxGroupsDist: Float }
function SLogicFrmRotateGetMaxGroupsDist():Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField84_Single(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SLogicFrmRotateSetMaxGroupsDist(avalue: Float) }
procedure SLogicFrmRotateSetMaxGroupsDist(avalue:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PField84_Single(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=avalue;
end;

{ Script:  function SLogicFrmRotateGetMaxGroupsAngle: Float }
function SLogicFrmRotateGetMaxGroupsAngle():Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField88_Single(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SLogicFrmRotateSetMaxGroupsAngle(avalue: Float) }
procedure SLogicFrmRotateSetMaxGroupsAngle(avalue:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PField88_Single(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=avalue;
end;

{ Script:  function SLogicFrmRotateGetUseReflect: Boolean }
function SLogicFrmRotateGetUseReflect():Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField8C_Boolean(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=False;
end;

{ Script: procedure SLogicFrmRotateSetUseReflect(avalue: Boolean) }
procedure SLogicFrmRotateSetUseReflect(avalue:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PField8C_Boolean(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=avalue;
end;

{ Script:  function SLogicFrmRotateGetStaticDir: Boolean }
function SLogicFrmRotateGetStaticDir():Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField8D_Boolean(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=False;
end;

{ Script: procedure SLogicFrmRotateSetStaticDir(avalue: Boolean) }
procedure SLogicFrmRotateSetStaticDir(avalue:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PField8D_Boolean(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=avalue;
end;

{ Script:  function SLogicFrmRotateGetUsePointFormation: Boolean }
function SLogicFrmRotateGetUsePointFormation():Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField75_Boolean(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=False;
end;

{ Script: procedure SLogicFrmRotateSetUsePointFormation(avalue: Boolean) }
procedure SLogicFrmRotateSetUsePointFormation(avalue:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PField75_Boolean(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=avalue;
end;

{ Script:  function SLogicFrmRotateGetUseLinesFormation: Boolean }
function SLogicFrmRotateGetUseLinesFormation():Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField76_Boolean(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=False;
end;

{ Script: procedure SLogicFrmRotateSetUseLinesFormation(avalue: Boolean) }
procedure SLogicFrmRotateSetUseLinesFormation(avalue:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PField76_Boolean(PField7C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=avalue;
end;

{ Script: procedure ClearPlayerGameObjectsByHandle(plhandle: Integer) }
procedure ClearPlayerGameObjectsByHandle(plhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle);
 if Obj<>nil then N0078EDBC_Void_Pointer(Obj);
end;

{ Script:  function GetPlayerProgressOnLanByHandle(plhnd: Integer): Boolean }
function GetPlayerProgressOnLanByHandle(plhnd:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd);
 if Obj<>nil then Result:=PField7D_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetPlayerProgressOnLanByHandle(plhnd: Integer; val: Boolean) }
procedure SetPlayerProgressOnLanByHandle(plhnd:Integer;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd);
 if Obj<>nil then PField7D_Boolean(Obj)^.Value:=val;
end;

{ Script:  function GetPlayerProgressOnEditByHandle(plhnd: Integer): Boolean }
function GetPlayerProgressOnEditByHandle(plhnd:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd);
 if Obj<>nil then Result:=PField7E_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetPlayerProgressOnEditByHandle(plhnd: Integer; val: Boolean) }
procedure SetPlayerProgressOnEditByHandle(plhnd:Integer;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd);
 if Obj<>nil then PField7E_Boolean(Obj)^.Value:=val;
end;

{ Script:  function GetPlayerProgressOnceByHandle(plhnd: Integer): Boolean }
function GetPlayerProgressOnceByHandle(plhnd:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd);
 if Obj<>nil then Result:=PField7F_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetPlayerProgressOnceByHandle(plhnd: Integer; val: Boolean) }
procedure SetPlayerProgressOnceByHandle(plhnd:Integer;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd);
 if Obj<>nil then PField7F_Boolean(Obj)^.Value:=val;
end;

{ Script:  function GetPlayerGlobalBeforeSaveStateName(plhnd: Integer): String }
function GetPlayerGlobalBeforeSaveStateName(plhnd:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd);
 if Obj<>nil then Result:=PField58_AnsiString(Obj)^.Value else Result:='';
end;

{ Script:  function GetPlayerGlobalAfterLoadStateName(plhnd: Integer): String }
function GetPlayerGlobalAfterLoadStateName(plhnd:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd);
 if Obj<>nil then Result:=PField5C_AnsiString(Obj)^.Value else Result:='';
end;

{ Script:  function GetPlayerGroupsBeforeSaveStateName(plhnd: Integer): String }
function GetPlayerGroupsBeforeSaveStateName(plhnd:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd);
 if Obj<>nil then Result:=PField60_AnsiString(Obj)^.Value else Result:='';
end;

{ Script:  function GetPlayerGroupsAfterLoadStateName(plhnd: Integer): String }
function GetPlayerGroupsAfterLoadStateName(plhnd:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd);
 if Obj<>nil then Result:=PField64_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure SetPlayerProgressSectionMaxByHandle(plhnd: Integer; val: Integer) }
procedure SetPlayerProgressSectionMaxByHandle(plhnd:Integer;val:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd);
 if Obj<>nil then PField20_Integer(PField18_Pointer(Obj)^.Value)^.Value:=val;
end;

{ Script: procedure SetPlayerProgressSectionAutoClear(plhnd: Integer; val: Boolean) }
procedure SetPlayerProgressSectionAutoClear(plhnd:Integer;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd);
 if Obj<>nil then N0078E450_Void_Pointer_Boolean(Obj,val);
end;

{ Script:  function GetPlayerProgressSectionAutoClearInterval(plhnd: Integer): Integer }
function GetPlayerProgressSectionAutoClearInterval(plhnd:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd);
 if Obj<>nil then Result:=N0078E468_Integer_Pointer(Obj) else Result:=0;
end;

{ Script: procedure SetPlayerProgressSectionAutoClearInterval(plhnd, val: Integer) }
procedure SetPlayerProgressSectionAutoClearInterval(plhnd:Integer;val:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd);
 if Obj<>nil then N0078E458_Void_Pointer_Integer(Obj,val);
end;

{ Script:  function GetPlayerProgressSectionCount(plhnd: Integer): Integer }
function GetPlayerProgressSectionCount(plhnd:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd);
 if Obj<>nil then Result:=N0078DEF8_Integer_Pointer(PField18_Pointer(Obj)^.Value) else Result:=0;
end;

{ Script:  function GetPlayerProgressSectionIntervalByIndex(plhnd, psindex: Integer): Integer }
function GetPlayerProgressSectionIntervalByIndex(plhnd:Integer;psindex:Integer):Integer;stdcall;
label Missing;
var Input1:Integer;Obj:PBorrowed0069A44C;Target1:Pointer;
begin
 Input1:=psindex;Obj:=PBorrowed0069A44C(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd));
 if not (Obj<>nil) then goto Missing;
 Target1:=N0078DDFC_Pointer_Pointer_Integer(Obj^.At18,Input1);
 if not (Target1<>nil) then goto Missing;
 Result:=PField4_Integer(N0078DDFC_Pointer_Pointer_Integer(Obj^.At18,Input1))^.Value;
 Exit;
Missing: Result:=0;
end;

{ Script:  function GetPlayerProgressSectionCountGOByIndex(plhnd, psindex: Integer): Integer }
function GetPlayerProgressSectionCountGOByIndex(plhnd:Integer;psindex:Integer):Integer;stdcall;
label Missing;
var Input1:Integer;Obj:PBorrowed0069A48C;Target1:Pointer;
begin
 Input1:=psindex;Obj:=PBorrowed0069A48C(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd));
 if not (Obj<>nil) then goto Missing;
 Target1:=N0078DDFC_Pointer_Pointer_Integer(Obj^.At18,Input1);
 if not (Target1<>nil) then goto Missing;
 Result:=N0078DBD4_Integer_Pointer(N0078DDFC_Pointer_Pointer_Integer(Obj^.At18,Input1));
 Exit;
Missing: Result:=0;
end;

{ Script:  function GetPlayerProgressSectionOnReachedFuncByIndex(plhnd, psindex: Integer): String }
function GetPlayerProgressSectionOnReachedFuncByIndex(plhnd:Integer;psindex:Integer):AnsiString;stdcall;
label Missing;
var Input1:Integer;Obj:PBorrowed0069A594;Target1:Pointer;
begin
 Input1:=psindex;Obj:=PBorrowed0069A594(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd));
 if not (Obj<>nil) then goto Missing;
 Target1:=N0078DDFC_Pointer_Pointer_Integer(Obj^.At18,Input1);
 if not (Target1<>nil) then goto Missing;
 Result:=N0078D868_AnsiString_Pointer(N0078DDFC_Pointer_Pointer_Integer(Obj^.At18,Input1));
 Exit;
Missing: Result:='';
end;

{ Script:  function GetPlayerProgressSectionGOHandleByIndex(plhnd, psindex, goindex: Integer): Integer }
function GetPlayerProgressSectionGOHandleByIndex(plhnd:Integer;psindex:Integer;goindex:Integer):Integer;stdcall;
label Missing;
var Input1:Integer;Obj:PBorrowed0069A5E4;Target1:Pointer;
begin
 Input1:=psindex;Obj:=PBorrowed0069A5E4(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhnd));
 if not (Obj<>nil) then goto Missing;
 Target1:=N0078DDFC_Pointer_Pointer_Integer(Obj^.At18,Input1);
 if not (Target1<>nil) then goto Missing;
 Result:=N0078D830_Integer_Pointer_Integer(N0078DDFC_Pointer_Pointer_Integer(Obj^.At18,Input1),goindex);
 Exit;
Missing: Result:=0;
end;

{ Script:  function GetProgressPlayersThread: Boolean }
function GetProgressPlayersThread():Boolean;stdcall;
begin

 Result:=N0078FAC8_Boolean_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs));
end;

{ Script: procedure SetProgressPlayersThread(const v: Boolean) }
procedure SetProgressPlayersThread(v:Boolean);stdcall;
begin

 N0078FAB8_Void_Pointer_Boolean(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),v);
end;

{ Script: procedure SetProgressPlayersPriority(const v: Integer) }
procedure SetProgressPlayersPriority(v:Integer);stdcall;
begin

 N0078FAEC_Void_Pointer_Byte(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),Byte(v));
end;

{ Script: procedure SetProgressMaxDisabled(const v: Boolean) }
procedure SetProgressMaxDisabled(v:Boolean);stdcall;
begin

 PFieldAC_Boolean(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=v;
end;

{ Script:  function GetProgressMaxDisabled: Boolean }
function GetProgressMaxDisabled():Boolean;stdcall;
begin

 Result:=PFieldAC_Boolean(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script: procedure SetYear(year: Integer) }
procedure SetYear(year:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DB4_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then N00872F04_Void_Pointer_Word(N00705DB4_Pointer_Pointer(N00705944_Pointer_NoArgs),Word(year));
end;

{ Script: procedure SetMonth(month: Integer) }
procedure SetMonth(month:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DB4_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then N00872F98_Void_Pointer_Word(N00705DB4_Pointer_Pointer(N00705944_Pointer_NoArgs),Word(month));
end;

{ Script: procedure SetDay(day: Integer) }
procedure SetDay(day:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DB4_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then N0087302C_Void_Pointer_Word(N00705DB4_Pointer_Pointer(N00705944_Pointer_NoArgs),Word(day));
end;

{ Script: procedure SetHour(hour: Integer) }
procedure SetHour(hour:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DB4_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then N008730C0_Void_Pointer_Word(N00705DB4_Pointer_Pointer(N00705944_Pointer_NoArgs),Word(hour));
end;

{ Script: procedure SetMinute(minute: Integer) }
procedure SetMinute(minute:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DB4_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then N00873150_Void_Pointer_Word(N00705DB4_Pointer_Pointer(N00705944_Pointer_NoArgs),Word(minute));
end;

{ Script: procedure SetSecond(second: Integer) }
procedure SetSecond(second:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DB4_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then N008731E0_Void_Pointer_Word(N00705DB4_Pointer_Pointer(N00705944_Pointer_NoArgs),Word(second));
end;

{ Script: procedure ClearEditManagerPickedObjects() }
procedure ClearEditManagerPickedObjects();stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then TDispatchC_Void_NoArgs(PField164_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value).Invoke;
end;

{ Script:  function GetAIRegionManagerEnabled(): Boolean }
function GetAIRegionManagerEnabled():Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PField30_Boolean(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value else Result:=False;
end;

{ Script: procedure SetAIRegionManager(enabled: Boolean) }
procedure SetAIRegionManager(enabled:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PField30_Boolean(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=enabled;
end;

{ Script:  function GetCurrentAIRegionName:String }
function GetCurrentAIRegionName():AnsiString;stdcall;
begin

 if PField44_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then Result:=PFieldC_AnsiString(PField44_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:='';
end;

{ Script:  function GetCurrentAIRegionIncludeEvent:Boolean }
function GetCurrentAIRegionIncludeEvent():Boolean;stdcall;
begin

 if PField44_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then Result:=PField48_Boolean(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value else Result:=False;
end;

{ Script:  function CountOfAIRegions(): Integer }
function CountOfAIRegions():Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=N00425DDC_Integer_Pointer(PField34_Pointer(N00705DE0_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value) else Result:=0;
end;

{ Script:  function GetViewerWidth(): Integer }
function GetViewerWidth():Integer;stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then Result:=N0057CD90_Integer_Pointer(PField54_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value) else Result:=0;
end;

{ Script:  function GetViewerHeight(): Integer }
function GetViewerHeight():Integer;stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then Result:=N0057CDF4_Integer_Pointer(PField54_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value) else Result:=0;
end;

{ Script:  function GetProjectModeInt(): Integer }
function GetProjectModeInt():Integer;stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then Result:=PField74_Byte(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value else Result:=0;
end;

{ Script:  function GetRaceNameByIndex(index: Integer): String }
function GetRaceNameByIndex(index:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00572DDC_Pointer_Pointer_Integer(N00710068_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),index);
 if Obj<>nil then Result:=PField10_AnsiString(Obj)^.Value else Result:='';
end;

{ Script:  function GetCountOfObjectsByRaceName(const racename: String): Integer }
function GetCountOfObjectsByRaceName(const racename:AnsiString):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00572DF0_Pointer_Pointer_AnsiString(N00710068_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),racename);
 if Obj<>nil then Result:=N00572B60_Integer_Pointer(Obj) else Result:=0;
end;

{ Script:  function GetBaseNameOfObjectByIndex(const racename: String; index: Integer): String }
function GetBaseNameOfObjectByIndex(const racename:AnsiString;index:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00572DF0_Pointer_Pointer_AnsiString(N00710068_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),racename);
 if Obj<>nil then Result:=N00572AAC_AnsiString_Pointer_Integer(Obj,index) else Result:='';
end;

{ Script:  function GetGameObjectRayCastCount(): Integer }
function GetGameObjectRayCastCount():Integer;stdcall;
begin

 Result:=PFieldC_Integer(PField5C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
end;

{ Script: procedure ClearGameManagerPickedObjects() }
procedure ClearGameManagerPickedObjects();stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then TDispatchC_Void_NoArgs(PFieldF0_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value).Invoke;
end;

{ Script: function GetStretchGameObject: Integer }
function GetStretchGameObject():Integer;stdcall;
begin

 if PField150_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value<>nil then Result:=PField150_Integer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value else Result:=0;
end;

{ Script:  function GetStretchBrushFadeIn(): Boolean }
function GetStretchBrushFadeIn():Boolean;stdcall;
begin

 Result:=PFieldF6_Boolean(N00742070_Pointer_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value;
end;

{ Script: procedure SetStretchBrushFadeIn(value: Boolean) }
procedure SetStretchBrushFadeIn(value:Boolean);stdcall;
begin

 PFieldF6_Boolean(N00742070_Pointer_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value:=value;
end;

{ Script:  function GetStretchBrushUseGrid(): Boolean }
function GetStretchBrushUseGrid():Boolean;stdcall;
begin

 Result:=PField10D_Boolean(N00742070_Pointer_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value;
end;

end.
