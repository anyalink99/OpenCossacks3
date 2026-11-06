unit ScriptObjects01;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptViews,NativeABI;
procedure SetGameObjectOnStateStartFrameReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
function GetGameObjectMyOnStateStartFrameReached():AnsiString;stdcall;
procedure SetGameObjectMyOnStateStartFrameReached(const state:AnsiString);stdcall;
function GetGameObjectOnStatePointChangedByHandle(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectOnStatePointChangedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
function GetGameObjectMyOnStatePointChanged():AnsiString;stdcall;
procedure SetGameObjectMyOnStatePointChanged(const state:AnsiString);stdcall;
function GetGameObjectOnStateEndPointReachedByHandle(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectOnStateEndPointReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
function GetGameObjectMyOnStateEndPointReached():AnsiString;stdcall;
procedure SetGameObjectMyOnStateEndPointReached(const state:AnsiString);stdcall;
function GetGameObjectOnStateStartPointReachedByHandle(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectOnStateStartPointReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
function GetGameObjectMyOnStateStartPointReached():AnsiString;stdcall;
procedure SetGameObjectMyOnStateStartPointReached(const state:AnsiString);stdcall;
procedure SetGameObjectMyFly(fly:Boolean);stdcall;
procedure SetGameObjectFlyByHandle(gohandle:Integer;fly:Boolean);stdcall;
function GetGameObjectMyInterval():Integer;stdcall;
procedure SetGameObjectMyInterval(interval:Integer);stdcall;
procedure SetGameObjectAnimationCyclesModeByHandle(gohandle:Integer;const animationcyclesmode:AnsiString);stdcall;
function GetGameObjectOnStateEndCyclesReachedByHandle(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectOnStateEndCyclesReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
function GetGameObjectMyOnStateEndCyclesReached():AnsiString;stdcall;
procedure SetGameObjectMyOnStateEndCyclesReached(const state:AnsiString);stdcall;
function GetGameObjectOnStateStartCyclesReachedByHandle(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectOnStateStartCyclesReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
function GetGameObjectMyOnStateStartCyclesReached():AnsiString;stdcall;
procedure SetGameObjectMyOnStateStartCyclesReached(const state:AnsiString);stdcall;
function GetGameObjectOnStateDistanceToPointByHandle(gohandle:Integer):AnsiString;stdcall;
function GetGameObjectMyOnStateDistanceToPoint():AnsiString;stdcall;
procedure SetGameObjectMyOnStateDirectionReached(const state:AnsiString);stdcall;
function GetGameObjectMyOnStateDirectionReached():AnsiString;stdcall;
function GetGameObjectOnStateDirectionReachedByHandle(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectOnStateDirectionReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
procedure SetGameObjectMyOnStateArrowTargetReached(const state:AnsiString);stdcall;
procedure SetGameObjectOnStateArrowTargetReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
function GetGameObjectOnStateArrowTargetReachedByHandle(gohandle:Integer):AnsiString;stdcall;
function GetGameObjectMyOnStateArrowTargetReached():AnsiString;stdcall;
procedure SetGameObjectMyArrowTargetEpsilonDistance(distance:Single);stdcall;
function GetGameObjectMyArrowTargetEpsilonDistance():Single;stdcall;
procedure SetGameObjectArrowTargetEpsilonDistanceByHandle(gohandle:Integer;distance:Single);stdcall;
procedure GameObjectClearVariablesByHandle(gohandle:Integer);stdcall;
procedure GameObjectCancelDelayExecuteStateByHandle(gohandle:Integer);stdcall;
procedure GameObjectMyCancelDelayExecuteState();stdcall;
procedure SetGameObjectValueByHandle(gohandle:Integer;const key:AnsiString;const value:AnsiString);stdcall;
function GetGameObjectPlayableObjectByHandle(gohandle:Integer):Boolean;stdcall;
procedure SetGameObjectPlayableObjectByHandle(gohandle:Integer;playableobject:Boolean);stdcall;
function GetGameObjectMyPlayableObject():Boolean;stdcall;
procedure SetGameObjectMyPlayableObject(playableobject:Boolean);stdcall;
procedure SetGameObjectMyOnStateObservationTargetReached(const state:AnsiString);stdcall;
function GetGameObjectMyOnStateObservationTargetReached():AnsiString;stdcall;
procedure SetGameObjectOnStateObservationTargetReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
function GetGameObjectOnStateObservationTargetReachedByHandle(gohandle:Integer):AnsiString;stdcall;
function GetGameObjectMyGroupName():AnsiString;stdcall;
function GetGameObjectGroupNameByHandle(gohandle:Integer):AnsiString;stdcall;
function GetGameObjectPickedByHandle(gohandle:Integer):Boolean;stdcall;
function GetGameObjectMyPicked():Boolean;stdcall;
procedure GameObjectPFXClearByHandle(gohandle:Integer);stdcall;
procedure MyGameObjectPFXClear();stdcall;
function GetGameObjectMyFBAnimationCycleName():AnsiString;stdcall;
function GetGameObjectFBAnimationCycleNameByHandle(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectMyLODActorName(const lodactorname:AnsiString);stdcall;
procedure SetGameObjectLODActorNameByHandle(gohandle:Integer;const lodactorname:AnsiString);stdcall;
function GetGameObjectMyCountChild():Integer;stdcall;
function GetGameObjectCountChildByHandle(gohandle:Integer):Integer;stdcall;
function GetGameObjectMyTrackPointCount():Integer;stdcall;
function GetGameObjectTrackPointCountByHandle(gohandle:Integer):Integer;stdcall;
function GetGameObjectMyRelativeAngleByHandle(gohandle:Integer):Single;stdcall;
procedure SetGameObjectIntValueByHandle(gohandle:Integer;const key:AnsiString;value:Integer);stdcall;
function GetGameObjectIntValueByHandle(gohandle:Integer;const key:AnsiString):Integer;stdcall;
procedure SetGameObjectFloatValueByHandle(gohandle:Integer;const key:AnsiString;value:Single);stdcall;
function GetGameObjectGrHandleByHandle(gohandle:Integer):Integer;stdcall;
procedure SetGameObjectMyArrowSpeedFactor(speedfactor:Single);stdcall;
procedure SetGameObjectArrowSpeedFactorByHandle(gohandle:Integer;speedfactor:Single);stdcall;
function GetGameObjectMyOnStateFBEndCyclesReached():AnsiString;stdcall;
procedure SetGameObjectMyOnStateFBEndCyclesReached(const state:AnsiString);stdcall;
procedure SetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
function GetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle:Integer):AnsiString;stdcall;
function GetGameObjectMyCountCollidedObjects():Integer;stdcall;
function GetGameObjectCountCollidedObjectsByHandle(gohandle:Integer):Integer;stdcall;
function GetGameObjectMyCollidedGOHandle(index:Integer):Integer;stdcall;
function GetGameObjectSTArrowAngleByHandle(gohandle:Integer):Single;stdcall;
procedure SetGameObjectSTArrowAngleByHandle(gohandle:Integer;angle:Single);stdcall;
function GetGameObjectSTArrowAngleLastByteByHandle(gohandle:Integer):Byte;stdcall;
procedure SetGameObjectSTArrowAngleLastByteByHandle(gohandle:Integer;b:Byte);stdcall;
function GetGameObjectMyOnStateCollectingPointReached():AnsiString;stdcall;
procedure SetGameObjectMyOnStateCollectingPointReached(const state:AnsiString);stdcall;
function GetGameObjectOnStateCollectingPointReachedByHandle(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectOnStateCollectingPointReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
function GetGameObjectFromGroupDirectionXByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectFromGroupDirectionYByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectFromGroupDirectionZByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectBoolValueByHandle(gohandle:Integer;const key:AnsiString):Boolean;stdcall;
procedure SetGameObjectBoolValueByHandle(gohandle:Integer;const key:AnsiString;value:Boolean);stdcall;
procedure SetGameObjectValueIndByHandle(gohandle:Integer;index:Integer;const value:AnsiString);stdcall;
function GetGameObjectValueIndByHandle(gohandle:Integer;index:Integer):AnsiString;stdcall;
function GetGameObjectIntValueIndByHandle(gohandle:Integer;index:Integer):Integer;stdcall;
procedure SetGameObjectIntValueIndByHandle(gohandle:Integer;index:Integer;value:Integer);stdcall;
function GetGameObjectFloatValueIndByHandle(gohandle:Integer;index:Integer):Single;stdcall;
procedure SetGameObjectFloatValueIndByHandle(gohandle:Integer;index:Integer;value:Single);stdcall;
function GetGameObjectBoolValueIndByHandle(gohandle:Integer;index:Integer):Boolean;stdcall;
procedure SetGameObjectBoolValueIndByHandle(gohandle:Integer;index:Integer;value:Boolean);stdcall;
function GetGameObjectKeyNameIndByHandle(gohandle:Integer;index:Integer):AnsiString;stdcall;
procedure SetGameObjectKeyNameIndByHandle(gohandle:Integer;index:Integer;const name:AnsiString);stdcall;
function GetGameObjectMyBoolValue(const key:AnsiString):Boolean;stdcall;
procedure SetGameObjectMyBoolValue(const key:AnsiString;value:Boolean);stdcall;
procedure SetGameObjectMyValueInd(index:Integer;const value:AnsiString);stdcall;
function GetGameObjectMyValueInd(index:Integer):AnsiString;stdcall;
function GetGameObjectMyIntValueInd(index:Integer):Integer;stdcall;
procedure SetGameObjectMyIntValueInd(index:Integer;value:Integer);stdcall;
function GetGameObjectMyFloatValueInd(index:Integer):Single;stdcall;
procedure SetGameObjectMyFloatValueInd(index:Integer;value:Single);stdcall;
function GetGameObjectMyBoolValueInd(index:Integer):Boolean;stdcall;
procedure SetGameObjectMyBoolValueInd(index:Integer;value:Boolean);stdcall;
function GetGameObjectMyKeyNameInd(index:Integer):AnsiString;stdcall;
procedure SetGameObjectMyKeyNameInd(index:Integer;const name:AnsiString);stdcall;
function GetGameObjectMyCollidedStateName():AnsiString;stdcall;
procedure SetGameObjectMyCollidedStateName(const statename:AnsiString);stdcall;
function GetGameObjectCollidedStateNameByHandle(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectCollidedStateNameByHandle(gohandle:Integer;const statename:AnsiString);stdcall;
function GetGameObjectMyUncollidedStateName():AnsiString;stdcall;
procedure SetGameObjectMyUncollidedStateName(const statename:AnsiString);stdcall;
function GetGameObjectUncollidedStateNameByHandle(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectUncollidedStateNameByHandle(gohandle:Integer;const statename:AnsiString);stdcall;
procedure SetGameObjectMyCollisionExecAsFunc(val:Boolean);stdcall;
procedure SetGameObjectCollisionExecAsFuncByHandle(hnd:Integer;val:Boolean);stdcall;
function GetGameObjectVarsCountByHandle(gohandle:Integer):Integer;stdcall;
function GetGameObjectMyVarsCount():Integer;stdcall;
procedure SetGameObjectVarsCountByHandle(gohandle:Integer;count:Integer);stdcall;
procedure SetGameObjectMyVarsCount(count:Integer);stdcall;
function GetGameObjectPlayerHandleByHandle(gohandle:Integer):Integer;stdcall;
function GetGameObjectMyStateCollisionObject():Integer;stdcall;
function GetGameObjectStateCollisionObjectByHandle(gohandle:Integer):Integer;stdcall;
function GetGameObjectMyCollisionRadius():Single;stdcall;
function GetGameObjectCollisionRadiusByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectVisibleByHandle(gohandle:Integer):Boolean;stdcall;
procedure SetGameObjectVisibleByHandle(gohandle:Integer;visible:Boolean);stdcall;
procedure SetGameObjectMyVisible(visible:Boolean);stdcall;
function GetGameObjectMyVisible():Boolean;stdcall;
function GetGameObjectMyCollisionDetection():Boolean;stdcall;
procedure SetGameObjectMyCollisionDetection(collisiondetection:Boolean);stdcall;
function GetGameObjectCollisionDetectionByHandle(gohandle:Integer):Boolean;stdcall;
procedure SetGameObjectCollisionDetectionByHandle(gohandle:Integer;collisiondetection:Boolean);stdcall;
function GetGameObjectMyIsObservationRotatingEnd():Boolean;stdcall;
function GetGameObjectIsObservationRotatingEndByHandle(gohandle:Integer):Boolean;stdcall;
function GetGameObjectMyIsEndPointIndex():Boolean;stdcall;
function GetGameObjectIsEndPointIndexByHandle(gohandle:Integer):Boolean;stdcall;
function GetGameObjectStateMachineEnabledByHandle(gohandle:Integer):Boolean;stdcall;
procedure SetGameObjectCollisionRadiusByHandle(gohandle:Integer;r:Single);stdcall;
procedure SetGameObjectMyAutoOffset(autooffset:Boolean);stdcall;
procedure SetGameObjectAutoOffsetByHandle(gohandle:Integer;autooffset:Boolean);stdcall;
function GetGameObjectMyTrackPointAutoChangeDirection():Boolean;stdcall;
function SetGameObjectMyArrowAutoChangeDir(arrowautochangedir:Boolean):Boolean;stdcall;
function GetGameObjectMyIsGreenPointIndex():Boolean;stdcall;
function GetGameObjectIsGreenPointIndexByHandle(gohandle:Integer):Boolean;stdcall;
function GetGameObjectMyIsStartPointIndex():Boolean;stdcall;
function GetGameObjectIsStartPointIndexByHandle(gohandle:Integer):Boolean;stdcall;
function GetGameObjectMyEnemyInCollisionList():Boolean;stdcall;
function GetGameObjectEnemyInCollisionListByHandle(gohandle:Integer):Boolean;stdcall;
function GetGameObjectMyPositionInWater():Boolean;stdcall;
implementation
{ Script: procedure SetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer; const state: String) }
procedure SetGameObjectOnStateStartFrameReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007D05D8_Void_Pointer_AnsiString(Obj,state);
end;

{ Script:  function GetGameObjectMyOnStateStartFrameReached(): String }
function GetGameObjectMyOnStateStartFrameReached():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField130_AnsiString(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value else Result:='';
end;

{ Script: procedure SetGameObjectMyOnStateStartFrameReached(const state: String) }
procedure SetGameObjectMyOnStateStartFrameReached(const state:AnsiString);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N007D05D8_Void_Pointer_AnsiString(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),state);
end;

{ Script:  function GetGameObjectOnStatePointChangedByHandle(gohandle: Integer): String }
function GetGameObjectOnStatePointChangedByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField58_AnsiString(PFieldCC_AnsiString(Obj)^.Value)^.Value else Result:='';
end;

{ Script: procedure SetGameObjectOnStatePointChangedByHandle(gohandle: Integer; const state: String) }
procedure SetGameObjectOnStatePointChangedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField58_AnsiString(PFieldCC_Pointer(Obj)^.Value)^.Value:=state;
end;

{ Script:  function GetGameObjectMyOnStatePointChanged(): String }
function GetGameObjectMyOnStatePointChanged():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField58_AnsiString(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:='';
end;

{ Script: procedure SetGameObjectMyOnStatePointChanged(const state: String) }
procedure SetGameObjectMyOnStatePointChanged(const state:AnsiString);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then PField58_AnsiString(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=state;
end;

{ Script:  function GetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer): String }
function GetGameObjectOnStateEndPointReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField5C_AnsiString(PFieldCC_AnsiString(Obj)^.Value)^.Value else Result:='';
end;

{ Script: procedure SetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer; const state: String) }
procedure SetGameObjectOnStateEndPointReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var Obj:PBorrowed0064992C;
begin
 Obj:=PBorrowed0064992C(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then Obj^.AtCC.Invoke(state);
end;

{ Script:  function GetGameObjectMyOnStateEndPointReached(): String }
function GetGameObjectMyOnStateEndPointReached():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField5C_AnsiString(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:='';
end;

{ Script: procedure SetGameObjectMyOnStateEndPointReached(const state: String) }
procedure SetGameObjectMyOnStateEndPointReached(const state:AnsiString);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N007D2070_Void_Pointer_AnsiString(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,state);
end;

{ Script:  function GetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer): String }
function GetGameObjectOnStateStartPointReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField60_AnsiString(PFieldCC_AnsiString(Obj)^.Value)^.Value else Result:='';
end;

{ Script: procedure SetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer; const state: String) }
procedure SetGameObjectOnStateStartPointReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField60_AnsiString(PFieldCC_Pointer(Obj)^.Value)^.Value:=state;
end;

{ Script:  function GetGameObjectMyOnStateStartPointReached(): String }
function GetGameObjectMyOnStateStartPointReached():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField60_AnsiString(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:='';
end;

{ Script: procedure SetGameObjectMyOnStateStartPointReached(const state: String) }
procedure SetGameObjectMyOnStateStartPointReached(const state:AnsiString);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then PField60_AnsiString(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=state;
end;

{ Script: procedure SetGameObjectMyFly(fly: Boolean) }
procedure SetGameObjectMyFly(fly:Boolean);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then PField9C_Boolean(N007CFE74_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)))^.Value:=fly;
end;

{ Script: procedure SetGameObjectFlyByHandle(gohandle: Integer; fly: Boolean) }
procedure SetGameObjectFlyByHandle(gohandle:Integer;fly:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField9C_Boolean(N007CFE74_Pointer_Pointer(Obj))^.Value:=fly;
end;

{ Script:  function GetGameObjectMyInterval(): Integer }
function GetGameObjectMyInterval():Integer;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PFieldFC_Integer(N007C76A8_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)))^.Value else Result:=0;
end;

{ Script: procedure SetGameObjectMyInterval(interval: Integer) }
procedure SetGameObjectMyInterval(interval:Integer);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then PFieldFC_Integer(N007C76A8_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)))^.Value:=interval;
end;

{ Script: procedure SetGameObjectAnimationCyclesModeByHandle(gohandle: Integer; const animationcyclesmode: String) }
procedure SetGameObjectAnimationCyclesModeByHandle(gohandle:Integer;const animationcyclesmode:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PReceiverD4_M0086F168_Void_Pointer_Pointer(Obj)^.Value.Invoke(N00846E94_Pointer_AnsiString(animationcyclesmode));
end;

{ Script:  function GetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer): String }
function GetGameObjectOnStateEndCyclesReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField20_AnsiString(PFieldD4_AnsiString(Obj)^.Value)^.Value else Result:='';
end;

{ Script: procedure SetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer; const state: String) }
procedure SetGameObjectOnStateEndCyclesReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var Obj:PBorrowed00649E98;
begin
 Obj:=PBorrowed00649E98(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then Obj^.AtD4.Invoke(state);
end;

{ Script:  function GetGameObjectMyOnStateEndCyclesReached(): String }
function GetGameObjectMyOnStateEndCyclesReached():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField20_AnsiString(PFieldD4_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:='';
end;

{ Script: procedure SetGameObjectMyOnStateEndCyclesReached(const state: String) }
procedure SetGameObjectMyOnStateEndCyclesReached(const state:AnsiString);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N0086F3F8_Void_Pointer_AnsiString(PFieldD4_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,state);
end;

{ Script:  function GetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer): String }
function GetGameObjectOnStateStartCyclesReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField24_AnsiString(PFieldD4_AnsiString(Obj)^.Value)^.Value else Result:='';
end;

{ Script: procedure SetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer; const state: String) }
procedure SetGameObjectOnStateStartCyclesReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var Obj:PBorrowed00649F6C;
begin
 Obj:=PBorrowed00649F6C(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then Obj^.AtD4.Invoke(state);
end;

{ Script:  function GetGameObjectMyOnStateStartCyclesReached(): String }
function GetGameObjectMyOnStateStartCyclesReached():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField24_AnsiString(PFieldD4_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:='';
end;

{ Script: procedure SetGameObjectMyOnStateStartCyclesReached(const state: String) }
procedure SetGameObjectMyOnStateStartCyclesReached(const state:AnsiString);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N0086F420_Void_Pointer_AnsiString(PFieldD4_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,state);
end;

{ Script:  function GetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer): String }
function GetGameObjectOnStateDistanceToPointByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField64_AnsiString(PFieldCC_AnsiString(Obj)^.Value)^.Value else Result:='';
end;

{ Script:  function GetGameObjectMyOnStateDistanceToPoint(): String }
function GetGameObjectMyOnStateDistanceToPoint():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField64_AnsiString(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:='';
end;

{ Script: procedure SetGameObjectMyOnStateDirectionReached(const state: String) }
procedure SetGameObjectMyOnStateDirectionReached(const state:AnsiString);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then PField98_AnsiString(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=state;
end;

{ Script:  function GetGameObjectMyOnStateDirectionReached(): String }
function GetGameObjectMyOnStateDirectionReached():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField98_AnsiString(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:='';
end;

{ Script:  function GetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer): String }
function GetGameObjectOnStateDirectionReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField98_AnsiString(PFieldCC_AnsiString(Obj)^.Value)^.Value else Result:='';
end;

{ Script: procedure SetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer; const state: String) }
procedure SetGameObjectOnStateDirectionReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField98_AnsiString(PFieldCC_Pointer(Obj)^.Value)^.Value:=state;
end;

{ Script: procedure SetGameObjectMyOnStateArrowTargetReached(const state: String) }
procedure SetGameObjectMyOnStateArrowTargetReached(const state:AnsiString);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then PFieldE0_AnsiString(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=state;
end;

{ Script: procedure SetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer; const state: String) }
procedure SetGameObjectOnStateArrowTargetReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PFieldE0_AnsiString(PFieldCC_Pointer(Obj)^.Value)^.Value:=state;
end;

{ Script:  function GetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer): String }
function GetGameObjectOnStateArrowTargetReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PFieldE0_AnsiString(PFieldCC_AnsiString(Obj)^.Value)^.Value;
end;

{ Script:  function GetGameObjectMyOnStateArrowTargetReached(): String }
function GetGameObjectMyOnStateArrowTargetReached():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PFieldE0_AnsiString(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:='';
end;

{ Script: procedure SetGameObjectMyArrowTargetEpsilonDistance(distance: Float) }
procedure SetGameObjectMyArrowTargetEpsilonDistance(distance:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then PFieldD8_Single(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=distance;
end;

{ Script:  function GetGameObjectMyArrowTargetEpsilonDistance(): Float }
function GetGameObjectMyArrowTargetEpsilonDistance():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PFieldD8_Single(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{ Script: procedure SetGameObjectArrowTargetEpsilonDistanceByHandle(gohandle: Integer; distance: Float) }
procedure SetGameObjectArrowTargetEpsilonDistanceByHandle(gohandle:Integer;distance:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PFieldD8_Single(PFieldCC_Pointer(Obj)^.Value)^.Value:=distance;
end;

{ Script: procedure GameObjectClearVariablesByHandle(gohandle: Integer) }
procedure GameObjectClearVariablesByHandle(gohandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N00865314_Void_Pointer(PField18_Pointer(N007C32EC_Pointer_Pointer(Obj))^.Value);
end;

{ Script: procedure GameObjectCancelDelayExecuteStateByHandle(gohandle: Integer) }
procedure GameObjectCancelDelayExecuteStateByHandle(gohandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007CA4C0_Void_Pointer(Obj);
end;

{ Script: procedure GameObjectMyCancelDelayExecuteState }
procedure GameObjectMyCancelDelayExecuteState();stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N007CA4C0_Void_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs));
end;

{ Script: procedure SetGameObjectValueByHandle(gohandle: Integer; const key: String; const value: String) }
procedure SetGameObjectValueByHandle(gohandle:Integer;const key:AnsiString;const value:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin if N007C330C_Boolean_Pointer(Obj) then begin N00863FD0_Void_Pointer_AnsiString_AnsiString(N007C32EC_Pointer_Pointer(Obj),key,value); end; end;
end;

{ Script:  function GetGameObjectPlayableObjectByHandle(gohandle: Integer): Boolean }
function GetGameObjectPlayableObjectByHandle(gohandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007C7EAC_Boolean_Pointer(Obj) else Result:=False;
end;

{ Script: procedure SetGameObjectPlayableObjectByHandle(gohandle: Integer; playableobject: Boolean) }
procedure SetGameObjectPlayableObjectByHandle(gohandle:Integer;playableobject:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007C7ED8_Void_Pointer_Boolean(Obj,playableobject);
end;

{ Script:  function GetGameObjectMyPlayableObject(): Boolean }
function GetGameObjectMyPlayableObject():Boolean;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007C7EAC_Boolean_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:=False;
end;

{ Script: procedure SetGameObjectMyPlayableObject(playableobject: Boolean) }
procedure SetGameObjectMyPlayableObject(playableobject:Boolean);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N007C7ED8_Void_Pointer_Boolean(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),playableobject);
end;

{ Script: procedure SetGameObjectMyOnStateObservationTargetReached(const state: String) }
procedure SetGameObjectMyOnStateObservationTargetReached(const state:AnsiString);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then PField98_AnsiString(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=state;
end;

{ Script:  function GetGameObjectMyOnStateObservationTargetReached(): String }
function GetGameObjectMyOnStateObservationTargetReached():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField98_AnsiString(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{ Script: procedure SetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer; const state: String) }
procedure SetGameObjectOnStateObservationTargetReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField98_AnsiString(PFieldCC_Pointer(Obj)^.Value)^.Value:=state;
end;

{ Script:  function GetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer): String }
function GetGameObjectOnStateObservationTargetReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField98_AnsiString(PFieldCC_AnsiString(Obj)^.Value)^.Value;
end;

{ Script:  function GetGameObjectMyGroupName(): String }
function GetGameObjectMyGroupName():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007C73A8_AnsiString_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:='';
end;

{ Script:  function GetGameObjectGroupNameByHandle(gohandle: Integer): String }
function GetGameObjectGroupNameByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007C73A8_AnsiString_Pointer(Obj) else Result:='';
end;

{ Script:  function GetGameObjectPickedByHandle(gohandle: Integer): Boolean }
function GetGameObjectPickedByHandle(gohandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField150_Boolean(Obj)^.Value else Result:=False;
end;

{ Script:  function GetGameObjectMyPicked(): Boolean }
function GetGameObjectMyPicked():Boolean;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField150_Boolean(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value else Result:=False;
end;

{ Script: procedure GameObjectPFXClearByHandle(gohandle: Integer) }
procedure GameObjectPFXClearByHandle(gohandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N004C4B00_Void_Pointer(N004CC430_Pointer_Pointer(Obj));
end;

{ Script: procedure MyGameObjectPFXClear() }
procedure MyGameObjectPFXClear();stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N004C4B00_Void_Pointer(N004CC430_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)));
end;

{ Script:  function GetGameObjectMyFBAnimationCycleName(): String }
function GetGameObjectMyFBAnimationCycleName():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N0086F66C_AnsiString_Pointer(PFieldD4_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value) else Result:='';
end;

{ Script:  function GetGameObjectFBAnimationCycleNameByHandle(gohandle: Integer): String }
function GetGameObjectFBAnimationCycleNameByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N0086F66C_AnsiString_Pointer(PFieldD4_Pointer(Obj)^.Value) else Result:='';
end;

{ Script: procedure SetGameObjectMyLODActorName(const lodactorname: String) }
procedure SetGameObjectMyLODActorName(const lodactorname:AnsiString);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N007C74E8_Void_Pointer_AnsiString(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),lodactorname);
end;

{ Script: procedure SetGameObjectLODActorNameByHandle(gohandle: Integer; const lodactorname: String) }
procedure SetGameObjectLODActorNameByHandle(gohandle:Integer;const lodactorname:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007C74E8_Void_Pointer_AnsiString(Obj,lodactorname);
end;

{ Script:  function GetGameObjectMyCountChild(): Integer }
function GetGameObjectMyCountChild():Integer;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007CCC18_Integer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:=0;
end;

{ Script:  function GetGameObjectCountChildByHandle(gohandle: Integer): Integer }
function GetGameObjectCountChildByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007CCC18_Integer_Pointer(Obj) else Result:=0;
end;

{ Script:  function GetGameObjectMyTrackPointCount(): Integer }
function GetGameObjectMyTrackPointCount():Integer;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007D1E20_Integer_Pointer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value) else Result:=0;
end;

{ Script:  function GetGameObjectTrackPointCountByHandle(gohandle: Integer): Integer }
function GetGameObjectTrackPointCountByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007D1E20_Integer_Pointer(PFieldCC_Pointer(Obj)^.Value) else Result:=0;
end;

{ Script:  function GetGameObjectMyRelativeAngleByHandle(gohandle: Integer): Float }
function GetGameObjectMyRelativeAngleByHandle(gohandle:Integer):Single;stdcall;
var Target0:Pointer;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then begin Target0:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);if Target0<>nil then begin Result:=N007CC6B8_Single_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),Target0); end; end;
end;

{ Script: procedure SetGameObjectIntValueByHandle(gohandle: Integer; const key: String; value: Integer) }
procedure SetGameObjectIntValueByHandle(gohandle:Integer;const key:AnsiString;value:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin if N007C330C_Boolean_Pointer(Obj) then begin N008640F4_Void_Pointer_AnsiString_Integer(N007C32EC_Pointer_Pointer(Obj),key,value); end; end;
end;

{ Script:  function GetGameObjectIntValueByHandle(gohandle: Integer; const key: String): Integer }
function GetGameObjectIntValueByHandle(gohandle:Integer;const key:AnsiString):Integer;stdcall;
label Missing;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if not (Obj<>nil) then goto Missing;
 if not (N007C330C_Boolean_Pointer(Obj)) then goto Missing;
 Result:=N0086409C_Integer_Pointer_AnsiString(N007C32EC_Pointer_Pointer(Obj),key);
 Exit;
Missing: Result:=0;
end;

{ Script: procedure SetGameObjectFloatValueByHandle(gohandle: Integer; const key: String; value: Float) }
procedure SetGameObjectFloatValueByHandle(gohandle:Integer;const key:AnsiString;value:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin if N007C330C_Boolean_Pointer(Obj) then begin N00864040_Void_Pointer_AnsiString(N007C32EC_Pointer_Pointer_Single(Obj,value),key); end; end;
end;

{ Script:  function GetGameObjectGrHandleByHandle(gohandle: Integer): Integer }
function GetGameObjectGrHandleByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007B03C0_Integer_Pointer(PFieldAC_Pointer(Obj)^.Value) else Result:=0;
end;

{ Script: procedure SetGameObjectMyArrowSpeedFactor(speedfactor: Float) }
procedure SetGameObjectMyArrowSpeedFactor(speedfactor:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then PFieldCC_Single(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=speedfactor;
end;

{ Script: procedure SetGameObjectArrowSpeedFactorByHandle(gohandle: Integer; speedfactor: Float) }
procedure SetGameObjectArrowSpeedFactorByHandle(gohandle:Integer;speedfactor:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PFieldCC_Single(PFieldCC_Pointer(Obj)^.Value)^.Value:=speedfactor;
end;

{ Script:  function GetGameObjectMyOnStateFBEndCyclesReached(): String }
function GetGameObjectMyOnStateFBEndCyclesReached():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField34_AnsiString(PFieldD4_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:='';
end;

{ Script: procedure SetGameObjectMyOnStateFBEndCyclesReached(const state: String) }
procedure SetGameObjectMyOnStateFBEndCyclesReached(const state:AnsiString);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N0086F448_Void_Pointer_AnsiString(PFieldD4_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,state);
end;

{ Script: procedure SetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer; const state: String) }
procedure SetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var Obj:PBorrowed0064C634;
begin
 Obj:=PBorrowed0064C634(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then Obj^.AtD4.Invoke(state);
end;

{ Script:  function GetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer): String }
function GetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField34_AnsiString(PFieldD4_AnsiString(Obj)^.Value)^.Value else Result:='';
end;

{ Script:  function GetGameObjectMyCountCollidedObjects(): Integer }
function GetGameObjectMyCountCollidedObjects():Integer;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007CE3C0_Integer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:=0;
end;

{ Script:  function GetGameObjectCountCollidedObjectsByHandle(gohandle: Integer): Integer }
function GetGameObjectCountCollidedObjectsByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007CE3C0_Integer_Pointer(Obj) else Result:=0;
end;

{ Script:  function GetGameObjectMyCollidedGOHandle(index: Integer): Integer }
function GetGameObjectMyCollidedGOHandle(index:Integer):Integer;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007CE3CC_Integer_Pointer_Integer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),index) else Result:=0;
end;

{ Script:  function GetGameObjectSTArrowAngleByHandle(gohandle: Integer): Float }
function GetGameObjectSTArrowAngleByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007CA648_Single_Pointer(Obj) else Result:=0.0;
end;

{ Script: procedure SetGameObjectSTArrowAngleByHandle(gohandle: Integer; angle: Float) }
procedure SetGameObjectSTArrowAngleByHandle(gohandle:Integer;angle:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007CA66C_Void_Pointer_Single(Obj,angle);
end;

{ Script:  function GetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer): Byte }
function GetGameObjectSTArrowAngleLastByteByHandle(gohandle:Integer):Byte;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007CA6C4_Byte_Pointer(Obj) else Result:=0;
end;

{ Script: procedure SetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer; b: Byte) }
procedure SetGameObjectSTArrowAngleLastByteByHandle(gohandle:Integer;b:Byte);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007CA6D0_Void_Pointer_Byte(Obj,b);
end;

{ Script:  function GetGameObjectMyOnStateCollectingPointReached(): String }
function GetGameObjectMyOnStateCollectingPointReached():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField74_AnsiString(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:='';
end;

{ Script: procedure SetGameObjectMyOnStateCollectingPointReached(const state: String) }
procedure SetGameObjectMyOnStateCollectingPointReached(const state:AnsiString);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N007D208C_Void_Pointer_AnsiString(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,state);
end;

{ Script:  function GetGameObjectOnStateCollectingPointReachedByHandle(gohandle: Integer): String }
function GetGameObjectOnStateCollectingPointReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField74_AnsiString(PFieldCC_AnsiString(Obj)^.Value)^.Value else Result:='';
end;

{ Script: procedure SetGameObjectOnStateCollectingPointReachedByHandle(gohandle: Integer; const state: String) }
procedure SetGameObjectOnStateCollectingPointReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var Obj:PBorrowed0064CCFC;
begin
 Obj:=PBorrowed0064CCFC(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then Obj^.AtCC.Invoke(state);
end;

{ Script:  function GetGameObjectFromGroupDirectionXByHandle(gohandle: Integer): Float }
function GetGameObjectFromGroupDirectionXByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin TM007CC15C_Void_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)).Invoke(@VectorValue);Result:=VectorValue.X; end;
end;

{ Script:  function GetGameObjectFromGroupDirectionYByHandle(gohandle: Integer): Float }
function GetGameObjectFromGroupDirectionYByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin TM007CC15C_Void_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)).Invoke(@VectorValue);Result:=VectorValue.Y; end;
end;

{ Script:  function GetGameObjectFromGroupDirectionZByHandle(gohandle: Integer): Float }
function GetGameObjectFromGroupDirectionZByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin TM007CC15C_Void_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)).Invoke(@VectorValue);Result:=VectorValue.Z; end;
end;

{ Script:  function GetGameObjectBoolValueByHandle(gohandle: Integer; const key: String): Boolean }
function GetGameObjectBoolValueByHandle(gohandle:Integer;const key:AnsiString):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N0086414C_Boolean_Pointer_AnsiString(N007C32EC_Pointer_Pointer(Obj),key) else Result:=False;
end;

{ Script: procedure SetGameObjectBoolValueByHandle(gohandle: Integer; const key: String; value: Boolean) }
procedure SetGameObjectBoolValueByHandle(gohandle:Integer;const key:AnsiString;value:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N008641D8_Void_Pointer_AnsiString_Boolean(N007C32EC_Pointer_Pointer(Obj),key,value);
end;

{ Script: procedure SetGameObjectValueIndByHandle(gohandle: Integer; index: Integer; const value: String) }
procedure SetGameObjectValueIndByHandle(gohandle:Integer;index:Integer;const value:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N0086422C_Void_Pointer_Integer_AnsiString(N007C32EC_Pointer_Pointer(Obj),index,value);
end;

{ Script:  function GetGameObjectValueIndByHandle(gohandle: Integer; index: Integer): String }
function GetGameObjectValueIndByHandle(gohandle:Integer;index:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N00864210_AnsiString_Pointer_Integer(N007C32EC_Pointer_Pointer(Obj),index) else Result:='';
end;

{ Script:  function GetGameObjectIntValueIndByHandle(gohandle: Integer; index: Integer): Integer }
function GetGameObjectIntValueIndByHandle(gohandle:Integer;index:Integer):Integer;stdcall;
label Missing;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if not (Obj<>nil) then goto Missing;
 if not (N007C330C_Boolean_Pointer(Obj)) then goto Missing;
 Result:=N008642F8_Integer_Pointer_Integer(N007C32EC_Pointer_Pointer(Obj),index);
 Exit;
Missing: Result:=0;
end;

{ Script: procedure SetGameObjectIntValueIndByHandle(gohandle: Integer; index: Integer; value: Integer) }
procedure SetGameObjectIntValueIndByHandle(gohandle:Integer;index:Integer;value:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin if N007C330C_Boolean_Pointer(Obj) then begin N00864350_Void_Pointer_Integer_Integer(N007C32EC_Pointer_Pointer(Obj),index,value); end; end;
end;

{ Script:  function GetGameObjectFloatValueIndByHandle(gohandle: Integer; index: Integer): Float }
function GetGameObjectFloatValueIndByHandle(gohandle:Integer;index:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N00864238_Single_Pointer_Integer(N007C32EC_Pointer_Pointer(Obj),index) else Result:=0.0;
end;

{ Script: procedure SetGameObjectFloatValueIndByHandle(gohandle: Integer; index: Integer; value: Float) }
procedure SetGameObjectFloatValueIndByHandle(gohandle:Integer;index:Integer;value:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N0086429C_Void_Pointer_Integer(N007C32EC_Pointer_Pointer_Single(Obj,value),index);
end;

{ Script:  function GetGameObjectBoolValueIndByHandle(gohandle: Integer; index: Integer): Boolean }
function GetGameObjectBoolValueIndByHandle(gohandle:Integer;index:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N008643A8_Boolean_Pointer_Integer(N007C32EC_Pointer_Pointer(Obj),index) else Result:=False;
end;

{ Script: procedure SetGameObjectBoolValueIndByHandle(gohandle: Integer; index: Integer; value: Boolean) }
procedure SetGameObjectBoolValueIndByHandle(gohandle:Integer;index:Integer;value:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N0086444C_Void_Pointer_Integer_Boolean(N007C32EC_Pointer_Pointer(Obj),index,value);
end;

{ Script:  function GetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer): String }
function GetGameObjectKeyNameIndByHandle(gohandle:Integer;index:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N00864484_AnsiString_Pointer_Integer(N007C32EC_Pointer_Pointer(Obj),index) else Result:='';
end;

{ Script: procedure SetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer; const name: String) }
procedure SetGameObjectKeyNameIndByHandle(gohandle:Integer;index:Integer;const name:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N008644A0_Void_Pointer_Integer_AnsiString(N007C32EC_Pointer_Pointer(Obj),index,name);
end;

{ Script:  function GetGameObjectMyBoolValue(const key: String): Boolean }
function GetGameObjectMyBoolValue(const key:AnsiString):Boolean;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N0086414C_Boolean_Pointer_AnsiString(N007C32EC_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)),key) else Result:=False;
end;

{ Script: procedure SetGameObjectMyBoolValue(const key: String; value: Boolean) }
procedure SetGameObjectMyBoolValue(const key:AnsiString;value:Boolean);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N008641D8_Void_Pointer_AnsiString_Boolean(N007C32EC_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)),key,value);
end;

{ Script: procedure SetGameObjectMyValueInd(index: Integer; const value: String) }
procedure SetGameObjectMyValueInd(index:Integer;const value:AnsiString);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N0086422C_Void_Pointer_Integer_AnsiString(N007C32EC_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)),index,value);
end;

{ Script:  function GetGameObjectMyValueInd(index: Integer): String }
function GetGameObjectMyValueInd(index:Integer):AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N00864210_AnsiString_Pointer_Integer(N007C32EC_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)),index) else Result:='';
end;

{ Script:  function GetGameObjectMyIntValueInd(index: Integer): Integer }
function GetGameObjectMyIntValueInd(index:Integer):Integer;stdcall;
label Missing;
begin

 if not (N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs)) then goto Missing;
 if not (N007C330C_Boolean_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))) then goto Missing;
 Result:=N008642F8_Integer_Pointer_Integer(N007C32EC_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)),index);
 Exit;
Missing: Result:=0;
end;

{ Script: procedure SetGameObjectMyIntValueInd(index: Integer; value: Integer) }
procedure SetGameObjectMyIntValueInd(index:Integer;value:Integer);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then begin if N007C330C_Boolean_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) then begin N00864350_Void_Pointer_Integer_Integer(N007C32EC_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)),index,value); end; end;
end;

