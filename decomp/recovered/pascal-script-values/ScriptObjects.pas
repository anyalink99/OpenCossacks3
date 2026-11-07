unit ScriptObjects;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ValueViews,ValueNative;
var NativeSlot_007C3160:Pointer=Pointer($53590000);
var NativeSlot_00887D14:Pointer=Pointer($53590001);
var NativeSlot_0081EC58:Pointer=Pointer($53590003);
var NativeSlot_006130A0:Pointer=Pointer($53590004);
var NativeSlot_00612D48:Pointer=Pointer($53590005);
var NativeSlot_0087DF3C:Pointer=Pointer($53590006);
var NativeSlot_008FCAF8:Pointer=Pointer($53590007);
function GetGameObjectMyAnimationMode():AnsiString;stdcall;
function GetGameObjectAnimationModeByHandle(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectMyAnimationMode(const animationmode:AnsiString);stdcall;
function GetGameObjectMyTrackPointMovementMode():AnsiString;stdcall;
function GetGameObjectTrackPointMovementModeByHandle(gohandle:Integer):AnsiString;stdcall;
procedure SetGameObjectMyTrackPointMovementMode(const movementmode:AnsiString);stdcall;
function GetGameObjectMyTrackPointUseAnimationCycles():Boolean;stdcall;
function GetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle:Integer):Boolean;stdcall;
procedure GameObjectMyTrackPointClear();stdcall;
procedure GameObjectTrackPointAddByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
procedure GameObjectTrackPointInsertByHandle(gohandle:Integer;ind:Integer;x:Single;y:Single;z:Single);stdcall;
procedure SetGameObjectMyPosition(x:Single;y:Single;z:Single);stdcall;
procedure GameObjectTrackPointAddFollowPointByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
function GetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle(gohandle:Integer):Integer;stdcall;
procedure SetGameObjectVirtualUpByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
procedure SetGameObjectStateTargetPositionByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
procedure GameObjectMySwitchToState(const statename:AnsiString);stdcall;
procedure GameObjectSwitchToStateByHandle(gohandle:Integer;const statename:AnsiString);stdcall;
procedure GameObjectByIndexSwitchToState(const playername:AnsiString;index:Integer;const statename:AnsiString);stdcall;
procedure SetGameObjectVirtualDirectionByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
procedure SetGameObjectMyTargetObjectByHandle(gohandle:Integer);stdcall;
procedure SetGameObjectTargetObjectByHandle(gohandle:Integer;targetgohandle:Integer);stdcall;
procedure SetGameObjectMyTargetRotatingMode(const rotatingmode:AnsiString);stdcall;
procedure SetGameObjectMyRotatingTargetVector(x:Single;y:Single;z:Single);stdcall;
procedure SetGameObjectRotatingTargetVectorByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
procedure GetGameObjectMyRotatingTargetVector(var x:Single;var y:Single;var z:Single);stdcall;
procedure SetGameObjectMyRotatingTargetCoords(x:Single;y:Single;z:Single);stdcall;
procedure SetGameObjectRotatingTargetCoordsByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
procedure SetGameObjectArrowByHandle(gohandle:Integer;startpositionx:Single;startpositiony:Single;startpositionz:Single;dirx:Single;diry:Single;dirz:Single;angle:Single;speed:Single;time:Single);stdcall;
function GetGameObjectAnimationCyclesModeByHandle(gohandle:Integer):AnsiString;stdcall;
function GetGameObjectMyAnimationCyclesMode():AnsiString;stdcall;
procedure SetGameObjectMyAnimationCyclesMode(const animationcyclesmode:AnsiString);stdcall;
procedure SetGameObjectOnStateDistanceToPointByHandle(gohandle:Integer;const state:AnsiString;distance:Single);stdcall;
procedure SetGameObjectMyOnStateDistanceToPoint(const state:AnsiString;distance:Single);stdcall;
function GetGameObjectMyTargetObjectPlayerName():AnsiString;stdcall;
function GetGameObjectMyTargetObjectCustomName():AnsiString;stdcall;
procedure GameObjectExecuteStateByHandle(gohandle:Integer;const state:AnsiString);stdcall;
function GetGameObjectValueByHandle(gohandle:Integer;const key:AnsiString):AnsiString;stdcall;
procedure GameObjectMyExecuteState(const state:AnsiString);stdcall;
function GetGameObjectMyDistanceTo(const toplayername:AnsiString;const tocustomname:AnsiString):Single;stdcall;
function GetGameObjectDistanceToByHandle(gohandle:Integer;togohandle:Integer):Single;stdcall;
procedure GameObjectPFXCreateByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString);stdcall;
procedure GameObjectPFXInitialVelocityByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;initialvelocityx:Single;initialvelocityy:Single;initialvelocityz:Single);stdcall;
procedure GameObjectPFXVelocityDispersionByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;velocitydispersion:Single);stdcall;
procedure GameObjectPFXInitialPositionByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;initialpositionx:Single;initialpositiony:Single;initialpositionz:Single);stdcall;
procedure GameObjectPFXPositionDispersionByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;positiondispersion:Single);stdcall;
procedure GameObjectPFXPositionDispersionRangeByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;positiondispersionrangex:Single;positiondispersionrangey:Single;positiondispersionrangez:Single);stdcall;
procedure GameObjectPFXParticleIntervalByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;particleinterval:Single);stdcall;
procedure GameObjectPFXEnabledByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;enabled:Boolean);stdcall;
procedure GameObjectPFXDeleteByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString);stdcall;
procedure MyGameObjectPFXCreate(const managername:AnsiString;const key:AnsiString);stdcall;
procedure MyGameObjectPFXInitialVelocity(const managername:AnsiString;const key:AnsiString;initialvelocityx:Single;initialvelocityy:Single;initialvelocityz:Single);stdcall;
procedure MyGameObjectPFXVelocityDispersion(const managername:AnsiString;const key:AnsiString;velocitydispersion:Single);stdcall;
procedure MyGameObjectPFXInitialPosition(const managername:AnsiString;const key:AnsiString;initialpositionx:Single;initialpositiony:Single;initialpositionz:Single);stdcall;
procedure MyGameObjectPFXPositionDispersion(const managername:AnsiString;const key:AnsiString;positiondispersion:Single);stdcall;
procedure MyGameObjectPFXPositionDispersionRange(const managername:AnsiString;const key:AnsiString;positiondispersionrangex:Single;positiondispersionrangey:Single;positiondispersionrangez:Single);stdcall;
procedure MyGameObjectPFXParticleInterval(const managername:AnsiString;const key:AnsiString;particleinterval:Single);stdcall;
procedure MyGameObjectPFXEnabled(const managername:AnsiString;const key:AnsiString;enabled:Boolean);stdcall;
procedure MyGameObjectPFXDelete(const managername:AnsiString;const key:AnsiString);stdcall;
function GetGameObjectMyGrHandle():Integer;stdcall;
function GetGameObjectMyLODActorName():AnsiString;stdcall;
function GetGameObjectLODActorNameByHandle(gohandle:Integer):AnsiString;stdcall;
function GetGameObjectRelativePositionByHandle(gohandle:Integer;gohandlesecond:Integer):AnsiString;stdcall;
function GetGameObjectMyRelativePositionByHandle(gohandle:Integer):AnsiString;stdcall;
function GetGameObjectRelativeAngleByHandle(gohandle:Integer;gohandlesecond:Integer):Single;stdcall;
function GetGameObjectFloatValueByHandle(gohandle:Integer;const key:AnsiString):Single;stdcall;
function GetGameObjectMyRelativeQuarterByHandle(targetgohandle:Integer):AnsiString;stdcall;
function GetGameObjectRelativeQuarterByHandle(gohandle:Integer;targetgohandle:Integer):AnsiString;stdcall;
function GetGameObjectMySqrDistanceTo(const toplayername:AnsiString;const tocustomname:AnsiString):Single;stdcall;
function GetGameObjectSqrDistanceToByHandle(gohandle:Integer;togohandle:Integer):Single;stdcall;
function GetGameObjectMySqrDistanceToByHandle(togohandle:Integer):Single;stdcall;
function GetGameObjectMyRelativeQuarterExtByHandle(targetgohandle:Integer;fov:Single):AnsiString;stdcall;
function GetGameObjectRelativeQuarterExtByHandle(gohandle:Integer;targetgohandle:Integer;fov:Single):AnsiString;stdcall;
procedure SetGameObjectSTOHandleByHandle(gohandle:Integer;stohandle:Integer);stdcall;
function GetGameObjectMyCollisionExecAsFunc():Boolean;stdcall;
procedure SetGameObjectStateCollisionObjectByHandle(gohandle:Integer;goscohandle:Integer);stdcall;
function GetGameObjectMyAutoOffset():Boolean;stdcall;
function GetGameObjectAutoOffsetByHandle(gohandle:Integer):Boolean;stdcall;
function GetGameObjectMyFeedBackPlayed():Boolean;stdcall;
function GetGameObjectFeedBackPlayedByHandle(gohandle:Integer):Boolean;stdcall;
procedure GameObjectPFXDisabledIfOwnerInvisibleByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;disabledifownerinvisible:Boolean);stdcall;
function GameObjectEffectBehaviourByHandle(gohandle:Integer;const key:AnsiString):Integer;stdcall;
procedure GameObjectPFXEffectScaleByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;effectscale:Single);stdcall;
procedure GameObjectPFXRotationDispersionByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;rotationdispersion:Single);stdcall;
procedure MyGameObjectPFXDisabledIfOwnerInvisible(const managername:AnsiString;const key:AnsiString;disabledifownerinvisible:Boolean);stdcall;
procedure MyGameObjectPFXEffectScale(const managername:AnsiString;const key:AnsiString;effectscale:Single);stdcall;
procedure MyGameObjectPFXRotationDispersion(const managername:AnsiString;const key:AnsiString;rotationdispersion:Single);stdcall;
function GetGameObjectIndexByHandle(gohandle:Integer):Integer;stdcall;
procedure MyGameObjectPFXSrcLibCreate(const libsourcename:AnsiString;const key:AnsiString);stdcall;
procedure GameObjectPFXSrcLibCreateByHandle(gohandle:Integer;const libsourcename:AnsiString;const key:AnsiString);stdcall;
function GameObjectPFXIsCreatedHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString):Boolean;stdcall;
procedure MyGameObjectPFXSetLifeTime(const managername:AnsiString;const key:AnsiString;lifetime:Single);stdcall;
procedure GameObjectPFXSetLifeTimeByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;lifetime:Single);stdcall;
function GetGameObjectMyTileInPosition():Integer;stdcall;
function GetGameObjectTileInPositionByHandle(gohandle:Integer):Integer;stdcall;
function GetGameObjectAnimationCycleIndexByName(gohandle:Integer;const animname:AnsiString):Integer;stdcall;
function GetGameObjectAnimationCycleNameByIndex(gohandle:Integer;animindex:Integer):AnsiString;stdcall;
function GetGameObjectMyStatesTagForceUpdate():Boolean;stdcall;
function GetGameObjectStatesTagForceUpdateByHandle(gohandle:Integer):Boolean;stdcall;
procedure ResetGameObjectPrevStatesTagByHandle(gohandle:Integer);stdcall;
function GetGameObjectStatesTagUpdateSTOByHandle(gohnd:Integer):Boolean;stdcall;
function GetGameObjectStatesTagUpdateSTPByHandle(gohnd:Integer):Boolean;stdcall;
function GetGameObjectStatesTagUpdateSTAByHandle(gohnd:Integer):Boolean;stdcall;
function GetGameObjectStatesTagUpdateTSByHandle(gohnd:Integer):Boolean;stdcall;
function GetGameObjectStatesTagUpdateRECByHandle(gohnd:Integer):Boolean;stdcall;
procedure GameObjectMySetFrameAnimation(const frameanimationname:AnsiString;randomoffsetframeanimation:Boolean);stdcall;
procedure GameObjectMySwitchToFrameAnimation(const frameanimationname:AnsiString;randomoffsetframeanimation:Boolean);stdcall;
procedure GameObjectMySwitchToAnimationCyclesDefault(const name:AnsiString);stdcall;
procedure GameObjectSwitchToAnimationCyclesDefaultByHandle(gohandle:Integer;const name:AnsiString);stdcall;
procedure GameObjectMySwitchToTreeAnimationCyclesDefault(const name:AnsiString);stdcall;
procedure GameObjectSwitchToTreeAnimationCyclesDefaultByHandle(gohandle:Integer;const name:AnsiString);stdcall;
procedure GameObjectMySwitchToFBAnimationCyclesDefault(const name:AnsiString);stdcall;
procedure SetGameObjectInLoadStateNameByHandle(gohandle:Integer;state:AnsiString);stdcall;
procedure SetGameObjectTrackPointExtPoint(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
procedure GameObjectDoRayCastTerrainByHandle(gohandle:Integer);stdcall;
procedure GameObjectMyDoRayCastTerrain();stdcall;
procedure GameObjectMyDoRayCastNormalize(useanimation:Boolean);stdcall;
procedure GameObjectPFXMinExpInitSpeedByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;minexpinitspeed:Single);stdcall;
procedure GameObjectPFXMaxExpInitSpeedByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;maxexpinitspeed:Single);stdcall;
procedure GameObjectPFXExpNumbParticlesByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;expnumbparticles:Integer);stdcall;
procedure GameObjectPFXSleepTimeByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;sleeptime:Single);stdcall;
procedure MyGameObjectPFXMinExpInitSpeed(const managername:AnsiString;const key:AnsiString;minexpinitspeed:Single);stdcall;
procedure MyGameObjectPFXMaxExpInitSpeed(const managername:AnsiString;const key:AnsiString;maxexpinitspeed:Single);stdcall;
procedure MyGameObjectPFXExpNumbParticles(const managername:AnsiString;const key:AnsiString;expnumbparticles:Integer);stdcall;
procedure MyGameObjectPFXSleepTime(const managername:AnsiString;const key:AnsiString;sleeptime:Single);stdcall;
function GameObjectGetTrackPointMoveDistanceToEndByHandle(gohandle:Integer):Single;stdcall;
function GameObjectGetTrackPointMoveDistanceToAlignByHandle(gohandle:Integer):Single;stdcall;
procedure SetGameObjectBoundingModeByHandle(gohnd:Integer;val:Integer);stdcall;
procedure SetGameObjectBoundingDataByHandle(gohnd:Integer;val:Integer);stdcall;
procedure SetGameObjectBoundingSpaceByHandle(gohnd:Integer;val:Integer);stdcall;
function GetGameObjectCustomBoundingSphereByHandle(gohnd:Integer):Single;stdcall;
procedure SetGameObjectCustomBoundingSphereByHandle(gohnd:Integer;val:Single);stdcall;
function GetGameObjectUseCustAABBinSPByHandle(gohnd:Integer):Boolean;stdcall;
procedure SetGameObjectUseCustAABBinSPByHandle(gohnd:Integer;val:Boolean);stdcall;
function GetGameObjectUseNoSPCullByHandle(gohnd:Integer):Boolean;stdcall;
procedure SetGameObjectUseNoSPCullByHandle(gohnd:Integer;val:Boolean);stdcall;
function GetGameObjectUseCustTransformedByHandle(gohnd:Integer):Boolean;stdcall;
procedure SetGameObjectUseCustTransformedByHandle(gohnd:Integer;val:Boolean);stdcall;
function GetGameObjectUncollideDeltaByHandle(gohnd:Integer):Single;stdcall;
procedure SetGameObjectUncollideDeltaByHandle(gohnd:Integer;val:Single);stdcall;
procedure GameObjectParentToChildAbsolute(gochild:Integer;goparent:Integer);stdcall;
function GameObjectAddNewChild(gohandle:Integer;const racename:AnsiString;const basename:AnsiString):Integer;stdcall;
function GetGameObjectCountInTLFAnimationChildrenBehaviour(gohandle:Integer):Integer;stdcall;
function GetGameObjectCountInTLFAnimationBehaviour(gohandle:Integer):Integer;stdcall;
procedure SetGameObjectOrientationByHandle(gohandle:Integer;up_x:Single;up_y:Single;up_z:Single;dir_x:Single;dir_y:Single;dir_z:Single);stdcall;
function GetGameObjectWantWallHandleByHandle(gohandle:Integer):Integer;stdcall;
procedure GameObjectDeleteWantWallCellByHandle(gohandle:Integer);stdcall;
function GetGameObjectBVRayCastIntersectEnabledByHandle(gohandle:Integer):Boolean;stdcall;
function GameObjectGetOrCreateEffectFXSourceByHandle(gohnd:Integer;const sourcename:AnsiString;const key:AnsiString):Integer;stdcall;
function GameObjectGetOrCreateEffectFXManagerByHandle(gohnd:Integer;const managername:AnsiString;const key:AnsiString):Integer;stdcall;
function GameObjectThorFXTargetByHandle(gohnd:Integer;const managername:AnsiString;const key:AnsiString;x:Single;y:Single;z:Single):Integer;stdcall;
function GameObjectThorFXGlowSizeByHandle(gohnd:Integer;const managername:AnsiString;const key:AnsiString;glowsize:Single):Integer;stdcall;
function GameObjectThorFXVibrate(gohnd:Integer;const managername:AnsiString;const key:AnsiString;vibrate:Single):Integer;stdcall;
function GameObjectThorFXInnerColor(gohnd:Integer;const managername:AnsiString;const key:AnsiString;r:Single;g:Single;b:Single;a:Single):Integer;stdcall;
function GameObjectThorFXOuterColor(gohnd:Integer;const managername:AnsiString;const key:AnsiString;r:Single;g:Single;b:Single;a:Single):Integer;stdcall;
function GameObjectThorFXCoreColor(gohnd:Integer;const managername:AnsiString;const key:AnsiString;r:Single;g:Single;b:Single;a:Single):Integer;stdcall;
function GameObjectThorFXCore(gohnd:Integer;const managername:AnsiString;const key:AnsiString;core:Boolean):Integer;stdcall;
function GameObjectThorFXGlow(gohnd:Integer;const managername:AnsiString;const key:AnsiString;glow:Boolean):Integer;stdcall;
function GameObjectThorFXWildness(gohnd:Integer;const managername:AnsiString;const key:AnsiString;wildness:Single):Integer;stdcall;
function GameObjectThorFXZWrite(gohnd:Integer;const managername:AnsiString;const key:AnsiString;zwrite:Boolean):Integer;stdcall;
function GameObjectThorFXZTest(gohnd:Integer;const managername:AnsiString;const key:AnsiString;ztest:Boolean):Integer;stdcall;
function GameObjectThorFXOnCalcPointState(gohnd:Integer;const managername:AnsiString;const key:AnsiString;const oncalcpointstate:AnsiString):Integer;stdcall;
function GetGameObjectProgressLastTimeByHandle(hnd:Integer):Single;stdcall;
function GetGameObjectTrackPointTagByIndexByHandle(gohnd:Integer;index:Integer):Byte;stdcall;
function GetTrackPointAddTraceDist():Single;stdcall;
procedure SetTrackPointAddTraceDist(dist:Single);stdcall;
implementation
{  function GetGameObjectMyAnimationMode(): String }
function GetGameObjectMyAnimationMode():AnsiString;stdcall;
label Missing,Branch1;
var Value0:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Result:=N00846E1C_AnsiString_Pointer(N007C7784_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)));
 goto Branch1;
 Missing:
 Result:=N00846E1C_AnsiString_Integer(0);
 Branch1:
 ;
