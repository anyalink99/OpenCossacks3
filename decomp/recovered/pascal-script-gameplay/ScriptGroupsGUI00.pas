unit ScriptGroupsGUI00;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptViews,NativeABI;
function GetGroupEnabledByHandle(grhandle:Integer):Boolean;stdcall;
procedure SetGroupEnabledByHandle(grhandle:Integer;Enabled:Boolean);stdcall;
function GetGroupCurrentStateByHandle(grhandle:Integer):AnsiString;stdcall;
procedure GroupSwitchToByHandle(grhandle:Integer;const state:AnsiString);stdcall;
procedure GroupClearGameObjectsByHandle(grhandle:Integer);stdcall;
function GetGroupCountGameObjectsByHandle(grhandle:Integer):Integer;stdcall;
procedure GroupSetMovementModeByHandle(grhandle:Integer;const movementmode:AnsiString);stdcall;
function GroupGetMinXByHandle(grhandle:Integer):Single;stdcall;
function GroupGetMinYByHandle(grhandle:Integer):Single;stdcall;
function GroupGetOffsetXByHandle(grhandle:Integer):Single;stdcall;
function GroupGetOffsetYByHandle(grhandle:Integer):Single;stdcall;
function GetGroupCurrentPlayerName():AnsiString;stdcall;
function GetGroupCurrentGroupName():AnsiString;stdcall;
function GetGroupCurrentGRHandle():Integer;stdcall;
function GetGroupStateTargetPositionXByHandle(grhandle:Integer):Single;stdcall;
function GetGroupStateTargetPositionYByHandle(grhandle:Integer):Single;stdcall;
function GetGroupStateTargetPositionZByHandle(grhandle:Integer):Single;stdcall;
procedure SetGroupValueByHandle(grhandle:Integer;const key:AnsiString;const value:AnsiString);stdcall;
function GetGroupValueByHandle(grhandle:Integer;const key:AnsiString):AnsiString;stdcall;
function GetGroupGameObjectExistsByHandle(grhandle:Integer;const basename:AnsiString):Boolean;stdcall;
procedure GroupSetDesignTimeByHandle(grhandle:Integer;designtime:Boolean);stdcall;
function GroupGetDesignTimeByHandle(grhandle:Integer):Boolean;stdcall;
procedure GroupSetMinXByHandle(grhandle:Integer;minx:Single);stdcall;
procedure GroupSetMinYByHandle(grhandle:Integer;miny:Single);stdcall;
function GroupGetCentralPositionXByHandle(grhandle:Integer):Single;stdcall;
function GroupGetCentralPositionYByHandle(grhandle:Integer):Single;stdcall;
function GroupGetCentralPositionZByHandle(grhandle:Integer):Single;stdcall;
procedure GroupSetRandomOffsetByHandle(grhandle:Integer;randomoffset:Boolean);stdcall;
function GroupGetRandomOffsetByHandle(grhandle:Integer):Boolean;stdcall;
procedure GroupGameObjectsGridSetColumnsByHandle(grhandle:Integer;columns:Integer);stdcall;
procedure GroupGameObjectsGridSetGridFormatByHandle(grhandle:Integer;const gridformat:AnsiString);stdcall;
procedure GroupApplyByHandle(grhandle:Integer);stdcall;
procedure GroupGameObjectsGridRebuildByHandle(grhandle:Integer);stdcall;
procedure GroupGameObjectsGridRebuildExtByHandle(grhandle:Integer;x:Single;y:Single;dirx:Single;diry:Single);stdcall;
procedure GroupSetOffsetXByHandle(grhandle:Integer;offsetx:Single);stdcall;
procedure GroupSetOffsetyByHandle(grhandle:Integer;offsety:Single);stdcall;
procedure GroupSetAngleByHandle(grhandle:Integer;angle:Single);stdcall;
function GroupGetAngleByHandle(grhandle:Integer):Single;stdcall;
procedure GroupSetNearestPointByHandle(grhandle:Integer;nearestpoint:Boolean);stdcall;
function GroupGetNearestPointByHandle(grhandle:Integer):Boolean;stdcall;
function GroupGetDirectionXByHandle(grhandle:Integer):Single;stdcall;
function GroupGetDirectionYByHandle(grhandle:Integer):Single;stdcall;
function GroupGetDirectionZByHandle(grhandle:Integer):Single;stdcall;
function GroupGetPermitWidthReflectionByHandle(grhandle:Integer):Boolean;stdcall;
function GroupGetPermitHeightReflectionByHandle(grhandle:Integer):Boolean;stdcall;
procedure GroupSetPermitWidthReflectionByHandle(grhandle:Integer;permitwidthreflection:Boolean);stdcall;
procedure GroupSetPermitHeightReflectionByHandle(grhandle:Integer;permitheightreflection:Boolean);stdcall;
function GroupGetFindPathByHandle(grhandle:Integer):Boolean;stdcall;
function GroupGetDirectPathByHandle(grhandle:Integer):Boolean;stdcall;
function GroupGetDirectPathColPointCancel(grhandle:Integer):Boolean;stdcall;
procedure GroupSetDirectPathColPointCancel(grhandle:Integer;directpathcolpointcancel:Boolean);stdcall;
function GroupGetRadiusByHandle(grhandle:Integer):Single;stdcall;
function GroupGetPositionXByHandle(grhandle:Integer):Single;stdcall;
function GroupGetPositionYByHandle(grhandle:Integer):Single;stdcall;
function GroupGetPositionZByHandle(grhandle:Integer):Single;stdcall;
procedure GroupCalcCentralPositionByHandle(grhandle:Integer);stdcall;
procedure GroupGameObjectsGridSetNeedDefragmantationByHandle(grhandle:Integer;needdefragmentation:Boolean);stdcall;
function GroupGameObjectsGridGetNeedDefragmantationByHandle(grhandle:Integer):Boolean;stdcall;
function GroupGetAbsoluteHeightByHandle(grhandle:Integer):Single;stdcall;
function GroupGetAbsoluteWidthByHandle(grhandle:Integer):Single;stdcall;
function GroupGetPickedByHandle(grhandle:Integer):Boolean;stdcall;
procedure GroupApplyExtByHandle(grhandle:Integer);stdcall;
function GroupGameObjectsGridGetIsDefragmentationNeededByHandle(grhandle:Integer):Boolean;stdcall;
procedure GroupFastCalcCentralPositionByHandle(grhandle:Integer);stdcall;
function GetGroupIntValueByHandle(grhandle:Integer;const key:AnsiString):Integer;stdcall;
procedure SetGroupIntValueByHandle(grhandle:Integer;const key:AnsiString;value:Integer);stdcall;
function GetGroupFloatValueByHandle(grhandle:Integer;const key:AnsiString):Single;stdcall;
procedure SetGroupFloatValueByHandle(grhandle:Integer;const key:AnsiString;value:Single);stdcall;
function GetGroupCountNearestObjectsByHandle(grhandle:Integer):Integer;stdcall;
procedure GroupClearNearestObjectsByHandle(grhandle:Integer);stdcall;
procedure GroupGetNearestObjectsInAreaByHandle(grhandle:Integer;x:Single;y:Single;width:Single;height:Single);stdcall;
function GetAngleViaDirectionByHandle(grhandle:Integer):Single;stdcall;
procedure GroupGameObjectsGridDefragmantationByHandle(grhandle:Integer);stdcall;
function GroupGameObjectsGridGetIsDefragmentationNeededHByHandle(grhandle:Integer):Boolean;stdcall;
procedure GroupGameObjectsGridDefragmantationHByHandle(grhandle:Integer);stdcall;
procedure SetGroupMakeCollectingPointsByHandle(grhandle:Integer;makecollectingpoints:Boolean);stdcall;
function GetGroupMakeCollectingPointsByHandle(grhandle:Integer):Boolean;stdcall;
procedure SetGroupCollectingPointsMinAngleByHandle(grhandle:Integer;aminangle:Single);stdcall;
function GetGroupCollectingPointsMinAngleByHandle(grhandle:Integer):Single;stdcall;
procedure SetGroupSmoothPointsStartByHandle(grhandle:Integer;smoothpointsstart:Boolean);stdcall;
function GetGroupSmoothPointsStartByHandle(grhandle:Integer):Boolean;stdcall;
procedure SetGroupSmoothPointsEndByHandle(grhandle:Integer;smoothpointsend:Boolean);stdcall;
function GetGroupSmoothPointsEndByHandle(grhandle:Integer):Boolean;stdcall;
procedure SetGroupUseArrowAngleByHandle(grhandle:Integer;usearrowangle:Boolean);stdcall;
function GetGroupUseArrowAngleByHandle(grhandle:Integer):Boolean;stdcall;
procedure SetGroupStretchFactorByHandle(grhandle:Integer;stretchfactor:Single);stdcall;
function GetGroupStretchFactorByHandle(grhandle:Integer):Single;stdcall;
procedure SetGroupCollisionPriorityByHandle(grhandle:Integer;collisionpriority:Integer);stdcall;
function GetGroupCollisionPriorityByHandle(grhandle:Integer):Integer;stdcall;
function GetGroupSTArrowAngleByHandle(grhandle:Integer):Single;stdcall;
procedure SetGroupSTArrowAngleByHandle(grhandle:Integer;angle:Single);stdcall;
procedure SetGroupPriorityByHandle(priority:Integer;grhandle:Integer);stdcall;
function GetGroupPriorityByHandle(grhandle:Integer):Integer;stdcall;
procedure SetGroupCircularByHandle(grhandle:Integer;circular:Boolean);stdcall;
function GetGroupCircularByHandle(grhandle:Integer):Boolean;stdcall;
function GetGroupCircularBuildedByHandle(grhandle:Integer):Boolean;stdcall;
function GetGroupBaseReflectedByHandle(grhandle:Integer):Boolean;stdcall;
function GetGroupFinalReflectedByHandle(grhandle:Integer):Boolean;stdcall;
procedure SetGroupTagByHandle(grhandle:Integer;tag:Integer);stdcall;
function GetGroupBoolValueByHandle(grhandle:Integer;const key:AnsiString):Boolean;stdcall;
procedure SetGroupBoolValueByHandle(grhandle:Integer;const key:AnsiString;value:Boolean);stdcall;
procedure SetGroupValueIndByHandle(grhandle:Integer;index:Integer;const value:AnsiString);stdcall;
function GetGroupIntValueIndByHandle(grhandle:Integer;index:Integer):Integer;stdcall;
procedure SetGroupIntValueIndByHandle(grhandle:Integer;index:Integer;value:Integer);stdcall;
function GetGroupFloatValueIndByHandle(grhandle:Integer;index:Integer):Single;stdcall;
procedure SetGroupFloatValueIndByHandle(grhandle:Integer;index:Integer;value:Single);stdcall;
procedure SetGroupBoolValueIndByHandle(grhandle:Integer;index:Integer;value:Boolean);stdcall;
procedure SetGroupKeyNameIndByHandle(grhandle:Integer;index:Integer;const name:AnsiString);stdcall;
function GetGroupVarsCountByHandle(grhandle:Integer):Integer;stdcall;
procedure SetGroupVarsCountByHandle(grhandle:Integer;count:Integer);stdcall;
function GetGroupNameByHandle(grhandle:Integer):AnsiString;stdcall;
function GetGroupStringTagByHandle(grhandle:Integer):AnsiString;stdcall;
procedure SetGroupStringTagByHandle(grhandle:Integer;const tag:AnsiString);stdcall;
procedure SetMinMaxGridCols(grhandle:Integer;mincol:Integer;maxcol:Integer);stdcall;
procedure SetGroupNameByHandle(grhandle:Integer;const name:AnsiString);stdcall;
function GetGroupIndexByHandle(grhandle:Integer):Integer;stdcall;
function GroupGetAngleViaCentralDirectionByHandle(grhandle:Integer):Single;stdcall;
procedure GroupCalcEnemyGroupDataByHandle(grhandle:Integer;maxdist:Single);stdcall;
function GetGroupCountOfEnemyGroupByHandle(grhandle:Integer):Integer;stdcall;
function GetGroupEnemyGroupDataHandleByHandle(grhandle:Integer;index:Integer):Integer;stdcall;
function GetGroupEnemyGroupDataDistByHandle(grhandle:Integer;index:Integer):Single;stdcall;
procedure GroupCalcFriendGroupDataByHandle(grhandle:Integer;maxdist:Single);stdcall;
function GetGroupCountOfFriendGroupByHandle(grhandle:Integer):Integer;stdcall;
function GetGroupFriendGroupDataHandleByHandle(grhandle:Integer;index:Integer):Integer;stdcall;
function GetGroupFriendGroupDataDistByHandle(grhandle:Integer;index:Integer):Single;stdcall;
procedure SetGroupVisibleByHandle(grhandle:Integer;visible:Boolean);stdcall;
function GetGroupVisibleByHandle(grhandle:Integer):Boolean;stdcall;
function GetGroupMinDistIndexToEnemyGroupByHandle(grhandle:Integer):Integer;stdcall;
function GetGroupMinDistToEnemyGroupByHandle(grhandle:Integer):Single;stdcall;
function GetGroupMinDistHandleToEnemyGroupByHandle(grhandle:Integer):Integer;stdcall;
function GetGroupMinDistIndexToFriendGroupByHandle(grhandle:Integer):Integer;stdcall;
function GetGroupMinDistToFriendGroupByHandle(grhandle:Integer):Single;stdcall;
function GetGroupMinDistHandleToFriendGroupByHandle(grhandle:Integer):Integer;stdcall;
function GetGroupGridChangedByHandle(grhandle:Integer):Boolean;stdcall;
function GetGroupFriendCountInQuarterByHandle(grhandle:Integer;dist:Single;rq:Integer):Integer;stdcall;
function GetGroupEnemyCountInQuarterByHandle(grhandle:Integer;dist:Single;rq:Integer):Integer;stdcall;
function GetGroupExistFriendInDistByHandle(grhandle:Integer;dist:Single):Boolean;stdcall;
function GetGroupExistEnemyInDistByHandle(grhandle:Integer;dist:Single):Boolean;stdcall;
function GetGroupExistFriendInQuarterByHandle(grhandle:Integer;dist:Single;rq:Integer):Boolean;stdcall;
function GetGroupExistEnemyInQuarterByHandle(grhandle:Integer;dist:Single;rq:Integer):Boolean;stdcall;
function GetGroupMaxHoleHorizontal(grhandle:Integer):Integer;stdcall;
function GetGroupMaxHoleVertical(grhandle:Integer):Integer;stdcall;
function GetGroupMaxUnbalanceHorizontal(grhandle:Integer):Integer;stdcall;
function GetGroupMaxUnbalanceVertical(grhandle:Integer):Integer;stdcall;
function GetGroupAdditingModeByHandle(grhandle:Integer):Boolean;stdcall;
procedure SetGroupAdditingModeByHandle(grhandle:Integer;additingmode:Boolean);stdcall;
procedure SetGroupCCDirToPosByHandle(grhandle:Integer;ccdirtopos:Boolean);stdcall;
function GetGroupMovementGameObjectsCountByHandle(grhandle:Integer):Integer;stdcall;
procedure SetGroupTagControlByHandle(grhandle:Integer;tagcontrol:Integer);stdcall;
function GetGroupTagControlByHandle(grhandle:Integer):Integer;stdcall;
procedure SetGroupCancelCollectingByHandle(grhandle:Integer);stdcall;
procedure SetGroupOnStateCollectingPointReachedByHandle(grhandle:Integer;const state:AnsiString);stdcall;
function GetGroupFlagmanHandleByHandle(grhandle:Integer):Integer;stdcall;
function GetGroupsListCount():Integer;stdcall;
function GetGroupIntersectionKoefByHandle(grhandle:Integer):Single;stdcall;
procedure SetGroupIntersectionKoefByHandle(grhandle:Integer;akoef:Single);stdcall;
procedure SetGroupExtPointsBuild(grhandle:Integer;avalue:Boolean);stdcall;
procedure SetGroupExtPointsMinDist(grhandle:Integer;avalue:Single);stdcall;
procedure SetGroupExtPointsMaxDist(grhandle:Integer;avalue:Single);stdcall;
procedure SetGroupExtPointsAngle(grhandle:Integer;avalue:Single);stdcall;
implementation
{ Script:  function GetGroupEnabledByHandle(grhandle: Integer): Boolean }
function GetGroupEnabledByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField30_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetGroupEnabledByHandle(grhandle: Integer; Enabled: Boolean) }
procedure SetGroupEnabledByHandle(grhandle:Integer;Enabled:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PField30_Boolean(Obj)^.Value:=Enabled;
end;

{ Script:  function GetGroupCurrentStateByHandle(grhandle: Integer): String }
function GetGroupCurrentStateByHandle(grhandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N00863B2C_AnsiString_Pointer(PField18_Pointer(Obj)^.Value) else Result:='';
end;

{ Script: procedure GroupSwitchToByHandle(grhandle: Integer; const state: String) }
procedure GroupSwitchToByHandle(grhandle:Integer;const state:AnsiString);stdcall;
var Obj:PBorrowed00660C64;
begin
 Obj:=PBorrowed00660C64(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Obj<>nil then Obj^.At18.Invoke(state);
end;

{ Script: procedure GroupClearGameObjectsByHandle(grhandle: Integer) }
procedure GroupClearGameObjectsByHandle(grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007B1F20_Void_Pointer(Obj);
end;

{ Script:  function GetGroupCountGameObjectsByHandle(grhandle: Integer): Integer }
function GetGroupCountGameObjectsByHandle(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B1F4C_Integer_Pointer(Obj) else Result:=0;
end;

{ Script: procedure GroupSetMovementModeByHandle(grhandle: Integer; const movementmode: String) }
procedure GroupSetMovementModeByHandle(grhandle:Integer;const movementmode:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007BDF10_Void_Pointer_Pointer(Obj,N0084709C_Pointer_AnsiString(movementmode));
end;

{ Script:  function GroupGetMinXByHandle(grhandle: Integer): Float }
function GroupGetMinXByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField88_Single(Obj)^.Value;
end;

{ Script:  function GroupGetMinYByHandle(grhandle: Integer): Float }
function GroupGetMinYByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField8C_Single(Obj)^.Value;
end;

{ Script:  function GroupGetOffsetXByHandle(grhandle: Integer): Float }
function GroupGetOffsetXByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField90_Single(Obj)^.Value;
end;

{ Script:  function GroupGetOffsetYByHandle(grhandle: Integer): Float }
function GroupGetOffsetYByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField94_Single(Obj)^.Value;
end;

{ Script:  function GetGroupCurrentPlayerName(): String }
function GetGroupCurrentPlayerName():AnsiString;stdcall;
begin

 if N00705D6C_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PFieldC_AnsiString(N007B049C_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)))^.Value else Result:='';
end;

{ Script:  function GetGroupCurrentGroupName(): String }
function GetGroupCurrentGroupName():AnsiString;stdcall;
begin

 if N00705D6C_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PFieldC_AnsiString(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value else Result:='';
end;

{ Script:  function GetGroupCurrentGRHandle(): Integer }
function GetGroupCurrentGRHandle():Integer;stdcall;
begin

 if N00705D6C_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007B03C0_Integer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:=0;
end;

{ Script:  function GetGroupStateTargetPositionXByHandle(grhandle: Integer): Float }
function GetGroupStateTargetPositionXByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField1C_Single(PField38_Pointer(Obj)^.Value)^.Value;
end;

{ Script:  function GetGroupStateTargetPositionYByHandle(grhandle: Integer): Float }
function GetGroupStateTargetPositionYByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField20_Single(PField38_Pointer(Obj)^.Value)^.Value;
end;

{ Script:  function GetGroupStateTargetPositionZByHandle(grhandle: Integer): Float }
function GetGroupStateTargetPositionZByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField24_Single(PField38_Pointer(Obj)^.Value)^.Value;
end;

{ Script: procedure SetGroupValueByHandle(grhandle: Integer; const key: String; const value: String) }
procedure SetGroupValueByHandle(grhandle:Integer;const key:AnsiString;const value:AnsiString);stdcall;
var Obj:PBorrowed00661188;
begin
 Obj:=PBorrowed00661188(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Obj<>nil then Obj^.At18.Invoke(key,value);
end;

{ Script:  function GetGroupValueByHandle(grhandle: Integer; const key: String): String }
function GetGroupValueByHandle(grhandle:Integer;const key:AnsiString):AnsiString;stdcall;
var Obj:PBorrowed006611B0;
begin
 Obj:=PBorrowed006611B0(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Obj<>nil then Result:=Obj^.At18.Invoke(key) else Result:='';
end;

{ Script:  function GetGroupGameObjectExistsByHandle(grhandle: Integer; const basename: String): Boolean }
function GetGroupGameObjectExistsByHandle(grhandle:Integer;const basename:AnsiString):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007BE0B4_Boolean_Pointer_AnsiString(Obj,basename) else Result:=False;
end;

{ Script: procedure GroupSetDesignTimeByHandle(grhandle: Integer; designtime: Boolean) }
procedure GroupSetDesignTimeByHandle(grhandle:Integer;designtime:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007B5430_Void_Pointer_Boolean(Obj,designtime);
end;

{ Script:  function GroupGetDesignTimeByHandle(grhandle: Integer): Boolean }
function GroupGetDesignTimeByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField61_Boolean(Obj)^.Value;
end;

{ Script: procedure GroupSetMinXByHandle(grhandle: Integer; minx: Float) }
procedure GroupSetMinXByHandle(grhandle:Integer;minx:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007BDE58_Void_Pointer_Single(Obj,minx);
end;

{ Script: procedure GroupSetMinYByHandle(grhandle: Integer; miny: Float) }
procedure GroupSetMinYByHandle(grhandle:Integer;miny:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007BDE80_Void_Pointer_Single(Obj,miny);
end;

{ Script:  function GroupGetCentralPositionXByHandle(grhandle: Integer): Float }
function GroupGetCentralPositionXByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField48_Single(Obj)^.Value;
end;

{ Script:  function GroupGetCentralPositionYByHandle(grhandle: Integer): Float }
function GroupGetCentralPositionYByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField4C_Single(Obj)^.Value;
end;

{ Script:  function GroupGetCentralPositionZByHandle(grhandle: Integer): Float }
function GroupGetCentralPositionZByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField50_Single(Obj)^.Value;
end;

{ Script: procedure GroupSetRandomOffsetByHandle(grhandle: Integer; randomoffset: Boolean) }
procedure GroupSetRandomOffsetByHandle(grhandle:Integer;randomoffset:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007BDEF8_Void_Pointer_Boolean(Obj,randomoffset);
end;

{ Script:  function GroupGetRandomOffsetByHandle(grhandle: Integer): Boolean }
function GroupGetRandomOffsetByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField98_Boolean(Obj)^.Value;
end;

{ Script: procedure GroupGameObjectsGridSetColumnsByHandle(grhandle: Integer; columns: Integer) }
procedure GroupGameObjectsGridSetColumnsByHandle(grhandle:Integer;columns:Integer);stdcall;
var Obj:PBorrowed00661538;
begin
 Obj:=PBorrowed00661538(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Obj<>nil then Obj^.At14.Invoke(columns);
end;

{ Script: procedure GroupGameObjectsGridSetGridFormatByHandle(grhandle: Integer; const gridformat: String) }
procedure GroupGameObjectsGridSetGridFormatByHandle(grhandle:Integer;const gridformat:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PReceiver14_M007C255C_Void_Pointer_Pointer(Obj)^.Value.Invoke(N0084710C_Pointer_AnsiString(gridformat));
end;

{ Script: procedure GroupApplyByHandle(grhandle: Integer) }
procedure GroupApplyByHandle(grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007B65FC_Void_Pointer(Obj);
end;

{ Script: procedure GroupGameObjectsGridRebuildByHandle(grhandle: Integer) }
procedure GroupGameObjectsGridRebuildByHandle(grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007C0540_Void_Pointer(PField14_Pointer(Obj)^.Value);
end;

{ Script: procedure GroupGameObjectsGridRebuildExtByHandle(grhandle: Integer; x, y, dirx, diry: Float) }
procedure GroupGameObjectsGridRebuildExtByHandle(grhandle:Integer;x:Single;y:Single;dirx:Single;diry:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PReceiver14_M007C0FF8_Void_Pointer_Single_Single_Single_Single(Obj)^.Value.Invoke(x,y,dirx,diry);
end;

{ Script: procedure GroupSetOffsetXByHandle(grhandle: Integer; offsetx: Float) }
procedure GroupSetOffsetXByHandle(grhandle:Integer;offsetx:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007BDEA8_Void_Pointer_Single(Obj,offsetx);
end;

{ Script: procedure GroupSetOffsetyByHandle(grhandle: Integer; offsety: Float) }
procedure GroupSetOffsetyByHandle(grhandle:Integer;offsety:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007BDED0_Void_Pointer_Single(Obj,offsety);
end;

{ Script: procedure GroupSetAngleByHandle(grhandle: Integer; angle: Float) }
procedure GroupSetAngleByHandle(grhandle:Integer;angle:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007BDF18_Void_Pointer_Single(Obj,angle);
end;

{ Script:  function GroupGetAngleByHandle(grhandle: Integer): Float }
function GroupGetAngleByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField9C_Single(Obj)^.Value;
end;

{ Script: procedure GroupSetNearestPointByHandle(grhandle: Integer; nearestpoint: Boolean) }
procedure GroupSetNearestPointByHandle(grhandle:Integer;nearestpoint:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PField60_Boolean(Obj)^.Value:=nearestpoint;
end;

{ Script:  function GroupGetNearestPointByHandle(grhandle: Integer): Boolean }
function GroupGetNearestPointByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField60_Boolean(Obj)^.Value;
end;

{ Script:  function GroupGetDirectionXByHandle(grhandle: Integer): Float }
function GroupGetDirectionXByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField70_Single(Obj)^.Value;
end;

{ Script:  function GroupGetDirectionYByHandle(grhandle: Integer): Float }
function GroupGetDirectionYByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField74_Single(Obj)^.Value;
end;

{ Script:  function GroupGetDirectionZByHandle(grhandle: Integer): Float }
function GroupGetDirectionZByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField78_Single(Obj)^.Value;
end;

{ Script:  function GroupGetPermitWidthReflectionByHandle(grhandle: Integer): Boolean }
function GroupGetPermitWidthReflectionByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PFieldB8_Boolean(Obj)^.Value;
end;

{ Script:  function GroupGetPermitHeightReflectionByHandle(grhandle: Integer): Boolean }
function GroupGetPermitHeightReflectionByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PFieldB9_Boolean(Obj)^.Value;
end;

{ Script: procedure GroupSetPermitWidthReflectionByHandle(grhandle: Integer; permitwidthreflection: Boolean) }
procedure GroupSetPermitWidthReflectionByHandle(grhandle:Integer;permitwidthreflection:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PFieldB8_Boolean(Obj)^.Value:=permitwidthreflection;
end;

{ Script: procedure GroupSetPermitHeightReflectionByHandle(grhandle: Integer; permitheightreflection: Boolean) }
procedure GroupSetPermitHeightReflectionByHandle(grhandle:Integer;permitheightreflection:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PFieldB9_Boolean(Obj)^.Value:=permitheightreflection;
end;

{ Script:  function GroupGetFindPathByHandle(grhandle: Integer): Boolean }
function GroupGetFindPathByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PFieldA0_Boolean(Obj)^.Value else Result:=False;
end;

{ Script:  function GroupGetDirectPathByHandle(grhandle: Integer): Boolean }
function GroupGetDirectPathByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PFieldA1_Boolean(Obj)^.Value else Result:=False;
end;

{ Script:  function GroupGetDirectPathColPointCancel(grhandle: Integer): Boolean }
function GroupGetDirectPathColPointCancel(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PFieldA2_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure GroupSetDirectPathColPointCancel(grhandle: Integer; directpathcolpointcancel: Boolean) }
procedure GroupSetDirectPathColPointCancel(grhandle:Integer;directpathcolpointcancel:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PFieldA2_Boolean(Obj)^.Value:=directpathcolpointcancel;
end;

{ Script:  function GroupGetRadiusByHandle(grhandle: Integer): Float }
function GroupGetRadiusByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007BFC9C_Single_Pointer(Obj);
end;

{ Script:  function GroupGetPositionXByHandle(grhandle: Integer): Float }
function GroupGetPositionXByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField64_Single(Obj)^.Value else Result:=0.0;
end;

{ Script:  function GroupGetPositionYByHandle(grhandle: Integer): Float }
function GroupGetPositionYByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField68_Single(Obj)^.Value else Result:=0.0;
end;

{ Script:  function GroupGetPositionZByHandle(grhandle: Integer): Float }
function GroupGetPositionZByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField6C_Single(Obj)^.Value else Result:=0.0;
end;

{ Script: procedure GroupCalcCentralPositionByHandle(grhandle: Integer) }
procedure GroupCalcCentralPositionByHandle(grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007B39F0_Void_Pointer(Obj);
end;

{ Script: procedure GroupGameObjectsGridSetNeedDefragmantationByHandle(grhandle: Integer; needdefragmentation: Boolean) }
procedure GroupGameObjectsGridSetNeedDefragmantationByHandle(grhandle:Integer;needdefragmentation:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PField38_Boolean(PField14_Pointer(Obj)^.Value)^.Value:=needdefragmentation;
end;

{ Script:  function GroupGameObjectsGridGetNeedDefragmantationByHandle(grhandle: Integer): Boolean }
function GroupGameObjectsGridGetNeedDefragmantationByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField38_Boolean(PField14_Pointer(Obj)^.Value)^.Value;
end;

{ Script:  function GroupGetAbsoluteHeightByHandle(grhandle: Integer): Float }
function GroupGetAbsoluteHeightByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007BEAC4_Single_Pointer(Obj);
end;

{ Script:  function GroupGetAbsoluteWidthByHandle(grhandle: Integer): Float }
function GroupGetAbsoluteWidthByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007BEAEC_Single_Pointer(Obj);
end;

{ Script:  function GroupGetPickedByHandle(grhandle: Integer): Boolean }
function GroupGetPickedByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PFieldC9_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure GroupApplyExtByHandle(grhandle: Integer) }
procedure GroupApplyExtByHandle(grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007B7264_Void_Pointer(Obj);
end;

{ Script:  function GroupGameObjectsGridGetIsDefragmentationNeededByHandle(grhandle: Integer): Boolean }
function GroupGameObjectsGridGetIsDefragmentationNeededByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007C16DC_Boolean_Pointer(PField14_Pointer(Obj)^.Value) else Result:=False;
end;

{ Script: procedure GroupFastCalcCentralPositionByHandle(grhandle: Integer) }
procedure GroupFastCalcCentralPositionByHandle(grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007B3C28_Void_Pointer(Obj);
end;

{ Script:  function GetGroupIntValueByHandle(grhandle: Integer; const key: String): Integer }
function GetGroupIntValueByHandle(grhandle:Integer;const key:AnsiString):Integer;stdcall;
var Obj:PBorrowed00662068;
begin
 Obj:=PBorrowed00662068(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Obj<>nil then Result:=Obj^.At18.Invoke(key) else Result:=0;
end;

{ Script: procedure SetGroupIntValueByHandle(grhandle: Integer; const key: String; value: Integer) }
procedure SetGroupIntValueByHandle(grhandle:Integer;const key:AnsiString;value:Integer);stdcall;
var Obj:PBorrowed00662090;
begin
 Obj:=PBorrowed00662090(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Obj<>nil then Obj^.At18.Invoke(key,value);
end;

{ Script:  function GetGroupFloatValueByHandle(grhandle: Integer; const key: String): Float }
function GetGroupFloatValueByHandle(grhandle:Integer;const key:AnsiString):Single;stdcall;
var Obj:PBorrowed00662104;
begin
 Obj:=PBorrowed00662104(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Obj<>nil then Result:=Obj^.At18.Invoke(key) else Result:=0.0;
end;

{ Script: procedure SetGroupFloatValueByHandle(grhandle: Integer; const key: String; value: Float) }
procedure SetGroupFloatValueByHandle(grhandle:Integer;const key:AnsiString;value:Single);stdcall;
var Obj:PBorrowed00662138;
begin
 Obj:=PBorrowed00662138(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Obj<>nil then Obj^.At18.Invoke(key,value);
end;

{ Script:  function GetGroupCountNearestObjectsByHandle(grhandle: Integer): Integer }
function GetGroupCountNearestObjectsByHandle(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007BDF54_Integer_Pointer(Obj) else Result:=0;
end;

{ Script: procedure GroupClearNearestObjectsByHandle(grhandle: Integer) }
procedure GroupClearNearestObjectsByHandle(grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007BDF60_Void_Pointer(Obj);
end;

{ Script: procedure GroupGetNearestObjectsInAreaByHandle(grhandle: Integer; x: Float; y: Float; width: Float; height: Float) }
procedure GroupGetNearestObjectsInAreaByHandle(grhandle:Integer;x:Single;y:Single;width:Single;height:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007BDF6C_Void_Pointer_Single_Single_Single_Single(Obj,x,y,width,height);
end;

{ Script:  function GetAngleViaDirectionByHandle(grhandle: Integer): Float }
function GetAngleViaDirectionByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B45D0_Single_Pointer(Obj) else Result:=0.0;
end;

{ Script: procedure GroupGameObjectsGridDefragmantationByHandle(grhandle: Integer) }
procedure GroupGameObjectsGridDefragmantationByHandle(grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007C1998_Void_Pointer(PField14_Pointer(Obj)^.Value);
end;

{ Script:  function GroupGameObjectsGridGetIsDefragmentationNeededHByHandle(grhandle: Integer): Boolean }
function GroupGameObjectsGridGetIsDefragmentationNeededHByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007C17B4_Boolean_Pointer(PField14_Pointer(Obj)^.Value) else Result:=False;
end;

{ Script: procedure GroupGameObjectsGridDefragmantationHByHandle(grhandle: Integer) }
procedure GroupGameObjectsGridDefragmantationHByHandle(grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007C1BD8_Void_Pointer(PField14_Pointer(Obj)^.Value);
end;

{ Script: procedure SetGroupMakeCollectingPointsByHandle(grhandle: integer; makecollectingpoints: boolean) }
procedure SetGroupMakeCollectingPointsByHandle(grhandle:Integer;makecollectingpoints:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PFieldBA_Boolean(Obj)^.Value:=makecollectingpoints;
end;

{ Script:  function GetGroupMakeCollectingPointsByHandle(grhandle: Integer): Boolean }
function GetGroupMakeCollectingPointsByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PFieldBA_Boolean(Obj)^.Value;
end;

{ Script: procedure SetGroupCollectingPointsMinAngleByHandle(grhandle: integer; aminangle: Float) }
procedure SetGroupCollectingPointsMinAngleByHandle(grhandle:Integer;aminangle:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PFieldC4_Single(Obj)^.Value:=aminangle;
end;

{ Script:  function GetGroupCollectingPointsMinAngleByHandle(grhandle: Integer): Float }
function GetGroupCollectingPointsMinAngleByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PFieldC4_Single(Obj)^.Value;
end;

{ Script: procedure SetGroupSmoothPointsStartByHandle(grhandle: integer; smoothpointsstart: boolean) }
procedure SetGroupSmoothPointsStartByHandle(grhandle:Integer;smoothpointsstart:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PFieldBB_Boolean(Obj)^.Value:=smoothpointsstart;
end;

{ Script:  function GetGroupSmoothPointsStartByHandle(grhandle: Integer): Boolean }
function GetGroupSmoothPointsStartByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PFieldBB_Boolean(Obj)^.Value;
end;

{ Script: procedure SetGroupSmoothPointsEndByHandle(grhandle: integer; smoothpointsend: boolean) }
procedure SetGroupSmoothPointsEndByHandle(grhandle:Integer;smoothpointsend:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PFieldBC_Boolean(Obj)^.Value:=smoothpointsend;
end;

{ Script:  function GetGroupSmoothPointsEndByHandle(grhandle: Integer): Boolean }
function GetGroupSmoothPointsEndByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PFieldBC_Boolean(Obj)^.Value;
end;

{ Script: procedure SetGroupUseArrowAngleByHandle(grhandle: integer; usearrowangle: boolean) }
procedure SetGroupUseArrowAngleByHandle(grhandle:Integer;usearrowangle:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PFieldBD_Boolean(Obj)^.Value:=usearrowangle;
end;

{ Script:  function GetGroupUseArrowAngleByHandle(grhandle: Integer): Boolean }
function GetGroupUseArrowAngleByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PFieldBD_Boolean(Obj)^.Value;
end;

{ Script: procedure SetGroupStretchFactorByHandle(grhandle: integer; stretchfactor: Float) }
procedure SetGroupStretchFactorByHandle(grhandle:Integer;stretchfactor:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PFieldC0_Single(Obj)^.Value:=stretchfactor;
end;

{ Script:  function GetGroupStretchFactorByHandle(grhandle: Integer): Float }
function GetGroupStretchFactorByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PFieldC0_Single(Obj)^.Value;
end;

{ Script: procedure SetGroupCollisionPriorityByHandle(grhandle: integer; collisionpriority: Integer) }
procedure SetGroupCollisionPriorityByHandle(grhandle:Integer;collisionpriority:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PField14_Integer(PField10C_Pointer(Obj)^.Value)^.Value:=collisionpriority;
end;

{ Script:  function GetGroupCollisionPriorityByHandle(grhandle: Integer): Integer }
function GetGroupCollisionPriorityByHandle(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField14_Integer(PField10C_Pointer(Obj)^.Value)^.Value;
end;

{ Script:  function GetGroupSTArrowAngleByHandle(grhandle: Integer): Float }
function GetGroupSTArrowAngleByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PFieldD4_Single(Obj)^.Value else Result:=0.0;
end;

{ Script: procedure SetGroupSTArrowAngleByHandle(grhandle: Integer; angle: Float) }
procedure SetGroupSTArrowAngleByHandle(grhandle:Integer;angle:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007BFD1C_Void_Pointer_Single(Obj,angle);
end;

{ Script: procedure SetGroupPriorityByHandle(priority: Integer; grhandle: Integer) }
procedure SetGroupPriorityByHandle(priority:Integer;grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PField1C_Integer(Obj)^.Value:=priority;
end;

{ Script:  function GetGroupPriorityByHandle(grhandle: Integer): Integer }
function GetGroupPriorityByHandle(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField1C_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure SetGroupCircularByHandle(grhandle: integer; circular: Boolean) }
procedure SetGroupCircularByHandle(grhandle:Integer;circular:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PFieldA3_Boolean(Obj)^.Value:=circular;
end;

{ Script:  function GetGroupCircularByHandle(grhandle: integer): Boolean }
function GetGroupCircularByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PFieldA3_Boolean(Obj)^.Value else Result:=False;
end;

{ Script:  function GetGroupCircularBuildedByHandle(grhandle: integer): Boolean }
function GetGroupCircularBuildedByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PFieldA4_Boolean(Obj)^.Value else Result:=False;
end;

{ Script:  function GetGroupBaseReflectedByHandle(grhandle: integer): Boolean }
function GetGroupBaseReflectedByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PFieldA5_Boolean(Obj)^.Value else Result:=False;
end;

{ Script:  function GetGroupFinalReflectedByHandle(grhandle: integer): Boolean }
function GetGroupFinalReflectedByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PFieldA6_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetGroupTagByHandle(grhandle: Integer; tag: Integer) }
procedure SetGroupTagByHandle(grhandle:Integer;tag:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PFieldD8_Integer(Obj)^.Value:=tag;
end;

{ Script:  function GetGroupBoolValueByHandle(grhandle: Integer; const key: String): Boolean }
function GetGroupBoolValueByHandle(grhandle:Integer;const key:AnsiString):Boolean;stdcall;
var Obj:PBorrowed00662AB4;
begin
 Obj:=PBorrowed00662AB4(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Obj<>nil then Result:=Obj^.At18.Invoke(key) else Result:=False;
end;

{ Script: procedure SetGroupBoolValueByHandle(grhandle: Integer; const key: String; value: Boolean) }
procedure SetGroupBoolValueByHandle(grhandle:Integer;const key:AnsiString;value:Boolean);stdcall;
var Obj:PBorrowed00662ADC;
begin
 Obj:=PBorrowed00662ADC(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Obj<>nil then Obj^.At18.Invoke(key,value);
end;

{ Script: procedure SetGroupValueIndByHandle(grhandle: Integer; index: Integer; const value: String) }
procedure SetGroupValueIndByHandle(grhandle:Integer;index:Integer;const value:AnsiString);stdcall;
var Obj:PBorrowed00662B04;
begin
 Obj:=PBorrowed00662B04(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Obj<>nil then Obj^.At18.Invoke(index,value);
end;

{ Script:  function GetGroupIntValueIndByHandle(grhandle: Integer; index: Integer): Integer }
function GetGroupIntValueIndByHandle(grhandle:Integer;index:Integer):Integer;stdcall;
var Obj:PBorrowed00662B58;
begin
 Obj:=PBorrowed00662B58(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Obj<>nil then Result:=Obj^.At18.Invoke(index) else Result:=0;
end;

{ Script: procedure SetGroupIntValueIndByHandle(grhandle: Integer; index: Integer; value: Integer) }
procedure SetGroupIntValueIndByHandle(grhandle:Integer;index:Integer;value:Integer);stdcall;
var Obj:PBorrowed00662B80;
begin
 Obj:=PBorrowed00662B80(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Obj<>nil then Obj^.At18.Invoke(index,value);
end;

{ Script:  function GetGroupFloatValueIndByHandle(grhandle: Integer; index: Integer): Float }
function GetGroupFloatValueIndByHandle(grhandle:Integer;index:Integer):Single;stdcall;
var Obj:PBorrowed00662BA8;
begin
 Obj:=PBorrowed00662BA8(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Obj<>nil then Result:=Obj^.At18.Invoke(index);
end;

{ Script: procedure SetGroupFloatValueIndByHandle(grhandle: Integer; index: Integer; value: Float) }
procedure SetGroupFloatValueIndByHandle(grhandle:Integer;index:Integer;value:Single);stdcall;
var Obj:PBorrowed00662BD4;
begin
 Obj:=PBorrowed00662BD4(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Obj<>nil then Obj^.At18.Invoke(index,value);
end;

{ Script: procedure SetGroupBoolValueIndByHandle(grhandle: Integer; index: Integer; value: Boolean) }
procedure SetGroupBoolValueIndByHandle(grhandle:Integer;index:Integer;value:Boolean);stdcall;
var Obj:PBorrowed00662C28;
begin
 Obj:=PBorrowed00662C28(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Obj<>nil then Obj^.At18.Invoke(index,value);
end;

{ Script: procedure SetGroupKeyNameIndByHandle(grhandle: Integer; index: Integer; const name: String) }
procedure SetGroupKeyNameIndByHandle(grhandle:Integer;index:Integer;const name:AnsiString);stdcall;
var Obj:PBorrowed00662C7C;
begin
 Obj:=PBorrowed00662C7C(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Obj<>nil then Obj^.At18.Invoke(index,name);
end;

{ Script:  function GetGroupVarsCountByHandle(grhandle: Integer): Integer }
function GetGroupVarsCountByHandle(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N008644AC_Integer_Pointer(PField18_Pointer(Obj)^.Value) else Result:=0;
end;

{ Script: procedure SetGroupVarsCountByHandle(grhandle: Integer; count: Integer) }
procedure SetGroupVarsCountByHandle(grhandle:Integer;count:Integer);stdcall;
var Obj:PBorrowed00662E24;
begin
 Obj:=PBorrowed00662E24(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Obj<>nil then Obj^.At18.Invoke(count);
end;

{ Script:  function GetGroupNameByHandle(grhandle: Integer): String }
function GetGroupNameByHandle(grhandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PFieldC_AnsiString(Obj)^.Value else Result:='';
end;

{ Script:  function GetGroupStringTagByHandle(grhandle: Integer): String }
function GetGroupStringTagByHandle(grhandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PFieldE0_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure SetGroupStringTagByHandle(grhandle: Integer; const tag: String) }
procedure SetGroupStringTagByHandle(grhandle:Integer;const tag:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PFieldE0_AnsiString(Obj)^.Value:=tag;
end;

{ Script: procedure SetMinMaxGridCols(grhandle: Integer; mincol: Integer; maxcol: Integer) }
procedure SetMinMaxGridCols(grhandle:Integer;mincol:Integer;maxcol:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then begin PField30_Integer(PField14_Pointer(Obj)^.Value)^.Value:=mincol;PField34_Integer(PField14_Pointer(Obj)^.Value)^.Value:=maxcol; end;
end;

{ Script: procedure SetGroupNameByHandle(grhandle: Integer; const name: String) }
procedure SetGroupNameByHandle(grhandle:Integer;const name:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PFieldC_AnsiString(Obj)^.Value:=name;
end;

{ Script:  function GetGroupIndexByHandle(grhandle: Integer): Integer }
function GetGroupIndexByHandle(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N00425A7C_Integer_Pointer(Obj) else Result:=0;
end;

{ Script:  function GroupGetAngleViaCentralDirectionByHandle(grhandle: Integer): Float }
function GroupGetAngleViaCentralDirectionByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B48C8_Single_Pointer(Obj) else Result:=0.0;
end;

{ Script: procedure GroupCalcEnemyGroupDataByHandle(grhandle: Integer; maxdist: Float) }
procedure GroupCalcEnemyGroupDataByHandle(grhandle:Integer;maxdist:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007B2100_Void_Pointer_Single(Obj,maxdist);
end;

{ Script:  function GetGroupCountOfEnemyGroupByHandle(grhandle: Integer): Integer }
function GetGroupCountOfEnemyGroupByHandle(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B2288_Integer_Pointer(Obj) else Result:=0;
end;

{ Script:  function GetGroupEnemyGroupDataHandleByHandle(grhandle: Integer; index: Integer): Integer }
function GetGroupEnemyGroupDataHandleByHandle(grhandle:Integer;index:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B03C0_Integer_Pointer(N007B229C_Pointer_Pointer_Integer(Obj,index)) else Result:=0;
end;

{ Script:  function GetGroupEnemyGroupDataDistByHandle(grhandle: Integer; index: Integer): Float }
function GetGroupEnemyGroupDataDistByHandle(grhandle:Integer;index:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B22C4_Single_Pointer_Integer(Obj,index) else Result:=0.0;
end;

{ Script: procedure GroupCalcFriendGroupDataByHandle(grhandle: Integer; maxdist: Float) }
procedure GroupCalcFriendGroupDataByHandle(grhandle:Integer;maxdist:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007B24BC_Void_Pointer_Single(Obj,maxdist);
end;

{ Script:  function GetGroupCountOfFriendGroupByHandle(grhandle: Integer): Integer }
function GetGroupCountOfFriendGroupByHandle(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B2568_Integer_Pointer(Obj) else Result:=0;
end;

{ Script:  function GetGroupFriendGroupDataHandleByHandle(grhandle: Integer; index: Integer): Integer }
function GetGroupFriendGroupDataHandleByHandle(grhandle:Integer;index:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B03C0_Integer_Pointer(N007B257C_Pointer_Pointer_Integer(Obj,index)) else Result:=0;
end;

{ Script:  function GetGroupFriendGroupDataDistByHandle(grhandle: Integer; index: Integer): Float }
function GetGroupFriendGroupDataDistByHandle(grhandle:Integer;index:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B25AC_Single_Pointer_Integer(Obj,index) else Result:=0.0;
end;

{ Script: procedure SetGroupVisibleByHandle(grhandle: Integer; visible: Boolean) }
procedure SetGroupVisibleByHandle(grhandle:Integer;visible:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007BFF48_Void_Pointer_Boolean(Obj,visible);
end;

{ Script:  function GetGroupVisibleByHandle(grhandle: Integer): Boolean }
function GetGroupVisibleByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField194_Boolean(Obj)^.Value else Result:=False;
end;

{ Script:  function GetGroupMinDistIndexToEnemyGroupByHandle(grhandle: Integer): Integer }
function GetGroupMinDistIndexToEnemyGroupByHandle(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField120_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function GetGroupMinDistToEnemyGroupByHandle(grhandle: Integer): Float }
function GetGroupMinDistToEnemyGroupByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B263C_Single_Pointer(Obj) else Result:=0.0;
end;

{ Script:  function GetGroupMinDistHandleToEnemyGroupByHandle(grhandle: Integer): Integer }
function GetGroupMinDistHandleToEnemyGroupByHandle(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B03C0_Integer_Pointer(N007B26A4_Pointer_Pointer(Obj)) else Result:=0;
end;

{ Script:  function GetGroupMinDistIndexToFriendGroupByHandle(grhandle: Integer): Integer }
function GetGroupMinDistIndexToFriendGroupByHandle(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField124_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function GetGroupMinDistToFriendGroupByHandle(grhandle: Integer): Float }
function GetGroupMinDistToFriendGroupByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B2670_Single_Pointer(Obj) else Result:=0.0;
end;

{ Script:  function GetGroupMinDistHandleToFriendGroupByHandle(grhandle: Integer): Integer }
function GetGroupMinDistHandleToFriendGroupByHandle(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B03C0_Integer_Pointer(N007B26CC_Pointer_Pointer(Obj)) else Result:=0;
end;

{ Script:  function GetGroupGridChangedByHandle(grhandle: Integer): Boolean }
function GetGroupGridChangedByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007C256C_Boolean_Pointer(PField14_Pointer(Obj)^.Value) else Result:=False;
end;

{ Script:  function GetGroupFriendCountInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer }
function GetGroupFriendCountInQuarterByHandle(grhandle:Integer;dist:Single;rq:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B26F4_Integer_Pointer_Byte_Single(Obj,Byte(rq),dist) else Result:=0;
end;

{ Script:  function GetGroupEnemyCountInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer }
function GetGroupEnemyCountInQuarterByHandle(grhandle:Integer;dist:Single;rq:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B274C_Integer_Pointer_Byte_Single(Obj,Byte(rq),dist) else Result:=0;
end;

{ Script:  function GetGroupExistFriendInDistByHandle(grhandle: Integer; dist: Float): Boolean }
function GetGroupExistFriendInDistByHandle(grhandle:Integer;dist:Single):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B297C_Boolean_Pointer_Single(Obj,dist) else Result:=False;
end;

{ Script:  function GetGroupExistEnemyInDistByHandle(grhandle: Integer; dist: Float): Boolean }
function GetGroupExistEnemyInDistByHandle(grhandle:Integer;dist:Single):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B29C0_Boolean_Pointer_Single(Obj,dist) else Result:=False;
end;

{ Script:  function GetGroupExistFriendInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Boolean }
function GetGroupExistFriendInQuarterByHandle(grhandle:Integer;dist:Single;rq:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B2A04_Boolean_Pointer_Byte_Single(Obj,Byte(rq),dist) else Result:=False;
end;

{ Script:  function GetGroupExistEnemyInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Boolean }
function GetGroupExistEnemyInQuarterByHandle(grhandle:Integer;dist:Single;rq:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B2A5C_Boolean_Pointer_Byte_Single(Obj,Byte(rq),dist) else Result:=False;
end;

{ Script:  function GetGroupMaxHoleHorizontal(grhandle: Integer): Integer }
function GetGroupMaxHoleHorizontal(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007C2DBC_Integer_Pointer(PField14_Pointer(Obj)^.Value) else Result:=0;
end;

{ Script:  function GetGroupMaxHoleVertical(grhandle: Integer): Integer }
function GetGroupMaxHoleVertical(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007C2EBC_Integer_Pointer(PField14_Pointer(Obj)^.Value) else Result:=0;
end;

{ Script:  function GetGroupMaxUnbalanceHorizontal(grhandle: Integer): Integer }
function GetGroupMaxUnbalanceHorizontal(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007C2FBC_Integer_Pointer(PField14_Pointer(Obj)^.Value) else Result:=0;
end;

{ Script:  function GetGroupMaxUnbalanceVertical(grhandle: Integer): Integer }
function GetGroupMaxUnbalanceVertical(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007C2FE0_Integer_Pointer(PField14_Pointer(Obj)^.Value) else Result:=0;
end;

{ Script:  function GetGroupAdditingModeByHandle(grhandle: Integer): Boolean }
function GetGroupAdditingModeByHandle(grhandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField144_Boolean(Obj)^.Value;
end;

{ Script: procedure SetGroupAdditingModeByHandle(grhandle: Integer; additingmode: Boolean) }
procedure SetGroupAdditingModeByHandle(grhandle:Integer;additingmode:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PField144_Boolean(Obj)^.Value:=additingmode;
end;

{ Script: procedure SetGroupCCDirToPosByHandle(grhandle: Integer; ccdirtopos: Boolean) }
procedure SetGroupCCDirToPosByHandle(grhandle:Integer;ccdirtopos:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PField145_Boolean(Obj)^.Value:=ccdirtopos;
end;

{ Script:  function GetGroupMovementGameObjectsCountByHandle(grhandle: Integer): Integer }
function GetGroupMovementGameObjectsCountByHandle(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField148_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure SetGroupTagControlByHandle(grhandle: Integer; tagcontrol: Integer) }
procedure SetGroupTagControlByHandle(grhandle:Integer;tagcontrol:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PField3C_Integer(Obj)^.Value:=tagcontrol;
end;

{ Script:  function GetGroupTagControlByHandle(grhandle: Integer): Integer }
function GetGroupTagControlByHandle(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField3C_Integer(Obj)^.Value;
end;

{ Script: procedure SetGroupCancelCollectingByHandle(grhandle: Integer) }
procedure SetGroupCancelCollectingByHandle(grhandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then N007B04D4_Void_Pointer(Obj);
end;

{ Script: procedure SetGroupOnStateCollectingPointReachedByHandle(grhandle: Integer; const state: String) }
procedure SetGroupOnStateCollectingPointReachedByHandle(grhandle:Integer;const state:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PField158_AnsiString(Obj)^.Value:=state;
end;

{ Script:  function GetGroupFlagmanHandleByHandle(grhandle: Integer): Integer }
function GetGroupFlagmanHandleByHandle(grhandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField164_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function GetGroupsListCount: Integer }
function GetGroupsListCount():Integer;stdcall;
begin

 Result:=PFieldC_Integer(PField60_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
end;

{ Script:  function GetGroupIntersectionKoefByHandle(grhandle: Integer): Float }
function GetGroupIntersectionKoefByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=PField168_Single(Obj)^.Value else Result:=0.0;
end;

{ Script: procedure SetGroupIntersectionKoefByHandle(grhandle: Integer; akoef: Float) }
procedure SetGroupIntersectionKoefByHandle(grhandle:Integer;akoef:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PField168_Single(Obj)^.Value:=akoef;
end;

{ Script: procedure SetGroupExtPointsBuild(grhandle: Integer; avalue: Boolean) }
procedure SetGroupExtPointsBuild(grhandle:Integer;avalue:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PField16C_Boolean(Obj)^.Value:=avalue;
end;

{ Script: procedure SetGroupExtPointsMinDist(grhandle: Integer; avalue: Float) }
procedure SetGroupExtPointsMinDist(grhandle:Integer;avalue:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PField170_Single(Obj)^.Value:=avalue;
end;

{ Script: procedure SetGroupExtPointsMaxDist(grhandle: Integer; avalue: Float) }
procedure SetGroupExtPointsMaxDist(grhandle:Integer;avalue:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PField174_Single(Obj)^.Value:=avalue;
end;

{ Script: procedure SetGroupExtPointsAngle(grhandle: Integer; avalue: Float) }
procedure SetGroupExtPointsAngle(grhandle:Integer;avalue:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then PField178_Single(Obj)^.Value:=avalue;
end;

end.