{ Script:  function GetGameObjectMyFloatValueInd(index: Integer): Float }
function GetGameObjectMyFloatValueInd(index:Integer):Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N00864238_Single_Pointer_Integer(N007C32EC_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)),index) else Result:=0.0;
end;

{ Script: procedure SetGameObjectMyFloatValueInd(index: Integer; value: Float) }
procedure SetGameObjectMyFloatValueInd(index:Integer;value:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N0086429C_Void_Pointer_Integer(N007C32EC_Pointer_Pointer(N00705D38_Pointer_Pointer_Single(N00705944_Pointer_NoArgs,value)),index);
end;

{ Script:  function GetGameObjectMyBoolValueInd(index: Integer): Boolean }
function GetGameObjectMyBoolValueInd(index:Integer):Boolean;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N008643A8_Boolean_Pointer_Integer(N007C32EC_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)),index) else Result:=False;
end;

{ Script: procedure SetGameObjectMyBoolValueInd(index: Integer; value: Boolean) }
procedure SetGameObjectMyBoolValueInd(index:Integer;value:Boolean);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N0086444C_Void_Pointer_Integer_Boolean(N007C32EC_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)),index,value);
end;

{ Script:  function GetGameObjectMyKeyNameInd(index: Integer): String }
function GetGameObjectMyKeyNameInd(index:Integer):AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N00864484_AnsiString_Pointer_Integer(N007C32EC_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)),index) else Result:='';
end;