end;

{  function GetGameObjectAnimationModeByHandle(gohandle: Integer): String }
function GetGameObjectAnimationModeByHandle(gohandle:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_645DF8_Owner0;
begin
 Owner0:=PKeeper_645DF8_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 Result:=N00846E1C_AnsiString_Pointer(N007C7784_Pointer_Pointer(Owner0));
 goto Branch1;
 Missing:
 Result:=N00846E1C_AnsiString_Integer(0);
 Branch1:
 ;
end;

{ procedure SetGameObjectMyAnimationMode(const animationmode: String) }
procedure SetGameObjectMyAnimationMode(const animationmode:AnsiString);stdcall;
label Missing;
var Value0:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 N007C7794_Void_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),N00846E3C_Pointer_AnsiString(animationmode));
 Missing:
 ;
end;

{  function GetGameObjectMyTrackPointMovementMode(): String }
function GetGameObjectMyTrackPointMovementMode():AnsiString;stdcall;
label Missing,Branch1;
var Value0:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Result:=N0084707C_AnsiString_Pointer(N007D1CF8_Pointer_Pointer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value));
 goto Branch1;
 Missing:
 Result:=N0084707C_AnsiString_Integer(0);
 Branch1:
 ;
end;

{  function GetGameObjectTrackPointMovementModeByHandle(gohandle: Integer): String }
function GetGameObjectTrackPointMovementModeByHandle(gohandle:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_646260_Owner0;
begin
 Owner0:=TBorrowed_Keeper_646260_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 Result:=N0084707C_AnsiString_Pointer(N007D1CF8_Pointer_Pointer(Owner0.FieldCC));
 goto Branch1;
 Missing:
 Result:=N0084707C_AnsiString_Integer(0);
 Branch1:
 ;
end;

{ procedure SetGameObjectMyTrackPointMovementMode(const movementmode: String) }
procedure SetGameObjectMyTrackPointMovementMode(const movementmode:AnsiString);stdcall;
label Missing;
var Value0:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 N007D1AA0_Void_Pointer_Pointer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,N0084709C_Pointer_AnsiString(movementmode));
 Missing:
 ;
end;

{  function GetGameObjectMyTrackPointUseAnimationCycles(): Boolean }
function GetGameObjectMyTrackPointUseAnimationCycles():Boolean;stdcall;
label Missing;
var Value0:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Result:=((PField49_Integer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value and 1)<>0);
 Exit;
 Missing:
 Result:=False;
 ;
end;

{  function GetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle: Integer): Boolean }
function GetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle:Integer):Boolean;stdcall;
label Missing,Branch1;
var Value0:Pointer;Selected1:Boolean;
begin
 Value0:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if (Value0=nil) then goto Missing;
 Selected1:=((PField49_Integer(PFieldCC_Pointer(Value0)^.Value)^.Value and 1)<>0);
 Result:=Selected1;
 goto Branch1;
 Missing:
 Selected1:=False;
 Result:=Selected1;
 Branch1:
 ;
end;

{ procedure GameObjectMyTrackPointClear() }
procedure GameObjectMyTrackPointClear();stdcall;
label Missing,Branch1;
var Value0:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Branch1;
 if (PFieldAC_Cardinal(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value=0) then goto Missing;
 N007BFE68_Void_Pointer_Pointer(PFieldAC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs));
 Missing:
 N007D5AC0_Void_Pointer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value);
 Branch1:
 ;
end;

{ procedure GameObjectTrackPointAddByHandle(gohandle: Integer; x: Float; y: Float; z: Float) }
procedure GameObjectTrackPointAddByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_646884_Owner0;Vector1:TVector3;
begin
 Owner0:=TBorrowed_Keeper_646884_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 N004A2144_Void_Pointer_Single_Single_Single(@Vector1,x,y,z);
 N007D5A40_Void_Pointer_Pointer(Owner0.FieldCC,@Vector1);
 N007D223C_Void_Pointer(Owner0.FieldCC);
 Missing:
 ;
end;

{ procedure GameObjectTrackPointInsertByHandle(gohandle: Integer; ind: Integer; x: Float; y: Float; z: Float) }
procedure GameObjectTrackPointInsertByHandle(gohandle:Integer;ind:Integer;x:Single;y:Single;z:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_646930_Owner0;Vector1:TVector3;
begin
 Owner0:=TBorrowed_Keeper_646930_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 N004A2144_Void_Pointer_Single_Single_Single(@Vector1,x,y,z);
 N007D5A50_Void_Pointer_Integer_Pointer(Owner0.FieldCC,ind,@Vector1);
 N007D223C_Void_Pointer(Owner0.FieldCC);
 Missing:
 ;
end;

{ procedure SetGameObjectMyPosition(x: Float; y: Float; z: Float) }
procedure SetGameObjectMyPosition(x:Single;y:Single;z:Single);stdcall;
label Missing;
var Value0:Boolean;Bits0:Integer absolute x;Bits1:Integer absolute y;Bits2:Integer absolute z;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 PField1C_Integer(PField44_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=Bits0;
 PField20_Integer(PField44_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=Bits1;
 PField24_Integer(PField44_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=Bits2;
 TDispatchA8_Void_NoArgs(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)).Invoke;
 N004C9F24_Void_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs));
 TDispatchA4_Void_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)).Invoke(PField44_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value);
 Missing:
 ;
end;

{ procedure GameObjectTrackPointAddFollowPointByHandle(gohandle: Integer; x, y, z: Float) }
procedure GameObjectTrackPointAddFollowPointByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_647B98_Owner0;Vector1:TVector3;
begin
 Owner0:=TBorrowed_Keeper_647B98_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 N004A2144_Void_Pointer_Single_Single_Single(@Vector1,x,y,z);
 N007D5D38_Void_Pointer_Pointer(Owner0.FieldCC,@Vector1);
 Missing:
 ;
end;

{  function GetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle(gohandle: Integer): Integer }
function GetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle(gohandle:Integer):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if (Value0=nil) then goto Missing;
 Result:=PField12C_Integer(PFieldCC_Pointer(Value0)^.Value)^.Value;
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{ procedure SetGameObjectVirtualUpByHandle(gohandle: Integer; x: Float; y: Float; z: Float) }
procedure SetGameObjectVirtualUpByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_647DF0_Owner0;Vector1:TVector3;Vector1Bits:TVector3Bits absolute Vector1;
begin
 Owner0:=TBorrowed_Keeper_647DF0_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0<>nil then with Owner0 do begin
 N004A2144_Void_Pointer_Single_Single_Single(@Vector1,x,y,z);
 Owner0.FieldDC:=Vector1Bits.X;
 Owner0.FieldE0:=Vector1Bits.Y;
 Owner0.FieldE4:=Vector1Bits.Z;
 end;
 Missing:
 ;
end;

{ procedure SetGameObjectStateTargetPositionByHandle(gohandle: Integer; x: Float; y: Float; z: Float) }
procedure SetGameObjectStateTargetPositionByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
label Missing;
var Owner0:PKeeper_647FA0_Owner0;Vector1:TVector3;
begin
 Owner0:=PKeeper_647FA0_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 N004A2144_Void_Pointer_Single_Single_Single(@Vector1,x,y,z);
 N007CA574_Void_Pointer_Pointer(Owner0,@Vector1);
 Missing:
 ;
end;

{ procedure GameObjectMySwitchToState(const statename: String) }
procedure GameObjectMySwitchToState(const statename:AnsiString);stdcall;
label Missing;
var Text1:AnsiString;Value0:Boolean;
begin
 Text1:=statename;
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 N007CA2FC_Void_Pointer_AnsiString(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),Text1);
 Missing:
 ;
end;

{ procedure GameObjectSwitchToStateByHandle(gohandle: Integer; const statename: String) }
procedure GameObjectSwitchToStateByHandle(gohandle:Integer;const statename:AnsiString);stdcall;
label Missing;
var Text1:AnsiString;Owner1:PKeeper_648134_Owner1;
begin
 Owner1:=PKeeper_648134_Owner1(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 Text1:=statename;
 if Owner1<>nil then with Owner1^ do begin
 N007CA2FC_Void_Pointer_AnsiString(Owner1,Text1);
 end;
 Missing:
 ;
end;

{ procedure GameObjectByIndexSwitchToState(const playername: String; index: Integer; const statename: String) }
procedure GameObjectByIndexSwitchToState(const playername:AnsiString;index:Integer;const statename:AnsiString);stdcall;
label Missing,Branch1,Branch2,Branch3,Branch4;
var Text1:AnsiString;Input1:Integer;Value0:Pointer;Selected3:Pointer;Selected4:Pointer;
begin
 Input1:=index;
 Text1:=statename;
 Value0:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 Selected3:=N0078F90C_Pointer_Pointer_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),playername);
 goto Branch1;
 Missing:
 Selected3:=nil;
 Branch1:
 if (Selected3=nil) then goto Branch2;
 Selected4:=N0078E3E8_Pointer_Pointer_Integer(Selected3,Input1);
 goto Branch3;
 Branch2:
 Selected4:=nil;
 Branch3:
 if (Selected4=nil) then goto Branch4;
 N007CA2FC_Void_Pointer_AnsiString(Selected4,Text1);
 Branch4:
 ;
end;

{ procedure SetGameObjectVirtualDirectionByHandle(gohandle: Integer; x: Float; y: Float; z: Float) }
procedure SetGameObjectVirtualDirectionByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
label Missing;
var Owner0:PKeeper_648688_Owner0;Vector1:TVector3;
begin
 Owner0:=PKeeper_648688_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 N004A2144_Void_Pointer_Single_Single_Single(@Vector1,x,y,z);
 N007CC138_Void_Pointer_Pointer(Owner0,@Vector1);
 Missing:
 ;
end;

{ procedure SetGameObjectMyTargetObjectByHandle(gohandle: Integer) }
procedure SetGameObjectMyTargetObjectByHandle(gohandle:Integer);stdcall;
label Missing,Branch1;
var Value0:Boolean;Owner1:PKeeper_648C24_Owner1;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Branch1;
 Owner1:=PKeeper_648C24_Owner1(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner1=nil then goto Missing;
 PField78_Pointer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=Owner1;
 goto Branch1;
 Missing:
 PField78_Integer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=0;
 Branch1:
 ;
end;

{ procedure SetGameObjectTargetObjectByHandle(gohandle: Integer; targetgohandle: Integer) }
procedure SetGameObjectTargetObjectByHandle(gohandle:Integer;targetgohandle:Integer);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_648C78_Owner0;Value1:Pointer;
begin
 Owner0:=TBorrowed_Keeper_648C78_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 Value1:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,targetgohandle);
 if Owner0=nil then goto Missing;
 PField78_Pointer(Owner0.FieldCC)^.Value:=Value1;
 Missing:
 ;
end;

{ procedure SetGameObjectMyTargetRotatingMode(const rotatingmode: String) }
procedure SetGameObjectMyTargetRotatingMode(const rotatingmode:AnsiString);stdcall;
label Missing;
var Value0:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 N007D2788_Void_Pointer_Pointer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,N008470D4_Pointer_AnsiString(rotatingmode));
 Missing:
 ;
end;

{ procedure SetGameObjectMyRotatingTargetVector(x: Float; y: Float; z: Float) }
procedure SetGameObjectMyRotatingTargetVector(x:Single;y:Single;z:Single);stdcall;
label Missing;
var FrameVector0:TVector3;Value0:Boolean;Data2:TBorrowed_649344_Data2;FrameVector0Bits:TVector3Bits absolute FrameVector0;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 FrameVector0.X:=x;
 FrameVector0.Y:=y;
 FrameVector0.Z:=z;
 Data2:=TBorrowed_649344_Data2(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value);
 Data2.Field80:=FrameVector0Bits.X;
 Data2.Field84:=FrameVector0Bits.Y;
 Data2.Field88:=FrameVector0Bits.Z;
 Missing:
 ;
end;

