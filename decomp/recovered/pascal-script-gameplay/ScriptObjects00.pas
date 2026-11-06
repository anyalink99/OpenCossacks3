unit ScriptObjects00;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptViews,NativeABI;
function GetGameObjectFrameAnimationNameByHandle(gohandle:Integer):AnsiString;stdcall;
function GetGameObjectMyFrameAnimationName():AnsiString;stdcall;
function GameObjectGetMyActorName():AnsiString;stdcall;
function GameObjectGetActorNameByHandle(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectMyActorName(const actorname:AnsiString);stdcall;
procedure SetGameObjectActorNameByHandle(gohandle:Integer;const actorname:AnsiString);stdcall;
function GetGameObjectMyCurrentFrame():Integer;stdcall;
function GetGameObjectCurrentFrameByHandle(gohandle:Integer):Integer;stdcall;
procedure SetGameObjectAnimationModeByHandle(gohandle:Integer;const animationmode:AnsiString);stdcall;
procedure SetGameObjectAnimationModeIntByHandle(hnd:Integer;mode:Integer);stdcall;
function GetGameObjectMyMaterialName():AnsiString;stdcall;
function GetGameObjectMaterialNameByHandle(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectMyMaterialName(const materialname:AnsiString);stdcall;
procedure SetGameObjectMaterialNameByHandle(gohandle:Integer;const materialname:AnsiString);stdcall;
function GetGameObjectMyAnimationCycleName():AnsiString;stdcall;
function GetGameObjectAnimationCycleNameByHandle(gohandle:Integer):AnsiString;stdcall;
function GetGameObjectMyAnimationControlerEnabled():Boolean;stdcall;
function GetGameObjectAnimationControlerEnabledByHandle(gohandle:Integer):Boolean;stdcall;
procedure SetGameObjectMyAnimationControlerEnabled(enabled:Boolean);stdcall;
procedure SetGameObjectAnimationControlerEnabledByHandle(gohandle:Integer;enabled:Boolean);stdcall;
function GetGameObjectMyPlayerName():AnsiString;stdcall;
function GetGameObjectMyCustomName():AnsiString;stdcall;
function GetGameObjectMyHandle():Integer;stdcall;
function GetGameObjectMyStateMachineActive():Boolean;stdcall;
function GetGameObjectStateMachineActiveByHandle(gohandle:Integer):Boolean;stdcall;
procedure SetGameObjectMyStateMachineActive(active:Boolean);stdcall;
procedure SetGameObjectStateMachineActiveByHandle(gohandle:Integer;active:Boolean);stdcall;
procedure SetGameObjectTrackPointMovementModeByHandle(gohandle:Integer;const movementmode:AnsiString);stdcall;
function GetGameObjectMyTrackPointCurrentPointIndex():Integer;stdcall;
function GetGameObjectTrackPointCurrentPointIndexByHandle(gohandle:Integer):Integer;stdcall;
procedure SetGameObjectMyTrackPointCurrentPointIndex(currentpointindex:Integer);stdcall;
procedure SetGameObjectTrackPointCurrentPointIndexByHandle(gohandle:Integer;currentpointindex:Integer);stdcall;
function GetGameObjectMyTrackPointAnimationNameMove():AnsiString;stdcall;
function GetGameObjectTrackPointAnimationNameMoveByHandle(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectMyTrackPointAnimationNames(const animationnamemove:AnsiString;const animationnamestand:AnsiString);stdcall;
procedure SetGameObjectTrackPointAnimationNamesByHandle(gohandle:Integer;const animationnamemove:AnsiString;const animationnamestand:AnsiString);stdcall;
function GetGameObjectMyTrackPointAnimationNameStand():AnsiString;stdcall;
function GetGameObjectTrackPointAnimationNameStandByHandle(gohandle:Integer):AnsiString;stdcall;
function GetGameObjectMyTrackPointStartPointIndex():Integer;stdcall;
function GetGameObjectTrackPointStartPointIndexByHandle(gohandle:Integer):Integer;stdcall;
function GetGameObjectMyTrackPointEndPointIndex():Integer;stdcall;
function GetGameObjectTrackPointEndPointIndexByHandle(gohandle:Integer):Integer;stdcall;
procedure GameObjectTrackPointClearByHandle(gohandle:Integer);stdcall;
procedure GameObjectTrackPointDeleteByHandle(gohandle:Integer;ind:Integer);stdcall;
function GetGameObjectMyPositionX():Single;stdcall;
function GetGameObjectMyPositionY():Single;stdcall;
function GetGameObjectMyPositionZ():Single;stdcall;
function GetGameObjectPositionYByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectPositionZByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectBoundingSphereByHandle(gohandle:Integer):Single;stdcall;
procedure GameObjectMyVirtualMove(distance:Single);stdcall;
procedure GameObjectVirtualMoveByHandle(gohandle:Integer;distance:Single);stdcall;
procedure GameObjectVirtualTurnByHandle(gohandle:Integer;angle:Single);stdcall;
procedure GameObjectMyVirtualTurn(angle:Single);stdcall;
procedure GameObjectMyLift(distance:Single);stdcall;
procedure GameObjectLiftByHandle(gohandle:Integer;distance:Single);stdcall;
procedure GameObjectMyMove(distance:Single);stdcall;
procedure GameObjectMoveByHandle(gohandle:Integer;distance:Single);stdcall;
procedure GameObjectMyTranslate(tx:Single;ty:Single;tz:Single);stdcall;
procedure GameObjectTranslateByHandle(gohandle:Integer;tx:Single;ty:Single;tz:Single);stdcall;
procedure GameObjectMyPitch(angle:Single);stdcall;
procedure GameObjectPitchByHandle(gohandle:Integer;angle:Single);stdcall;
procedure GameObjectMyRoll(angle:Single);stdcall;
procedure GameObjectRollByHandle(gohandle:Integer;angle:Single);stdcall;
procedure GameObjectMyTurn(angle:Single);stdcall;
procedure GameObjectTurnByHandle(gohandle:Integer;angle:Single);stdcall;
procedure GameObjectMyResetRotations();stdcall;
procedure GameObjectResetRotationsByHandle(gohandle:Integer);stdcall;
procedure GameObjectMyResetAndPitchTurnRoll(degx:Single;degy:Single;degz:Single);stdcall;
procedure GameObjectResetAndPitchTurnRollByHandle(gohandle:Integer;degx:Single;degy:Single;degz:Single);stdcall;
procedure GameObjectMyRotateAbsolute(rx:Single;ry:Single;rz:Single);stdcall;
procedure GameObjectRotateAbsoluteByHandle(gohandle:Integer;rx:Single;ry:Single;rz:Single);stdcall;
procedure GameObjectMySlide(distance:Single);stdcall;
procedure GameObjectSlideByHandle(gohandle:Integer;distance:Single);stdcall;
function GetGameObjectMyPitchAngle():Single;stdcall;
function GetGameObjectPitchAngleByHandle(gohandle:Integer):Single;stdcall;
procedure SetGameObjectMyPitchAngle(pitchangle:Single);stdcall;
procedure SetGameObjectPitchAngleByHandle(gohandle:Integer;pitchangle:Single);stdcall;
function GetGameObjectMyRollAngle():Single;stdcall;
function GetGameObjectRollAngleByHandle(gohandle:Integer):Single;stdcall;
procedure SetGameObjectMyRollAngle(rollangle:Single);stdcall;
procedure SetGameObjectRollAngleByHandle(gohandle:Integer;rollangle:Single);stdcall;
function GetGameObjectMyTurnAngle():Single;stdcall;
function GetGameObjectTurnAngleByHandle(gohandle:Integer):Single;stdcall;
procedure SetGameObjectMyTurnAngle(turnangle:Single);stdcall;
procedure SetGameObjectTurnAngleByHandle(gohandle:Integer;turnangle:Single);stdcall;
procedure SetGameObjectMyScale(x:Single;y:Single;z:Single);stdcall;
procedure SetGameObjectScaleByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
function GetGameObjectMyTrackPointMoveStepInterval():Integer;stdcall;
function GetGameObjectTrackPointMoveStepIntervalByHandle(gohandle:Integer):Integer;stdcall;
procedure SetGameObjectTrackPointMoveStepIntervalByHandle(gohandle:Integer;movestepinterval:Integer);stdcall;
function GetGameObjectPositionXByHandle(gohandle:Integer):Single;stdcall;
procedure SetGameObjectMyTrackPointMoveStepInterval(movestepinterval:Integer);stdcall;
function GetGameObjectMyTrackPointMoveStep():Single;stdcall;
function GetGameObjectTrackPointMoveStepByHandle(gohandle:Integer):Single;stdcall;
procedure SetGameObjectMyTrackPointMoveStep(movestep:Single);stdcall;
procedure SetGameObjectTrackPointMoveStepByHandle(gohandle:Integer;movestep:Single);stdcall;
function GetGameObjectMyTrackPointTurnStepInterval():Integer;stdcall;
function GetGameObjectTrackPointTurnStepIntervalByHandle(gohandle:Integer):Integer;stdcall;
procedure SetGameObjectMyTrackPointTurnStepInterval(turnstepinterval:Integer);stdcall;
procedure SetGameObjectTrackPointTurnStepIntervalByHandle(gohandle:Integer;turnstepinterval:Integer);stdcall;
function GetGameObjectMyTrackPointTurnStep():Single;stdcall;
function GetGameObjectTrackPointTurnStepByHandle(gohandle:Integer):Single;stdcall;
procedure SetGameObjectMyTrackPointTurnStep(turnstep:Single);stdcall;
procedure SetGameObjectTrackPointTurnStepByHandle(gohandle:Integer;turnstep:Single);stdcall;
procedure SetGameObjectTrackPointFollowAutoMovement(gohandle:Integer;bauto:Boolean);stdcall;
procedure SetGameObjectTrackPointFollowMinMoveStep(gohandle:Integer;min:Single);stdcall;
procedure SetGameObjectTrackPointFollowMaxMoveStep(gohandle:Integer;max:Single);stdcall;
procedure SetGameObjectTrackPointFollowMinTurnStep(gohandle:Integer;min:Single);stdcall;
procedure SetGameObjectTrackPointFollowMaxTurnStep(gohandle:Integer;max:Single);stdcall;
procedure SetGameObjectTrackPointFollowMoveMaxRange(gohandle:Integer;range:Single);stdcall;
procedure SetGameObjectTrackPointFollowAnimMove(gohandle:Integer;const s:AnsiString);stdcall;
procedure SetGameObjectTrackPointFollowAnimStand(gohandle:Integer;const s:AnsiString);stdcall;
procedure GameObjectTrackPointClearFollowPointsByHandle(gohandle:Integer);stdcall;
procedure SetGameObjectTrackPointFollowTheFlagmanByHandle(gohandle:Integer;aindex:Integer);stdcall;
procedure SetGameObjectOnStateFollowTargetMoveAway(gohandle:Integer;const aevent:AnsiString);stdcall;
function GetGameObjectMyVirtualUpX():Single;stdcall;
function GetGameObjectMyVirtualUpY():Single;stdcall;
function GetGameObjectMyVirtualUpZ():Single;stdcall;
function GetGameObjectVirtualUpXByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectVirtualUpYByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectVirtualUpZByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectStateTargetPositionXByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectStateTargetPositionYByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectStateTargetPositionZByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectMyStateTargetPositionX():Single;stdcall;
function GetGameObjectMyStateTargetPositionY():Single;stdcall;
function GetGameObjectMyStateTargetPositionZ():Single;stdcall;
function GetGameObjectMyStateMachineInterval():Integer;stdcall;
function GetGameObjectStateMachineIntervalByHandle(gohandle:Integer):Integer;stdcall;
procedure SetGameObjectMyStateMachineInterval(interval:Integer);stdcall;
procedure SetGameObjectStateMachineIntervalByHandle(gohandle:Integer;interval:Integer);stdcall;
function GetGameObjectMyStateName():AnsiString;stdcall;
function GetGameObjectStateNameByHandle(gohandle:Integer):AnsiString;stdcall;
function GetGameObjectMyBaseName():AnsiString;stdcall;
function GetGameObjectPlayerNameByHandle(gohandle:Integer):AnsiString;stdcall;
function GetGameObjectBaseNameByHandle(gohandle:Integer):AnsiString;stdcall;
function GetGameObjectCustomNameByHandle(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectCustomNameByHandle(gohandle:Integer;const sname:AnsiString);stdcall;
function GetGameObjectMyIndex():Integer;stdcall;
procedure SetGameObjectMyPlayerName(const newplayername:AnsiString);stdcall;
procedure SetGameObjectPlayerNameByHandle(gohandle:Integer;const newplayername:AnsiString);stdcall;
procedure SetGameObjectMyEpsilonDistance(epsilondistance:Single);stdcall;
procedure SetGameObjectEpsilonDistanceByHandle(gohandle:Integer;epsilondistance:Single);stdcall;
procedure SetGameObjectMyEpsilonAngle(epsilonangle:Single);stdcall;
procedure SetGameObjectEpsilonAngleByHandle(gohandle:Integer;epsilonangle:Single);stdcall;
procedure SetGameObjectMyOffsetY(y:Single);stdcall;
procedure SetGameObjectOffsetYByHandle(gohandle:Integer;y:Single);stdcall;
function GetGameObjectMyOffsetY():Single;stdcall;
function GetGameObjectOffsetYByHandle(gohandle:Integer):Single;stdcall;
procedure SetGameObjectTargetRotatingModeByHandle(gohandle:Integer;const rotatingmode:AnsiString);stdcall;
function GetGameObjectOnStateFrameChangedByHandle(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectOnStateFrameChangedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
function GetGameObjectMyOnStateFrameChanged():AnsiString;stdcall;
procedure SetGameObjectMyOnStateFrameChanged(const state:AnsiString);stdcall;
function GetGameObjectOnStateEndFrameReachedByHandle(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectOnStateEndFrameReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
function GetGameObjectMyOnStateEndFrameReached():AnsiString;stdcall;
procedure SetGameObjectMyOnStateEndFrameReached(const state:AnsiString);stdcall;
function GetGameObjectOnStateStartFrameReachedByHandle(gohandle:Integer):AnsiString;stdcall;
implementation
{ Script:  function GetGameObjectFrameAnimationNameByHandle(gohandle: Integer): String }
function GetGameObjectFrameAnimationNameByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007C7898_AnsiString_Pointer(Obj) else Result:='';
end;

{ Script:  function GetGameObjectMyFrameAnimationName(): String }
function GetGameObjectMyFrameAnimationName():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007C7898_AnsiString_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:='';
end;

{ Script:  function GameObjectGetMyActorName(): String }
function GameObjectGetMyActorName():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007C7458_AnsiString_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:='';
end;

{ Script:  function GameObjectGetActorNameByHandle(gohandle: Integer): String }
function GameObjectGetActorNameByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007C7458_AnsiString_Pointer(Obj) else Result:='';
end;

{ Script: procedure SetGameObjectMyActorName(const actorname: String) }
procedure SetGameObjectMyActorName(const actorname:AnsiString);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N007C7470_Void_Pointer_AnsiString(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),actorname);
end;

{ Script: procedure SetGameObjectActorNameByHandle(gohandle: Integer; const actorname: String) }
procedure SetGameObjectActorNameByHandle(gohandle:Integer;const actorname:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007C7470_Void_Pointer_AnsiString(Obj,actorname);
end;

{ Script:  function GetGameObjectMyCurrentFrame(): Integer }
function GetGameObjectMyCurrentFrame():Integer;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007C772C_Integer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:=0;
end;

{ Script:  function GetGameObjectCurrentFrameByHandle(gohandle: Integer): Integer }
function GetGameObjectCurrentFrameByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007C772C_Integer_Pointer(Obj) else Result:=0;
end;

{ Script: procedure SetGameObjectAnimationModeByHandle(gohandle: Integer; const animationmode: String) }
procedure SetGameObjectAnimationModeByHandle(gohandle:Integer;const animationmode:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007C7794_Void_Pointer_Pointer(Obj,N00846E3C_Pointer_AnsiString(animationmode));
end;

{ Script: procedure SetGameObjectAnimationModeIntByHandle(hnd, mode: Integer) }
procedure SetGameObjectAnimationModeIntByHandle(hnd:Integer;mode:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,hnd);
 if Obj<>nil then N007C7794_Void_Pointer_Byte(Obj,Byte(mode));
end;

{ Script:  function GetGameObjectMyMaterialName(): String }
function GetGameObjectMyMaterialName():AnsiString;stdcall;
label Missing;
var Target0:Pointer;
begin

 if not (N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs)) then goto Missing;
 Target0:=N00568C70_Pointer_Pointer(PFieldA4_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value);
 if not (Target0<>nil) then goto Missing;
 Result:=N007C7CA4_AnsiString_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs));
 Exit;
Missing: Result:='';
end;

{ Script:  function GetGameObjectMaterialNameByHandle(gohandle: Integer): String }
function GetGameObjectMaterialNameByHandle(gohandle:Integer):AnsiString;stdcall;
label Missing;
var Obj:PBorrowed00645F30;Target1:Pointer;
begin
 Obj:=PBorrowed00645F30(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if not (Obj<>nil) then goto Missing;
 Target1:=N00568C70_Pointer_Pointer(Obj^.AtA4);
 if not (Target1<>nil) then goto Missing;
 Result:=N007C7CA4_AnsiString_Pointer(Obj);
 Exit;
Missing: Result:='';
end;

{ Script: procedure SetGameObjectMyMaterialName(const materialname: String) }
procedure SetGameObjectMyMaterialName(const materialname:AnsiString);stdcall;
var Target0:Pointer;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then begin Target0:=N00568C70_Pointer_Pointer(PFieldA4_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value);if Target0<>nil then begin N007C7CBC_Void_Pointer_AnsiString(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),materialname); end; end;
end;

{ Script: procedure SetGameObjectMaterialNameByHandle(gohandle: Integer; const materialname: String) }
procedure SetGameObjectMaterialNameByHandle(gohandle:Integer;const materialname:AnsiString);stdcall;
var Obj:Pointer;Target1:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin Target1:=N00568C70_Pointer_Pointer(PFieldA4_Pointer(Obj)^.Value);if Target1<>nil then begin N007C7CBC_Void_Pointer_AnsiString(Obj,materialname); end; end;
end;

{ Script:  function GetGameObjectMyAnimationCycleName(): String }
function GetGameObjectMyAnimationCycleName():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N0086EE40_AnsiString_Pointer(PFieldD4_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value) else Result:='';
end;

{ Script:  function GetGameObjectAnimationCycleNameByHandle(gohandle: Integer): String }
function GetGameObjectAnimationCycleNameByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N0086EE40_AnsiString_Pointer(PFieldD4_Pointer(Obj)^.Value) else Result:='';
end;

{ Script:  function GetGameObjectMyAnimationControlerEnabled(): Boolean }
function GetGameObjectMyAnimationControlerEnabled():Boolean;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N0086EE24_Boolean_Pointer(PFieldD4_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value) else Result:=False;
end;

{ Script:  function GetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer): Boolean }
function GetGameObjectAnimationControlerEnabledByHandle(gohandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N0086EE24_Boolean_Pointer(PFieldD4_Pointer(Obj)^.Value) else Result:=False;
end;

{ Script: procedure SetGameObjectMyAnimationControlerEnabled(enabled: Boolean) }
procedure SetGameObjectMyAnimationControlerEnabled(enabled:Boolean);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N0086EE2C_Void_Pointer_Boolean(PFieldD4_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,enabled);
end;

{ Script: procedure SetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer; enabled: Boolean) }
procedure SetGameObjectAnimationControlerEnabledByHandle(gohandle:Integer;enabled:Boolean);stdcall;
var Obj:PBorrowed006460E0;
begin
 Obj:=PBorrowed006460E0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then Obj^.AtD4.Invoke(enabled);
end;

{ Script:  function GetGameObjectMyPlayerName(): String }
function GetGameObjectMyPlayerName():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007C7E58_AnsiString_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:='';
end;

{ Script:  function GetGameObjectMyCustomName(): String }
function GetGameObjectMyCustomName():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007C7D48_AnsiString_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:='';
end;

{ Script:  function GetGameObjectMyHandle(): Integer }
function GetGameObjectMyHandle():Integer;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N00705D38_Integer_Pointer(N00705944_Pointer_NoArgs) else Result:=0;
end;

{ Script:  function GetGameObjectMyStateMachineActive(): Boolean }
function GetGameObjectMyStateMachineActive():Boolean;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007C3328_Boolean_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:=False;
end;

{ Script:  function GetGameObjectStateMachineActiveByHandle(gohandle: Integer): Boolean }
function GetGameObjectStateMachineActiveByHandle(gohandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007C3328_Boolean_Pointer(Obj) else Result:=False;
end;

{ Script: procedure SetGameObjectMyStateMachineActive(active: Boolean) }
procedure SetGameObjectMyStateMachineActive(active:Boolean);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N007C3338_Void_Pointer_Boolean(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),active);
end;

{ Script: procedure SetGameObjectStateMachineActiveByHandle(gohandle: Integer; active: Boolean) }
procedure SetGameObjectStateMachineActiveByHandle(gohandle:Integer;active:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007C3338_Void_Pointer_Boolean(Obj,active);
end;

{ Script: procedure SetGameObjectTrackPointMovementModeByHandle(gohandle: Integer; const movementmode: String) }
procedure SetGameObjectTrackPointMovementModeByHandle(gohandle:Integer;const movementmode:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PReceiverCC_M007D1AA0_Void_Pointer_Pointer(Obj)^.Value.Invoke(N0084709C_Pointer_AnsiString(movementmode));
end;

{ Script:  function GetGameObjectMyTrackPointCurrentPointIndex(): Integer }
function GetGameObjectMyTrackPointCurrentPointIndex():Integer;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField44_Integer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0;
end;

{ Script:  function GetGameObjectTrackPointCurrentPointIndexByHandle(gohandle: Integer): Integer }
function GetGameObjectTrackPointCurrentPointIndexByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField44_Integer(PFieldCC_Pointer(Obj)^.Value)^.Value else Result:=0;
end;

{ Script: procedure SetGameObjectMyTrackPointCurrentPointIndex(currentpointindex: Integer) }
procedure SetGameObjectMyTrackPointCurrentPointIndex(currentpointindex:Integer);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N007D1D34_Void_Pointer_Integer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,currentpointindex);
end;

{ Script: procedure SetGameObjectTrackPointCurrentPointIndexByHandle(gohandle: Integer; currentpointindex: Integer) }
procedure SetGameObjectTrackPointCurrentPointIndexByHandle(gohandle:Integer;currentpointindex:Integer);stdcall;
var Obj:PBorrowed006463E4;
begin
 Obj:=PBorrowed006463E4(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then Obj^.AtCC.Invoke(currentpointindex);
end;

{ Script:  function GetGameObjectMyTrackPointAnimationNameMove(): String }
function GetGameObjectMyTrackPointAnimationNameMove():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField4C_AnsiString(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:='';
end;

{ Script:  function GetGameObjectTrackPointAnimationNameMoveByHandle(gohandle: Integer): String }
function GetGameObjectTrackPointAnimationNameMoveByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField4C_AnsiString(PFieldCC_AnsiString(Obj)^.Value)^.Value else Result:='';
end;

{ Script: procedure SetGameObjectMyTrackPointAnimationNames(const animationnamemove: String; const animationnamestand: String) }
procedure SetGameObjectMyTrackPointAnimationNames(const animationnamemove:AnsiString;const animationnamestand:AnsiString);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then begin PField4C_AnsiString(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=animationnamemove;PField50_AnsiString(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=animationnamestand; end;
end;

{ Script: procedure SetGameObjectTrackPointAnimationNamesByHandle(gohandle: Integer; const animationnamemove: String; const animationnamestand: String) }
procedure SetGameObjectTrackPointAnimationNamesByHandle(gohandle:Integer;const animationnamemove:AnsiString;const animationnamestand:AnsiString);stdcall;
var Obj:PBorrowed006464D4;
begin
 Obj:=PBorrowed006464D4(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then begin PField4C_AnsiString(Obj^.AtCC)^.Value:=animationnamemove;PField50_AnsiString(Obj^.AtCC)^.Value:=animationnamestand; end;
end;

{ Script:  function GetGameObjectMyTrackPointAnimationNameStand(): String }
function GetGameObjectMyTrackPointAnimationNameStand():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField50_AnsiString(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:='';
end;

{ Script:  function GetGameObjectTrackPointAnimationNameStandByHandle(gohandle: Integer): String }
function GetGameObjectTrackPointAnimationNameStandByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField50_AnsiString(PFieldCC_AnsiString(Obj)^.Value)^.Value else Result:='';
end;

{ Script:  function GetGameObjectMyTrackPointStartPointIndex(): Integer }
function GetGameObjectMyTrackPointStartPointIndex():Integer;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007D1E28_Integer_Pointer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value) else Result:=0;
end;

{ Script:  function GetGameObjectTrackPointStartPointIndexByHandle(gohandle: Integer): Integer }
function GetGameObjectTrackPointStartPointIndexByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007D1E28_Integer_Pointer(PFieldCC_Pointer(Obj)^.Value) else Result:=0;
end;

{ Script:  function GetGameObjectMyTrackPointEndPointIndex(): Integer }
function GetGameObjectMyTrackPointEndPointIndex():Integer;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007D1E2C_Integer_Pointer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value) else Result:=0;
end;

{ Script:  function GetGameObjectTrackPointEndPointIndexByHandle(gohandle: Integer): Integer }
function GetGameObjectTrackPointEndPointIndexByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007D1E2C_Integer_Pointer(PFieldCC_Pointer(Obj)^.Value) else Result:=0;
end;

{ Script: procedure GameObjectTrackPointClearByHandle(gohandle: Integer) }
procedure GameObjectTrackPointClearByHandle(gohandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007D5AC0_Void_Pointer(PFieldCC_Pointer(Obj)^.Value);
end;

{ Script: procedure GameObjectTrackPointDeleteByHandle(gohandle: Integer; ind: Integer) }
procedure GameObjectTrackPointDeleteByHandle(gohandle:Integer;ind:Integer);stdcall;
var Obj:PBorrowed006469F4;
begin
 Obj:=PBorrowed006469F4(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then begin N007D5A8C_Void_Pointer_Integer(Obj^.AtCC,ind);N007D223C_Void_Pointer(Obj^.AtCC); end;
end;

{ Script:  function GetGameObjectMyPositionX(): Float }
function GetGameObjectMyPositionX():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField1C_Single(PField44_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0.0;
end;

{ Script:  function GetGameObjectMyPositionY(): Float }
function GetGameObjectMyPositionY():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField20_Single(PField44_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0.0;
end;

{ Script:  function GetGameObjectMyPositionZ(): Float }
function GetGameObjectMyPositionZ():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField24_Single(PField44_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0.0;
end;

{ Script:  function GetGameObjectPositionYByHandle(gohandle: Integer): Float }
function GetGameObjectPositionYByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField20_Single(PField44_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script:  function GetGameObjectPositionZByHandle(gohandle: Integer): Float }
function GetGameObjectPositionZByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField24_Single(PField44_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script:  function GetGameObjectBoundingSphereByHandle(gohandle: Integer): Float }
function GetGameObjectBoundingSphereByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N004CA7DC_Single_Pointer(Obj) else Result:=0.0;
end;

{ Script: procedure GameObjectMyVirtualMove(distance: Float) }
procedure GameObjectMyVirtualMove(distance:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N007CCA4C_Void_Pointer(N00705D38_Pointer_Pointer_Single(N00705944_Pointer_NoArgs,distance));
end;

{ Script: procedure GameObjectVirtualMoveByHandle(gohandle: Integer; distance: Float) }
procedure GameObjectVirtualMoveByHandle(gohandle:Integer;distance:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007CCA4C_Void_Pointer_Single(Obj,distance);
end;

{ Script: procedure GameObjectVirtualTurnByHandle(gohandle: Integer; angle: Float) }
procedure GameObjectVirtualTurnByHandle(gohandle:Integer;angle:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007CCA74_Void_Pointer_Single(Obj,angle);
end;

{ Script: procedure GameObjectMyVirtualTurn(angle: Float) }
procedure GameObjectMyVirtualTurn(angle:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N007CCA74_Void_Pointer(N00705D38_Pointer_Pointer_Single(N00705944_Pointer_NoArgs,angle));
end;

{ Script: procedure GameObjectMyLift(distance: Float) }
procedure GameObjectMyLift(distance:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N004CACAC_Void_Pointer(N00705D38_Pointer_Pointer_Single(N00705944_Pointer_NoArgs,distance));
end;

{ Script: procedure GameObjectLiftByHandle(gohandle: Integer; distance: Float) }
procedure GameObjectLiftByHandle(gohandle:Integer;distance:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N004CACAC_Void_Pointer_Single(Obj,distance);
end;

{ Script: procedure GameObjectMyMove(distance: Float) }
procedure GameObjectMyMove(distance:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N004CACD4_Void_Pointer(N00705D38_Pointer_Pointer_Single(N00705944_Pointer_NoArgs,distance));
end;

{ Script: procedure GameObjectMoveByHandle(gohandle: Integer; distance: Float) }
procedure GameObjectMoveByHandle(gohandle:Integer;distance:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N004CACD4_Void_Pointer_Single(Obj,distance);
end;

{ Script: procedure GameObjectMyTranslate(tx: Float; ty: Float; tz: Float) }
procedure GameObjectMyTranslate(tx:Single;ty:Single;tz:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N004CC4B8_Void_Pointer(N00705D38_Pointer_Pointer_Single_Single_Single(N00705944_Pointer_NoArgs,tx,ty,tz));
end;

{ Script: procedure GameObjectTranslateByHandle(gohandle: Integer; tx: Float; ty: Float; tz: Float) }
procedure GameObjectTranslateByHandle(gohandle:Integer;tx:Single;ty:Single;tz:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N004CC4B8_Void_Pointer_Single_Single_Single(Obj,tx,ty,tz);
end;

{ Script: procedure GameObjectMyPitch(angle: Float) }
procedure GameObjectMyPitch(angle:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N004CB0C8_Void_Pointer(N00705D38_Pointer_Pointer_Single(N00705944_Pointer_NoArgs,angle));
end;

{ Script: procedure GameObjectPitchByHandle(gohandle: Integer; angle: Float) }
procedure GameObjectPitchByHandle(gohandle:Integer;angle:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N004CB0C8_Void_Pointer_Single(Obj,angle);
end;

{ Script: procedure GameObjectMyRoll(angle: Float) }
procedure GameObjectMyRoll(angle:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N004CB27C_Void_Pointer(N00705D38_Pointer_Pointer_Single(N00705944_Pointer_NoArgs,angle));
end;

{ Script: procedure GameObjectRollByHandle(gohandle: Integer; angle: Float) }
procedure GameObjectRollByHandle(gohandle:Integer;angle:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N004CB27C_Void_Pointer_Single(Obj,angle);
end;

{ Script: procedure GameObjectMyTurn(angle: Float) }
procedure GameObjectMyTurn(angle:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N004CB434_Void_Pointer(N00705D38_Pointer_Pointer_Single(N00705944_Pointer_NoArgs,angle));
end;

{ Script: procedure GameObjectTurnByHandle(gohandle: Integer; angle: Float) }
procedure GameObjectTurnByHandle(gohandle:Integer;angle:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N004CB434_Void_Pointer_Single(Obj,angle);
end;

{ Script: procedure GameObjectMyResetRotations() }
procedure GameObjectMyResetRotations();stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N004CAD30_Void_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs));
end;

{ Script: procedure GameObjectResetRotationsByHandle(gohandle: Integer) }
procedure GameObjectResetRotationsByHandle(gohandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N004CAD30_Void_Pointer(Obj);
end;

{ Script: procedure GameObjectMyResetAndPitchTurnRoll(degx: Float; degy: Float; degz: Float) }
procedure GameObjectMyResetAndPitchTurnRoll(degx:Single;degy:Single;degz:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N004CADB4_Void_Pointer(N00705D38_Pointer_Pointer_Single_Single_Single(N00705944_Pointer_NoArgs,degx,degy,degz));
end;

{ Script: procedure GameObjectResetAndPitchTurnRollByHandle(gohandle: Integer; degx: Float; degy: Float; degz: Float) }
procedure GameObjectResetAndPitchTurnRollByHandle(gohandle:Integer;degx:Single;degy:Single;degz:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N004CADB4_Void_Pointer_Single_Single_Single(Obj,degx,degy,degz);
end;

{ Script: procedure GameObjectMyRotateAbsolute(rx: Float; ry: Float; rz: Float) }
procedure GameObjectMyRotateAbsolute(rx:Single;ry:Single;rz:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N004CAF54_Void_Pointer(N00705D38_Pointer_Pointer_Single_Single_Single(N00705944_Pointer_NoArgs,rx,ry,rz));
end;

{ Script: procedure GameObjectRotateAbsoluteByHandle(gohandle: Integer; rx: Float; ry: Float; rz: Float) }
procedure GameObjectRotateAbsoluteByHandle(gohandle:Integer;rx:Single;ry:Single;rz:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N004CAF54_Void_Pointer_Single_Single_Single(Obj,rx,ry,rz);
end;

{ Script: procedure GameObjectMySlide(distance: Float) }
procedure GameObjectMySlide(distance:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N004CACFC_Void_Pointer(N00705D38_Pointer_Pointer_Single(N00705944_Pointer_NoArgs,distance));
end;

{ Script: procedure GameObjectSlideByHandle(gohandle: Integer; distance: Float) }
procedure GameObjectSlideByHandle(gohandle:Integer;distance:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N004CACFC_Void_Pointer_Single(Obj,distance);
end;

{ Script:  function GetGameObjectMyPitchAngle(): Float }
function GetGameObjectMyPitchAngle():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N004CB5E4_Single_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:=0.0;
end;

{ Script:  function GetGameObjectPitchAngleByHandle(gohandle: Integer): Float }
function GetGameObjectPitchAngleByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N004CB5E4_Single_Pointer(Obj) else Result:=0.0;
end;

{ Script: procedure SetGameObjectMyPitchAngle(pitchangle: Float) }
procedure SetGameObjectMyPitchAngle(pitchangle:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N004CB1B4_Void_Pointer(N00705D38_Pointer_Pointer_Single(N00705944_Pointer_NoArgs,pitchangle));
end;

{ Script: procedure SetGameObjectPitchAngleByHandle(gohandle: Integer; pitchangle: Float) }
procedure SetGameObjectPitchAngleByHandle(gohandle:Integer;pitchangle:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N004CB1B4_Void_Pointer_Single(Obj,pitchangle);
end;

{ Script:  function GetGameObjectMyRollAngle(): Float }
function GetGameObjectMyRollAngle():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N004CB604_Single_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:=0.0;
end;

{ Script:  function GetGameObjectRollAngleByHandle(gohandle: Integer): Float }
function GetGameObjectRollAngleByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N004CB604_Single_Pointer(Obj) else Result:=0.0;
end;

{ Script: procedure SetGameObjectMyRollAngle(rollangle: Float) }
procedure SetGameObjectMyRollAngle(rollangle:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N004CB374_Void_Pointer(N00705D38_Pointer_Pointer_Single(N00705944_Pointer_NoArgs,rollangle));
end;

{ Script: procedure SetGameObjectRollAngleByHandle(gohandle: Integer; rollangle: Float) }
procedure SetGameObjectRollAngleByHandle(gohandle:Integer;rollangle:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N004CB374_Void_Pointer_Single(Obj,rollangle);
end;

{ Script:  function GetGameObjectMyTurnAngle(): Float }
function GetGameObjectMyTurnAngle():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N004CB5F4_Single_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:=0.0;
end;

{ Script:  function GetGameObjectTurnAngleByHandle(gohandle: Integer): Float }
function GetGameObjectTurnAngleByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N004CB5F4_Single_Pointer(Obj) else Result:=0.0;
end;

{ Script: procedure SetGameObjectMyTurnAngle(turnangle: Float) }
procedure SetGameObjectMyTurnAngle(turnangle:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N004CB524_Void_Pointer(N00705D38_Pointer_Pointer_Single(N00705944_Pointer_NoArgs,turnangle));
end;

{ Script: procedure SetGameObjectTurnAngleByHandle(gohandle: Integer; turnangle: Float) }
procedure SetGameObjectTurnAngleByHandle(gohandle:Integer;turnangle:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N004CB524_Void_Pointer_Single(Obj,turnangle);
end;

{ Script: procedure SetGameObjectMyScale(x: Float; y: Float; z: Float) }
procedure SetGameObjectMyScale(x:Single;y:Single;z:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N00890C10_Void_Pointer(PField50_Pointer(N00705D38_Pointer_Pointer_Single_Single_Single(N00705944_Pointer_NoArgs,x,y,z))^.Value);
end;

{ Script: procedure SetGameObjectScaleByHandle(gohandle: Integer; x: Float; y: Float; z: Float) }
procedure SetGameObjectScaleByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PReceiver50_M00890C10_Void_Pointer_Single_Single_Single(Obj)^.Value.Invoke(x,y,z);
end;

{ Script:  function GetGameObjectMyTrackPointMoveStepInterval(): Integer }
function GetGameObjectMyTrackPointMoveStepInterval():Integer;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField2C_Integer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0;
end;

{ Script:  function GetGameObjectTrackPointMoveStepIntervalByHandle(gohandle: Integer): Integer }
function GetGameObjectTrackPointMoveStepIntervalByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField2C_Integer(PFieldCC_Pointer(Obj)^.Value)^.Value else Result:=0;
end;

{ Script: procedure SetGameObjectTrackPointMoveStepIntervalByHandle(gohandle: Integer; movestepinterval: Integer) }
procedure SetGameObjectTrackPointMoveStepIntervalByHandle(gohandle:Integer;movestepinterval:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField2C_Integer(PFieldCC_Pointer(Obj)^.Value)^.Value:=movestepinterval;
end;

{ Script:  function GetGameObjectPositionXByHandle(gohandle: Integer): Float }
function GetGameObjectPositionXByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField1C_Single(PField44_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetGameObjectMyTrackPointMoveStepInterval(movestepinterval: Integer) }
procedure SetGameObjectMyTrackPointMoveStepInterval(movestepinterval:Integer);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then PField2C_Integer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=movestepinterval;
end;

{ Script:  function GetGameObjectMyTrackPointMoveStep(): Float }
function GetGameObjectMyTrackPointMoveStep():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField30_Single(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0.0;
end;

{ Script:  function GetGameObjectTrackPointMoveStepByHandle(gohandle: Integer): Float }
function GetGameObjectTrackPointMoveStepByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField30_Single(PFieldCC_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetGameObjectMyTrackPointMoveStep(movestep: Float) }
procedure SetGameObjectMyTrackPointMoveStep(movestep:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N007D5CF4_Void_Pointer(PFieldCC_Pointer(N00705D38_Pointer_Pointer_Single(N00705944_Pointer_NoArgs,movestep))^.Value);
end;

{ Script: procedure SetGameObjectTrackPointMoveStepByHandle(gohandle: Integer; movestep: Float) }
procedure SetGameObjectTrackPointMoveStepByHandle(gohandle:Integer;movestep:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PReceiverCC_M007D5CF4_Void_Pointer_Single(Obj)^.Value.Invoke(movestep);
end;

{ Script:  function GetGameObjectMyTrackPointTurnStepInterval(): Integer }
function GetGameObjectMyTrackPointTurnStepInterval():Integer;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField34_Integer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0;
end;

{ Script:  function GetGameObjectTrackPointTurnStepIntervalByHandle(gohandle: Integer): Integer }
function GetGameObjectTrackPointTurnStepIntervalByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField34_Integer(PFieldCC_Pointer(Obj)^.Value)^.Value else Result:=0;
end;

{ Script: procedure SetGameObjectMyTrackPointTurnStepInterval(turnstepinterval: Integer) }
procedure SetGameObjectMyTrackPointTurnStepInterval(turnstepinterval:Integer);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then PField34_Integer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=turnstepinterval;
end;

{ Script: procedure SetGameObjectTrackPointTurnStepIntervalByHandle(gohandle: Integer; turnstepinterval: Integer) }
procedure SetGameObjectTrackPointTurnStepIntervalByHandle(gohandle:Integer;turnstepinterval:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField34_Integer(PFieldCC_Pointer(Obj)^.Value)^.Value:=turnstepinterval;
end;

{ Script:  function GetGameObjectMyTrackPointTurnStep(): Float }
function GetGameObjectMyTrackPointTurnStep():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField38_Single(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0.0;
end;

{ Script:  function GetGameObjectTrackPointTurnStepByHandle(gohandle: Integer): Float }
function GetGameObjectTrackPointTurnStepByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField38_Single(PFieldCC_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetGameObjectMyTrackPointTurnStep(turnstep: Float) }
procedure SetGameObjectMyTrackPointTurnStep(turnstep:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then PField38_Single(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=turnstep;
end;

{ Script: procedure SetGameObjectTrackPointTurnStepByHandle(gohandle: Integer; turnstep: Float) }
procedure SetGameObjectTrackPointTurnStepByHandle(gohandle:Integer;turnstep:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField38_Single(PFieldCC_Pointer(Obj)^.Value)^.Value:=turnstep;
end;

{ Script: procedure SetGameObjectTrackPointFollowAutoMovement(gohandle: Integer; bauto: Boolean) }
procedure SetGameObjectTrackPointFollowAutoMovement(gohandle:Integer;bauto:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField134_Boolean(PFieldCC_Pointer(Obj)^.Value)^.Value:=bauto;
end;

{ Script: procedure SetGameObjectTrackPointFollowMinMoveStep(gohandle: Integer; min: Float) }
procedure SetGameObjectTrackPointFollowMinMoveStep(gohandle:Integer;min:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField138_Single(PFieldCC_Pointer(Obj)^.Value)^.Value:=min;
end;

{ Script: procedure SetGameObjectTrackPointFollowMaxMoveStep(gohandle: Integer; max: Float) }
procedure SetGameObjectTrackPointFollowMaxMoveStep(gohandle:Integer;max:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField13C_Single(PFieldCC_Pointer(Obj)^.Value)^.Value:=max;
end;

{ Script: procedure SetGameObjectTrackPointFollowMinTurnStep(gohandle: Integer; min: Float) }
procedure SetGameObjectTrackPointFollowMinTurnStep(gohandle:Integer;min:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField140_Single(PFieldCC_Pointer(Obj)^.Value)^.Value:=min;
end;

{ Script: procedure SetGameObjectTrackPointFollowMaxTurnStep(gohandle: Integer; max: Float) }
procedure SetGameObjectTrackPointFollowMaxTurnStep(gohandle:Integer;max:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField144_Single(PFieldCC_Pointer(Obj)^.Value)^.Value:=max;
end;

{ Script: procedure SetGameObjectTrackPointFollowMoveMaxRange(gohandle: Integer; range: Float) }
procedure SetGameObjectTrackPointFollowMoveMaxRange(gohandle:Integer;range:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField148_Single(PFieldCC_Pointer(Obj)^.Value)^.Value:=range;
end;

{ Script: procedure SetGameObjectTrackPointFollowAnimMove(gohandle: Integer; const s: String) }
procedure SetGameObjectTrackPointFollowAnimMove(gohandle:Integer;const s:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField14C_AnsiString(PFieldCC_Pointer(Obj)^.Value)^.Value:=s;
end;

{ Script: procedure SetGameObjectTrackPointFollowAnimStand(gohandle: Integer; const s: String) }
procedure SetGameObjectTrackPointFollowAnimStand(gohandle:Integer;const s:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField150_AnsiString(PFieldCC_Pointer(Obj)^.Value)^.Value:=s;
end;

{ Script: procedure GameObjectTrackPointClearFollowPointsByHandle(gohandle: Integer) }
procedure GameObjectTrackPointClearFollowPointsByHandle(gohandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007D5DC8_Void_Pointer(PFieldCC_Pointer(Obj)^.Value);
end;

{ Script: procedure SetGameObjectTrackPointFollowTheFlagmanByHandle(gohandle: Integer; aindex: Integer) }
procedure SetGameObjectTrackPointFollowTheFlagmanByHandle(gohandle:Integer;aindex:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField12C_Integer(PFieldCC_Pointer(Obj)^.Value)^.Value:=aindex;
end;

{ Script: procedure SetGameObjectOnStateFollowTargetMoveAway(gohandle: Integer; const aevent: String) }
procedure SetGameObjectOnStateFollowTargetMoveAway(gohandle:Integer;const aevent:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField154_AnsiString(PFieldCC_Pointer(Obj)^.Value)^.Value:=aevent;
end;

{ Script:  function GetGameObjectMyVirtualUpX(): Float }
function GetGameObjectMyVirtualUpX():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PFieldDC_Single(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value else Result:=0.0;
end;

{ Script:  function GetGameObjectMyVirtualUpY(): Float }
function GetGameObjectMyVirtualUpY():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PFieldE0_Single(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value else Result:=0.0;
end;

{ Script:  function GetGameObjectMyVirtualUpZ(): Float }
function GetGameObjectMyVirtualUpZ():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PFieldE4_Single(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value else Result:=0.0;
end;

{ Script:  function GetGameObjectVirtualUpXByHandle(gohandle: Integer): Float }
function GetGameObjectVirtualUpXByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PFieldDC_Single(Obj)^.Value else Result:=0.0;
end;

{ Script:  function GetGameObjectVirtualUpYByHandle(gohandle: Integer): Float }
function GetGameObjectVirtualUpYByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PFieldE0_Single(Obj)^.Value else Result:=0.0;
end;

{ Script:  function GetGameObjectVirtualUpZByHandle(gohandle: Integer): Float }
function GetGameObjectVirtualUpZByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PFieldE4_Single(Obj)^.Value else Result:=0.0;
end;

{ Script:  function GetGameObjectStateTargetPositionXByHandle(gohandle: Integer): Float }
function GetGameObjectStateTargetPositionXByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PFieldB8_Single(Obj)^.Value else Result:=0.0;
end;

{ Script:  function GetGameObjectStateTargetPositionYByHandle(gohandle: Integer): Float }
function GetGameObjectStateTargetPositionYByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PFieldBC_Single(Obj)^.Value else Result:=0.0;
end;

{ Script:  function GetGameObjectStateTargetPositionZByHandle(gohandle: Integer): Float }
function GetGameObjectStateTargetPositionZByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PFieldC0_Single(Obj)^.Value else Result:=0.0;
end;

{ Script:  function GetGameObjectMyStateTargetPositionX(): Float }
function GetGameObjectMyStateTargetPositionX():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PFieldB8_Single(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value else Result:=0.0;
end;

{ Script:  function GetGameObjectMyStateTargetPositionY(): Float }
function GetGameObjectMyStateTargetPositionY():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PFieldBC_Single(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value else Result:=0.0;
end;

{ Script:  function GetGameObjectMyStateTargetPositionZ(): Float }
function GetGameObjectMyStateTargetPositionZ():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PFieldC0_Single(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value else Result:=0.0;
end;

{ Script:  function GetGameObjectMyStateMachineInterval(): Integer }
function GetGameObjectMyStateMachineInterval():Integer;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007C3384_Integer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:=0;
end;

{ Script:  function GetGameObjectStateMachineIntervalByHandle(gohandle: Integer): Integer }
function GetGameObjectStateMachineIntervalByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007C3384_Integer_Pointer(Obj) else Result:=0;
end;

{ Script: procedure SetGameObjectMyStateMachineInterval(interval: Integer) }
procedure SetGameObjectMyStateMachineInterval(interval:Integer);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N007C33E0_Void_Pointer_Integer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),interval);
end;

{ Script: procedure SetGameObjectStateMachineIntervalByHandle(gohandle: Integer; interval: Integer) }
procedure SetGameObjectStateMachineIntervalByHandle(gohandle:Integer;interval:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007C33E0_Void_Pointer_Integer(Obj,interval);
end;

{ Script:  function GetGameObjectMyStateName(): String }
function GetGameObjectMyStateName():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007C342C_AnsiString_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:='';
end;

{ Script:  function GetGameObjectStateNameByHandle(gohandle: Integer): String }
function GetGameObjectStateNameByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007C342C_AnsiString_Pointer(Obj) else Result:='';
end;

{ Script:  function GetGameObjectMyBaseName(): String }
function GetGameObjectMyBaseName():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007C7DB8_AnsiString_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:='';
end;

{ Script:  function GetGameObjectPlayerNameByHandle(gohandle: Integer): String }
function GetGameObjectPlayerNameByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007C7E58_AnsiString_Pointer(Obj) else Result:='';
end;

{ Script:  function GetGameObjectBaseNameByHandle(gohandle: Integer): String }
function GetGameObjectBaseNameByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007C7DB8_AnsiString_Pointer(Obj) else Result:='';
end;

{ Script:  function GetGameObjectCustomNameByHandle(gohandle: Integer): String }
function GetGameObjectCustomNameByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007C7D48_AnsiString_Pointer(Obj) else Result:='';
end;

{ Script: procedure SetGameObjectCustomNameByHandle(gohandle: Integer; const sname: String) }
procedure SetGameObjectCustomNameByHandle(gohandle:Integer;const sname:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007C7D84_Void_Pointer_AnsiString(Obj,sname);
end;

{ Script:  function GetGameObjectMyIndex(): Integer }
function GetGameObjectMyIndex():Integer;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N004CB730_Integer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:=0;
end;

{ Script: procedure SetGameObjectMyPlayerName(const newplayername: String) }
procedure SetGameObjectMyPlayerName(const newplayername:AnsiString);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N007C7E30_Void_Pointer_AnsiString(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),newplayername);
end;

{ Script: procedure SetGameObjectPlayerNameByHandle(gohandle: Integer; const newplayername: String) }
procedure SetGameObjectPlayerNameByHandle(gohandle:Integer;const newplayername:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007C7E30_Void_Pointer_AnsiString(Obj,newplayername);
end;

{ Script: procedure SetGameObjectMyEpsilonDistance(epsilondistance: Float) }
procedure SetGameObjectMyEpsilonDistance(epsilondistance:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then PField3C_Single(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=epsilondistance;
end;

{ Script: procedure SetGameObjectEpsilonDistanceByHandle(gohandle: Integer; epsilondistance: Float) }
procedure SetGameObjectEpsilonDistanceByHandle(gohandle:Integer;epsilondistance:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField3C_Single(PFieldCC_Pointer(Obj)^.Value)^.Value:=epsilondistance;
end;

{ Script: procedure SetGameObjectMyEpsilonAngle(epsilonangle: Float) }
procedure SetGameObjectMyEpsilonAngle(epsilonangle:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then PField40_Single(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=epsilonangle;
end;

{ Script: procedure SetGameObjectEpsilonAngleByHandle(gohandle: Integer; epsilonangle: Float) }
procedure SetGameObjectEpsilonAngleByHandle(gohandle:Integer;epsilonangle:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField40_Single(PFieldCC_Pointer(Obj)^.Value)^.Value:=epsilonangle;
end;

{ Script: procedure SetGameObjectMyOffsetY(y: Float) }
procedure SetGameObjectMyOffsetY(y:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then PField10_Single(PField4C_Pointer(PFieldC8_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value)^.Value:=y;
end;

{ Script: procedure SetGameObjectOffsetYByHandle(gohandle: Integer; y: Float) }
procedure SetGameObjectOffsetYByHandle(gohandle:Integer;y:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField10_Single(PField4C_Pointer(PFieldC8_Pointer(Obj)^.Value)^.Value)^.Value:=y;
end;

{ Script:  function GetGameObjectMyOffsetY: Float }
function GetGameObjectMyOffsetY():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007CA844_Single_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:=0.0;
end;

{ Script:  function GetGameObjectOffsetYByHandle(const gohandle: Integer): Float }
function GetGameObjectOffsetYByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007CA844_Single_Pointer(Obj) else Result:=0.0;
end;

{ Script: procedure SetGameObjectTargetRotatingModeByHandle(gohandle: Integer; const rotatingmode: String) }
procedure SetGameObjectTargetRotatingModeByHandle(gohandle:Integer;const rotatingmode:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PReceiverCC_M007D2788_Void_Pointer_Pointer(Obj)^.Value.Invoke(N008470D4_Pointer_AnsiString(rotatingmode));
end;

{ Script:  function GetGameObjectOnStateFrameChangedByHandle(gohandle: Integer): String }
function GetGameObjectOnStateFrameChangedByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField128_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure SetGameObjectOnStateFrameChangedByHandle(gohandle: Integer; const state: String) }
procedure SetGameObjectOnStateFrameChangedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007D0570_Void_Pointer_AnsiString(Obj,state);
end;

{ Script:  function GetGameObjectMyOnStateFrameChanged(): String }
function GetGameObjectMyOnStateFrameChanged():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField128_AnsiString(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value else Result:='';
end;

{ Script: procedure SetGameObjectMyOnStateFrameChanged(const state: String) }
procedure SetGameObjectMyOnStateFrameChanged(const state:AnsiString);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N007D0570_Void_Pointer_AnsiString(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),state);
end;

{ Script:  function GetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer): String }
function GetGameObjectOnStateEndFrameReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField12C_AnsiString(Obj)^.Value else Result:='';
end;

{ Script: procedure SetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer; const state: String) }
procedure SetGameObjectOnStateEndFrameReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007D05A4_Void_Pointer_AnsiString(Obj,state);
end;

{ Script:  function GetGameObjectMyOnStateEndFrameReached(): String }
function GetGameObjectMyOnStateEndFrameReached():AnsiString;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField12C_AnsiString(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value else Result:='';
end;

{ Script: procedure SetGameObjectMyOnStateEndFrameReached(const state: String) }
procedure SetGameObjectMyOnStateEndFrameReached(const state:AnsiString);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N007D05A4_Void_Pointer_AnsiString(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),state);
end;

{ Script:  function GetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer): String }
function GetGameObjectOnStateStartFrameReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField130_AnsiString(Obj)^.Value else Result:='';
end;

end.