{ Script: procedure SetGameObjectMyKeyNameInd(index: Integer; const name: String) }
procedure SetGameObjectMyKeyNameInd(index:Integer;const name:AnsiString);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N008644A0_Void_Pointer_Integer_AnsiString(N007C32EC_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)),index,name);
end;

{ Script:  function GetGameObjectMyCollidedStateName(): String }
function GetGameObjectMyCollidedStateName():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007CE430_AnsiString_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:='';
end;

{ Script: procedure SetGameObjectMyCollidedStateName(const statename: String) }
procedure SetGameObjectMyCollidedStateName(const statename:AnsiString);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N007CE44C_Void_Pointer_AnsiString(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),statename);
end;

{ Script:  function GetGameObjectCollidedStateNameByHandle(gohandle: Integer): String }
function GetGameObjectCollidedStateNameByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007CE430_AnsiString_Pointer(Obj) else Result:='';
end;

{ Script: procedure SetGameObjectCollidedStateNameByHandle(gohandle: Integer; const statename: String) }
procedure SetGameObjectCollidedStateNameByHandle(gohandle:Integer;const statename:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007CE44C_Void_Pointer_AnsiString(Obj,statename);
end;

{ Script:  function GetGameObjectMyUncollidedStateName(): String }
function GetGameObjectMyUncollidedStateName():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007CE4B0_AnsiString_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:='';
end;

{ Script: procedure SetGameObjectMyUncollidedStateName(const statename: String) }
procedure SetGameObjectMyUncollidedStateName(const statename:AnsiString);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N007CE4CC_Void_Pointer_AnsiString(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),statename);
end;