{ procedure SetGameObjectRotatingTargetVectorByHandle(gohandle: Integer; x: Float; y: Float; z: Float) }
procedure SetGameObjectRotatingTargetVectorByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
label Missing;
var FrameVector0:TVector3;Value0:TBorrowed_64939C_Value0;Data2:TBorrowed_64939C_Data2;FrameVector0Bits:TVector3Bits absolute FrameVector0;
begin
 Value0:=TBorrowed_64939C_Value0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if (Value0=nil) then goto Missing;
 FrameVector0.X:=x;
 FrameVector0.Y:=y;
 FrameVector0.Z:=z;
 Data2:=TBorrowed_64939C_Data2(Value0.FieldCC);
 Data2.Field80:=FrameVector0Bits.X;
 Data2.Field84:=FrameVector0Bits.Y;
 Data2.Field88:=FrameVector0Bits.Z;
 Missing:
 ;
end;

{ procedure GetGameObjectMyRotatingTargetVector(var x: Float; var y: Float; var z: Float) }
procedure GetGameObjectMyRotatingTargetVector(var x:Single;var y:Single;var z:Single);stdcall;
label Missing;
var Value0:Boolean;Vector1:TVector3;Vector1Bits:TVector3Bits absolute Vector1;Bits0:Integer absolute x;Bits1:Integer absolute y;Bits2:Integer absolute z;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 N007D2404_Void_Pointer_Pointer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,@Vector1);
 Bits0:=Vector1Bits.X;
 Bits1:=Vector1Bits.Y;
 Bits2:=Vector1Bits.Z;
 Missing:
 ;
end;

{ procedure SetGameObjectMyRotatingTargetCoords(x: Float; y: Float; z: Float) }
procedure SetGameObjectMyRotatingTargetCoords(x:Single;y:Single;z:Single);stdcall;
label Missing;
var FrameVector0:TVector3;Value0:Boolean;Data2:TBorrowed_649480_Data2;FrameVector0Bits:TVector3Bits absolute FrameVector0;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 FrameVector0.X:=x;
 FrameVector0.Y:=y;
 FrameVector0.Z:=z;
 Data2:=TBorrowed_649480_Data2(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value);
 Data2.Field8C:=FrameVector0Bits.X;
 Data2.Field90:=FrameVector0Bits.Y;
 Data2.Field94:=FrameVector0Bits.Z;
 Missing:
 ;
end;

{ procedure SetGameObjectRotatingTargetCoordsByHandle(gohandle: Integer; x: Float; y: Float; z: Float) }
procedure SetGameObjectRotatingTargetCoordsByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
label Missing;
var FrameVector0:TVector3;Value0:TBorrowed_6494D8_Value0;Data2:TBorrowed_6494D8_Data2;FrameVector0Bits:TVector3Bits absolute FrameVector0;
begin
 Value0:=TBorrowed_6494D8_Value0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if (Value0=nil) then goto Missing;
 FrameVector0.X:=x;
 FrameVector0.Y:=y;
 FrameVector0.Z:=z;
 Data2:=TBorrowed_6494D8_Data2(Value0.FieldCC);
 Data2.Field8C:=FrameVector0Bits.X;
 Data2.Field90:=FrameVector0Bits.Y;
 Data2.Field94:=FrameVector0Bits.Z;
 Missing:
 ;
end;

{ procedure SetGameObjectArrowByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; dirx: Float; diry: Float; dirz: Float; angle: Float; speed: Float; time: Float) }
procedure SetGameObjectArrowByHandle(gohandle:Integer;startpositionx:Single;startpositiony:Single;startpositionz:Single;dirx:Single;diry:Single;dirz:Single;angle:Single;speed:Single;time:Single);stdcall;
label Missing;
var FrameVector0:TVector3;Data1:Pointer;Owner2:TBorrowed_Keeper_649BC4_Owner2;Data3:TBorrowed_649BC4_Data3;FrameVector0Bits:TVector3Bits absolute FrameVector0;Data5:TBorrowed_649BC4_Data5;Bits7:Integer absolute angle;Bits8:Integer absolute speed;Bits9:Integer absolute time;
begin
 Data1:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 Owner2:=TBorrowed_Keeper_649BC4_Owner2(Data1);
 if Owner2<>nil then with Owner2 do begin
 FrameVector0.X:=startpositionx;
 FrameVector0.Y:=startpositiony;
 FrameVector0.Z:=startpositionz;
 Data3:=TBorrowed_649BC4_Data3(Owner2.FieldCC);
 Data3.FieldA0:=FrameVector0Bits.X;
 Data3.FieldA4:=FrameVector0Bits.Y;
 Data3.FieldA8:=FrameVector0Bits.Z;
 N00890D00_Void_Pointer_Pointer(Owner2.Field44,@FrameVector0);
 TDispatchA4_Void_Pointer(Owner2).Invoke(Owner2.Field44);
 FrameVector0.X:=dirx;
 FrameVector0.Y:=diry;
 FrameVector0.Z:=dirz;
 Data5:=TBorrowed_649BC4_Data5(Owner2.FieldCC);
 Data5.FieldB8:=FrameVector0Bits.X;
 Data5.FieldBC:=FrameVector0Bits.Y;
 Data5.FieldC0:=FrameVector0Bits.Z;
 Data5.FieldC4:=Bits7;
 Data5.FieldC8:=Bits8;
 Data5.FieldD4:=Bits9;
 end;
 Missing:
 ;
end;

{  function GetGameObjectAnimationCyclesModeByHandle(gohandle: Integer): String }
function GetGameObjectAnimationCyclesModeByHandle(gohandle:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_649D78_Owner0;
begin
 Owner0:=TBorrowed_Keeper_649D78_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 Result:=N00846E74_AnsiString_Byte(PField1C_Byte(Owner0.FieldD4)^.Value);
 goto Branch1;
 Missing:
 Result:='';
 Branch1:
 ;
end;

{  function GetGameObjectMyAnimationCyclesMode(): String }
function GetGameObjectMyAnimationCyclesMode():AnsiString;stdcall;
label Missing,Branch1;
var Value0:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Result:=N00846E74_AnsiString_Byte(PField1C_Byte(PFieldD4_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value);
 goto Branch1;
 Missing:
 Result:='';
 Branch1:
 ;
end;

{ procedure SetGameObjectMyAnimationCyclesMode(const animationcyclesmode: String) }
procedure SetGameObjectMyAnimationCyclesMode(const animationcyclesmode:AnsiString);stdcall;
label Missing;
var Value0:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 N0086F168_Void_Pointer_Pointer(PFieldD4_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,N00846E94_Pointer_AnsiString(animationcyclesmode));
 Missing:
 ;
end;

{ procedure SetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer; const state: String; distance: Float) }
procedure SetGameObjectOnStateDistanceToPointByHandle(gohandle:Integer;const state:AnsiString;distance:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_64A040_Owner0;Bits2:Integer absolute distance;
begin
 Owner0:=TBorrowed_Keeper_64A040_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 PField64_AnsiString(Owner0.FieldCC)^.Value:=state;
 PField54_Integer(Owner0.FieldCC)^.Value:=Bits2;
 Missing:
 ;
end;

{ procedure SetGameObjectMyOnStateDistanceToPoint(const state: String; distance: Float) }
procedure SetGameObjectMyOnStateDistanceToPoint(const state:AnsiString;distance:Single);stdcall;
label Missing;
var Value0:Boolean;Bits1:Integer absolute distance;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 PField64_AnsiString(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=state;
 PField54_Integer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=Bits1;
 Missing:
 ;
end;

{  function GetGameObjectMyTargetObjectPlayerName(): String }
function GetGameObjectMyTargetObjectPlayerName():AnsiString;stdcall;
label Missing,Branch1,Branch2;
var Value0:Boolean;Value1:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Branch1;
 Value1:=(TObject(PField78_Pointer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value) is TClass(NativeSlot_007C3160));
 if not (Value1) then goto Missing;
 Result:=N007C7E58_AnsiString_Pointer(PField78_Pointer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value);
 goto Branch2;
 Missing:
 Result:='';
 goto Branch2;
 Branch1:
 Result:='';
 Branch2:
 ;
end;

{  function GetGameObjectMyTargetObjectCustomName(): String }
function GetGameObjectMyTargetObjectCustomName():AnsiString;stdcall;
label Missing,Branch1,Branch2;
var Value0:Boolean;Value1:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Branch1;
 Value1:=(TObject(PField78_Pointer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value) is TClass(NativeSlot_007C3160));
 if not (Value1) then goto Missing;
 Result:=N007C7D48_AnsiString_Pointer(PField78_Pointer(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value);
 goto Branch2;
 Missing:
 Result:='';
 goto Branch2;
 Branch1:
 Result:='';
 Branch2:
 ;
end;

{ procedure GameObjectExecuteStateByHandle(gohandle: Integer; const state: String) }
procedure GameObjectExecuteStateByHandle(gohandle:Integer;const state:AnsiString);stdcall;
label Missing;
var Text1:AnsiString;Owner1:PKeeper_64A9CC_Owner1;
begin
 Owner1:=PKeeper_64A9CC_Owner1(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 Text1:=state;
 if Owner1<>nil then with Owner1^ do begin
 N007CA310_Void_Pointer_AnsiString(Owner1,Text1);
 end;
 Missing:
 ;
end;

{  function GetGameObjectValueByHandle(gohandle: Integer; const key: String): String }
function GetGameObjectValueByHandle(gohandle:Integer;const key:AnsiString):AnsiString;stdcall;
label Missing;
var Owner0:PKeeper_64AC3C_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_64AC3C_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 Result:='';
 if Owner0=nil then goto Missing;
 Value1:=N007C330C_Boolean_Pointer(Owner0);
 if not (Value1) then goto Missing;
 Result:=N00863FB4_AnsiString_Pointer_AnsiString(N007C32EC_Pointer_Pointer(Owner0),key);
 Missing:
 ;
end;

{ procedure GameObjectMyExecuteState(const state: String) }
procedure GameObjectMyExecuteState(const state:AnsiString);stdcall;
label Missing;
var Text1:AnsiString;Value0:Boolean;
begin
 Text1:=state;
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 N007CA310_Void_Pointer_AnsiString(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),Text1);
 Missing:
 ;
end;

{  function GetGameObjectMyDistanceTo(const toplayername: String; const tocustomname: String): Float }
function GetGameObjectMyDistanceTo(const toplayername:AnsiString;const tocustomname:AnsiString):Single;stdcall;
label Missing,Branch1,Branch2,Branch3,Branch4;
var Value0:Boolean;Value1:Pointer;Owner2:PKeeper_64B0AC_Owner2;ResultBits:Integer absolute Result;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Branch3;
 Value1:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value1=nil) then goto Missing;
 Owner2:=PKeeper_64B0AC_Owner2(N0078F998_Pointer_Pointer_AnsiString_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),toplayername,tocustomname));
 goto Branch1;
 Missing:
 Owner2:=PKeeper_64B0AC_Owner2(nil);
 Branch1:
 if Owner2=nil then goto Branch2;
 Result:=N004CA604_Single_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),Owner2);
 goto Branch4;
 Branch2:
 ResultBits:=0;
 goto Branch4;
 Branch3:
 ResultBits:=0;
 Branch4:
 ;
end;

{  function GetGameObjectDistanceToByHandle(gohandle: Integer; togohandle: Integer): Float }
function GetGameObjectDistanceToByHandle(gohandle:Integer;togohandle:Integer):Single;stdcall;
label Missing,Branch1,Branch2;
var Owner0:PKeeper_64B118_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_64B118_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0<>nil then with Owner0^ do begin
 Value1:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,togohandle);
 if (Value1=nil) then goto Missing;
 Result:=N004CA604_Single_Pointer_Pointer(Owner0,Value1);
 goto Branch2;
 Missing:
 Result:=0.0;
 goto Branch2;
 end;
 Branch1:
 Result:=0.0;
 Branch2:
 ;
end;

{ procedure GameObjectPFXCreateByHandle(gohandle: Integer; const managername: String; const key: String) }
procedure GameObjectPFXCreateByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString);stdcall;
label Missing;
var Owner0:PKeeper_64B168_Owner0;
begin
 Owner0:=PKeeper_64B168_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 N007609A4_Void_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key);
 Missing:
 ;
end;

{ procedure GameObjectPFXInitialVelocityByHandle(gohandle: Integer; const managername: String; const key: String; initialvelocityx: Float; initialvelocityy: Float; initialvelocityz: Float) }
procedure GameObjectPFXInitialVelocityByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;initialvelocityx:Single;initialvelocityy:Single;initialvelocityz:Single);stdcall;
label Missing;
var Owner0:PKeeper_64B1A4_Owner0;Value1:Boolean;Owner2:PKeeper_64B1A4_Owner2;
begin
 Owner0:=PKeeper_64B1A4_Owner0(TM00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs).Invoke(gohandle));
 if Owner0=nil then goto Missing;
 Owner0:=PKeeper_64B1A4_Owner0(TM007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value).Invoke(Owner0,managername,key));
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00887D14));
 if not (Value1) then goto Missing;
 Owner2:=PKeeper_64B1A4_Owner2(Owner0);
 PReceiver18_M00890D34_Void_Pointer_Integer_Single(Owner2)^.Value.Invoke(0,initialvelocityx);
 PReceiver18_M00890D34_Void_Pointer_Integer_Single(Owner2)^.Value.Invoke(1,initialvelocityy);
 PReceiver18_M00890D34_Void_Pointer_Integer_Single(Owner2)^.Value.Invoke(2,initialvelocityz);
 Missing:
 ;
end;

{ procedure GameObjectPFXVelocityDispersionByHandle(gohandle: Integer; const managername: String; const key: String; velocitydispersion: Float) }
procedure GameObjectPFXVelocityDispersionByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;velocitydispersion:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_64B224_Owner0;Value1:Boolean;Bits3:Integer absolute velocitydispersion;
begin
 Owner0:=TBorrowed_Keeper_64B224_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 Owner0:=TBorrowed_Keeper_64B224_Owner0(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key));
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00887D14));
 if not (Value1) then goto Missing;
 Owner0.Field24:=Bits3;
 Missing:
 ;
end;

{ procedure GameObjectPFXInitialPositionByHandle(gohandle: Integer; const managername: String; const key: String; initialpositionx: Float; initialpositiony: Float; initialpositionz: Float) }
procedure GameObjectPFXInitialPositionByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;initialpositionx:Single;initialpositiony:Single;initialpositionz:Single);stdcall;
label Missing;
var Owner0:PKeeper_64B278_Owner0;Value1:Boolean;Owner2:PKeeper_64B278_Owner2;
begin
 Owner0:=PKeeper_64B278_Owner0(TM00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs).Invoke(gohandle));
 if Owner0=nil then goto Missing;
 Owner0:=PKeeper_64B278_Owner0(TM007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value).Invoke(Owner0,managername,key));
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00887D14));
 if not (Value1) then goto Missing;
 Owner2:=PKeeper_64B278_Owner2(Owner0);
 PReceiver1C_M00890D34_Void_Pointer_Integer_Single(Owner2)^.Value.Invoke(0,initialpositionx);
 PReceiver1C_M00890D34_Void_Pointer_Integer_Single(Owner2)^.Value.Invoke(1,initialpositiony);
 PReceiver1C_M00890D34_Void_Pointer_Integer_Single(Owner2)^.Value.Invoke(2,initialpositionz);
 Missing:
 ;
end;

{ procedure GameObjectPFXPositionDispersionByHandle(gohandle: Integer; const managername: String; const key: String; positiondispersion: Float) }
procedure GameObjectPFXPositionDispersionByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;positiondispersion:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_64B2F8_Owner0;Value1:Boolean;Bits3:Integer absolute positiondispersion;
begin
 Owner0:=TBorrowed_Keeper_64B2F8_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 Owner0:=TBorrowed_Keeper_64B2F8_Owner0(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key));
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00887D14));
 if not (Value1) then goto Missing;
 Owner0.Field28:=Bits3;
 Missing:
 ;
end;

