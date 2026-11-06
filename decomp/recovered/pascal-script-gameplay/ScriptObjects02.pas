unit ScriptObjects02;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptViews,NativeABI;
var NativeClass_00611BB0:Pointer=Pointer($53590000);
function GetGameObjectPositionInWaterByHandle(gohandle:Integer):Boolean;stdcall;
function GetGameObjectCollidedMySTOCountByHandle(gohandle:Integer):Integer;stdcall;
function GetGameObjectMyCollidedMySTOCount():Integer;stdcall;
function GetGameObjectCollidedFrontFriendsCountByHandle(gohandle:Integer):Integer;stdcall;
function GetGameObjectMyCollidedFrontFriendsCount():Integer;stdcall;
procedure SetGameObjectMyRuleCollidedExecFr(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
procedure SetGameObjectMyRuleCollidedExecEn(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
procedure SetGameObjectMyRuleCollidedExecNl(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
procedure SetGameObjectRuleCollidedExecFrByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
procedure SetGameObjectRuleCollidedExecEnByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
procedure SetGameObjectRuleCollidedExecNlByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
procedure SetGameObjectMyRuleUnCollidedExecFr(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
procedure SetGameObjectMyRuleUnCollidedExecEn(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
procedure SetGameObjectMyRuleUnCollidedExecNl(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
procedure SetGameObjectRuleUnCollidedExecFrByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
procedure SetGameObjectRuleUnCollidedExecEnByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
procedure SetGameObjectRuleUnCollidedExecNlByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
procedure SetGameObjectLODActorIndexByHandle(gohandle:Integer;index:Integer);stdcall;
procedure SetGameObjectCollidedTagByHandle(gohandle:Integer;tag:Integer);stdcall;
function GetGameObjectCollidedTagByHandle(gohandle:Integer):Integer;stdcall;
function GetGameObjectUniqueIdByHandle(gohandle:Integer):Integer;stdcall;
function GetGameObjectHandleByUniqueId(uniqueid:Integer):Integer;stdcall;
procedure ClearGameObjectsUniqId();stdcall;
function GameObjectMakeUniqId(gohandle:Integer):Integer;stdcall;
function GetGameObjectRaceNameByHandle(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectMyStatesTag(astatestag:Integer);stdcall;
procedure SetGameObjectStatesTagByHandle(gohandle:Integer;astatestag:Integer);stdcall;
procedure SetGameObjectMyStatesTagDirect(statestag:Integer);stdcall;
procedure SetGameObjectStatesTagDirectByHandle(gohnd:Integer;statestag:Integer);stdcall;
function GetGameObjectMyStatesTag():Integer;stdcall;
function GetGameObjectStatesTagByHandle(gohandle:Integer):Integer;stdcall;
function GetGameObjectMyPrevStatesTag():Integer;stdcall;
function GetGameObjectPrevStatesTagByHandle(gohandle:Integer):Integer;stdcall;
procedure GameObjectSetFrameAnimationByHandle(gohandle:Integer;const frameanimationname:AnsiString;randomoffsetframeanimation:Boolean);stdcall;
procedure GameObjectMySetFBFrameAnimation(const frameanimationname:AnsiString;randomoffsetframeanimation:Boolean);stdcall;
procedure GameObjectSetFBFrameAnimationByHandle(gohandle:Integer;const frameanimationname:AnsiString;randomoffsetframeanimation:Boolean);stdcall;
procedure GameObjectSwitchToFrameAnimationByHandle(gohandle:Integer;const frameanimationname:AnsiString;randomoffsetframeanimation:Boolean);stdcall;
function GetGameObjectActorIndexByHandle(gohandle:Integer):Integer;stdcall;
procedure SetGameObjectActorIndexByHandle(gohandle:Integer;aindex:Integer);stdcall;
function GetGameObjectInLoadStateNameByHandle(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectTrackPointOnStateExtPointReached(gohandle:Integer;const state:AnsiString);stdcall;
function GetGameObjectTrackPointOnStateExtPointReached(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectTrackPointPresetFBAnimationByHandle(gohandle:Integer;const aanim:AnsiString);stdcall;
function GetGameObjectTrackPointPresetFBAnimationByHandle(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectTrackPointOnStatePresetSwitchReached(gohandle:Integer;const state:AnsiString);stdcall;
function GetGameObjectTrackPointOnStatePresetSwitchReached(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectTrackPointExtPointEnabled(gohandle:Integer;enabled:Boolean);stdcall;
function GetGameObjectTrackPointExtPointEnabled(gohandle:Integer):Boolean;stdcall;
procedure SetGameObjectTrackPointCurrentPresetByHandle(gohandle:Integer;const apreset:AnsiString);stdcall;
procedure SetGameObjectTrackPointNewPresetByHandle(gohandle:Integer;const apreset:AnsiString);stdcall;
function GetGameObjectRayCastNormalizeFrameChangedByHandle(gohandle:Integer):Boolean;stdcall;
function GetGameObjectMyRayCastNormalizeFrameChanged():Boolean;stdcall;
procedure GameObjectDoRayCastNormalize(gohandle:Integer;useanimation:Boolean);stdcall;
procedure SetGameObjectAlignmentToFlagmanByHandle(gohandle:Integer;aenabled:Boolean);stdcall;
function GetGameObjectAlignmentToFlagmanByHandle(gohandle:Integer):Boolean;stdcall;
procedure GameObjectTLFToMatrix(gohandle:Integer);stdcall;
procedure GameObjectTLFAnimationStop(gohandle:Integer);stdcall;
procedure AssignTrackPointFromParent(gohandle:Integer);stdcall;
procedure SetGameObjectCIAvoidPointMaxAngleByHandle(gohandle:Integer;maxangle:Single);stdcall;
function GetGameObjectCIMassByHandle(gohandle:Integer):Single;stdcall;
procedure SetGameObjectCIMassByHandle(gohandle:Integer;mass:Single);stdcall;
function GetGameObjectCIIntersectRadiusByHandle(gohandle:Integer):Single;stdcall;
procedure SetGameObjectCIIntersectRadiusByHandle(gohandle:Integer;radius:Single);stdcall;
function GetGameObjectCIMovableByHandle(gohandle:Integer):Boolean;stdcall;
procedure SetGameObjectCIMovableByHandle(gohandle:Integer;movable:Boolean);stdcall;
function GetGameObjectCIMaxCollideCounterByHandle(gohandle:Integer):Integer;stdcall;
procedure SetGameObjectCIMaxCollideCounterByHandle(gohandle:Integer;maxcollidecounter:Integer);stdcall;
function GetGameObjectCIMaxProcessObjectByHandle(hnd:Integer):Integer;stdcall;
procedure SetGameObjectCIMaxProcessObjectByHandle(hnd:Integer;val:Integer);stdcall;
function GetGameObjectCollisionInertiaByHandle(gohandle:Integer):Boolean;stdcall;
procedure SetGameObjectCollisionInertiaByHandle(gohandle:Integer;collisioninertia:Boolean);stdcall;
function GetGameObjectRayCastIntersectEnabledByHandle(gohnd:Integer):Boolean;stdcall;
function GetGameObjectCIMaxDistKoefByHandle(gohnd:Integer):Single;stdcall;
procedure SetGameObjectCIMaxDistKoefByHandle(gohnd:Integer;val:Single);stdcall;
function GetGameObjectCIDeltaStepByHandle(gohnd:Integer):Single;stdcall;
procedure SetGameObjectCIDeltaStepByHandle(gohnd:Integer;val:Single);stdcall;
function GetGameObjectCIRotationSpeedByHandle(gohnd:Integer):Single;stdcall;
procedure SetGameObjectCIRotationSpeedByHandle(gohnd:Integer;val:Single);stdcall;
function GetGameObjectCIStuckAngleByHandle(gohnd:Integer):Single;stdcall;
procedure SetGameObjectCIStuckAngleByHandle(gohnd:Integer;val:Single);stdcall;
function GetGameObjectCIEpsilonAngleByHandle(gohnd:Integer):Single;stdcall;
procedure SetGameObjectCIEpsilonAngleByHandle(gohnd:Integer;val:Single);stdcall;
function GetGameObjectCIEpsilonShiftByHandle(gohnd:Integer):Single;stdcall;
procedure SetGameObjectCIEpsilonShiftByHandle(gohnd:Integer;val:Single);stdcall;
function GetGameObjectCIEpsilonMoveByHandle(gohnd:Integer):Single;stdcall;
procedure SetGameObjectCIEpsilonMoveByHandle(gohnd:Integer;val:Single);stdcall;
function GetGameObjectCIDistExtPointEpsilonByHandle(gohnd:Integer):Single;stdcall;
procedure SetGameObjectCIDistExtPointEpsilonByHandle(gohnd:Integer;val:Single);stdcall;
function GetGameObjectCIBuildExtPointsByHandle(gohandle:Integer):Boolean;stdcall;
procedure SetGameObjectCIBuildExtPointsByHandle(gohandle:Integer;build:Boolean);stdcall;
function GetGameObjectValueIndExistedByHandle(gohandle:Integer;index:Integer):Boolean;stdcall;
function GetGameObjectMyValueIndExisted(index:Integer):Boolean;stdcall;
function GetGameObjectIsParent(gohandle:Integer):Boolean;stdcall;
procedure SetGameObjectUseIdentityMatrix(gohnd:Integer;val:Boolean);stdcall;
function GetGameObjectUseIdentityMatrix(gohnd:Integer):Boolean;stdcall;
procedure SetGameObjectUseNoChildrenRecTransformationChanged(gohnd:Integer;val:Boolean);stdcall;
function GetGameObjectUseNoChildrenRecTransformationChanged(gohnd:Integer):Boolean;stdcall;
procedure GameObjectRequestToDestroyByHandle(gohnd:Integer);stdcall;
procedure SetGameObjectTagPathDataThread(gohandle:Integer;tag:Integer);stdcall;
function GetGameObjectTagPathDataThread(gohandle:Integer):Integer;stdcall;
procedure FreeToPoolGameObjectTimeoutHandle(gohandle:Integer;Timeout:Single);stdcall;
function GetGameObjectRaceTag(gohandle:Integer):Integer;stdcall;
procedure GameObjectResetFrameAnimationBlend(gohandle:Integer);stdcall;
function GetGameObjectParentHandle(gohandle:Integer):Integer;stdcall;
procedure SetGameObjectBVTestEnabledByHandle(gohandle:Integer;val:Boolean);stdcall;
function GetGameObjectBVTestEnabledByHandle(gohandle:Integer):Boolean;stdcall;
procedure SetGameObjectBVTestShpereRadiusByHandle(gohandle:Integer;val:Single);stdcall;
function GetGameObjectBVTestShpereRadiusByHandle(gohandle:Integer):Single;stdcall;
procedure SetGameObjectCollisionPriorityByHandle(gohandle:Integer;aprior:Integer);stdcall;
function GetGameObjectCollisionPriorityByHandle(gohandle:Integer):Integer;stdcall;
function GetGameObjectOnStateDestroyByHandle(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectOnStateDestroyByHandle(gohandle:Integer;const state:AnsiString);stdcall;
function GetGameObjectWantWallCellHandleByHandle(gohandle:Integer):Integer;stdcall;
function GetGameObjectActiveWallCellHandleByHandle(gohandle:Integer):Integer;stdcall;
function GetGameObjectBVUseTrackNodeByHandle(gohandle:Integer):Boolean;stdcall;
procedure SetGameObjectBVUseTrackNodeByHandle(gohandle:Integer;cbvusetracknode:Boolean);stdcall;
procedure SetGameObjectIntervalFactorByHandle(gohandle:Integer;intervalfactor:Single);stdcall;
function GetGameObjectTrackPointCorrectIntervalByHandle(gohnd:Integer):Boolean;stdcall;
procedure SetGameObjectTrackPointCorrectIntervalByHandle(gohnd:Integer;val:Boolean);stdcall;
function GetGameObjectStartFrameByHandle(gohandle:Integer):Integer;stdcall;
function GetGameObjectEndFrameByHandle(gohandle:Integer):Integer;stdcall;
function GetGameObjectCurrentFrameBlendByHandle(gohandle:Integer):Integer;stdcall;
function GetGameObjectMaxFrameBlendByHandle(gohandle:Integer):Integer;stdcall;
procedure SetGameObjectMaxFrameBlendByHandle(gohandle:Integer;maxframeblend:Integer);stdcall;
function GetGameObjectMinFrameBlendByHandle(gohandle:Integer):Integer;stdcall;
procedure SetGameObjectMinFrameBlendByHandle(gohandle:Integer;minframeblend:Integer);stdcall;
function GetGameObjectStartFrameBlendByHandle(gohandle:Integer):Integer;stdcall;
function GetGameObjectEndFrameBlendByHandle(gohandle:Integer):Integer;stdcall;
function GetGameObjectOrignIntervalByHandle(gohandle:Integer):Integer;stdcall;
procedure SetGameObjectOrignIntervalByHandle(gohandle:Integer;origninterval:Integer);stdcall;
function GetGameObjectDeferredFrameBlendByHandle(gohandle:Integer):Boolean;stdcall;
procedure SetGameObjectDeferredFrameBlendByHandle(gohandle:Integer;def:Boolean);stdcall;
procedure SetGameObjectDeferredFramesByHandle(gohandle:Integer;defcurrentframe:Integer;defstartframe:Integer;defendframe:Integer);stdcall;
function GetGameObjectDecalHandleByHandle(gohnd:Integer):Integer;stdcall;
procedure GameObjectTryRootUseNoChildrenRecTransformationByHandle(gohnd:Integer);stdcall;
function GetGameObjectD2ToCamByHandle(hnd:Integer):Single;stdcall;
procedure GameObjectChangeUniqIdByHandle(gohnd:Integer;newid:Integer);stdcall;
function GetGameObjectTrackPointVisibleByHandle(gohnd:Integer):Boolean;stdcall;
procedure SetGameObjectTrackPointVisibleByHandle(gohnd:Integer;val:Boolean);stdcall;
function GetGameObjectMyTrackPointSkipPoints():Boolean;stdcall;
procedure SetGameObjectMyTrackPointSkipPoints(val:Boolean);stdcall;
function GetGameObjectTrackPointSkipPointsByHandle(gohnd:Integer):Boolean;stdcall;
procedure SetGameObjectTrackPointSkipPointsByHandle(gohnd:Integer;val:Boolean);stdcall;
function GetGameObjectMyTrackPointSkipFactor():Single;stdcall;
procedure SetGameObjectMyTrackPointSkipFactor(val:Single);stdcall;
function GetGameObjectTrackPointSkipFactorByHandle(gohnd:Integer):Single;stdcall;
procedure SetGameObjectTrackPointSkipFactorByHandle(gohnd:Integer;val:Single);stdcall;
function GetGameObjectMyTrackPointSkipEpsilon():Single;stdcall;
procedure SetGameObjectMyTrackPointSkipEpsilon(val:Single);stdcall;
function GetGameObjectTrackPointSkipEpsilonByHandle(gohnd:Integer):Single;stdcall;
procedure SetGameObjectTrackPointSkipEpsilonByHandle(gohnd:Integer;val:Single);stdcall;
function GetGameObjectMyTrackPointSkipQuadTree():Integer;stdcall;
procedure SetGameObjectMyTrackPointSkipQuadTree(val:Integer);stdcall;
function GetGameObjectTrackPointSkipQuadTreeByHandle(gohnd:Integer):Integer;stdcall;
procedure SetGameObjectTrackPointSkipQuadTreeByHandle(gohnd:Integer;val:Integer);stdcall;
function GetGameObjectTagFloatByHandle(gohnd:Integer):Single;stdcall;
procedure SetGameObjectTagFloatByHandle(gohnd:Integer;val:Single);stdcall;
function GetLibMaterialTextureFormat(mathnd:Integer):Integer;stdcall;
implementation
{ Script:  function GetGameObjectPositionInWaterByHandle(gohandle: Integer): Boolean }
function GetGameObjectPositionInWaterByHandle(gohandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007CE60C_Boolean_Pointer(Obj) else Result:=False;
end;

{ Script:  function GetGameObjectCollidedMySTOCountByHandle(gohandle: Integer): Integer }
function GetGameObjectCollidedMySTOCountByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007CE744_Integer_Pointer(Obj) else Result:=0;
end;

{ Script:  function GetGameObjectMyCollidedMySTOCount(): Integer }
function GetGameObjectMyCollidedMySTOCount():Integer;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007CE744_Integer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:=0;
end;

{ Script:  function GetGameObjectCollidedFrontFriendsCountByHandle(gohandle: Integer): Integer }
function GetGameObjectCollidedFrontFriendsCountByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007CE6CC_Integer_Pointer(Obj) else Result:=0;
end;

{ Script:  function GetGameObjectMyCollidedFrontFriendsCount(): Integer }
function GetGameObjectMyCollidedFrontFriendsCount():Integer;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007CE6CC_Integer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:=0;
end;

{ Script: procedure SetGameObjectMyRuleCollidedExecFr(cerq: Integer; fov: Float; bignoremovemode: Boolean) }
procedure SetGameObjectMyRuleCollidedExecFr(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then begin N007D02A8_Void_Pointer_Byte(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),Byte(cerq));N007D02D0_Void_Pointer(N00705D38_Pointer_Pointer_Single(N00705944_Pointer_NoArgs,fov));N007D02FC_Void_Pointer_Boolean(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),bignoremovemode); end;
end;

{ Script: procedure SetGameObjectMyRuleCollidedExecEn(cerq: Integer; fov: Float; bignoremovemode: Boolean) }
procedure SetGameObjectMyRuleCollidedExecEn(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then begin N007D031C_Void_Pointer_Byte(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),Byte(cerq));N007D0344_Void_Pointer(N00705D38_Pointer_Pointer_Single(N00705944_Pointer_NoArgs,fov));N007D0370_Void_Pointer_Boolean(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),bignoremovemode); end;
end;

{ Script: procedure SetGameObjectMyRuleCollidedExecNl(cerq: Integer; fov: Float; bignoremovemode: Boolean) }
procedure SetGameObjectMyRuleCollidedExecNl(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then begin N007D0390_Void_Pointer_Byte(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),Byte(cerq));N007D03B8_Void_Pointer(N00705D38_Pointer_Pointer_Single(N00705944_Pointer_NoArgs,fov));N007D03E4_Void_Pointer_Boolean(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),bignoremovemode); end;
end;

{ Script: procedure SetGameObjectRuleCollidedExecFrByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean) }
procedure SetGameObjectRuleCollidedExecFrByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin N007D02A8_Void_Pointer_Byte(Obj,Byte(cerq));N007D02D0_Void_Pointer_Single(Obj,fov);N007D02FC_Void_Pointer_Boolean(Obj,bignoremovemode); end;
end;

{ Script: procedure SetGameObjectRuleCollidedExecEnByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean) }
procedure SetGameObjectRuleCollidedExecEnByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin N007D031C_Void_Pointer_Byte(Obj,Byte(cerq));N007D0344_Void_Pointer_Single(Obj,fov);N007D0370_Void_Pointer_Boolean(Obj,bignoremovemode); end;
end;

{ Script: procedure SetGameObjectRuleCollidedExecNlByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean) }
procedure SetGameObjectRuleCollidedExecNlByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin N007D0390_Void_Pointer_Byte(Obj,Byte(cerq));N007D03B8_Void_Pointer_Single(Obj,fov);N007D03E4_Void_Pointer_Boolean(Obj,bignoremovemode); end;
end;

{ Script: procedure SetGameObjectMyRuleUnCollidedExecFr(cerq: Integer; fov: Float; bignoremovemode: Boolean) }
procedure SetGameObjectMyRuleUnCollidedExecFr(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then begin N007D0404_Void_Pointer_Byte(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),Byte(cerq));N007D042C_Void_Pointer(N00705D38_Pointer_Pointer_Single(N00705944_Pointer_NoArgs,fov));N007D0458_Void_Pointer_Boolean(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),bignoremovemode); end;
end;

{ Script: procedure SetGameObjectMyRuleUnCollidedExecEn(cerq: Integer; fov: Float; bignoremovemode: Boolean) }
procedure SetGameObjectMyRuleUnCollidedExecEn(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then begin N007D0498_Void_Pointer_Byte(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),Byte(cerq));N007D04C0_Void_Pointer(N00705D38_Pointer_Pointer_Single(N00705944_Pointer_NoArgs,fov));N007D04EC_Void_Pointer_Boolean(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),bignoremovemode); end;
end;

{ Script: procedure SetGameObjectMyRuleUnCollidedExecNl(cerq: Integer; fov: Float; bignoremovemode: Boolean) }
procedure SetGameObjectMyRuleUnCollidedExecNl(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then begin N007D050C_Void_Pointer_Byte(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),Byte(cerq));N007D0534_Void_Pointer(N00705D38_Pointer_Pointer_Single(N00705944_Pointer_NoArgs,fov));N007D0560_Void_Pointer_Boolean(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),bignoremovemode); end;
end;

{ Script: procedure SetGameObjectRuleUnCollidedExecFrByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean) }
procedure SetGameObjectRuleUnCollidedExecFrByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin N007D0404_Void_Pointer_Byte(Obj,Byte(cerq));N007D042C_Void_Pointer_Single(Obj,fov);N007D0458_Void_Pointer_Boolean(Obj,bignoremovemode); end;
end;

{ Script: procedure SetGameObjectRuleUnCollidedExecEnByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean) }
procedure SetGameObjectRuleUnCollidedExecEnByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin N007D0498_Void_Pointer_Byte(Obj,Byte(cerq));N007D04C0_Void_Pointer_Single(Obj,fov);N007D04EC_Void_Pointer_Boolean(Obj,bignoremovemode); end;
end;

{ Script: procedure SetGameObjectRuleUnCollidedExecNlByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean) }
procedure SetGameObjectRuleUnCollidedExecNlByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin N007D050C_Void_Pointer_Byte(Obj,Byte(cerq));N007D0534_Void_Pointer_Single(Obj,fov);N007D0560_Void_Pointer_Boolean(Obj,bignoremovemode); end;
end;

{ Script: procedure SetGameObjectLODActorIndexByHandle(gohandle: Integer; index: Integer) }
procedure SetGameObjectLODActorIndexByHandle(gohandle:Integer;index:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007C75C8_Void_Pointer_Integer(Obj,index);
end;

{ Script: procedure SetGameObjectCollidedTagByHandle(gohandle: Integer; tag: Integer) }
procedure SetGameObjectCollidedTagByHandle(gohandle:Integer;tag:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField170_Integer(Obj)^.Value:=tag;
end;

{ Script:  function GetGameObjectCollidedTagByHandle(gohandle: Integer):Integer }
function GetGameObjectCollidedTagByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField170_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function GetGameObjectUniqueIdByHandle(gohandle: Integer): Integer }
function GetGameObjectUniqueIdByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField174_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function GetGameObjectHandleByUniqueId(uniqueid: Integer): Integer }
function GetGameObjectHandleByUniqueId(uniqueid:Integer):Integer;stdcall;
begin

 Result:=N0078FA24_Integer_Pointer_Integer(PField60_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,uniqueid);
end;

{ Script: procedure ClearGameObjectsUniqId }
procedure ClearGameObjectsUniqId();stdcall;
begin

 N00828630_Void_Pointer(N00710238_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
end;

{ Script:  function GameObjectMakeUniqId(gohandle: Integer): Integer }
function GameObjectMakeUniqId(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N00828554_Integer_Pointer_Pointer(N00710238_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),Obj) else Result:=0;
end;

{ Script:  function GetGameObjectRaceNameByHandle(gohandle: Integer): String }
function GetGameObjectRaceNameByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007C7DF4_AnsiString_Pointer(Obj) else Result:='';
end;

{ Script: procedure SetGameObjectMyStatesTag(astatestag: Integer) }
procedure SetGameObjectMyStatesTag(astatestag:Integer);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N007CEE7C_Void_Pointer_Integer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),astatestag);
end;