{ Script:  function GetGameObjectUncollidedStateNameByHandle(gohandle: Integer): String }
function GetGameObjectUncollidedStateNameByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007CE4B0_AnsiString_Pointer(Obj) else Result:='';
end;

{ Script: procedure SetGameObjectUncollidedStateNameByHandle(gohandle: Integer; const statename: String) }
procedure SetGameObjectUncollidedStateNameByHandle(gohandle:Integer;const statename:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007CE4CC_Void_Pointer_AnsiString(Obj,statename);
end;

{ Script: procedure SetGameObjectMyCollisionExecAsFunc(val: boolean) }
procedure SetGameObjectMyCollisionExecAsFunc(val:Boolean);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N007CE50C_Void_Pointer_Boolean(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),val);
end;

{ Script: procedure SetGameObjectCollisionExecAsFuncByHandle(hnd: integer; val: boolean) }
procedure SetGameObjectCollisionExecAsFuncByHandle(hnd:Integer;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,hnd);
 if Obj<>nil then N007CE50C_Void_Pointer_Boolean(Obj,val);
end;

{ Script:  function GetGameObjectVarsCountByHandle(gohandle: Integer): Integer }
function GetGameObjectVarsCountByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N008644AC_Integer_Pointer(N007C32EC_Pointer_Pointer(Obj)) else Result:=0;
end;