{ procedure GameObjectPFXPositionDispersionRangeByHandle(gohandle: Integer; const managername: String; const key: String; positiondispersionrangex: Float; positiondispersionrangey: Float; positiondispersionrangez: Float) }
procedure GameObjectPFXPositionDispersionRangeByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;positiondispersionrangex:Single;positiondispersionrangey:Single;positiondispersionrangez:Single);stdcall;
label Missing;
var Owner0:PKeeper_64B34C_Owner0;Value1:Boolean;Owner2:PKeeper_64B34C_Owner2;
begin
 Owner0:=PKeeper_64B34C_Owner0(TM00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs).Invoke(gohandle));
 if Owner0=nil then goto Missing;
 Owner0:=PKeeper_64B34C_Owner0(TM007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value).Invoke(Owner0,managername,key));
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00887D14));
 if not (Value1) then goto Missing;
 Owner2:=PKeeper_64B34C_Owner2(Owner0);
 PReceiver20_M00890D34_Void_Pointer_Integer_Single(Owner2)^.Value.Invoke(0,positiondispersionrangex);
 PReceiver20_M00890D34_Void_Pointer_Integer_Single(Owner2)^.Value.Invoke(1,positiondispersionrangey);
 PReceiver20_M00890D34_Void_Pointer_Integer_Single(Owner2)^.Value.Invoke(2,positiondispersionrangez);
 Missing:
 ;
end;

{ procedure GameObjectPFXParticleIntervalByHandle(gohandle: Integer; const managername: String; const key: String; particleinterval: Float) }
procedure GameObjectPFXParticleIntervalByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;particleinterval:Single);stdcall;
label Missing;
var Owner0:PKeeper_64B3CC_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_64B3CC_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 Owner0:=PKeeper_64B3CC_Owner0(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key));
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00887D14));
 if not (Value1) then goto Missing;
 N0088A21C_Void_Pointer_Single(Owner0,particleinterval);
 Missing:
 ;
end;

{ procedure GameObjectPFXEnabledByHandle(gohandle: Integer; const managername: String; const key: String; enabled: Boolean) }
procedure GameObjectPFXEnabledByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;enabled:Boolean);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_64B4DC_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_64B4DC_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 Owner0:=TBorrowed_Keeper_64B4DC_Owner0(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key));
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00887D14));
 if not (Value1) then goto Missing;
 Owner0.Field33:=Byte(enabled);
 Missing:
 ;
end;

{ procedure GameObjectPFXDeleteByHandle(gohandle: Integer; const managername: String; const key: String) }
procedure GameObjectPFXDeleteByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString);stdcall;
label Missing;
var Owner0:PKeeper_64B558_Owner0;
begin
 Owner0:=PKeeper_64B558_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 N00760B5C_Void_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key);
 Missing:
 ;
end;

{ procedure MyGameObjectPFXCreate(const managername: String; const key: String) }
procedure MyGameObjectPFXCreate(const managername:AnsiString;const key:AnsiString);stdcall;
label Missing;
var Value0:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 N007609A4_Void_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),managername,key);
 Missing:
 ;
end;

{ procedure MyGameObjectPFXInitialVelocity(const managername: String; const key: String; initialvelocityx: Float; initialvelocityy: Float; initialvelocityz: Float) }
procedure MyGameObjectPFXInitialVelocity(const managername:AnsiString;const key:AnsiString;initialvelocityx:Single;initialvelocityy:Single;initialvelocityz:Single);stdcall;
label Missing;
var Value0:Boolean;Owner1:PKeeper_64B5D4_Owner1;Value2:Boolean;Owner3:PKeeper_64B5D4_Owner3;
begin
 Value0:=TM00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs).Invoke;
 if not (Value0) then goto Missing;
 Owner1:=PKeeper_64B5D4_Owner1(TM007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value).Invoke(TM00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs).Invoke,managername,key));
 Value2:=(TObject(Owner1) is TClass(NativeSlot_00887D14));
 if not (Value2) then goto Missing;
 Owner3:=PKeeper_64B5D4_Owner3(Owner1);
 PReceiver18_M00890D34_Void_Pointer_Integer_Single(Owner3)^.Value.Invoke(0,initialvelocityx);
 PReceiver18_M00890D34_Void_Pointer_Integer_Single(Owner3)^.Value.Invoke(1,initialvelocityy);
 PReceiver18_M00890D34_Void_Pointer_Integer_Single(Owner3)^.Value.Invoke(2,initialvelocityz);
 Missing:
 ;
end;

{ procedure MyGameObjectPFXVelocityDispersion(const managername: String; const key: String; velocitydispersion: Float) }
procedure MyGameObjectPFXVelocityDispersion(const managername:AnsiString;const key:AnsiString;velocitydispersion:Single);stdcall;
label Missing;
var Value0:Boolean;Owner1:TBorrowed_Keeper_64B658_Owner1;Value2:Boolean;Bits2:Integer absolute velocitydispersion;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Owner1:=TBorrowed_Keeper_64B658_Owner1(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),managername,key));
 Value2:=(TObject(Owner1) is TClass(NativeSlot_00887D14));
 if not (Value2) then goto Missing;
 Owner1.Field24:=Bits2;
 Missing:
 ;
end;

{ procedure MyGameObjectPFXInitialPosition(const managername: String; const key: String; initialpositionx: Float; initialpositiony: Float; initialpositionz: Float) }
procedure MyGameObjectPFXInitialPosition(const managername:AnsiString;const key:AnsiString;initialpositionx:Single;initialpositiony:Single;initialpositionz:Single);stdcall;
label Missing;
var Value0:Boolean;Owner1:PKeeper_64B6B4_Owner1;Value2:Boolean;Owner3:PKeeper_64B6B4_Owner3;
begin
 Value0:=TM00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs).Invoke;
 if not (Value0) then goto Missing;
 Owner1:=PKeeper_64B6B4_Owner1(TM007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value).Invoke(TM00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs).Invoke,managername,key));
 Value2:=(TObject(Owner1) is TClass(NativeSlot_00887D14));
 if not (Value2) then goto Missing;
 Owner3:=PKeeper_64B6B4_Owner3(Owner1);
 PReceiver1C_M00890D34_Void_Pointer_Integer_Single(Owner3)^.Value.Invoke(0,initialpositionx);
 PReceiver1C_M00890D34_Void_Pointer_Integer_Single(Owner3)^.Value.Invoke(1,initialpositiony);
 PReceiver1C_M00890D34_Void_Pointer_Integer_Single(Owner3)^.Value.Invoke(2,initialpositionz);
 Missing:
 ;
end;

{ procedure MyGameObjectPFXPositionDispersion(const managername: String; const key: String; positiondispersion: Float) }
procedure MyGameObjectPFXPositionDispersion(const managername:AnsiString;const key:AnsiString;positiondispersion:Single);stdcall;
label Missing;
var Value0:Boolean;Owner1:TBorrowed_Keeper_64B738_Owner1;Value2:Boolean;Bits2:Integer absolute positiondispersion;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Owner1:=TBorrowed_Keeper_64B738_Owner1(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),managername,key));
 Value2:=(TObject(Owner1) is TClass(NativeSlot_00887D14));
 if not (Value2) then goto Missing;
 Owner1.Field28:=Bits2;
 Missing:
 ;
end;

{ procedure MyGameObjectPFXPositionDispersionRange(const managername: String; const key: String; positiondispersionrangex: Float; positiondispersionrangey: Float; positiondispersionrangez: Float) }
procedure MyGameObjectPFXPositionDispersionRange(const managername:AnsiString;const key:AnsiString;positiondispersionrangex:Single;positiondispersionrangey:Single;positiondispersionrangez:Single);stdcall;
label Missing;
var Value0:Boolean;Owner1:PKeeper_64B794_Owner1;Value2:Boolean;Owner3:PKeeper_64B794_Owner3;
begin
 Value0:=TM00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs).Invoke;
 if not (Value0) then goto Missing;
 Owner1:=PKeeper_64B794_Owner1(TM007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value).Invoke(TM00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs).Invoke,managername,key));
 Value2:=(TObject(Owner1) is TClass(NativeSlot_00887D14));
 if not (Value2) then goto Missing;
 Owner3:=PKeeper_64B794_Owner3(Owner1);
 PReceiver20_M00890D34_Void_Pointer_Integer_Single(Owner3)^.Value.Invoke(0,positiondispersionrangex);
 PReceiver20_M00890D34_Void_Pointer_Integer_Single(Owner3)^.Value.Invoke(1,positiondispersionrangey);
 PReceiver20_M00890D34_Void_Pointer_Integer_Single(Owner3)^.Value.Invoke(2,positiondispersionrangez);
 Missing:
 ;
end;

{ procedure MyGameObjectPFXParticleInterval(const managername: String; const key: String; particleinterval: Float) }
procedure MyGameObjectPFXParticleInterval(const managername:AnsiString;const key:AnsiString;particleinterval:Single);stdcall;
label Missing;
var Value0:Boolean;Owner1:PKeeper_64B818_Owner1;Value2:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Owner1:=PKeeper_64B818_Owner1(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),managername,key));
 Value2:=(TObject(Owner1) is TClass(NativeSlot_00887D14));
 if not (Value2) then goto Missing;
 N0088A21C_Void_Pointer_Single(Owner1,particleinterval);
 Missing:
 ;
end;

{ procedure MyGameObjectPFXEnabled(const managername: String; const key: String; enabled: Boolean) }
procedure MyGameObjectPFXEnabled(const managername:AnsiString;const key:AnsiString;enabled:Boolean);stdcall;
label Missing;
var Value0:Boolean;Owner1:TBorrowed_Keeper_64B938_Owner1;Value2:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Owner1:=TBorrowed_Keeper_64B938_Owner1(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),managername,key));
 Value2:=(TObject(Owner1) is TClass(NativeSlot_00887D14));
 if not (Value2) then goto Missing;
 Owner1.Field33:=Byte(enabled);
 Missing:
 ;
end;

{ procedure MyGameObjectPFXDelete(const managername: String; const key: String) }
procedure MyGameObjectPFXDelete(const managername:AnsiString;const key:AnsiString);stdcall;
label Missing;
var Value0:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 N00760B5C_Void_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),managername,key);
 Missing:
 ;
end;

{  function GetGameObjectMyGrHandle(): Integer }
function GetGameObjectMyGrHandle():Integer;stdcall;
label Missing;
var Value0:Boolean;
begin
 Result:=0;
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 if (PFieldAC_Cardinal(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value=0) then goto Missing;
 Result:=N007B03C0_Integer_Pointer(PFieldAC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value);
 Missing:
 ;
end;

{  function GetGameObjectMyLODActorName(): String }
function GetGameObjectMyLODActorName():AnsiString;stdcall;
label Missing;
var Value0:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Result:=N007C74C8_AnsiString_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs));
 Missing:
 ;
end;

{  function GetGameObjectLODActorNameByHandle(gohandle: Integer): String }
function GetGameObjectLODActorNameByHandle(gohandle:Integer):AnsiString;stdcall;
label Missing;
var Owner0:PKeeper_64BE04_Owner0;
begin
 Owner0:=PKeeper_64BE04_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 Result:=N007C74C8_AnsiString_Pointer(Owner0);
 Missing:
 ;
end;

{  function GetGameObjectRelativePositionByHandle(gohandle: Integer; gohandlesecond: Integer): String }
function GetGameObjectRelativePositionByHandle(gohandle:Integer;gohandlesecond:Integer):AnsiString;stdcall;
label Missing;
var Owner0:PKeeper_64C12C_Owner0;Owner1:PKeeper_64C12C_Owner1;
begin
 Owner0:=PKeeper_64C12C_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 Owner1:=PKeeper_64C12C_Owner1(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandlesecond));
 if Owner0=nil then goto Missing;
 if Owner1=nil then goto Missing;
 Result:=N00847164_AnsiString_Pointer(N007CC638_Pointer_Pointer_Pointer(Owner0,Owner1));
 Missing:
 ;
end;

{  function GetGameObjectMyRelativePositionByHandle(gohandle: Integer): String }
function GetGameObjectMyRelativePositionByHandle(gohandle:Integer):AnsiString;stdcall;
label Missing;
var Value0:Boolean;Owner1:PKeeper_64C170_Owner1;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Owner1:=PKeeper_64C170_Owner1(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner1=nil then goto Missing;
 Result:=N00847164_AnsiString_Pointer(N007CC638_Pointer_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),Owner1));
 Missing:
 ;
end;

{  function GetGameObjectRelativeAngleByHandle(gohandle: Integer; gohandlesecond: Integer): Float }
function GetGameObjectRelativeAngleByHandle(gohandle:Integer;gohandlesecond:Integer):Single;stdcall;
label Missing;
var Owner0:PKeeper_64C1B4_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_64C1B4_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 Value1:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandlesecond);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 Result:=N007CC6B8_Single_Pointer_Pointer(Owner0,Value1);
 Missing:
 ;
end;

{  function GetGameObjectFloatValueByHandle(gohandle: Integer; const key: String): Float }
function GetGameObjectFloatValueByHandle(gohandle:Integer;const key:AnsiString):Single;stdcall;
label Missing;
var Owner0:PKeeper_64C2EC_Owner0;ResultBits:Integer absolute Result;Value1:Boolean;
begin
 Owner0:=PKeeper_64C2EC_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 ResultBits:=0;
 if Owner0=nil then goto Missing;
 Value1:=N007C330C_Boolean_Pointer(Owner0);
 if not (Value1) then goto Missing;
 Result:=N00863FDC_Single_Pointer_AnsiString(N007C32EC_Pointer_Pointer(Owner0),key);
 Missing:
 ;
end;

{  function GetGameObjectMyRelativeQuarterByHandle(targetgohandle: Integer): String }
function GetGameObjectMyRelativeQuarterByHandle(targetgohandle:Integer):AnsiString;stdcall;
label Missing,Branch1,Branch2;
var Value0:Boolean;Owner1:PKeeper_64C45C_Owner1;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Owner1:=PKeeper_64C45C_Owner1(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,targetgohandle));
 goto Branch1;
 Missing:
 Owner1:=PKeeper_64C45C_Owner1(nil);
 Branch1:
 if Owner1=nil then goto Branch2;
 Result:=N00847184_AnsiString_Pointer(N007CC714_Pointer_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),Owner1));
 Branch2:
 ;
end;

{  function GetGameObjectRelativeQuarterByHandle(gohandle: Integer; targetgohandle: Integer): String }
function GetGameObjectRelativeQuarterByHandle(gohandle:Integer;targetgohandle:Integer):AnsiString;stdcall;
label Missing;
var Owner0:PKeeper_64C4EC_Owner0;Owner1:PKeeper_64C4EC_Owner1;
begin
 Owner0:=PKeeper_64C4EC_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 Owner1:=PKeeper_64C4EC_Owner1(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,targetgohandle));
 if Owner0=nil then goto Missing;
 if Owner1=nil then goto Missing;
 Result:=N00847184_AnsiString_Pointer(N007CC714_Pointer_Pointer_Pointer(Owner0,Owner1));
 Missing:
 ;
end;

{  function GetGameObjectMySqrDistanceTo(const toplayername: String; const tocustomname: String): Float }
function GetGameObjectMySqrDistanceTo(const toplayername:AnsiString;const tocustomname:AnsiString):Single;stdcall;
label Missing,Branch1,Branch2,Branch3,Branch4;
var Value0:Boolean;Value1:Pointer;Owner2:PKeeper_64C698_Owner2;ResultBits:Integer absolute Result;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Branch3;
 Value1:=N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value1=nil) then goto Missing;
 Owner2:=PKeeper_64C698_Owner2(N0078F998_Pointer_Pointer_AnsiString_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),toplayername,tocustomname));
 goto Branch1;
 Missing:
 Owner2:=PKeeper_64C698_Owner2(nil);
 Branch1:
 if Owner2=nil then goto Branch2;
 Result:=N004CA5AC_Single_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),Owner2);
 goto Branch4;
 Branch2:
 ResultBits:=0;
 goto Branch4;
 Branch3:
 ResultBits:=0;
 Branch4:
 ;