{ Script: procedure SetGameObjectStatesTagByHandle(gohandle: Integer; astatestag: Integer) }
procedure SetGameObjectStatesTagByHandle(gohandle:Integer;astatestag:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007CEE7C_Void_Pointer_Integer(Obj,astatestag);
end;

{ Script: procedure SetGameObjectMyStatesTagDirect(statestag: Integer) }
procedure SetGameObjectMyStatesTagDirect(statestag:Integer);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then PField188_Integer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=statestag;
end;

{ Script: procedure SetGameObjectStatesTagDirectByHandle(gohnd, statestag: Integer) }
procedure SetGameObjectStatesTagDirectByHandle(gohnd:Integer;statestag:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then PField188_Integer(Obj)^.Value:=statestag;
end;

{ Script:  function GetGameObjectMyStatesTag: Integer }
function GetGameObjectMyStatesTag():Integer;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField188_Integer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value else Result:=0;
end;

{ Script:  function GetGameObjectStatesTagByHandle(gohandle: Integer): Integer }
function GetGameObjectStatesTagByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField188_Integer(Obj)^.Value else Result:=0;
end;

{ Script:  function GetGameObjectMyPrevStatesTag: Integer }
function GetGameObjectMyPrevStatesTag():Integer;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField18C_Integer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value else Result:=0;
end;

{ Script:  function GetGameObjectPrevStatesTagByHandle(gohandle: Integer): Integer }
function GetGameObjectPrevStatesTagByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField18C_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure GameObjectSetFrameAnimationByHandle(gohandle: Integer; const frameanimationname: String; randomoffsetframeanimation: Boolean) }
procedure GameObjectSetFrameAnimationByHandle(gohandle:Integer;const frameanimationname:AnsiString;randomoffsetframeanimation:Boolean);stdcall;
var Obj:PBorrowed0064F408;
begin
 Obj:=PBorrowed0064F408(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then Obj^.AtD4.Invoke(frameanimationname,randomoffsetframeanimation,1);
end;

{ Script: procedure GameObjectMySetFBFrameAnimation(const frameanimationname: String; randomoffsetframeanimation: Boolean) }
procedure GameObjectMySetFBFrameAnimation(const frameanimationname:AnsiString;randomoffsetframeanimation:Boolean);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then N0086FD08_Void_Pointer_AnsiString(PFieldD4_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,frameanimationname);
end;

{ Script: procedure GameObjectSetFBFrameAnimationByHandle(gohandle: Integer; const frameanimationname: String; randomoffsetframeanimation: Boolean) }
procedure GameObjectSetFBFrameAnimationByHandle(gohandle:Integer;const frameanimationname:AnsiString;randomoffsetframeanimation:Boolean);stdcall;
var Obj:PBorrowed0064F464;
begin
 Obj:=PBorrowed0064F464(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then Obj^.AtD4.Invoke(frameanimationname);
end;

{ Script: procedure GameObjectSwitchToFrameAnimationByHandle(gohandle: Integer; const frameanimationname: String; randomoffsetframeanimation: Boolean) }
procedure GameObjectSwitchToFrameAnimationByHandle(gohandle:Integer;const frameanimationname:AnsiString;randomoffsetframeanimation:Boolean);stdcall;
var Obj:PBorrowed0064F4C0;
begin
 Obj:=PBorrowed0064F4C0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then Obj^.AtD4.Invoke(frameanimationname,randomoffsetframeanimation,1);
end;

{ Script:  function GetGameObjectActorIndexByHandle(gohandle: Integer): Integer }
function GetGameObjectActorIndexByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007C749C_Integer_Pointer(Obj) else Result:=0;
end;

{ Script: procedure SetGameObjectActorIndexByHandle(gohandle: Integer; aindex: Integer) }
procedure SetGameObjectActorIndexByHandle(gohandle:Integer;aindex:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007C74AC_Void_Pointer_Integer(Obj,aindex);
end;

{ Script:  function GetGameObjectInLoadStateNameByHandle(gohandle: Integer): String }
function GetGameObjectInLoadStateNameByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField38_AnsiString(PField28_AnsiString(PFieldC8_AnsiString(Obj)^.Value)^.Value)^.Value else Result:='';
end;

{ Script: procedure SetGameObjectTrackPointOnStateExtPointReached(gohandle: Integer; const state: string) }
procedure SetGameObjectTrackPointOnStateExtPointReached(gohandle:Integer;const state:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField68_AnsiString(PFieldCC_Pointer(Obj)^.Value)^.Value:=state;
end;

{ Script:  function GetGameObjectTrackPointOnStateExtPointReached(gohandle: Integer): String }
function GetGameObjectTrackPointOnStateExtPointReached(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField68_AnsiString(PFieldCC_AnsiString(Obj)^.Value)^.Value;
end;

{ Script: procedure SetGameObjectTrackPointPresetFBAnimationByHandle(gohandle: Integer; const aanim: string) }
procedure SetGameObjectTrackPointPresetFBAnimationByHandle(gohandle:Integer;const aanim:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField120_AnsiString(PFieldCC_Pointer(Obj)^.Value)^.Value:=aanim;
end;

{ Script:  function GetGameObjectTrackPointPresetFBAnimationByHandle(gohandle: Integer): String }
function GetGameObjectTrackPointPresetFBAnimationByHandle(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField120_AnsiString(PFieldCC_AnsiString(Obj)^.Value)^.Value else Result:='';
end;

{ Script: procedure SetGameObjectTrackPointOnStatePresetSwitchReached(gohandle: Integer; const state: string) }
procedure SetGameObjectTrackPointOnStatePresetSwitchReached(gohandle:Integer;const state:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField118_AnsiString(PFieldCC_Pointer(Obj)^.Value)^.Value:=state;
end;

{ Script:  function GetGameObjectTrackPointOnStatePresetSwitchReached(gohandle: Integer): String }
function GetGameObjectTrackPointOnStatePresetSwitchReached(gohandle:Integer):AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField118_AnsiString(PFieldCC_AnsiString(Obj)^.Value)^.Value;
end;

{ Script: procedure SetGameObjectTrackPointExtPointEnabled(gohandle: Integer; enabled: boolean) }
procedure SetGameObjectTrackPointExtPointEnabled(gohandle:Integer;enabled:Boolean);stdcall;
var Obj:PBorrowed006504D4;
begin
 Obj:=PBorrowed006504D4(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then Obj^.AtCC.Invoke(enabled);
end;

{ Script:  function GetGameObjectTrackPointExtPointEnabled(gohandle: Integer): boolean }
function GetGameObjectTrackPointExtPointEnabled(gohandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField1C_Boolean(PFieldCC_Pointer(Obj)^.Value)^.Value;
end;

{ Script: procedure SetGameObjectTrackPointCurrentPresetByHandle(gohandle: Integer; const apreset: string) }
procedure SetGameObjectTrackPointCurrentPresetByHandle(gohandle:Integer;const apreset:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PReceiverCC_M007D2144_Void_Pointer_Pointer(Obj)^.Value.Invoke(N00872708_Pointer_Pointer_AnsiString(PField158_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,apreset));
end;

{ Script: procedure SetGameObjectTrackPointNewPresetByHandle(gohandle: Integer; const apreset: string) }
procedure SetGameObjectTrackPointNewPresetByHandle(gohandle:Integer;const apreset:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PReceiverCC_M007D20F8_Void_Pointer_Pointer(Obj)^.Value.Invoke(N00872708_Pointer_Pointer_AnsiString(PField158_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,apreset));
end;

{ Script:  function GetGameObjectRayCastNormalizeFrameChangedByHandle(gohandle: Integer): Boolean }
function GetGameObjectRayCastNormalizeFrameChangedByHandle(gohandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=(PField112_Word(Obj)^.Value<>0) else Result:=False;
end;

{ Script:  function GetGameObjectMyRayCastNormalizeFrameChanged: Boolean }
function GetGameObjectMyRayCastNormalizeFrameChanged():Boolean;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=(PField112_Word(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>0) else Result:=False;
end;

{ Script: procedure GameObjectDoRayCastNormalize(gohandle: Integer; const useanimation: Boolean) }
procedure GameObjectDoRayCastNormalize(gohandle:Integer;useanimation:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007CEF80_Void_Pointer_Pointer_Boolean(Obj,N007C772C_Pointer_Pointer(Obj),useanimation);
end;

{ Script: procedure SetGameObjectAlignmentToFlagmanByHandle(gohandle: Integer; aenabled: Boolean) }
procedure SetGameObjectAlignmentToFlagmanByHandle(gohandle:Integer;aenabled:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField114_Boolean(PFieldCC_Pointer(Obj)^.Value)^.Value:=aenabled;
end;

{ Script:  function GetGameObjectAlignmentToFlagmanByHandle(gohandle: Integer): Boolean }
function GetGameObjectAlignmentToFlagmanByHandle(gohandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField114_Boolean(PFieldCC_Pointer(Obj)^.Value)^.Value else Result:=False;
end;

{ Script: procedure GameObjectTLFToMatrix(const gohandle: Integer) }
procedure GameObjectTLFToMatrix(gohandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007CF588_Void_Pointer(Obj);
end;

{ Script: procedure GameObjectTLFAnimationStop(const gohandle: Integer) }
procedure GameObjectTLFAnimationStop(gohandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007CF808_Void_Pointer(Obj);
end;

{ Script: procedure AssignTrackPointFromParent(const gohandle: Integer) }
procedure AssignTrackPointFromParent(gohandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007CF89C_Void_Pointer(Obj);
end;

{ Script: procedure SetGameObjectCIAvoidPointMaxAngleByHandle(const gohandle: Integer; maxangle: Float) }
procedure SetGameObjectCIAvoidPointMaxAngleByHandle(gohandle:Integer;maxangle:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then PField34_Single(PField198_Pointer(Obj)^.Value)^.Value:=maxangle;
end;

{ Script:  function GetGameObjectCIMassByHandle(const gohandle: Integer): Float }
function GetGameObjectCIMassByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then Result:=PFieldC_Single(PField198_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetGameObjectCIMassByHandle(const gohandle: Integer; mass: Float) }
procedure SetGameObjectCIMassByHandle(gohandle:Integer;mass:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then PFieldC_Single(PField198_Pointer(Obj)^.Value)^.Value:=mass;
end;

{ Script:  function GetGameObjectCIIntersectRadiusByHandle(const gohandle: Integer): Float }
function GetGameObjectCIIntersectRadiusByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then Result:=PField10_Single(PField198_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetGameObjectCIIntersectRadiusByHandle(const gohandle: Integer; radius: Float) }
procedure SetGameObjectCIIntersectRadiusByHandle(gohandle:Integer;radius:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then PField10_Single(PField198_Pointer(Obj)^.Value)^.Value:=radius;
end;

{ Script:  function GetGameObjectCIMovableByHandle(const gohandle: Integer): Boolean }
function GetGameObjectCIMovableByHandle(gohandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then Result:=PField8_Boolean(PField198_Pointer(Obj)^.Value)^.Value else Result:=False;
end;

{ Script: procedure SetGameObjectCIMovableByHandle(const gohandle: Integer; movable: Boolean) }
procedure SetGameObjectCIMovableByHandle(gohandle:Integer;movable:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then PField8_Boolean(PField198_Pointer(Obj)^.Value)^.Value:=movable;
end;

{ Script:  function GetGameObjectCIMaxCollideCounterByHandle(const gohandle: Integer): Integer }
function GetGameObjectCIMaxCollideCounterByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then Result:=PField38_Integer(PField198_Pointer(Obj)^.Value)^.Value else Result:=0;
end;

{ Script: procedure SetGameObjectCIMaxCollideCounterByHandle(const gohandle, maxcollidecounter: Integer) }
procedure SetGameObjectCIMaxCollideCounterByHandle(gohandle:Integer;maxcollidecounter:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then PField38_Integer(PField198_Pointer(Obj)^.Value)^.Value:=maxcollidecounter;
end;

{ Script:  function GetGameObjectCIMaxProcessObjectByHandle(const hnd: Integer): Integer }
function GetGameObjectCIMaxProcessObjectByHandle(hnd:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,hnd);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then Result:=PField40_Integer(PField198_Pointer(Obj)^.Value)^.Value else Result:=0;
end;

{ Script: procedure SetGameObjectCIMaxProcessObjectByHandle(const hnd, val: Integer) }
procedure SetGameObjectCIMaxProcessObjectByHandle(hnd:Integer;val:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,hnd);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then PField40_Integer(PField198_Pointer(Obj)^.Value)^.Value:=val;
end;

{ Script:  function GetGameObjectCollisionInertiaByHandle(const gohandle: Integer): Boolean }
function GetGameObjectCollisionInertiaByHandle(gohandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField19C_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetGameObjectCollisionInertiaByHandle(const gohandle: Integer; collisioninertia: Boolean) }
procedure SetGameObjectCollisionInertiaByHandle(gohandle:Integer;collisioninertia:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007CFA24_Void_Pointer_Boolean(Obj,collisioninertia);
end;

{ Script:  function GetGameObjectRayCastIntersectEnabledByHandle(const gohnd: Integer): Boolean }
function GetGameObjectRayCastIntersectEnabledByHandle(gohnd:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then Result:=N007CCFF8_Boolean_Pointer(Obj) else Result:=False;
end;

{ Script:  function GetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer): Float }
function GetGameObjectCIMaxDistKoefByHandle(gohnd:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then Result:=PField14_Single(PField198_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer; val: Float) }
procedure SetGameObjectCIMaxDistKoefByHandle(gohnd:Integer;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then PField14_Single(PField198_Pointer(Obj)^.Value)^.Value:=val;
end;

{ Script:  function GetGameObjectCIDeltaStepByHandle(const gohnd: Integer): Float }
function GetGameObjectCIDeltaStepByHandle(gohnd:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then Result:=PField18_Single(PField198_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetGameObjectCIDeltaStepByHandle(const gohnd: Integer; val: Float) }
procedure SetGameObjectCIDeltaStepByHandle(gohnd:Integer;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then PField18_Single(PField198_Pointer(Obj)^.Value)^.Value:=val;
end;

{ Script:  function GetGameObjectCIRotationSpeedByHandle(const gohnd: Integer): Float }
function GetGameObjectCIRotationSpeedByHandle(gohnd:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then Result:=PField1C_Single(PField198_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetGameObjectCIRotationSpeedByHandle(const gohnd: Integer; val: Float) }
procedure SetGameObjectCIRotationSpeedByHandle(gohnd:Integer;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then PField1C_Single(PField198_Pointer(Obj)^.Value)^.Value:=val;
end;

{ Script:  function GetGameObjectCIStuckAngleByHandle(const gohnd: Integer): Float }
function GetGameObjectCIStuckAngleByHandle(gohnd:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then Result:=PField20_Single(PField198_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetGameObjectCIStuckAngleByHandle(const gohnd: Integer; val: Float) }
procedure SetGameObjectCIStuckAngleByHandle(gohnd:Integer;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then PField20_Single(PField198_Pointer(Obj)^.Value)^.Value:=val;
end;

{ Script:  function GetGameObjectCIEpsilonAngleByHandle(const gohnd: Integer): Float }
function GetGameObjectCIEpsilonAngleByHandle(gohnd:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then Result:=PField24_Single(PField198_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetGameObjectCIEpsilonAngleByHandle(const gohnd: Integer; val: Float) }
procedure SetGameObjectCIEpsilonAngleByHandle(gohnd:Integer;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then PField24_Single(PField198_Pointer(Obj)^.Value)^.Value:=val;
end;

{ Script:  function GetGameObjectCIEpsilonShiftByHandle(const gohnd: Integer): Float }
function GetGameObjectCIEpsilonShiftByHandle(gohnd:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then Result:=PField28_Single(PField198_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetGameObjectCIEpsilonShiftByHandle(const gohnd: Integer; val: Float) }
procedure SetGameObjectCIEpsilonShiftByHandle(gohnd:Integer;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then PField28_Single(PField198_Pointer(Obj)^.Value)^.Value:=val;
end;

{ Script:  function GetGameObjectCIEpsilonMoveByHandle(const gohnd: Integer): Float }
function GetGameObjectCIEpsilonMoveByHandle(gohnd:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then Result:=PField2C_Single(PField198_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetGameObjectCIEpsilonMoveByHandle(const gohnd: Integer; val: Float) }
procedure SetGameObjectCIEpsilonMoveByHandle(gohnd:Integer;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then PField2C_Single(PField198_Pointer(Obj)^.Value)^.Value:=val;
end;

{ Script:  function GetGameObjectCIDistExtPointEpsilonByHandle(const gohnd: Integer): Float }
function GetGameObjectCIDistExtPointEpsilonByHandle(gohnd:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then Result:=PField30_Single(PField198_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetGameObjectCIDistExtPointEpsilonByHandle(const gohnd: Integer; val: Float) }
procedure SetGameObjectCIDistExtPointEpsilonByHandle(gohnd:Integer;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if (Obj<>nil) and (PField19C_Boolean(Obj)^.Value) then PField30_Single(PField198_Pointer(Obj)^.Value)^.Value:=val;
end;

{ Script:  function GetGameObjectCIBuildExtPointsByHandle(const gohandle: Integer): Boolean }
function GetGameObjectCIBuildExtPointsByHandle(gohandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField3C_Boolean(PField198_Pointer(Obj)^.Value)^.Value else Result:=False;
end;

{ Script: procedure SetGameObjectCIBuildExtPointsByHandle(const gohandle: Integer; build: Boolean) }
procedure SetGameObjectCIBuildExtPointsByHandle(gohandle:Integer;build:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField3C_Boolean(PField198_Pointer(Obj)^.Value)^.Value:=build;
end;

{ Script:  function GetGameObjectValueIndExistedByHandle(const gohandle: Integer; index: Integer): Boolean }
function GetGameObjectValueIndExistedByHandle(gohandle:Integer;index:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N00864524_Boolean_Pointer_Integer(N007C32EC_Pointer_Pointer(Obj),index) else Result:=False;
end;

{ Script:  function GetGameObjectMyValueIndExisted(const index: Integer): Boolean }
function GetGameObjectMyValueIndExisted(index:Integer):Boolean;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N00864524_Boolean_Pointer_Integer(N007C32EC_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)),index) else Result:=False;
end;

{ Script:  function GetGameObjectIsParent(const gohandle: Integer): Boolean }
function GetGameObjectIsParent(gohandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PFieldA0_Boolean(Obj)^.Value else Result:=False;
end;

{ Script: procedure SetGameObjectUseIdentityMatrix(const gohnd: Integer; const val: Boolean) }
procedure SetGameObjectUseIdentityMatrix(gohnd:Integer;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then N004C9DF0_Void_Pointer_Boolean(Obj,val);
end;

{ Script:  function GetGameObjectUseIdentityMatrix(const gohnd: Integer): Boolean }
function GetGameObjectUseIdentityMatrix(gohnd:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then Result:=N004C9DE8_Boolean_Pointer(Obj) else Result:=False;
end;

{ Script: procedure SetGameObjectUseNoChildrenRecTransformationChanged(const gohnd: Integer; const val: Boolean) }
procedure SetGameObjectUseNoChildrenRecTransformationChanged(gohnd:Integer;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then N004C9E38_Void_Pointer_Boolean(Obj,val);
end;

{ Script:  function GetGameObjectUseNoChildrenRecTransformationChanged(const gohnd: Integer): Boolean }
function GetGameObjectUseNoChildrenRecTransformationChanged(gohnd:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then Result:=N004C9E30_Boolean_Pointer(Obj) else Result:=False;
end;

{ Script: procedure GameObjectRequestToDestroyByHandle(const gohnd: Integer) }
procedure GameObjectRequestToDestroyByHandle(gohnd:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then N00731E5C_Void_Pointer_Pointer(PField6C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value,Obj);
end;

{ Script: procedure SetGameObjectTagPathDataThread(const gohandle, tag: Integer) }
procedure SetGameObjectTagPathDataThread(gohandle:Integer;tag:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField1A4_Integer(Obj)^.Value:=tag;
end;

{ Script:  function GetGameObjectTagPathDataThread(const gohandle: Integer): Integer }
function GetGameObjectTagPathDataThread(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField1A4_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure FreeToPoolGameObjectTimeoutHandle(gohandle: Integer; Timeout: Float) }
procedure FreeToPoolGameObjectTimeoutHandle(gohandle:Integer;Timeout:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PFieldC_Single(N004C4A80_Pointer_Pointer_Pointer(N004CC3E4_Pointer_Pointer(Obj),NativeClass_00611BB0))^.Value:=Timeout;
end;

{ Script:  function GetGameObjectRaceTag(gohandle: Integer): Integer }
function GetGameObjectRaceTag(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PFieldC_Integer(N007C73FC_Pointer_Pointer(Obj))^.Value else Result:=0;
end;

{ Script: procedure GameObjectResetFrameAnimationBlend(gohandle: Integer) }
procedure GameObjectResetFrameAnimationBlend(gohandle:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007C8170_Void_Pointer(Obj);
end;

{ Script:  function GetGameObjectParentHandle(gohandle: Integer): Integer }
function GetGameObjectParentHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField58_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure SetGameObjectBVTestEnabledByHandle(gohandle: Integer; val: Boolean) }
procedure SetGameObjectBVTestEnabledByHandle(gohandle:Integer;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007CD140_Void_Pointer_Boolean(Obj,val);
end;

{ Script:  function GetGameObjectBVTestEnabledByHandle(gohandle: Integer): Boolean }
function GetGameObjectBVTestEnabledByHandle(gohandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007CD0D0_Boolean_Pointer(Obj) else Result:=False;
end;

{ Script: procedure SetGameObjectBVTestShpereRadiusByHandle(gohandle: Integer; val: Float) }
procedure SetGameObjectBVTestShpereRadiusByHandle(gohandle:Integer;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007CD170_Void_Pointer_Single(Obj,val);
end;

{ Script:  function GetGameObjectBVTestShpereRadiusByHandle(gohandle: Integer): Float }
function GetGameObjectBVTestShpereRadiusByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007CD104_Single_Pointer(Obj) else Result:=0.0;
end;

{ Script: procedure SetGameObjectCollisionPriorityByHandle(gohandle: Integer; aprior: Integer) }
procedure SetGameObjectCollisionPriorityByHandle(gohandle:Integer;aprior:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then N007CFEBC_Void_Pointer_Integer(Obj,aprior);
end;

{ Script:  function GetGameObjectCollisionPriorityByHandle(gohandle: Integer): Integer }
function GetGameObjectCollisionPriorityByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007CFEA4_Integer_Pointer(Obj) else Result:=0;
end;

{ Script:  function GetGameObjectOnStateDestroyByHandle(const gohandle: Integer): String }
function GetGameObjectOnStateDestroyByHandle(gohandle:Integer):AnsiString;stdcall;
label Missing;
var Obj:PBorrowed00655A34;
begin
 Obj:=PBorrowed00655A34(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if not (Obj<>nil) then goto Missing;
 if not (N007C330C_Boolean_Pointer(Obj)) then goto Missing;
 Result:=PField18_AnsiString(PField28_AnsiString(Obj^.AtC8)^.Value)^.Value;
 Exit;
Missing: Result:='';
end;

{ Script: procedure SetGameObjectOnStateDestroyByHandle(const gohandle: Integer; const state: String) }
procedure SetGameObjectOnStateDestroyByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin if N007C330C_Boolean_Pointer(Obj) then begin PField18_AnsiString(PField28_Pointer(PFieldC8_Pointer(Obj)^.Value)^.Value)^.Value:=state; end; end;
end;

{ Script:  function GetGameObjectWantWallCellHandleByHandle(const gohandle: Integer): Integer }
function GetGameObjectWantWallCellHandleByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField160_Integer(PFieldCC_Pointer(Obj)^.Value)^.Value else Result:=0;
end;

{ Script:  function GetGameObjectActiveWallCellHandleByHandle(const gohandle: Integer): Integer }
function GetGameObjectActiveWallCellHandleByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField15C_Integer(PFieldCC_Pointer(Obj)^.Value)^.Value else Result:=0;
end;

{ Script:  function GetGameObjectBVUseTrackNodeByHandle(const gohandle: Integer): Boolean }
function GetGameObjectBVUseTrackNodeByHandle(gohandle:Integer):Boolean;stdcall;
label Missing;
var Obj:PBorrowed00655DFC;
begin
 Obj:=PBorrowed00655DFC(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if not (Obj<>nil) then goto Missing;
 if not (N007CD02C_Boolean_Pointer(Obj)) then goto Missing;
 Result:=PField85_Boolean(PField1C_Pointer(Obj^.AtC8)^.Value)^.Value;
 Exit;
Missing: Result:=False;
end;

{ Script: procedure SetGameObjectBVUseTrackNodeByHandle(const gohandle: Integer; const cbvusetracknode: Boolean) }
procedure SetGameObjectBVUseTrackNodeByHandle(gohandle:Integer;cbvusetracknode:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin if N007CD02C_Boolean_Pointer(Obj) then begin PField85_Boolean(PField1C_Pointer(PFieldC8_Pointer(Obj)^.Value)^.Value)^.Value:=cbvusetracknode; end; end;
end;

{ Script: procedure SetGameObjectIntervalFactorByHandle(const gohandle: Integer; const intervalfactor: Float) }
procedure SetGameObjectIntervalFactorByHandle(gohandle:Integer;intervalfactor:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PFieldF8_Single(PFieldA4_Pointer(Obj)^.Value)^.Value:=intervalfactor;
end;

{ Script:  function GetGameObjectTrackPointCorrectIntervalByHandle(const gohnd: Integer): Boolean }
function GetGameObjectTrackPointCorrectIntervalByHandle(gohnd:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then Result:=PField108_Boolean(PFieldCC_Pointer(Obj)^.Value)^.Value else Result:=False;
end;

{ Script: procedure SetGameObjectTrackPointCorrectIntervalByHandle(const gohnd: Integer; const val: Boolean) }
procedure SetGameObjectTrackPointCorrectIntervalByHandle(gohnd:Integer;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then PField108_Boolean(PFieldCC_Pointer(Obj)^.Value)^.Value:=val;
end;

{ Script:  function GetGameObjectStartFrameByHandle(const gohandle: Integer): Integer }
function GetGameObjectStartFrameByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007C76EC_Integer_Pointer(Obj) else Result:=0;
end;

{ Script:  function GetGameObjectEndFrameByHandle(const gohandle: Integer): Integer }
function GetGameObjectEndFrameByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007C770C_Integer_Pointer(Obj) else Result:=0;
end;

{ Script:  function GetGameObjectCurrentFrameBlendByHandle(const gohandle: Integer): Integer }
function GetGameObjectCurrentFrameBlendByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007C774C_Integer_Pointer(Obj) else Result:=0;
end;

{ Script:  function GetGameObjectMaxFrameBlendByHandle(const gohandle: Integer): Integer }
function GetGameObjectMaxFrameBlendByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PFieldC0_Integer(PFieldA4_Pointer(Obj)^.Value)^.Value else Result:=0;
end;

{ Script: procedure SetGameObjectMaxFrameBlendByHandle(const gohandle, maxframeblend: Integer) }
procedure SetGameObjectMaxFrameBlendByHandle(gohandle:Integer;maxframeblend:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PFieldC0_Integer(PFieldA4_Pointer(Obj)^.Value)^.Value:=maxframeblend;
end;

{ Script:  function GetGameObjectMinFrameBlendByHandle(const gohandle: Integer): Integer }
function GetGameObjectMinFrameBlendByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PFieldC4_Integer(PFieldA4_Pointer(Obj)^.Value)^.Value else Result:=0;
end;

{ Script: procedure SetGameObjectMinFrameBlendByHandle(const gohandle, minframeblend: Integer) }
procedure SetGameObjectMinFrameBlendByHandle(gohandle:Integer;minframeblend:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PFieldC4_Integer(PFieldA4_Pointer(Obj)^.Value)^.Value:=minframeblend;
end;

{ Script:  function GetGameObjectStartFrameBlendByHandle(const gohandle: Integer): Integer }
function GetGameObjectStartFrameBlendByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PFieldC8_Integer(PFieldA4_Pointer(Obj)^.Value)^.Value else Result:=0;
end;

{ Script:  function GetGameObjectEndFrameBlendByHandle(const gohandle: Integer): Integer }
function GetGameObjectEndFrameBlendByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PFieldCC_Integer(PFieldA4_Pointer(Obj)^.Value)^.Value else Result:=0;
end;

{ Script:  function GetGameObjectOrignIntervalByHandle(const gohandle: Integer): Integer }
function GetGameObjectOrignIntervalByHandle(gohandle:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField100_Integer(N007C76A8_Pointer_Pointer(Obj))^.Value else Result:=0;
end;

{ Script: procedure SetGameObjectOrignIntervalByHandle(const gohandle, origninterval: Integer) }
procedure SetGameObjectOrignIntervalByHandle(gohandle:Integer;origninterval:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField100_Integer(N007C76A8_Pointer_Pointer(Obj))^.Value:=origninterval;
end;

{ Script:  function GetGameObjectDeferredFrameBlendByHandle(const gohandle: Integer): Boolean }
function GetGameObjectDeferredFrameBlendByHandle(gohandle:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=PField128_Boolean(PFieldA4_Pointer(Obj)^.Value)^.Value else Result:=False;
end;

{ Script: procedure SetGameObjectDeferredFrameBlendByHandle(const gohandle: Integer; const def: Boolean) }
procedure SetGameObjectDeferredFrameBlendByHandle(gohandle:Integer;def:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then PField128_Boolean(PFieldA4_Pointer(Obj)^.Value)^.Value:=def;
end;

{ Script: procedure SetGameObjectDeferredFramesByHandle(const gohandle: Integer; const defcurrentframe, defstartframe, defendframe: Integer) }
procedure SetGameObjectDeferredFramesByHandle(gohandle:Integer;defcurrentframe:Integer;defstartframe:Integer;defendframe:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin PField12C_Integer(PFieldA4_Pointer(Obj)^.Value)^.Value:=defcurrentframe;PField130_Integer(PFieldA4_Pointer(Obj)^.Value)^.Value:=defstartframe;PField134_Integer(PFieldA4_Pointer(Obj)^.Value)^.Value:=defendframe; end;
end;

{ Script:  function GetGameObjectDecalHandleByHandle(const gohnd: Integer): Integer }
function GetGameObjectDecalHandleByHandle(gohnd:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then Result:=PFieldD8_Integer(Obj)^.Value else Result:=0;
end;

{ Script: procedure GameObjectTryRootUseNoChildrenRecTransformationByHandle(const gohnd: Integer) }
procedure GameObjectTryRootUseNoChildrenRecTransformationByHandle(gohnd:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then N007CFDA0_Void_Pointer(Obj);
end;

{ Script:  function GetGameObjectD2ToCamByHandle(const hnd: Integer): Float }
function GetGameObjectD2ToCamByHandle(hnd:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,hnd);
 if (Obj<>nil) and (PFieldA0_Boolean(Obj)^.Value) then Result:=PField60_Single(PField98_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure GameObjectChangeUniqIdByHandle(const gohnd, newid: Integer) }
procedure GameObjectChangeUniqIdByHandle(gohnd:Integer;newid:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then N00828694_Void_Pointer_Pointer_Integer(N00710238_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),Obj,newid);
end;

{ Script:  function GetGameObjectTrackPointVisibleByHandle(const gohnd: Integer): Boolean }
function GetGameObjectTrackPointVisibleByHandle(gohnd:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then Result:=PField4_Boolean(PFieldCC_Pointer(Obj)^.Value)^.Value else Result:=False;
end;

{ Script: procedure SetGameObjectTrackPointVisibleByHandle(const gohnd: Integer; const val: Boolean) }
procedure SetGameObjectTrackPointVisibleByHandle(gohnd:Integer;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then PField4_Boolean(PFieldCC_Pointer(Obj)^.Value)^.Value:=val;
end;

{ Script:  function GetGameObjectMyTrackPointSkipPoints: Boolean }
function GetGameObjectMyTrackPointSkipPoints():Boolean;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField168_Boolean(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=False;
end;

{ Script: procedure SetGameObjectMyTrackPointSkipPoints(const val: Boolean) }
procedure SetGameObjectMyTrackPointSkipPoints(val:Boolean);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then PField168_Boolean(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=val;
end;

{ Script:  function GetGameObjectTrackPointSkipPointsByHandle(const gohnd: Integer): Boolean }
function GetGameObjectTrackPointSkipPointsByHandle(gohnd:Integer):Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then Result:=PField168_Boolean(PFieldCC_Pointer(Obj)^.Value)^.Value else Result:=False;
end;

{ Script: procedure SetGameObjectTrackPointSkipPointsByHandle(const gohnd: Integer; const val: Boolean) }
procedure SetGameObjectTrackPointSkipPointsByHandle(gohnd:Integer;val:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then PField168_Boolean(PFieldCC_Pointer(Obj)^.Value)^.Value:=val;
end;

{ Script:  function GetGameObjectMyTrackPointSkipFactor: Float }
function GetGameObjectMyTrackPointSkipFactor():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField16C_Single(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetGameObjectMyTrackPointSkipFactor(const val: Float) }
procedure SetGameObjectMyTrackPointSkipFactor(val:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then PField16C_Single(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=val;
end;

{ Script:  function GetGameObjectTrackPointSkipFactorByHandle(const gohnd: Integer): Float }
function GetGameObjectTrackPointSkipFactorByHandle(gohnd:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then Result:=PField16C_Single(PFieldCC_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetGameObjectTrackPointSkipFactorByHandle(const gohnd: Integer; const val: Float) }
procedure SetGameObjectTrackPointSkipFactorByHandle(gohnd:Integer;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then PField16C_Single(PFieldCC_Pointer(Obj)^.Value)^.Value:=val;
end;

{ Script:  function GetGameObjectMyTrackPointSkipEpsilon: Float }
function GetGameObjectMyTrackPointSkipEpsilon():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField170_Single(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetGameObjectMyTrackPointSkipEpsilon(const val: Float) }
procedure SetGameObjectMyTrackPointSkipEpsilon(val:Single);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then PField170_Single(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=val;
end;

{ Script:  function GetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer): Float }
function GetGameObjectTrackPointSkipEpsilonByHandle(gohnd:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then Result:=PField170_Single(PFieldCC_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer; const val: Float) }
procedure SetGameObjectTrackPointSkipEpsilonByHandle(gohnd:Integer;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then PField170_Single(PFieldCC_Pointer(Obj)^.Value)^.Value:=val;
end;

{ Script:  function GetGameObjectMyTrackPointSkipQuadTree: Integer }
function GetGameObjectMyTrackPointSkipQuadTree():Integer;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField174_Integer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0;
end;

{ Script: procedure SetGameObjectMyTrackPointSkipQuadTree(const val: Integer) }
procedure SetGameObjectMyTrackPointSkipQuadTree(val:Integer);stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then PField174_Integer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=val;
end;

{ Script:  function GetGameObjectTrackPointSkipQuadTreeByHandle(const gohnd: Integer): Integer }
function GetGameObjectTrackPointSkipQuadTreeByHandle(gohnd:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then Result:=PField174_Integer(PFieldCC_Pointer(Obj)^.Value)^.Value else Result:=0;
end;

{ Script: procedure SetGameObjectTrackPointSkipQuadTreeByHandle(const gohnd: Integer; const val: Integer) }
procedure SetGameObjectTrackPointSkipQuadTreeByHandle(gohnd:Integer;val:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then PField174_Integer(PFieldCC_Pointer(Obj)^.Value)^.Value:=val;
end;

{ Script:  function GetGameObjectTagFloatByHandle(const gohnd: Integer): Float }
function GetGameObjectTagFloatByHandle(gohnd:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then Result:=PField9C_Single(Obj)^.Value;
end;

{ Script: procedure SetGameObjectTagFloatByHandle(const gohnd: Integer; const val: Float) }
procedure SetGameObjectTagFloatByHandle(gohnd:Integer;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if Obj<>nil then PField9C_Single(Obj)^.Value:=val;
end;

{ Script:  function GetLibMaterialTextureFormat(const mathnd: Integer): Integer }
function GetLibMaterialTextureFormat(mathnd:Integer):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706484_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,mathnd);
 if Obj<>nil then Result:=PField1F_Byte(N004EF158_Pointer_Pointer(PField18_Pointer(Obj)^.Value))^.Value else Result:=0;
end;

end.