{ Script:  function GetGameObjectMyVarsCount(): Integer }
function GetGameObjectMyVarsCount():Integer;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N008644AC_Integer_Pointer(N007C32EC_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))) else Result:=0;
end;

{ Script: procedure SetGameObjectVarsCountByHandle(gohandle: Integer; count: Integer) }
procedure SetGameObjectVarsCountByHandle(gohandle:Integer;count:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N008644B8_Void_Pointer_Integer(N007C32EC_Pointer_Pointer(Obj),count);
end;

{ Script: procedure SetGameObjectMyVarsCount(count: Integer) }
procedure SetGameObjectMyVarsCount(count:Integer);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N008644B8_Void_Pointer_Integer(N007C32EC_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)),count);
end;

{ Script:  function GetGameObjectPlayerHandleByHandle(gohandle: Integer): Integer }
function GetGameObjectPlayerHandleByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PFieldA8_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function GetGameObjectMyStateCollisionObject(): Integer }
function GetGameObjectMyStateCollisionObject():Integer;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PFieldB4_Integer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value else Result:=0;
end;

{ Script:  function GetGameObjectStateCollisionObjectByHandle(gohandle: Integer): Integer }
function GetGameObjectStateCollisionObjectByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PFieldB4_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function GetGameObjectMyCollisionRadius(): Float }
function GetGameObjectMyCollisionRadius():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007CDACC_Single_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:=0.0;
end;