end;

{  function GetGameObjectSqrDistanceToByHandle(gohandle: Integer; togohandle: Integer): Float }
function GetGameObjectSqrDistanceToByHandle(gohandle:Integer;togohandle:Integer):Single;stdcall;
label Missing,Branch1,Branch2;
var Owner0:PKeeper_64C704_Owner0;Value1:Pointer;
begin
 Owner0:=PKeeper_64C704_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0<>nil then with Owner0^ do begin
 Value1:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,togohandle);
 if (Value1=nil) then goto Missing;
 Result:=N004CA5AC_Single_Pointer_Pointer(Owner0,Value1);
 goto Branch2;
 Missing:
 Result:=0.0;
 goto Branch2;
 end;
 Branch1:
 Result:=0.0;
 Branch2:
 ;
end;

{  function GetGameObjectMySqrDistanceToByHandle(togohandle: Integer): Float }
function GetGameObjectMySqrDistanceToByHandle(togohandle:Integer):Single;stdcall;
label Missing,Branch1,Branch2;
var Value0:Boolean;Owner1:PKeeper_64C754_Owner1;ResultBits:Integer absolute Result;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Branch1;
 Owner1:=PKeeper_64C754_Owner1(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,togohandle));
 if Owner1=nil then goto Missing;
 Result:=N004CA5AC_Single_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),Owner1);
 goto Branch2;
 Missing:
 ResultBits:=0;
 goto Branch2;
 Branch1:
 ResultBits:=0;
 Branch2:
 ;
end;

{  function GetGameObjectMyRelativeQuarterExtByHandle(targetgohandle: Integer; fov: Float): String }
function GetGameObjectMyRelativeQuarterExtByHandle(targetgohandle:Integer;fov:Single):AnsiString;stdcall;
label Missing,Branch1,Branch2;
var Value0:Boolean;Owner1:PKeeper_64C910_Owner1;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Owner1:=PKeeper_64C910_Owner1(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,targetgohandle));
 goto Branch1;
 Missing:
 Owner1:=PKeeper_64C910_Owner1(nil);
 Branch1:
 if Owner1=nil then goto Branch2;
 Result:=N00847184_AnsiString_Pointer(N007CC808_Pointer_Pointer_Pointer_Single(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),Owner1,fov));
 Branch2:
 ;
end;

{  function GetGameObjectRelativeQuarterExtByHandle(gohandle: Integer; targetgohandle: Integer; fov: Float): String }
function GetGameObjectRelativeQuarterExtByHandle(gohandle:Integer;targetgohandle:Integer;fov:Single):AnsiString;stdcall;
label Missing;
var Owner0:PKeeper_64C9A8_Owner0;Owner1:PKeeper_64C9A8_Owner1;
begin
 Owner0:=PKeeper_64C9A8_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 Owner1:=PKeeper_64C9A8_Owner1(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,targetgohandle));
 if Owner0=nil then goto Missing;
 if Owner1=nil then goto Missing;
 Result:=N00847184_AnsiString_Pointer(N007CC808_Pointer_Pointer_Pointer_Single(Owner0,Owner1,fov));
 Missing:
 ;
end;

{ procedure SetGameObjectSTOHandleByHandle(gohandle: Integer; stohandle: Integer) }
procedure SetGameObjectSTOHandleByHandle(gohandle:Integer;stohandle:Integer);stdcall;
label Missing,Branch1;
var Owner0:PKeeper_64CB18_Owner0;Value1:Integer;Value2:Pointer;
begin
 Owner0:=PKeeper_64CB18_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0<>nil then with Owner0^ do begin
 Value1:=stohandle;
 Value2:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,Value1);
 if (Value2=nil) then goto Missing;
 N007CA548_Void_Pointer_Integer(Owner0,Value1);
 goto Branch1;
 Missing:
 N007CA548_Void_Pointer_Integer(Owner0,0);
 end;
 Branch1:
 ;
end;

{  function GetGameObjectMyCollisionExecAsFunc(): boolean }
function GetGameObjectMyCollisionExecAsFunc():Boolean;stdcall;
label Missing,Branch1;
var Value0:Boolean;Value1:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Value1:=N007CE4FC_Boolean_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs));
 if (Value1) then goto Branch1;
 Missing:
 Result:=False;
 Exit;
 Branch1:
 Result:=Boolean(Byte(1));
 ;
end;

{ procedure SetGameObjectStateCollisionObjectByHandle(gohandle, goscohandle: Integer) }
procedure SetGameObjectStateCollisionObjectByHandle(gohandle:Integer;goscohandle:Integer);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_64D688_Owner0;Value1:Pointer;
begin
 Owner0:=TBorrowed_Keeper_64D688_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 Value1:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,goscohandle);
 if Owner0=nil then goto Missing;
 Owner0.FieldB4:=Value1;
 Missing:
 ;
end;

{  function GetGameObjectMyAutoOffset(): Boolean }
function GetGameObjectMyAutoOffset():Boolean;stdcall;
label Missing;
var Value0:Boolean;Value1:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Value1:=N007CA824_Boolean_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs));
 Missing:
 Result:=Value1;
 ;
end;

{  function GetGameObjectAutoOffsetByHandle(gohandle: Integer): Boolean }
function GetGameObjectAutoOffsetByHandle(gohandle:Integer):Boolean;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if (Value0=nil) then goto Missing;
 Result:=N007CA824_Boolean_Pointer(Value0);
 goto Branch1;
 Missing:
 Result:=Boolean(Byte(1));
 Branch1:
 ;
end;

{  function GetGameObjectMyFeedBackPlayed(): Boolean }
function GetGameObjectMyFeedBackPlayed():Boolean;stdcall;
label Missing;
var Value0:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 if (PField28_Cardinal(PFieldD4_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value=0) then goto Missing;
 Result:=Boolean(Byte(1));
 Exit;
 Missing:
 Result:=False;
 ;
end;

{  function GetGameObjectFeedBackPlayedByHandle(gohandle: Integer): Boolean }
function GetGameObjectFeedBackPlayedByHandle(gohandle:Integer):Boolean;stdcall;
label Missing,Branch1;
var Value0:Pointer;Selected1:Byte;
begin
 Value0:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if (Value0=nil) then goto Missing;
 if (PField28_Cardinal(PFieldD4_Pointer(Value0)^.Value)^.Value=0) then goto Missing;
 Selected1:=Byte(1);
 Result:=Boolean(Selected1);
 goto Branch1;
 Missing:
 Selected1:=Byte(0);
 Result:=Boolean(Selected1);
 Branch1:
 ;
end;

{ procedure GameObjectPFXDisabledIfOwnerInvisibleByHandle(gohandle: Integer; const managername: String; const key: String; disabledifownerinvisible: Boolean) }
procedure GameObjectPFXDisabledIfOwnerInvisibleByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;disabledifownerinvisible:Boolean);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_64E424_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_64E424_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 Owner0:=TBorrowed_Keeper_64E424_Owner0(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key));
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00887D14));
 if not (Value1) then goto Missing;
 Owner0.Field34:=Byte(disabledifownerinvisible);
 Missing:
 ;
end;

{  function GameObjectEffectBehaviourByHandle(gohandle: Integer; const key: String): Integer }
function GameObjectEffectBehaviourByHandle(gohandle:Integer;const key:AnsiString):Integer;stdcall;
label Missing;
var Owner0:PKeeper_64E478_Owner0;Owner1:PKeeper_64E478_Owner1;
begin
 Result:=0;
 Owner0:=PKeeper_64E478_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 Owner1:=PKeeper_64E478_Owner1(N004C4BF0_Pointer_Pointer_AnsiString(N004CC430_Pointer_Pointer(Owner0),key));
 if (Integer(Owner1)<0) then goto Missing;
 Result:=N004CCCA0_Integer_Pointer_Pointer(N004CC430_Pointer_Pointer(Owner0),Owner1);
 Missing:
 ;
end;

{ procedure GameObjectPFXEffectScaleByHandle(gohandle: Integer; const managername: String; const key: String; effectscale: Float) }
procedure GameObjectPFXEffectScaleByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;effectscale:Single);stdcall;
label Missing;
var Owner0:PKeeper_64E4C4_Owner0;Value1:Boolean;
begin
 Owner0:=PKeeper_64E4C4_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 Owner0:=PKeeper_64E4C4_Owner0(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key));
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00887D14));
 if not (Value1) then goto Missing;
 N00889384_Void_Pointer_Single(Owner0,effectscale);
 Missing:
 ;
end;

{ procedure GameObjectPFXRotationDispersionByHandle(gohandle: Integer; const managername: String; const key: String; rotationdispersion: Float) }
procedure GameObjectPFXRotationDispersionByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;rotationdispersion:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_64E51C_Owner0;Value1:Boolean;Bits3:Integer absolute rotationdispersion;
begin
 Owner0:=TBorrowed_Keeper_64E51C_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 Owner0:=TBorrowed_Keeper_64E51C_Owner0(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key));
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00887D14));
 if not (Value1) then goto Missing;
 Owner0.Field40:=Bits3;
 Missing:
 ;
end;

{ procedure MyGameObjectPFXDisabledIfOwnerInvisible(const managername: String; const key: String; disabledifownerinvisible: Boolean) }
procedure MyGameObjectPFXDisabledIfOwnerInvisible(const managername:AnsiString;const key:AnsiString;disabledifownerinvisible:Boolean);stdcall;
label Missing;
var Value0:Boolean;Owner1:TBorrowed_Keeper_64E570_Owner1;Value2:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Owner1:=TBorrowed_Keeper_64E570_Owner1(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),managername,key));
 Value2:=(TObject(Owner1) is TClass(NativeSlot_00887D14));
 if not (Value2) then goto Missing;
 Owner1.Field34:=Byte(disabledifownerinvisible);
 Missing:
 ;
end;

{ procedure MyGameObjectPFXEffectScale(const managername: String; const key: String; effectscale: Float) }
procedure MyGameObjectPFXEffectScale(const managername:AnsiString;const key:AnsiString;effectscale:Single);stdcall;
label Missing;
var Value0:Boolean;Owner1:PKeeper_64E5CC_Owner1;Value2:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Owner1:=PKeeper_64E5CC_Owner1(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),managername,key));
 Value2:=(TObject(Owner1) is TClass(NativeSlot_00887D14));
 if not (Value2) then goto Missing;
 N00889384_Void_Pointer_Single(Owner1,effectscale);
 Missing:
 ;
end;

{ procedure MyGameObjectPFXRotationDispersion(const managername: String; const key: String; rotationdispersion: Float) }
procedure MyGameObjectPFXRotationDispersion(const managername:AnsiString;const key:AnsiString;rotationdispersion:Single);stdcall;
label Missing;
var Value0:Boolean;Owner1:TBorrowed_Keeper_64E62C_Owner1;Value2:Boolean;Bits2:Integer absolute rotationdispersion;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Owner1:=TBorrowed_Keeper_64E62C_Owner1(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),managername,key));
 Value2:=(TObject(Owner1) is TClass(NativeSlot_00887D14));
 if not (Value2) then goto Missing;
 Owner1.Field40:=Bits2;
 Missing:
 ;
end;

{  function GetGameObjectIndexByHandle(gohandle: Integer): Integer }
function GetGameObjectIndexByHandle(gohandle:Integer):Integer;stdcall;
label Missing,Branch1;
var Value0:TBorrowed_64E6E0_Value0;
begin
 Value0:=TBorrowed_64E6E0_Value0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if (Value0=nil) then goto Missing;
 Result:=N0078EDF8_Integer_Pointer_Pointer(Value0.FieldA8,Value0);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{ procedure MyGameObjectPFXSrcLibCreate(const libsourcename: String; const key: String) }
procedure MyGameObjectPFXSrcLibCreate(const libsourcename:AnsiString;const key:AnsiString);stdcall;
label Missing;
var Value0:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 N00761BF8_Void_Pointer_Pointer_AnsiString_AnsiString(PField90_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),libsourcename,key);
 Missing:
 ;
end;

{ procedure GameObjectPFXSrcLibCreateByHandle(gohandle: Integer; const libsourcename: String; const key: String) }
procedure GameObjectPFXSrcLibCreateByHandle(gohandle:Integer;const libsourcename:AnsiString;const key:AnsiString);stdcall;
label Missing;
var Owner0:PKeeper_64E74C_Owner0;
begin
 Owner0:=PKeeper_64E74C_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 N00761BF8_Void_Pointer_Pointer_AnsiString_AnsiString(PField90_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,libsourcename,key);
 Missing:
 ;
end;

{  function GameObjectPFXIsCreatedHandle(gohandle: Integer; const managername: String; const key: String): Boolean }
function GameObjectPFXIsCreatedHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString):Boolean;stdcall;
label Missing,Branch1,Branch2,Branch3,Branch4,Branch5,Branch6,Branch7,Branch8;
var Owner0:PKeeper_64E9C4_Owner0;Owner1:PKeeper_64E9C4_Owner1;Value2:Pointer;Value3:Pointer;Value4:Pointer;Value5:Pointer;Value6:Pointer;Value7:Pointer;Value8:Pointer;Value9:Pointer;Value10:Pointer;
begin
 Result:=False;
 Owner0:=PKeeper_64E9C4_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0<>nil then with Owner0^ do begin
 Owner1:=PKeeper_64E9C4_Owner1(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if Owner1<>nil then with Owner1^ do begin
 if (N0075F3C0_Byte_Pointer(Owner1)<>1) then goto Missing;
 Value2:=N00888A38_Pointer_Pointer_AnsiString(Owner0,key);
 Result:=(Value2<>nil);
 goto Branch8;
 Missing:
 if (N0075F3C0_Byte_Pointer(Owner1)<>2) then goto Branch1;
 Value3:=N00885498_Pointer_Pointer_AnsiString(Owner0,key);
 Result:=(Value3<>nil);
 goto Branch8;
 Branch1:
 if (N0075F3C0_Byte_Pointer(Owner1)<>3) then goto Branch2;
 Value4:=N008819AC_Pointer_Pointer_AnsiString(Owner0,key);
 Result:=(Value4<>nil);
 goto Branch8;
 Branch2:
 if (N0075F3C0_Byte_Pointer(Owner1)<>4) then goto Branch3;
 Value5:=N008813AC_Pointer_Pointer_AnsiString(Owner0,key);
 Result:=(Value5<>nil);
 goto Branch8;
 Branch3:
 if (N0075F3C0_Byte_Pointer(Owner1)<>5) then goto Branch4;
 Value6:=N00879928_Pointer_Pointer_AnsiString(Owner0,key);
 Result:=(Value6<>nil);
 goto Branch8;
 Branch4:
 if (N0075F3C0_Byte_Pointer(Owner1)<>6) then goto Branch5;
 Value7:=N00805484_Pointer_Pointer_AnsiString(Owner0,key);
 Result:=(Value7<>nil);
 goto Branch8;
 Branch5:
 if (N0075F3C0_Byte_Pointer(Owner1)<>7) then goto Branch6;
 Value8:=N0080184C_Pointer_Pointer_AnsiString(Owner0,key);
 Result:=(Value8<>nil);
 goto Branch8;
 Branch6:
 if (N0075F3C0_Byte_Pointer(Owner1)<>8) then goto Branch7;
 Value9:=N007FE3A8_Pointer_Pointer_AnsiString(Owner0,key);
 Result:=(Value9<>nil);
 goto Branch8;
 Branch7:
 if (N0075F3C0_Byte_Pointer(Owner1)<>9) then goto Branch8;
 Value10:=N007F8710_Pointer_Pointer_AnsiString(Owner0,key);
 Result:=(Value10<>nil);
 end;
 end;
 Branch8:
 ;
end;

{ procedure MyGameObjectPFXSetLifeTime(const managername: String; const key: String; lifetime: Float) }
procedure MyGameObjectPFXSetLifeTime(const managername:AnsiString;const key:AnsiString;lifetime:Single);stdcall;
label Missing;
var Value0:Boolean;Owner1:TBorrowed_Keeper_64ECE8_Owner1;Value2:Boolean;Bits2:Integer absolute lifetime;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Owner1:=TBorrowed_Keeper_64ECE8_Owner1(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),managername,key));
 Value2:=(TObject(Owner1) is TClass(NativeSlot_00887D14));
 if not (Value2) then goto Missing;
 Owner1.Field44:=Bits2;
 Missing:
 ;
end;

{ procedure GameObjectPFXSetLifeTimeByHandle(gohandle: Integer; const managername: String; const key: String; lifetime: Float) }
procedure GameObjectPFXSetLifeTimeByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;lifetime:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_64ED44_Owner0;Value1:Boolean;Bits3:Integer absolute lifetime;
begin
 Owner0:=TBorrowed_Keeper_64ED44_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 Owner0:=TBorrowed_Keeper_64ED44_Owner0(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key));
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00887D14));
 if not (Value1) then goto Missing;
 Owner0.Field44:=Bits3;
 Missing:
 ;
end;

{  function GetGameObjectMyTileInPosition(): Integer }
function GetGameObjectMyTileInPosition():Integer;stdcall;
label Missing,Branch1,Branch2;
var Value0:Boolean;Value1:Pointer;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Branch1;
 Value1:=N007CE6A4_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs));
 if (Value1=nil) then goto Missing;
 Result:=PField8_Integer(Value1)^.Value;
 goto Branch2;
 Missing:
 Result:=0;
 Exit;
 Branch1:
 Result:=0;
 Branch2:
 ;
end;

{  function GetGameObjectTileInPositionByHandle(gohandle: Integer): Integer }
function GetGameObjectTileInPositionByHandle(gohandle:Integer):Integer;stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;Value1:Pointer;Selected2:Integer;
begin
 Value0:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if (Value0=nil) then goto Branch1;
 Value1:=N007CE6A4_Pointer_Pointer(Value0);
 if (Value1=nil) then goto Missing;
 Result:=PField8_Integer(Value1)^.Value;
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

{  function GetGameObjectAnimationCycleIndexByName(gohandle: Integer; const animname: String): Integer }
function GetGameObjectAnimationCycleIndexByName(gohandle:Integer;const animname:AnsiString):Integer;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_64EE38_Owner0;
begin
 Owner0:=PKeeper_64EE38_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 Result:=N0086EB58_Integer_Pointer_AnsiString(N007CBE5C_Pointer_Pointer(Owner0),animname);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function GetGameObjectAnimationCycleNameByIndex(gohandle: Integer; animindex: Integer): String }
function GetGameObjectAnimationCycleNameByIndex(gohandle:Integer;animindex:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Input0:Integer;Owner1:PKeeper_64EE68_Owner1;Value1:Pointer;
begin
 Input0:=animindex;
 Owner1:=PKeeper_64EE68_Owner1(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner1=nil then goto Missing;
 Value1:=N007CBE5C_Pointer_Pointer(Owner1);
 if (Value1=nil) then goto Missing;
 if (Input0<0) then goto Missing;
 if (Input0>=N0086EAD0_Integer_Pointer(N007CBE5C_Pointer_Pointer(Owner1))) then goto Missing;
 Result:=PField38_AnsiString(N0086E800_Pointer_Pointer_Integer(N007CBE5C_Pointer_Pointer(Owner1),Input0))^.Value;
 goto Branch1;
 Missing:
 Result:='';
 Branch1:
 ;
end;

{  function GetGameObjectMyStatesTagForceUpdate: Boolean }
function GetGameObjectMyStatesTagForceUpdate():Boolean;stdcall;
label Missing;
var Value0:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Result:=((PField190_Integer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value and 8)<>0);
 Exit;
 Missing:
 Result:=False;
 ;
end;

{  function GetGameObjectStatesTagForceUpdateByHandle(gohandle: Integer): Boolean }
function GetGameObjectStatesTagForceUpdateByHandle(gohandle:Integer):Boolean;stdcall;
label Missing,Branch1;
var Value0:Pointer;Selected1:Boolean;
begin
 Value0:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if (Value0=nil) then goto Missing;
 Selected1:=((PField190_Integer(Value0)^.Value and 8)<>0);
 Result:=Selected1;
 goto Branch1;
 Missing:
 Selected1:=False;
 Result:=Selected1;
 Branch1:
 ;
end;

{ procedure ResetGameObjectPrevStatesTagByHandle(gohandle: Integer) }
procedure ResetGameObjectPrevStatesTagByHandle(gohandle:Integer);stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if (Value0=nil) then goto Missing;
 PField18C_Integer(Value0)^.Value:=0;
 Missing:
 ;
end;

{  function GetGameObjectStatesTagUpdateSTOByHandle(const gohnd: Integer): Boolean }
function GetGameObjectStatesTagUpdateSTOByHandle(gohnd:Integer):Boolean;stdcall;
label Missing,Branch1;
var Value0:Pointer;Selected1:Boolean;
begin
 Value0:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if (Value0=nil) then goto Missing;
 Selected1:=((PField190_Integer(Value0)^.Value and 1)<>0);
 Result:=Selected1;
 goto Branch1;
 Missing:
 Selected1:=False;
 Result:=Selected1;
 Branch1:
 ;
end;

{  function GetGameObjectStatesTagUpdateSTPByHandle(const gohnd: Integer): Boolean }
function GetGameObjectStatesTagUpdateSTPByHandle(gohnd:Integer):Boolean;stdcall;
label Missing,Branch1;
var Value0:Pointer;Selected1:Boolean;
begin
 Value0:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if (Value0=nil) then goto Missing;
 Selected1:=((PField190_Integer(Value0)^.Value and 2)<>0);
 Result:=Selected1;
 goto Branch1;
 Missing:
 Selected1:=False;
 Result:=Selected1;
 Branch1:
 ;
end;

{  function GetGameObjectStatesTagUpdateSTAByHandle(const gohnd: Integer): Boolean }
function GetGameObjectStatesTagUpdateSTAByHandle(gohnd:Integer):Boolean;stdcall;
label Missing,Branch1;
var Value0:Pointer;Selected1:Boolean;
begin
 Value0:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if (Value0=nil) then goto Missing;
 Selected1:=((PField190_Integer(Value0)^.Value and 4)<>0);
 Result:=Selected1;
 goto Branch1;
 Missing:
 Selected1:=False;
 Result:=Selected1;
 Branch1:
 ;
end;

{  function GetGameObjectStatesTagUpdateTSByHandle(const gohnd: Integer): Boolean }
function GetGameObjectStatesTagUpdateTSByHandle(gohnd:Integer):Boolean;stdcall;
label Missing,Branch1;
var Value0:Pointer;Selected1:Boolean;
begin
 Value0:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if (Value0=nil) then goto Missing;
 Selected1:=((PField190_Integer(Value0)^.Value and 8)<>0);
 Result:=Selected1;
 goto Branch1;
 Missing:
 Selected1:=False;
 Result:=Selected1;
 Branch1:
 ;
end;

{  function GetGameObjectStatesTagUpdateRECByHandle(const gohnd: Integer): Boolean }
function GetGameObjectStatesTagUpdateRECByHandle(gohnd:Integer):Boolean;stdcall;
label Missing,Branch1;
var Value0:Pointer;Selected1:Boolean;
begin
 Value0:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd);
 if (Value0=nil) then goto Missing;
 Selected1:=((PField190_Integer(Value0)^.Value and 16)<>0);
 Result:=Selected1;
 goto Branch1;
 Missing:
 Selected1:=False;
 Result:=Selected1;
 Branch1:
 ;
end;

{ procedure GameObjectMySetFrameAnimation(const frameanimationname: String; randomoffsetframeanimation: Boolean) }
procedure GameObjectMySetFrameAnimation(const frameanimationname:AnsiString;randomoffsetframeanimation:Boolean);stdcall;
label Missing;
var Value0:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 N0086FCB0_Void_Pointer_AnsiString_Boolean_Integer(PFieldD4_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,frameanimationname,randomoffsetframeanimation,1);
 Missing:
 ;
end;

{ procedure GameObjectMySwitchToFrameAnimation(const frameanimationname: String; randomoffsetframeanimation: Boolean) }
procedure GameObjectMySwitchToFrameAnimation(const frameanimationname:AnsiString;randomoffsetframeanimation:Boolean);stdcall;
label Missing;
var Value0:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 N0086FC3C_Void_Pointer_AnsiString_Boolean_Integer(PFieldD4_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,frameanimationname,randomoffsetframeanimation,1);
 Missing:
 ;
end;

{ procedure GameObjectMySwitchToAnimationCyclesDefault(const name: String) }
procedure GameObjectMySwitchToAnimationCyclesDefault(const name:AnsiString);stdcall;
label Missing;
var Value0:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 N0086FB08_Void_Pointer_AnsiString_Integer_Integer(PFieldD4_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name,0,0);
 Missing:
 ;
end;

{ procedure GameObjectSwitchToAnimationCyclesDefaultByHandle(gohandle: Integer; const name: String) }
procedure GameObjectSwitchToAnimationCyclesDefaultByHandle(gohandle:Integer;const name:AnsiString);stdcall;
label Missing;
var Value0:TBorrowed_64F734_Value0;
begin
 Value0:=TBorrowed_64F734_Value0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if (Value0=nil) then goto Missing;
 N0086FB08_Void_Pointer_AnsiString_Integer_Integer(Value0.FieldD4,name,0,0);
 Missing:
 ;
end;

{ procedure GameObjectMySwitchToTreeAnimationCyclesDefault(const name: String) }
procedure GameObjectMySwitchToTreeAnimationCyclesDefault(const name:AnsiString);stdcall;
label Missing;
var Value0:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 N0086F894_Void_Pointer_AnsiString_Integer_Integer_Integer_Integer(PFieldD4_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name,0,0,0,0);
 Missing:
 ;
end;

{ procedure GameObjectSwitchToTreeAnimationCyclesDefaultByHandle(gohandle: Integer; const name: String) }
procedure GameObjectSwitchToTreeAnimationCyclesDefaultByHandle(gohandle:Integer;const name:AnsiString);stdcall;
label Missing;
var Value0:TBorrowed_64F798_Value0;
begin
 Value0:=TBorrowed_64F798_Value0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if (Value0=nil) then goto Missing;
 N0086F894_Void_Pointer_AnsiString_Integer_Integer_Integer_Integer(Value0.FieldD4,name,0,0,0,0);
 Missing:
 ;
end;

{ procedure GameObjectMySwitchToFBAnimationCyclesDefault(const name: String) }
procedure GameObjectMySwitchToFBAnimationCyclesDefault(const name:AnsiString);stdcall;
label Missing;
var Value0:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 N0086F770_Void_Pointer_AnsiString_Integer_Integer(PFieldD4_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name,0,0);
 Missing:
 ;
end;

{ procedure SetGameObjectInLoadStateNameByHandle(gohandle: Integer; state: String) }
procedure SetGameObjectInLoadStateNameByHandle(gohandle:Integer;state:AnsiString);stdcall;
label Missing;
var Owner0:PKeeper_650340_Owner0;
begin
 Owner0:=PKeeper_650340_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0<>nil then with Owner0^ do begin
 PField38_AnsiString(PField28_Pointer(PFieldC8_Pointer(Owner0)^.Value)^.Value)^.Value:=state;
 end;
 Missing:
 ;
end;

{ procedure SetGameObjectTrackPointExtPoint(gohandle: Integer; x, y, z: Float) }
procedure SetGameObjectTrackPointExtPoint(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_650668_Owner0;Vector1:TVector3;
begin
 Owner0:=TBorrowed_Keeper_650668_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 N004A2188_Void_Pointer_Single_Single_Single(@Vector1,x,y,z);
 N007D23D8_Void_Pointer_Pointer(Owner0.FieldCC,@Vector1);
 Missing:
 ;
end;

{ procedure GameObjectDoRayCastTerrainByHandle(gohandle: Integer) }
procedure GameObjectDoRayCastTerrainByHandle(gohandle:Integer);stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if (Value0=nil) then goto Missing;
 PField15C_Byte(Value0)^.Value:=Byte(0);
 N007CBA68_Void_Pointer_Byte(Value0,Byte(1));
 Missing:
 ;
end;

{ procedure GameObjectMyDoRayCastTerrain }
procedure GameObjectMyDoRayCastTerrain();stdcall;
label Missing;
var Value0:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 PField15C_Byte(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=Byte(0);
 N007CBA68_Void_Pointer_Byte(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),Byte(1));
 Missing:
 ;
end;

{ procedure GameObjectMyDoRayCastNormalize(const useanimation: Boolean) }
procedure GameObjectMyDoRayCastNormalize(useanimation:Boolean);stdcall;
label Missing;
var Value0:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 N007CEF80_Void_Pointer_Pointer_Boolean(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs),N007C772C_Pointer_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)),useanimation);
 Missing:
 ;
end;

{ procedure GameObjectPFXMinExpInitSpeedByHandle(gohandle: Integer; const managername: String; const key: String; const minexpinitspeed: Float) }
procedure GameObjectPFXMinExpInitSpeedByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;minexpinitspeed:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_650E0C_Owner0;Value1:Boolean;Bits3:Integer absolute minexpinitspeed;
begin
 Owner0:=TBorrowed_Keeper_650E0C_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 Owner0:=TBorrowed_Keeper_650E0C_Owner0(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key));
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00887D14));
 if not (Value1) then goto Missing;
 Owner0.Field4C:=Bits3;
 Missing:
 ;
end;

{ procedure GameObjectPFXMaxExpInitSpeedByHandle(gohandle: Integer; const managername: String; const key: String; const maxexpinitspeed: Float) }
procedure GameObjectPFXMaxExpInitSpeedByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;maxexpinitspeed:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_650E60_Owner0;Value1:Boolean;Bits3:Integer absolute maxexpinitspeed;
begin
 Owner0:=TBorrowed_Keeper_650E60_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 Owner0:=TBorrowed_Keeper_650E60_Owner0(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key));
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00887D14));
 if not (Value1) then goto Missing;
 Owner0.Field50:=Bits3;
 Missing:
 ;
end;

{ procedure GameObjectPFXExpNumbParticlesByHandle(gohandle: Integer; const managername: String; const key: String; const expnumbparticles: Integer) }
procedure GameObjectPFXExpNumbParticlesByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;expnumbparticles:Integer);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_650EB4_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_650EB4_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 Owner0:=TBorrowed_Keeper_650EB4_Owner0(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key));
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00887D14));
 if not (Value1) then goto Missing;
 Owner0.Field54:=expnumbparticles;
 Missing:
 ;
end;

{ procedure GameObjectPFXSleepTimeByHandle(gohandle: Integer; const managername: String; const key: String; const sleeptime: Float) }
procedure GameObjectPFXSleepTimeByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;sleeptime:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_650F08_Owner0;Value1:Boolean;Bits3:Integer absolute sleeptime;
begin
 Owner0:=TBorrowed_Keeper_650F08_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0=nil then goto Missing;
 Owner0:=TBorrowed_Keeper_650F08_Owner0(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key));
 Value1:=(TObject(Owner0) is TClass(NativeSlot_00887D14));
 if not (Value1) then goto Missing;
 Owner0.Field58:=Bits3;
 Missing:
 ;
end;

{ procedure MyGameObjectPFXMinExpInitSpeed(const managername: String; const key: String; const minexpinitspeed: Float) }
procedure MyGameObjectPFXMinExpInitSpeed(const managername:AnsiString;const key:AnsiString;minexpinitspeed:Single);stdcall;
label Missing,Branch1,Branch2;
var Value0:Boolean;Owner1:TBorrowed_Keeper_650FC8_Owner1;Value2:Boolean;Bits2:Integer absolute minexpinitspeed;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Owner1:=TBorrowed_Keeper_650FC8_Owner1(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs));
 goto Branch1;
 Missing:
 Owner1:=TBorrowed_Keeper_650FC8_Owner1(nil);
 Branch1:
 if Owner1=nil then goto Branch2;
 Owner1:=TBorrowed_Keeper_650FC8_Owner1(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner1,managername,key));
 Value2:=(TObject(Owner1) is TClass(NativeSlot_00887D14));
 if not (Value2) then goto Branch2;
 Owner1.Field4C:=Bits2;
 Branch2:
 ;