{ Script:  function GetGameObjectCollisionRadiusByHandle(gohandle: Integer): Float }
function GetGameObjectCollisionRadiusByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007CDACC_Single_Pointer(Obj) else Result:=0.0;
end;

{ Script:  function GetGameObjectVisibleByHandle(gohandle: Integer): Boolean }
function GetGameObjectVisibleByHandle(gohandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField64_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetGameObjectVisibleByHandle(gohandle: Integer; visible: Boolean) }
procedure SetGameObjectVisibleByHandle(gohandle:Integer;visible:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then TDispatch38_Void_Boolean(Obj).Invoke(visible);
end;

{ Script: procedure SetGameObjectMyVisible(visible: Boolean) }
procedure SetGameObjectMyVisible(visible:Boolean);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then TDispatch38_Void_Boolean(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)).Invoke(visible);
end;

{ Script:  function GetGameObjectMyVisible(): Boolean }
function GetGameObjectMyVisible():Boolean;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField64_Boolean(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value else Result:=False;
end;

{ Script:  function GetGameObjectMyCollisionDetection(): Boolean }
function GetGameObjectMyCollisionDetection():Boolean;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField28_Boolean(PField98_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=False;
end;

{ Script: procedure SetGameObjectMyCollisionDetection(collisiondetection: Boolean) }
procedure SetGameObjectMyCollisionDetection(collisiondetection:Boolean);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N0081FDCC_Void_Pointer_Boolean(PField98_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,collisiondetection);
end;

{ Script:  function GetGameObjectCollisionDetectionByHandle(gohandle: Integer): Boolean }
function GetGameObjectCollisionDetectionByHandle(gohandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField28_Boolean(PField98_Pointer(Obj)^.Value)^.Value else Result:=False;
end;

{ Script: procedure SetGameObjectCollisionDetectionByHandle(gohandle: Integer; collisiondetection: Boolean) }
procedure SetGameObjectCollisionDetectionByHandle(gohandle:Integer;collisiondetection:Boolean);stdcall;
var Obj:PBorrowed0064D8CC;
begin
 Obj:=PBorrowed0064D8CC(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then Obj^.At98.Invoke(collisiondetection);
end;

{ Script:  function GetGameObjectMyIsObservationRotatingEnd(): Boolean }
function GetGameObjectMyIsObservationRotatingEnd():Boolean;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007D2458_Boolean_Pointer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value) else Result:=False;
end;

{ Script:  function GetGameObjectIsObservationRotatingEndByHandle(gohandle: Integer): Boolean }
function GetGameObjectIsObservationRotatingEndByHandle(gohandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007D2458_Boolean_Pointer(PFieldCC_Pointer(Obj)^.Value) else Result:=False;
end;

{ Script:  function GetGameObjectMyIsEndPointIndex(): Boolean }
function GetGameObjectMyIsEndPointIndex():Boolean;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007D1824_Boolean_Pointer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value) else Result:=False;
end;

{ Script:  function GetGameObjectIsEndPointIndexByHandle(gohandle: Integer): Boolean }
function GetGameObjectIsEndPointIndexByHandle(gohandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007D1824_Boolean_Pointer(PFieldCC_Pointer(Obj)^.Value) else Result:=False;
end;

{ Script:  function GetGameObjectStateMachineEnabledByHandle(gohandle: Integer): Boolean }
function GetGameObjectStateMachineEnabledByHandle(gohandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007C330C_Boolean_Pointer(Obj) else Result:=False;
end;

{ Script: procedure SetGameObjectCollisionRadiusByHandle(gohandle: Integer; r: Float) }
procedure SetGameObjectCollisionRadiusByHandle(gohandle:Integer;r:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007CDAF8_Void_Pointer_Single(Obj,r);
end;

{ Script: procedure SetGameObjectMyAutoOffset(autooffset: Boolean) }
procedure SetGameObjectMyAutoOffset(autooffset:Boolean);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N007CA724_Void_Pointer_Boolean(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),autooffset);
end;

{ Script: procedure SetGameObjectAutoOffsetByHandle(gohandle: Integer; autooffset: Boolean) }
procedure SetGameObjectAutoOffsetByHandle(gohandle:Integer;autooffset:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007CA724_Void_Pointer_Boolean(Obj,autooffset);
end;

{ Script:  function GetGameObjectMyTrackPointAutoChangeDirection(): Boolean }
function GetGameObjectMyTrackPointAutoChangeDirection():Boolean;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PFieldDC_Boolean(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{ Script:  function SetGameObjectMyArrowAutoChangeDir(arrowautochangedir: Boolean): Boolean }
function SetGameObjectMyArrowAutoChangeDir(arrowautochangedir:Boolean):Boolean;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then PFieldDC_Boolean(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=arrowautochangedir;
end;

{ Script:  function GetGameObjectMyIsGreenPointIndex(): Boolean }
function GetGameObjectMyIsGreenPointIndex():Boolean;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007D1968_Boolean_Pointer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value) else Result:=False;
end;

{ Script:  function GetGameObjectIsGreenPointIndexByHandle(gohandle: Integer): Boolean }
function GetGameObjectIsGreenPointIndexByHandle(gohandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007D1968_Boolean_Pointer(PFieldCC_Pointer(Obj)^.Value) else Result:=False;
end;

{ Script:  function GetGameObjectMyIsStartPointIndex(): Boolean }
function GetGameObjectMyIsStartPointIndex():Boolean;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007D1A24_Boolean_Pointer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value) else Result:=False;
end;

{ Script:  function GetGameObjectIsStartPointIndexByHandle(gohandle: Integer): Boolean }
function GetGameObjectIsStartPointIndexByHandle(gohandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007D1A24_Boolean_Pointer(PFieldCC_Pointer(Obj)^.Value) else Result:=False;
end;

{ Script:  function GetGameObjectMyEnemyInCollisionList(): Boolean }
function GetGameObjectMyEnemyInCollisionList():Boolean;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007CE51C_Boolean_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:=False;
end;

{ Script:  function GetGameObjectEnemyInCollisionListByHandle(gohandle: Integer): Boolean }
function GetGameObjectEnemyInCollisionListByHandle(gohandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007CE51C_Boolean_Pointer(Obj) else Result:=False;
end;

{ Script:  function GetGameObjectMyPositionInWater(): Boolean }
function GetGameObjectMyPositionInWater():Boolean;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007CE60C_Boolean_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:=False;
end;

end.