end;

{ procedure MyGameObjectPFXMaxExpInitSpeed(const managername: String; const key: String; const maxexpinitspeed: Float) }
procedure MyGameObjectPFXMaxExpInitSpeed(const managername:AnsiString;const key:AnsiString;maxexpinitspeed:Single);stdcall;
label Missing,Branch1,Branch2;
var Value0:Boolean;Owner1:TBorrowed_Keeper_65102C_Owner1;Value2:Boolean;Bits2:Integer absolute maxexpinitspeed;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Owner1:=TBorrowed_Keeper_65102C_Owner1(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs));
 goto Branch1;
 Missing:
 Owner1:=TBorrowed_Keeper_65102C_Owner1(nil);
 Branch1:
 if Owner1=nil then goto Branch2;
 Owner1:=TBorrowed_Keeper_65102C_Owner1(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner1,managername,key));
 Value2:=(TObject(Owner1) is TClass(NativeSlot_00887D14));
 if not (Value2) then goto Branch2;
 Owner1.Field50:=Bits2;
 Branch2:
 ;
end;

{ procedure MyGameObjectPFXExpNumbParticles(const managername: String; const key: String; const expnumbparticles: Integer) }
procedure MyGameObjectPFXExpNumbParticles(const managername:AnsiString;const key:AnsiString;expnumbparticles:Integer);stdcall;
label Missing,Branch1,Branch2;
var Value0:Boolean;Owner1:TBorrowed_Keeper_651090_Owner1;Value2:Boolean;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Owner1:=TBorrowed_Keeper_651090_Owner1(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs));
 goto Branch1;
 Missing:
 Owner1:=TBorrowed_Keeper_651090_Owner1(nil);
 Branch1:
 if Owner1=nil then goto Branch2;
 Owner1:=TBorrowed_Keeper_651090_Owner1(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner1,managername,key));
 Value2:=(TObject(Owner1) is TClass(NativeSlot_00887D14));
 if not (Value2) then goto Branch2;
 Owner1.Field54:=expnumbparticles;
 Branch2:
 ;
end;

{ procedure MyGameObjectPFXSleepTime(const managername: String; const key: String; const sleeptime: Float) }
procedure MyGameObjectPFXSleepTime(const managername:AnsiString;const key:AnsiString;sleeptime:Single);stdcall;
label Missing,Branch1,Branch2;
var Value0:Boolean;Owner1:TBorrowed_Keeper_6510F4_Owner1;Value2:Boolean;Bits2:Integer absolute sleeptime;
begin
 Value0:=N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs);
 if not (Value0) then goto Missing;
 Owner1:=TBorrowed_Keeper_6510F4_Owner1(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs));
 goto Branch1;
 Missing:
 Owner1:=TBorrowed_Keeper_6510F4_Owner1(nil);
 Branch1:
 if Owner1=nil then goto Branch2;
 Owner1:=TBorrowed_Keeper_6510F4_Owner1(N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner1,managername,key));
 Value2:=(TObject(Owner1) is TClass(NativeSlot_00887D14));
 if not (Value2) then goto Branch2;
 Owner1.Field58:=Bits2;
 Branch2:
 ;
end;

{  function GameObjectGetTrackPointMoveDistanceToEndByHandle(gohandle: Integer): Float }
function GameObjectGetTrackPointMoveDistanceToEndByHandle(gohandle:Integer):Single;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_651158_Owner0;Value1:Boolean;ResultBits:Integer absolute Result;
begin
 Owner0:=TBorrowed_Keeper_651158_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 Value1:=N007D1CF8_Boolean_Pointer(Owner0.FieldCC);
 if (Value1) then goto Missing;
 ResultBits:=0;
 goto Branch1;
 Missing:
 ResultBits:=PFieldF4_Integer(Owner0.FieldCC)^.Value;
 Branch1:
 ;
end;

{  function GameObjectGetTrackPointMoveDistanceToAlignByHandle(gohandle: Integer): Float }
function GameObjectGetTrackPointMoveDistanceToAlignByHandle(gohandle:Integer):Single;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_65119C_Owner0;Value1:Boolean;ResultBits:Integer absolute Result;
begin
 Owner0:=TBorrowed_Keeper_65119C_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 Value1:=N007D1CF8_Boolean_Pointer(Owner0.FieldCC);
 if (Value1) then goto Missing;
 ResultBits:=0;
 goto Branch1;
 Missing:
 ResultBits:=PFieldF8_Integer(Owner0.FieldCC)^.Value;
 Branch1:
 ;
end;

{ procedure SetGameObjectBoundingModeByHandle(const gohnd: Integer; val: Integer) }
procedure SetGameObjectBoundingModeByHandle(gohnd:Integer;val:Integer);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_651FD8_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_651FD8_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0.Field98) is TClass(NativeSlot_0081EC58));
 if not (Value1) then goto Missing;
 N0081FE6C_Void_Pointer_Byte(Owner0.Field98,val);
 N008202A0_Void_Pointer(Owner0.Field98);
 Missing:
 ;
end;

{ procedure SetGameObjectBoundingDataByHandle(const gohnd: Integer; val: Integer) }
procedure SetGameObjectBoundingDataByHandle(gohnd:Integer;val:Integer);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_652064_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_652064_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0.Field98) is TClass(NativeSlot_0081EC58));
 if not (Value1) then goto Missing;
 N0081FE94_Void_Pointer_Byte(Owner0.Field98,val);
 N008202A0_Void_Pointer(Owner0.Field98);
 Missing:
 ;
end;

{ procedure SetGameObjectBoundingSpaceByHandle(const gohnd: Integer; val: Integer) }
procedure SetGameObjectBoundingSpaceByHandle(gohnd:Integer;val:Integer);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_6520F0_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_6520F0_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0.Field98) is TClass(NativeSlot_0081EC58));
 if not (Value1) then goto Missing;
 N0081FEBC_Void_Pointer_Byte(Owner0.Field98,val);
 N008202A0_Void_Pointer(Owner0.Field98);
 Missing:
 ;
end;

{  function GetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer): Float }
function GetGameObjectCustomBoundingSphereByHandle(gohnd:Integer):Single;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_65241C_Owner0;Value1:Boolean;ResultBits:Integer absolute Result;
begin
 Owner0:=TBorrowed_Keeper_65241C_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0.Field98) is TClass(NativeSlot_0081EC58));
 if not (Value1) then goto Missing;
 ResultBits:=PField4C_Integer(Owner0.Field98)^.Value;
 goto Branch1;
 Missing:
 ResultBits:=0;
 Branch1:
 ;
end;

{ procedure SetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer; val: Float) }
procedure SetGameObjectCustomBoundingSphereByHandle(gohnd:Integer;val:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_652468_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_652468_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0.Field98) is TClass(NativeSlot_0081EC58));
 if not (Value1) then goto Missing;
 N0081FF38_Void_Pointer_Single(Owner0.Field98,val);
 N008202A0_Void_Pointer(Owner0.Field98);
 Missing:
 ;
end;

{  function GetGameObjectUseCustAABBinSPByHandle(const gohnd: Integer): Boolean }
function GetGameObjectUseCustAABBinSPByHandle(gohnd:Integer):Boolean;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_6524B4_Owner0;Value1:Boolean;Selected2:Pointer;
begin
 Owner0:=TBorrowed_Keeper_6524B4_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0.Field98) is TClass(NativeSlot_0081EC58));
 if not (Value1) then goto Missing;
 Selected2:=N0081FFC4_Pointer_Pointer(Owner0.Field98);
 Result:=Boolean(Cardinal(Selected2));
 goto Branch1;
 Missing:
 Selected2:=nil;
 Result:=Boolean(Cardinal(Selected2));
 Branch1:
 ;
end;

{ procedure SetGameObjectUseCustAABBinSPByHandle(const gohnd: Integer; val: Boolean) }
procedure SetGameObjectUseCustAABBinSPByHandle(gohnd:Integer;val:Boolean);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_6524F4_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_6524F4_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0.Field98) is TClass(NativeSlot_0081EC58));
 if not (Value1) then goto Missing;
 N0081FF94_Void_Pointer_Boolean(Owner0.Field98,val);
 Missing:
 ;
end;

{  function GetGameObjectUseNoSPCullByHandle(const gohnd: Integer): Boolean }
function GetGameObjectUseNoSPCullByHandle(gohnd:Integer):Boolean;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_6525B4_Owner0;Value1:Boolean;Selected2:Pointer;
begin
 Owner0:=TBorrowed_Keeper_6525B4_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0.Field98) is TClass(NativeSlot_0081EC58));
 if not (Value1) then goto Missing;
 Selected2:=N00820028_Pointer_Pointer(Owner0.Field98);
 Result:=Boolean(Cardinal(Selected2));
 goto Branch1;
 Missing:
 Selected2:=nil;
 Result:=Boolean(Cardinal(Selected2));
 Branch1:
 ;
end;

{ procedure SetGameObjectUseNoSPCullByHandle(const gohnd: Integer; val: Boolean) }
procedure SetGameObjectUseNoSPCullByHandle(gohnd:Integer;val:Boolean);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_6525F4_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_6525F4_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0.Field98) is TClass(NativeSlot_0081EC58));
 if not (Value1) then goto Missing;
 N0081FFE8_Void_Pointer_Boolean(Owner0.Field98,val);
 Missing:
 ;
end;

{  function GetGameObjectUseCustTransformedByHandle(const gohnd: Integer): Boolean }
function GetGameObjectUseCustTransformedByHandle(gohnd:Integer):Boolean;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_652634_Owner0;Value1:Boolean;Selected2:Pointer;
begin
 Owner0:=TBorrowed_Keeper_652634_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0.Field98) is TClass(NativeSlot_0081EC58));
 if not (Value1) then goto Missing;
 Selected2:=N00820050_Pointer_Pointer(Owner0.Field98);
 Result:=Boolean(Cardinal(Selected2));
 goto Branch1;
 Missing:
 Selected2:=nil;
 Result:=Boolean(Cardinal(Selected2));
 Branch1:
 ;
end;

{ procedure SetGameObjectUseCustTransformedByHandle(const gohnd: Integer; val: Boolean) }
procedure SetGameObjectUseCustTransformedByHandle(gohnd:Integer;val:Boolean);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_652674_Owner0;Value1:Boolean;
begin
 Owner0:=TBorrowed_Keeper_652674_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0.Field98) is TClass(NativeSlot_0081EC58));
 if not (Value1) then goto Missing;
 N00820030_Void_Pointer_Boolean(Owner0.Field98,val);
 Missing:
 ;
end;

{  function GetGameObjectUncollideDeltaByHandle(const gohnd: Integer): Float }
function GetGameObjectUncollideDeltaByHandle(gohnd:Integer):Single;stdcall;
label Missing,Branch1;
var Owner0:TBorrowed_Keeper_6526B4_Owner0;Value1:Boolean;ResultBits:Integer absolute Result;
begin
 Owner0:=TBorrowed_Keeper_6526B4_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0.Field98) is TClass(NativeSlot_0081EC58));
 if not (Value1) then goto Missing;
 ResultBits:=PField50_Integer(Owner0.Field98)^.Value;
 goto Branch1;
 Missing:
 ResultBits:=0;
 Branch1:
 ;
end;

{ procedure SetGameObjectUncollideDeltaByHandle(const gohnd: Integer; val: Float) }
procedure SetGameObjectUncollideDeltaByHandle(gohnd:Integer;val:Single);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_652700_Owner0;Value1:Boolean;Bits1:Integer absolute val;
begin
 Owner0:=TBorrowed_Keeper_652700_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Value1:=(TObject(Owner0.Field98) is TClass(NativeSlot_0081EC58));
 if not (Value1) then goto Missing;
 PField50_Integer(Owner0.Field98)^.Value:=Bits1;
 Missing:
 ;
end;

{ procedure GameObjectParentToChildAbsolute(const gochild, goparent: Integer) }
procedure GameObjectParentToChildAbsolute(gochild:Integer;goparent:Integer);stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_652D88_Owner0;Value1:Pointer;
begin
 Owner0:=TBorrowed_Keeper_652D88_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gochild));
 Value1:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,goparent);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 if (Owner0.FieldA0=0) then goto Missing;
 if (PFieldA0_Byte(Value1)^.Value=0) then goto Missing;
 N007CFED0_Void_Pointer_Pointer(Owner0,Value1);
 Missing:
 ;
end;

{  function GameObjectAddNewChild(const gohandle: integer; const racename: string; const basename: string): Integer }
function GameObjectAddNewChild(gohandle:Integer;const racename:AnsiString;const basename:AnsiString):Integer;stdcall;
label Missing,Branch1;
var Value0:Pointer;Value1:Pointer;Owner2:PKeeper_65335C_Owner2;
begin
 Value0:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if (Value0=nil) then goto Branch1;
 Value1:=N007C52E4_Pointer_Pointer_AnsiString_AnsiString(Value0,basename,racename);
 if (Value1=nil) then goto Missing;
 Owner2:=PKeeper_65335C_Owner2(Value1);
 goto Branch1;
 Missing:
 Owner2:=PKeeper_65335C_Owner2(nil);
 Branch1:
 Result:=Integer(Owner2);
 ;
end;

{  function GetGameObjectCountInTLFAnimationChildrenBehaviour(const gohandle: Integer): Integer }
function GetGameObjectCountInTLFAnimationChildrenBehaviour(gohandle:Integer):Integer;stdcall;
label Missing,Branch1,Branch2,Branch3,Branch4;
var Owner0:PKeeper_653474_Owner0;Value1:Boolean;Selected2:Pointer;Selected3:Integer;
begin
 Owner0:=PKeeper_653474_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0<>nil then with Owner0^ do begin
 Value1:=N004CC40C_Boolean_Pointer(Owner0);
 if not (Value1) then goto Missing;
 Selected2:=N004C4BA0_Pointer_Pointer_Pointer(N004CC3E4_Pointer_Pointer(Owner0),NativeSlot_006130A0);
 goto Branch1;
 Missing:
 Selected2:=nil;
 Branch1:
 if (Selected2=nil) then goto Branch2;
 Result:=N006256EC_Integer_Pointer(Selected2);
 goto Branch4;
 Branch2:
 Selected3:=0;
 Result:=Selected3;
 goto Branch4;
 end;
 Branch3:
 Selected3:=0;
 Result:=Selected3;
 Branch4:
 ;
end;

{  function GetGameObjectCountInTLFAnimationBehaviour(const gohandle: Integer): Integer }
function GetGameObjectCountInTLFAnimationBehaviour(gohandle:Integer):Integer;stdcall;
label Missing,Branch1,Branch2,Branch3,Branch4;
var Owner0:PKeeper_6537BC_Owner0;Value1:Boolean;Selected2:Pointer;Selected3:Integer;
begin
 Owner0:=PKeeper_6537BC_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Owner0<>nil then with Owner0^ do begin
 Value1:=N004CC40C_Boolean_Pointer(Owner0);
 if not (Value1) then goto Missing;
 Selected2:=N004C4BA0_Pointer_Pointer_Pointer(N004CC3E4_Pointer_Pointer(Owner0),NativeSlot_00612D48);
 goto Branch1;
 Missing:
 Selected2:=nil;
 Branch1:
 if (Selected2=nil) then goto Branch2;
 Result:=N00622824_Integer_Pointer(Selected2);
 goto Branch4;
 Branch2:
 Selected3:=0;
 Result:=Selected3;
 goto Branch4;
 end;
 Branch3:
 Selected3:=0;
 Result:=Selected3;
 Branch4:
 ;
end;

{ procedure SetGameObjectOrientationByHandle(gohandle: Integer; up_x: Float; up_y: Float; up_z: Float; dir_x: Float; dir_y: Float; dir_z: Float) }
procedure SetGameObjectOrientationByHandle(gohandle:Integer;up_x:Single;up_y:Single;up_z:Single;dir_x:Single;dir_y:Single;dir_z:Single);stdcall;
var Obj:PBorrowed00655208;
begin
 Obj:=PBorrowed00655208(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then with Obj^ do begin PField1C_Single(At4C)^.Value:=up_x;PField20_Single(At4C)^.Value:=up_y;PField24_Single(At4C)^.Value:=up_z;At48.Invoke(dir_x,dir_y,dir_z); end;
end;

{  function GetGameObjectWantWallHandleByHandle(const gohandle: Integer): Integer }
function GetGameObjectWantWallHandleByHandle(gohandle:Integer):Integer;stdcall;
label Missing,Branch1,Branch2;
var Value0:Pointer;
begin
 Value0:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if (Value0=nil) then goto Branch1;
 if (PField160_Pointer(PFieldCC_Pointer(Value0)^.Value)^.Value=nil) then goto Missing;
 Result:=PField1C_Integer(PField160_Pointer(PFieldCC_Pointer(Value0)^.Value)^.Value)^.Value;
 goto Branch2;
 Missing:
 Result:=0;
 goto Branch2;
 Branch1:
 Result:=0;
 Branch2:
 ;
end;

{ procedure GameObjectDeleteWantWallCellByHandle(const gohandle: Integer) }
procedure GameObjectDeleteWantWallCellByHandle(gohandle:Integer);stdcall;
label Missing;
var Value0:TBorrowed_655C10_Value0;
begin
 Value0:=TBorrowed_655C10_Value0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if (Value0=nil) then goto Missing;
 N007D6E70_Void_Pointer_Integer(Value0.FieldCC,0);
 Missing:
 ;
end;

{  function GetGameObjectBVRayCastIntersectEnabledByHandle(const gohandle: Integer): Boolean }
function GetGameObjectBVRayCastIntersectEnabledByHandle(gohandle:Integer):Boolean;stdcall;
label Missing;
var Value0:Pointer;Value1:Boolean;
begin
 Value0:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if (Value0=nil) then goto Missing;
 Value1:=N007CD02C_Boolean_Pointer(Value0);
 Missing:
 Result:=Value1;
 ;
end;

{  function GameObjectGetOrCreateEffectFXSourceByHandle(const gohnd: Integer; const sourcename, key: String): Integer }
function GameObjectGetOrCreateEffectFXSourceByHandle(gohnd:Integer;const sourcename:AnsiString;const key:AnsiString):Integer;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_6565F4_Owner0;Selected1:Pointer;
begin
 Owner0:=PKeeper_6565F4_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Selected1:=N00761BF8_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField90_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,sourcename,key);
 Result:=Integer(Selected1);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Result:=Integer(Selected1);
 Branch1:
 ;
end;

{  function GameObjectGetOrCreateEffectFXManagerByHandle(const gohnd: Integer; const managername, key: String): Integer }
function GameObjectGetOrCreateEffectFXManagerByHandle(gohnd:Integer;const managername:AnsiString;const key:AnsiString):Integer;stdcall;
label Missing,Branch1;
var Owner0:PKeeper_656634_Owner0;Selected1:Pointer;
begin
 Owner0:=PKeeper_656634_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Selected1:=N007609A4_Pointer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key);
 Result:=Integer(Selected1);
 goto Branch1;
 Missing:
 Selected1:=nil;
 Result:=Integer(Selected1);
 Branch1:
 ;
end;

{  function GameObjectThorFXTargetByHandle(const gohnd: Integer; const managername, key: String; const x, y, z: Float): Integer }
function GameObjectThorFXTargetByHandle(gohnd:Integer;const managername:AnsiString;const key:AnsiString;x:Single;y:Single;z:Single):Integer;stdcall;
label Missing;
var Owner0:PKeeper_656674_Owner0;Value1:Boolean;
begin
 Result:=0;
 Owner0:=PKeeper_656674_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Result:=N007609A4_Integer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key);
 Value1:=(TObject(Result) is TClass(NativeSlot_0087DF3C));
 if not (Value1) then goto Missing;
 N00890D34_Void_Pointer_Integer_Single(PField14_Pointer(Result)^.Value,0,x);
 N00890D34_Void_Pointer_Integer_Single(PField14_Pointer(Result)^.Value,1,y);
 N00890D34_Void_Pointer_Integer_Single(PField14_Pointer(Result)^.Value,2,z);
 Missing:
 ;
end;

{  function GameObjectThorFXGlowSizeByHandle(const gohnd: Integer; const managername, key: String; const glowsize: Float): Integer }
function GameObjectThorFXGlowSizeByHandle(gohnd:Integer;const managername:AnsiString;const key:AnsiString;glowsize:Single):Integer;stdcall;
label Missing;
var Owner0:PKeeper_6566F8_Owner0;Value1:Boolean;Bits3:Integer absolute glowsize;
begin
 Result:=0;
 Owner0:=PKeeper_6566F8_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Result:=N007609A4_Integer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key);
 Value1:=(TObject(Result) is TClass(NativeSlot_0087DF3C));
 if not (Value1) then goto Missing;
 PField20_Integer(Result)^.Value:=Bits3;
 Missing:
 ;
end;

{  function GameObjectThorFXVibrate(const gohnd: Integer; const managername, key: String; const vibrate: Float): Integer }
function GameObjectThorFXVibrate(gohnd:Integer;const managername:AnsiString;const key:AnsiString;vibrate:Single):Integer;stdcall;
label Missing;
var Owner0:PKeeper_656754_Owner0;Value1:Boolean;Bits3:Integer absolute vibrate;
begin
 Result:=0;
 Owner0:=PKeeper_656754_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Result:=N007609A4_Integer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key);
 Value1:=(TObject(Result) is TClass(NativeSlot_0087DF3C));
 if not (Value1) then goto Missing;
 PField28_Integer(Result)^.Value:=Bits3;
 Missing:
 ;
end;

{  function GameObjectThorFXInnerColor(const gohnd: Integer; const managername, key: String; const r, g, b, a: Float): Integer }
function GameObjectThorFXInnerColor(gohnd:Integer;const managername:AnsiString;const key:AnsiString;r:Single;g:Single;b:Single;a:Single):Integer;stdcall;
label Missing;
var Owner0:PKeeper_6567B0_Owner0;Value1:Boolean;
begin
 Result:=0;
 Owner0:=PKeeper_6567B0_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Result:=N007609A4_Integer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key);
 Value1:=(TObject(Result) is TClass(NativeSlot_0087DF3C));
 if not (Value1) then goto Missing;
 N004E9A9C_Void_Pointer_Integer_Single(PField30_Pointer(Result)^.Value,0,r);
 N004E9A9C_Void_Pointer_Integer_Single(PField30_Pointer(Result)^.Value,1,g);
 N004E9A9C_Void_Pointer_Integer_Single(PField30_Pointer(Result)^.Value,2,b);
 N004E9A9C_Void_Pointer_Integer_Single(PField30_Pointer(Result)^.Value,3,a);
 Missing:
 ;
end;

{  function GameObjectThorFXOuterColor(const gohnd: Integer; const managername, key: String; const r, g, b, a: Float): Integer }
function GameObjectThorFXOuterColor(gohnd:Integer;const managername:AnsiString;const key:AnsiString;r:Single;g:Single;b:Single;a:Single):Integer;stdcall;
label Missing;
var Owner0:PKeeper_656844_Owner0;Value1:Boolean;
begin
 Result:=0;
 Owner0:=PKeeper_656844_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Result:=N007609A4_Integer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key);
 Value1:=(TObject(Result) is TClass(NativeSlot_0087DF3C));
 if not (Value1) then goto Missing;
 N004E9A9C_Void_Pointer_Integer_Single(PField34_Pointer(Result)^.Value,0,r);
 N004E9A9C_Void_Pointer_Integer_Single(PField34_Pointer(Result)^.Value,1,g);
 N004E9A9C_Void_Pointer_Integer_Single(PField34_Pointer(Result)^.Value,2,b);
 N004E9A9C_Void_Pointer_Integer_Single(PField34_Pointer(Result)^.Value,3,a);
 Missing:
 ;
end;

{  function GameObjectThorFXCoreColor(const gohnd: Integer; const managername, key: String; const r, g, b, a: Float): Integer }
function GameObjectThorFXCoreColor(gohnd:Integer;const managername:AnsiString;const key:AnsiString;r:Single;g:Single;b:Single;a:Single):Integer;stdcall;
label Missing;
var Owner0:PKeeper_6568D8_Owner0;Value1:Boolean;
begin
 Result:=0;
 Owner0:=PKeeper_6568D8_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Result:=N007609A4_Integer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key);
 Value1:=(TObject(Result) is TClass(NativeSlot_0087DF3C));
 if not (Value1) then goto Missing;
 N004E9A9C_Void_Pointer_Integer_Single(PField38_Pointer(Result)^.Value,0,r);
 N004E9A9C_Void_Pointer_Integer_Single(PField38_Pointer(Result)^.Value,1,g);
 N004E9A9C_Void_Pointer_Integer_Single(PField38_Pointer(Result)^.Value,2,b);
 N004E9A9C_Void_Pointer_Integer_Single(PField38_Pointer(Result)^.Value,3,a);
 Missing:
 ;
end;

{  function GameObjectThorFXCore(const gohnd: Integer; const managername, key: String; const core: Boolean): Integer }
function GameObjectThorFXCore(gohnd:Integer;const managername:AnsiString;const key:AnsiString;core:Boolean):Integer;stdcall;
label Missing;
var Owner0:PKeeper_65696C_Owner0;Value1:Boolean;
begin
 Result:=0;
 Owner0:=PKeeper_65696C_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Result:=N007609A4_Integer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key);
 Value1:=(TObject(Result) is TClass(NativeSlot_0087DF3C));
 if not (Value1) then goto Missing;
 PField3C_Byte(Result)^.Value:=Byte(core);
 Missing:
 ;
end;

{  function GameObjectThorFXGlow(const gohnd: Integer; const managername, key: String; const glow: Boolean): Integer }
function GameObjectThorFXGlow(gohnd:Integer;const managername:AnsiString;const key:AnsiString;glow:Boolean):Integer;stdcall;
label Missing;
var Owner0:PKeeper_6569C8_Owner0;Value1:Boolean;
begin
 Result:=0;
 Owner0:=PKeeper_6569C8_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Result:=N007609A4_Integer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key);
 Value1:=(TObject(Result) is TClass(NativeSlot_0087DF3C));
 if not (Value1) then goto Missing;
 PField3D_Byte(Result)^.Value:=Byte(glow);
 Missing:
 ;
end;

{  function GameObjectThorFXWildness(const gohnd: Integer; const managername, key: String; const wildness: Float): Integer }
function GameObjectThorFXWildness(gohnd:Integer;const managername:AnsiString;const key:AnsiString;wildness:Single):Integer;stdcall;
label Missing;
var Owner0:PKeeper_656A24_Owner0;Value1:Boolean;Bits3:Integer absolute wildness;
begin
 Result:=0;
 Owner0:=PKeeper_656A24_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Result:=N007609A4_Integer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key);
 Value1:=(TObject(Result) is TClass(NativeSlot_0087DF3C));
 if not (Value1) then goto Missing;
 PField2C_Integer(Result)^.Value:=Bits3;
 Missing:
 ;
end;

{  function GameObjectThorFXZWrite(const gohnd: Integer; const managername, key: String; const zwrite: Boolean): Integer }
function GameObjectThorFXZWrite(gohnd:Integer;const managername:AnsiString;const key:AnsiString;zwrite:Boolean):Integer;stdcall;
label Missing;
var Owner0:PKeeper_656A80_Owner0;Value1:Boolean;
begin
 Result:=0;
 Owner0:=PKeeper_656A80_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Result:=N007609A4_Integer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key);
 Value1:=(TObject(Result) is TClass(NativeSlot_0087DF3C));
 if not (Value1) then goto Missing;
 PField3E_Byte(Result)^.Value:=Byte(zwrite);
 Missing:
 ;
end;

{  function GameObjectThorFXZTest(const gohnd: Integer; const managername, key: String; const ztest: Boolean): Integer }
function GameObjectThorFXZTest(gohnd:Integer;const managername:AnsiString;const key:AnsiString;ztest:Boolean):Integer;stdcall;
label Missing;
var Owner0:PKeeper_656ADC_Owner0;Value1:Boolean;
begin
 Result:=0;
 Owner0:=PKeeper_656ADC_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Result:=N007609A4_Integer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key);
 Value1:=(TObject(Result) is TClass(NativeSlot_0087DF3C));
 if not (Value1) then goto Missing;
 PField3F_Byte(Result)^.Value:=Byte(ztest);
 Missing:
 ;
end;

{  function GameObjectThorFXOnCalcPointState(const gohnd: Integer; const managername, key: String; const oncalcpointstate: String): Integer }
function GameObjectThorFXOnCalcPointState(gohnd:Integer;const managername:AnsiString;const key:AnsiString;const oncalcpointstate:AnsiString):Integer;stdcall;
label Missing;
var Owner0:PKeeper_656B38_Owner0;Value1:Boolean;
begin
 Result:=0;
 Owner0:=PKeeper_656B38_Owner0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner0=nil then goto Missing;
 Result:=N007609A4_Integer_Pointer_Pointer_AnsiString_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Owner0,managername,key);
 Value1:=(TObject(Result) is TClass(NativeSlot_0087DF3C));
 if not (Value1) then goto Missing;
 PField4C_AnsiString(Result)^.Value:=oncalcpointstate;
 Missing:
 ;
end;

{  function GetGameObjectProgressLastTimeByHandle(const hnd: Integer): Float }
function GetGameObjectProgressLastTimeByHandle(hnd:Integer):Single;stdcall;
label Missing,Branch1;
var Value0:Pointer;
begin
 Value0:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,hnd);
 if (Value0=nil) then goto Missing;
 Result:=PField148_Double(Value0)^.Value;
 goto Branch1;
 Missing:
 Result:=0.0;
 Branch1:
 ;
end;

{  function GetGameObjectTrackPointTagByIndexByHandle(const gohnd, index: Integer): Byte }
function GetGameObjectTrackPointTagByIndexByHandle(gohnd:Integer;index:Integer):Byte;stdcall;
label Missing,Branch1;
var Input0:Integer;Owner1:TBorrowed_Keeper_6575BC_Owner1;Selected2:Byte;
begin
 Input0:=index;
 Owner1:=TBorrowed_Keeper_6575BC_Owner1(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohnd));
 if Owner1<>nil then with Owner1 do begin
 if (Input0<0) then goto Missing;
 if (Input0>=N007D1E20_Integer_Pointer(Owner1.FieldCC)) then goto Missing;
 Selected2:=PField14_Byte(N007D5A2C_Pointer_Pointer_Integer(Owner1.FieldCC,Input0))^.Value;
 Result:=Selected2;
 goto Branch1;
 end;
 Missing:
 Selected2:=Byte(0);
 Result:=Selected2;
 Branch1:
 ;
end;

{  function GetTrackPointAddTraceDist: Float }
function GetTrackPointAddTraceDist():Single;stdcall;
begin
 Result:=PField0_Single(NativeSlot_008FCAF8)^.Value;
 ;
end;

{ procedure SetTrackPointAddTraceDist(dist: Float) }
procedure SetTrackPointAddTraceDist(dist:Single);stdcall;
var Bits0:Integer absolute dist;
begin
 PField0_Integer(NativeSlot_008FCAF8)^.Value:=Bits0;
 ;
end;
end.
