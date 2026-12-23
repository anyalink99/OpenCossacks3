unit XDScriptGameObject;
{$I oc3.inc}
{$GOTO ON}

{ Script API handlers of the native unit XDScriptGameObject: stdcall callbacks registered with the DMScript compiler.
  Translated from this repository's decomp/ recovery; native callees are called by their real names or as
  Sub_<VA> where the native map has no name. }

interface

uses SysUtils, Classes, OSWVectorTypes, dsUnit;

procedure RegisterObjectCore(Script: TDSUnit);
procedure GetGameObjectDefScalePropsByHandle(const Handle: Integer; var X, Y, Z: Single; var Rand: Boolean;
  var MinFact, MaxFact, DefFact: Single); stdcall; { PORT: interface for the tests }
procedure RegisterGameObjects(Script: TDSUnit);
procedure Sub_0062BA2C(Script: TDSUnit); inline;
procedure Sub_00633498(Script: TDSUnit); inline;

implementation

uses D7Compare, OC3SyncGuard, OSWAnimatedSprite, OSWAtmosphere, XCollisionInertia, OSWBehaviours, OSWPersistentClasses, OSWVectorFileObjects, XBaseActor, XRace, XObjectCollection, XTile, XTerrain, XHeightField, XPath, XPicked, XManager, XResource, XRenderer, XLODActor, XStateMachineLibrary, OSWCadencer, OSWCollection, OSWFireFX, OSWFountainFX, OSWGeometry, OSWMisc, OSWParticleFX, OSWScene, OSWSerializer, OSWSpriteFX, OSWTexture, OSWThorFX, OSWTrail, ValueReader, XAnimation, XBehaviours, XCastleCollection, XCollisionMask, XDMScript, XDecal, XGameObject, XGroup, XLODProxyActor, XLightShader, XParticleFX, XPlayer, XProject, XProperty, XRecordManager, XSpacePartition, XStateMachine, XTracerFX, XTrackPoint, XTrackPointPreset, XWallConstructor, XWorld, XTypes;

{ ---- helpers: the script handle of a game object is the object pointer, validated by TXDMScript ---- }

{ 0x706090 on the handle: the game object or nil }
function ScriptGO(Handle: Integer): TXGameObject; overload; inline;
begin
  Result := TXGameObject(Sub_00705944.Sub_00706090(TObject(PtrInt(Handle))));
end;

function ScriptGO(Obj: TObject): TXGameObject; overload; inline;
begin
  Result := TXGameObject(Sub_00705944.Sub_00706090(Obj));
end;

{ 0x705D38: the owner of the running state machine (a game object when 0x705D48 is True) }
function ScriptCurGO: TXGameObject; inline;
begin
  Result := TXGameObject(Sub_00705944.Sub_00705D38);
end;

{ 0x7CE6A4 (XGameObject): the terrain tile block under the object's position }
function GameObjectTileBlock(Obj: TXGameObject): TXTileBlock;
begin
  Result := GProject.GetTerrain.FCC.Sub_00815868(Obj.FPosition.FCoords[0], Obj.FPosition.FCoords[2]);
end;

{ shared body of GameObjectPFXScaleByHandle (0x64E788) and MyGameObjectPFXScale (0x64E8A4) }
procedure ScalePFXEffect(E: TOSWSourcePFXEffect; X, Y, Z: Single);
var
  SX, SY, SZ: Single;
begin
  SX := X;
  SY := Y;
  SZ := Z;
  E.FInitialPosition.FCoords[0] := E.FInitialPosition.FCoords[0] * SX;
  E.FInitialPosition.FCoords[1] := E.FInitialPosition.FCoords[1] * SY;
  E.FInitialPosition.Sub_00890D34(2, E.FInitialPosition.FCoords[2] * SZ);
  E.FPositionDispersionRange.FCoords[0] := E.FPositionDispersionRange.FCoords[0] * SX;
  E.FPositionDispersionRange.FCoords[1] := E.FPositionDispersionRange.FCoords[1] * SY;
  E.FPositionDispersionRange.Sub_00890D34(2, E.FPositionDispersionRange.FCoords[2] * SZ);
  E.FInitialVelocity.FCoords[0] := E.FInitialVelocity.FCoords[0] * SX;
  E.FInitialVelocity.FCoords[1] := E.FInitialVelocity.FCoords[1] * SY;
  E.FInitialVelocity.Sub_00890D34(2, E.FInitialVelocity.FCoords[2] * SZ);
  E.FVelocityDispersion := (SX + SY + SZ) * E.FVelocityDispersion / 3;
end;

{ MyGameObjectPFXIsCreated (0x64EB18): the effect of the manager's kind with the key exists on the object }
function PFXEffectExists(Item: TXPFXItem; Obj: TXGameObject; const Key: AnsiString): Boolean;
begin
  Result := False;
  case Ord(Item.GetPFXType) of
    1: Result := Sub_00888A38(Obj, Key) <> nil;
    2: Result := Sub_00885498(Obj, Key) <> nil;
    3: Result := Sub_008819AC(Obj, Key) <> nil;
    4: Result := Sub_008813AC(Obj, Key) <> nil;
    5: Result := Sub_00879928(Obj, Key) <> nil;
    6: Result := Sub_00805484(Obj, Key) <> nil;
    7: Result := Sub_0080184C(Obj, Key) <> nil;
    8: Result := Sub_007FE3A8(Obj, Key) <> nil;
    9: Result := Sub_007F8710(Obj, Key) <> nil;
  end;
end;

{ the hidden '@pool' player (CreatePoolGameObjectHandle 0x654E0C, FreeToPoolGameObjectHandle 0x654F24) }
function CreatePoolPlayer: TXPlayer;
begin
  Result := Sub_00705944.F4C.FPlayers.Sub_0078FE38;
  Result.Sub_0078E320(Sub_00705944.F4C.Sub_00710068.Sub_00572DF0('misc'));
  Result.FName := '@pool';
  Result.Sub_0078E444(2);
  Result.FEnabled := True;
  Result.FStatic := True;
end;

{ shared body of GameObjectChildToParent (0x651230) and GameObjectMyChildToParent (0x651370) }
procedure GameObjectChildToParentDo(Obj: TXGameObject);
begin
  Obj.Sub_007CED58;
  Obj.FPosition.FCoords := Obj.FParent.FPosition.FCoords;
  Obj.FDirection.FCoords := Obj.FParent.FDirection.FCoords;
  Obj.FUp.FCoords := Obj.FParent.FUp.FCoords;
  Obj.FScaling.FCoords := Obj.FParent.FScaling.FCoords;
  Obj.Sub_004C9DF0(False);
  Obj.Sub_004CB90C(Sub_00705944.F4C.GetRender.FRenderTree.FSpacePartition);
  Obj.FActive := True;
  Obj.FField0226 := True;
  Obj.Sub_004CB948(Obj.FPosition);
  if Obj.Sub_007C3328 then
  begin
    if Obj.Sub_007C32EC <> nil then Obj.Sub_007C32EC.Sub_00863A64;
    if Length(Obj.FObjectData.FStateMachineProperty.FInitStateName) > 0 then
      Obj.Sub_007CA310(Obj.FObjectData.FStateMachineProperty.FInitStateName);
  end;
  if Obj.FOwnerPlayer <> nil then TXPlayer(Obj.FOwnerPlayer).Sub_0078EC30(Obj);
  Obj.Sub_007CED34;
  if Obj.FTagObject is TXSpaceChild then
    TXSpaceChild(Obj.FTagObject).FOnDestroy := Obj.Sub_007CEF24;
end;

{ shared body of GameObjectParentToChild (0x652DD0) and GameObjectMyParentToChild (0x652EDC) }
procedure GameObjectParentToChildDo(Obj, Parent: TXGameObject);
var
  Idx: Integer;
  L: TPersistentObjectList;
begin
  Obj.Sub_007CED58;
  Idx := Obj.FUniqueID;
  Obj.Sub_004CB90C(Parent);
  L := Sub_00705944.F4C.GetRender.FRenderTree.FSpacePartition.FGameObjects;
  if (Idx > 0) and (Idx < L.FCount) and (L.Sub_0089DF30(Idx) = nil) then
  begin
    L.Sub_0089E030(Idx, Obj);
    Obj.FUniqueID := Idx;
  end;
  Obj.FActive := False;
  Obj.FField0226 := True;
  if Obj.FOwnerPlayer <> nil then TXPlayer(Obj.FOwnerPlayer).Sub_0078ED30(Obj);
  Obj.FTagObject := nil;
  Obj.Sub_007CED34;
  if Parent.FActor.FMasterObject.FLODLevel <> Obj.FActor.FMasterObject.FLODLevel then
    Obj.FActor.Sub_0056A364(Parent.FActor.FMasterObject.FLODLevel);
  Obj.Sub_004C9DF0(True);
  Parent.Sub_007CFDA0;
end;

{ $00645BA8 }
function GetGameObjectFrameAnimationNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007C7898 else Result := '';
end;

{ $00645BDC }
function GetGameObjectMyFrameAnimationName():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Sub_007C7898 else Result := '';
end;

{ $00645C10 }
function GameObjectGetMyActorName():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Sub_007C7458 else Result := '';
end;

{ $00645C44 }
function GameObjectGetActorNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007C7458 else Result := '';
end;

{ $00645C78 }
procedure SetGameObjectMyActorName(const actorname:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_007C7470(actorname);
end;

{ $00645CA0 }
procedure SetGameObjectActorNameByHandle(gohandle:Integer;const actorname:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007C7470(actorname);
end;

{ $00645CC0 }
function GetGameObjectMyCurrentFrame():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_007C772C(ScriptCurGO) else Result := 0;
end;

{ $00645CE4 }
function GetGameObjectCurrentFrameByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Sub_007C772C(Obj) else Result := 0;
end;

{ $00645D08 }
procedure SetGameObjectMyCurrentFrame(CurrentFrame:Integer);
stdcall;
begin
  if Sub_00705944.Sub_00705D48 then
  begin
    ScriptCurGO.Sub_007C773C(CurrentFrame);
    if Pointer(TXBaseActor(ScriptCurGO.Sub_007C76A8).FTagObject) = Pointer(ScriptCurGO.FActor) then
      TXBaseActor(ScriptCurGO.Sub_007C76A8).FCurrentFrame := CurrentFrame;
  end;
end;

{ $00645D70 }
procedure SetGameObjectCurrentFrameByHandle(Handle,CurrentFrame:Integer);
stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if Obj <> nil then
  begin
    Obj.Sub_007C773C(CurrentFrame);
    if Pointer(TXBaseActor(Obj.Sub_007C76A8).FTagObject) = Pointer(Obj.FActor) then
      TXBaseActor(Obj.Sub_007C76A8).FCurrentFrame := CurrentFrame;
  end;
end;

{ $00645DBC }
function GetGameObjectMyAnimationMode():AnsiString;stdcall;
label
  Missing,Branch1;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 Result := Sub_00846E1C(Sub_007C7784(ScriptCurGO));
 goto Branch1;
 Missing:
 Result := Sub_00846E1C(0);
 Branch1:
 ;
end;

{ $00645DF8 }
function GetGameObjectAnimationModeByHandle(gohandle:Integer):AnsiString;stdcall;
label
  Missing,Branch1;
var
  Owner0: TXGameObject;
begin
 Owner0 := ScriptGO(gohandle);
 if Owner0=nil then goto Missing;
 Result := Sub_00846E1C(Sub_007C7784(Owner0));
 goto Branch1;
 Missing:
 Result := Sub_00846E1C(0);
 Branch1:
 ;
end;

{ $00645E34 }
procedure SetGameObjectMyAnimationMode(const animationmode:AnsiString);stdcall;
label
  Missing;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 ScriptCurGO.Sub_007C7794(Sub_00846E3C(animationmode));
 Missing:
 ;
end;

{ $00645E64 }
procedure SetGameObjectAnimationModeByHandle(gohandle:Integer;const animationmode:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007C7794(Sub_00846E3C(animationmode));
end;

{ $00645E94 }
function GetGameObjectAnimationModeIntByHandle(Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then Result := Sub_007C7784(Obj) and $7F else Result := 0;
end;

{ $00645EC0 }
procedure SetGameObjectAnimationModeIntByHandle(hnd:Integer;mode:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(hnd);
 if Obj<>nil then Obj.Sub_007C7794(Byte(mode));
end;

{ $00645EE0 }
function GetGameObjectMyMaterialName():AnsiString;stdcall;
label
  Missing;
var
  Target0: TOSWMaterialLibrary;
begin

 if not (Sub_00705944.Sub_00705D48) then goto Missing;
 Target0 := Sub_00568C70(ScriptCurGO.Actor);
 if not (Target0<>nil) then goto Missing;
 Result := ScriptCurGO.Sub_007C7CA4;
 Exit;
Missing: Result := '';
end;

{ $00645F30 }
function GetGameObjectMaterialNameByHandle(gohandle:Integer):AnsiString;stdcall;
label
  Missing;
var
  Obj: TXGameObject;
  Target1: TOSWMaterialLibrary;
begin
 Obj := ScriptGO(gohandle);
 if not (Obj<>nil) then goto Missing;
 Target1 := Sub_00568C70(Obj.Actor);
 if not (Target1<>nil) then goto Missing;
 Result := Obj.Sub_007C7CA4;
 Exit;
Missing: Result := '';
end;

{ $00645F74 }
procedure SetGameObjectMyMaterialName(const materialname:AnsiString);stdcall;
var
  Target0: TOSWMaterialLibrary;
begin

 if Sub_00705944.Sub_00705D48 then begin Target0 := Sub_00568C70(ScriptCurGO.Actor);if Target0<>nil then begin ScriptCurGO.Sub_007C7CBC(materialname); end; end;
end;

{ $00645FB4 }
procedure SetGameObjectMaterialNameByHandle(gohandle:Integer;const materialname:AnsiString);stdcall;
var
  Obj: TXGameObject;
  Target1: TOSWMaterialLibrary;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin Target1 := Sub_00568C70(Obj.Actor);if Target1<>nil then begin Obj.Sub_007C7CBC(materialname); end; end;
end;

{ $00645FEC }
function GetGameObjectMyAnimationCycleName():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.AnimationController.Sub_0086EE40 else Result := '';
end;

{ $00646028 }
function GetGameObjectAnimationCycleNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.AnimationController.Sub_0086EE40 else Result := '';
end;

{ $00646060 }
function GetGameObjectMyAnimationControlerEnabled():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.AnimationController.Sub_0086EE24 else Result := False;
end;

{ $00646088 }
function GetGameObjectAnimationControlerEnabledByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.AnimationController.Sub_0086EE24 else Result := False;
end;

{ $006460B0 }
procedure SetGameObjectMyAnimationControlerEnabled(enabled:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.AnimationController.Sub_0086EE2C(enabled);
end;

{ $006460E0 }
procedure SetGameObjectAnimationControlerEnabledByHandle(gohandle:Integer;enabled:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.AnimationController.Sub_0086EE2C(enabled);
end;

{ $00646108 }
function GetGameObjectMyPlayerName():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Sub_007C7E58 else Result := '';
end;

{ $0064613C }
function GetGameObjectMyCustomName():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Sub_007C7D48 else Result := '';
end;

{ $00646170 }
function GetGameObjectMyHandle():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Integer(PtrInt(ScriptCurGO)) else Result := 0;
end;

{ $0064618C }
function GetGameObjectMyStateMachineActive():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_007C3328(ScriptCurGO) else Result := False;
end;

{ $006461B0 }
function GetGameObjectStateMachineActiveByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Sub_007C3328(Obj) else Result := False;
end;

{ $006461D4 }
procedure SetGameObjectMyStateMachineActive(active:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_007C3338(active);
end;

{ $006461FC }
procedure SetGameObjectStateMachineActiveByHandle(gohandle:Integer;active:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007C3338(active);
end;

{ $0064621C }
function GetGameObjectMyTrackPointMovementMode():AnsiString;stdcall;
label
  Missing,Branch1;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 Result := Sub_0084707C(TXTrackPoint(ScriptCurGO.FField0495).MovementMode);
 goto Branch1;
 Missing:
 Result := Sub_0084707C(0);
 Branch1:
 ;
end;

{ $00646260 }
function GetGameObjectTrackPointMovementModeByHandle(gohandle:Integer):AnsiString;stdcall;
label
  Missing,Branch1;
var
  Owner0: TXGameObject;
begin
 Owner0 := ScriptGO(gohandle);
 if Owner0=nil then goto Missing;
 Result := Sub_0084707C(TXTrackPoint(Owner0.FField0495).MovementMode);
 goto Branch1;
 Missing:
 Result := Sub_0084707C(0);
 Branch1:
 ;
end;

{ $006462A0 }
function GetGameObjectMyTrackPointMovementModeInt:Integer;
stdcall;
begin if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).MovementMode and $7F else Result := 0;
end;

{ $006462CC }
function GetGameObjectTrackPointMovementModeIntByHandle(Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).MovementMode and $7F else Result := 0;
end;

{ $006462FC }
procedure SetGameObjectMyTrackPointMovementMode(const movementmode:AnsiString);stdcall;
label
  Missing;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 TXTrackPoint(ScriptCurGO.FField0495).Sub_007D1AA0(Sub_0084709C(movementmode));
 Missing:
 ;
end;

{ $00646330 }
procedure SetGameObjectTrackPointMovementModeByHandle(gohandle:Integer;const movementmode:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).Sub_007D1AA0(Sub_0084709C(movementmode));
end;

{ $00646364 }
function GetGameObjectMyTrackPointCurrentPointIndex():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).F44 else Result := 0;
end;

{ $0064638C }
function GetGameObjectTrackPointCurrentPointIndexByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F44 else Result := 0;
end;

{ $006463B4 }
procedure SetGameObjectMyTrackPointCurrentPointIndex(currentpointindex:Integer);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXTrackPoint(ScriptCurGO.FField0495).Sub_007D1D34(currentpointindex);
end;

{ $006463E4 }
procedure SetGameObjectTrackPointCurrentPointIndexByHandle(gohandle:Integer;currentpointindex:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).Sub_007D1D34(currentpointindex);
end;

{ $0064640C }
function GetGameObjectMyTrackPointAnimationNameMove():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).F4C else Result := '';
end;

{ $0064644C }
function GetGameObjectTrackPointAnimationNameMoveByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F4C else Result := '';
end;

{ $00646488 }
procedure SetGameObjectMyTrackPointAnimationNames(const animationnamemove:AnsiString;const animationnamestand:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then begin TXTrackPoint(ScriptCurGO.FField0495).F4C:=animationnamemove;TXTrackPoint(ScriptCurGO.FField0495).F50:=animationnamestand; end;
end;

{ $006464D4 }
procedure SetGameObjectTrackPointAnimationNamesByHandle(gohandle:Integer;const animationnamemove:AnsiString;const animationnamestand:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin TXTrackPoint(Obj.FField0495).F4C:=animationnamemove;TXTrackPoint(Obj.FField0495).F50:=animationnamestand; end;
end;

{ $00646514 }
function GetGameObjectMyTrackPointAnimationNameStand():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).F50 else Result := '';
end;

{ $00646554 }
function GetGameObjectTrackPointAnimationNameStandByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F50 else Result := '';
end;

{ $00646590 }
function GetGameObjectMyTrackPointUseAnimationCycles():Boolean;stdcall;
label
  Missing;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 Result := (e0 in TXTrackPoint(ScriptCurGO.FField0495).F49);
 Exit;
 Missing:
 Result := False;
 ;
end;

{ $006465BC }
function GetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle:Integer):Boolean;stdcall;
label
  Missing,Branch1;
var
  Value0: TXGameObject;
  Selected1: Boolean;
begin
 Value0 := ScriptGO(gohandle);
 if (Value0=nil) then goto Missing;
 Selected1 := (e0 in TXTrackPoint(Value0.FField0495).F49);
 Result := Selected1;
 goto Branch1;
 Missing:
 Selected1 := False;
 Result := Selected1;
 Branch1:
 ;
end;

{ $006465E8 }
procedure SetGameObjectMyTrackPointUseAnimationCycles(Value:Boolean);
stdcall;
var
  Obj: TXGameObject;
begin if Sub_00705944.Sub_00705D48 then begin Obj := ScriptCurGO;
if Value then TXTrackPoint(Obj.FField0495).F49:=TXTrackPoint(Obj.FField0495).F49+[e0]else TXTrackPoint(Obj.FField0495).F49:=TXTrackPoint(Obj.FField0495).F49-[e0];
end;
end;

{ $00646640 }
procedure SetGameObjectTrackPointUseAnimationCyclesByHandle(Handle:Integer;
Value:Boolean);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin if Value then TXTrackPoint(Obj.FField0495).F49:=TXTrackPoint(Obj.FField0495).F49+[e0]else TXTrackPoint(Obj.FField0495).F49:=TXTrackPoint(Obj.FField0495).F49-[e0];
end;
end;

{ $00646690 }
function GetGameObjectMyTrackPointStartPointIndex():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).Sub_007D1E28 else Result := 0;
end;

{ $006466B8 }
function GetGameObjectTrackPointStartPointIndexByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).Sub_007D1E28 else Result := 0;
end;

{ $006466E0 }
function GetGameObjectMyTrackPointEndPointIndex():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).Sub_007D1E2C else Result := 0;
end;

{ $00646708 }
function GetGameObjectTrackPointEndPointIndexByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).Sub_007D1E2C else Result := 0;
end;

{ $00646730 }
procedure SetGameObjectTrackPointRaycastArrow(Handle:Integer;
Value:Boolean);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin if Value then TXTrackPoint(Obj.FField0495).F49:=TXTrackPoint(Obj.FField0495).F49-[e2]else TXTrackPoint(Obj.FField0495).F49:=TXTrackPoint(Obj.FField0495).F49+[e2];
end;
end;

{ $00646780 }
function GetGameObjectTrackPointRaycastArrow(Handle:Integer):Boolean;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then Result := not(e2 in TXTrackPoint(Obj.FField0495).F49)else Result := True;
end;

{ $006467AC }
procedure GameObjectMyTrackPointClear();stdcall;
label
  Missing,Branch1;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Branch1;
 if (ScriptCurGO.Group=nil) then goto Missing;
 TXGroup(ScriptCurGO.Group).Sub_007BFE68(ScriptCurGO);
 Missing:
 TXTrackPoint(ScriptCurGO.FField0495).Sub_007D5AC0;
 Branch1:
 ;
end;

{ $00646804 }
procedure GameObjectTrackPointClearByHandle(gohandle:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).Sub_007D5AC0;
end;

{ $00646828 }
procedure GameObjectMyTrackPointAdd(X,Y,Z:Single);
stdcall;
begin if Sub_00705944.Sub_00705D48 then begin TXTrackPoint(ScriptCurGO.FField0495).Sub_007D5A40( Sub_004A2144(X, Y, Z));
TXTrackPoint(ScriptCurGO.FField0495).Sub_007D223C;
end;
end;

{ $00646884 }
procedure GameObjectTrackPointAddByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Vector1: TAffineVector;
begin
 Owner0 := ScriptGO(gohandle);
 if Owner0=nil then goto Missing;
 Vector1 := Sub_004A2144(x, y, z);
 TXTrackPoint(Owner0.FField0495).Sub_007D5A40( Vector1);
 TXTrackPoint(Owner0.FField0495).Sub_007D223C;
 Missing:
 ;
end;

{ $006468D0 }
procedure GameObjectMyTrackPointInsert(Index:Integer;
X,Y,Z:Single);
stdcall;
begin if Sub_00705944.Sub_00705D48 then begin TXTrackPoint(ScriptCurGO.FField0495).Sub_007D5A50(Index, Sub_004A2144(X, Y, Z));
TXTrackPoint(ScriptCurGO.FField0495).Sub_007D223C;
end;
end;

{ $00646930 }
procedure GameObjectTrackPointInsertByHandle(gohandle:Integer;ind:Integer;x:Single;y:Single;z:Single);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Vector1: TAffineVector;
begin
 Owner0 := ScriptGO(gohandle);
 if Owner0=nil then goto Missing;
 Vector1 := Sub_004A2144(x, y, z);
 TXTrackPoint(Owner0.FField0495).Sub_007D5A50(ind, Vector1);
 TXTrackPoint(Owner0.FField0495).Sub_007D223C;
 Missing:
 ;
end;

{ $00646980 }
procedure GameObjectTrackPointSetByHandle(Handle,Index:Integer;
X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
  V: TAffineVector;
begin
  Obj := ScriptGO(Handle);
  if (Obj <> nil) and (Index >= 0) and (Index < TXTrackPoint(Obj.FField0495).Sub_007D1E20) then
  begin
    V := Sub_004A2144(X, Y, Z);
    TXTrackPoint(Obj.FField0495).Sub_007D5A2C(Index).FPosition := V;
    TXTrackPoint(Obj.FField0495).Sub_007D223C;
  end;
end;

{ $006469F4 }
procedure GameObjectTrackPointDeleteByHandle(gohandle:Integer;ind:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin TXTrackPoint(Obj.FField0495).Sub_007D5A8C(ind);TXTrackPoint(Obj.FField0495).Sub_007D223C; end;
end;

{ $00646A2C }
function GetGameObjectMyPositionX():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Position.DirectX else Result := 0.0;
end;

{ $00646A5C }
function GetGameObjectMyPositionY():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Position.DirectY else Result := 0.0;
end;

{ $00646A8C }
function GetGameObjectMyPositionZ():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Position.DirectZ else Result := 0.0;
end;

{ $00646ABC }
function GetGameObjectPositionYByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Position.DirectY else Result := 0.0;
end;

{ $00646AEC }
function GetGameObjectPositionZByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Position.DirectZ else Result := 0.0;
end;

{ $00646B1C }
function GetGameObjectBoundingSphereByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_004CA7DC else Result := 0.0;
end;

{ $00646B4C }
procedure GetGameObjectTLFTransformedPositionZByHandle(Handle:Integer;
var X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
  V: TVector;
begin
  Obj := ScriptGO(Handle);
  if Obj <> nil then
  begin
    if Ord(Obj.FActor.FMasterObject.FReference) = 3 then
    begin
      V := Obj.FActor.FMasterObject.Sub_00553104(Obj.FActor.FCurrentFrame);
      V := Sub_004A4814(V, Obj.Sub_004CA134);
    end
    else
      V := Obj.Sub_004CA428;
    X := V[0];
    Y := V[1];
    Z := V[2];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
  end;
end;

{ $00646C04 }
procedure GetGameObjectTLFTransformedPositionLocalByHandle(Handle:Integer;
var X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
  V: TVector;
begin
  Obj := ScriptGO(Handle);
  if Obj <> nil then
  begin
    if Ord(Obj.FActor.FMasterObject.FReference) = 3 then
    begin
      V := Obj.FActor.FMasterObject.Sub_00553104(Obj.FActor.FCurrentFrame);
      V := Sub_004A4814(V, Obj.Sub_004CC268);
    end
    else
      V := Obj.FPosition.FCoords;
    X := V[0];
    Y := V[1];
    Z := V[2];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
  end;
end;

{ $00646CC4 }
procedure GetGameObjectTLFPositionByHandle(Handle:Integer;
var X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
  V: TVector;
begin
  Obj := ScriptGO(Handle);
  if Obj <> nil then
  begin
    if Ord(Obj.FActor.FMasterObject.FReference) = 3 then
      V := Obj.FActor.FMasterObject.Sub_00553104(Obj.FActor.FCurrentFrame)
    else
      V := Obj.FPosition.FCoords;
    X := V[0];
    Y := V[1];
    Z := V[2];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
  end;
end;

{ $00646D5C }
procedure GetGameObjectVectorTransformByHandle(Handle:Integer;
var X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
  V: TAffineVector;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin V := Sub_004A2188(X, Y, Z);
V := Sub_004A4910(V, Obj.Sub_004CC268);
X := V[0];
Y := V[1];
Z := V[2];
end;
end;

{ $00646DD4 }
procedure GetGameObjectAbsoluteVectorTransformByHandle(Handle:Integer;
var X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
  V: TAffineVector;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin V := Sub_004A2188(X, Y, Z);
V := Sub_004A4910(V, Obj.Sub_004CA134);
X := V[0];
Y := V[1];
Z := V[2];
end;
end;

{ $00646E4C }
procedure SetGameObjectMyPosition(x:Single;y:Single;z:Single);stdcall;
label
  Missing;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 ScriptCurGO.Position.DirectX:=x;
 ScriptCurGO.Position.DirectY:=y;
 ScriptCurGO.Position.DirectZ:=z;
 ScriptCurGO.Sub_007C8030;
 ScriptCurGO.Sub_004C9F24;
 ScriptCurGO.Sub_007C7FE8(ScriptCurGO.Position);
 Missing:
 ;
end;

{ $00646EDC }
procedure SetGameObjectPositionByHandle(Handle:Integer;
X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin Obj.Position.FCoords[0]:=X;
Obj.Position.FCoords[1]:=Y;
Obj.Position.FCoords[2]:=Z;
Obj.Sub_007C8030;
Obj.Sub_004C9F24;
Obj.Sub_007C7FE8(Obj.Position);
end;
end;

{ $00646F2C }
procedure GameObjectMyVirtualMove(distance:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_007CCA4C(distance);
end;

{ $00646F54 }
procedure GameObjectVirtualMoveByHandle(gohandle:Integer;distance:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007CCA4C(distance);
end;

{ $00646F74 }
procedure GameObjectVirtualTurnByHandle(gohandle:Integer;angle:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Sub_007CCA74(Obj, angle);
end;

{ $00646F94 }
procedure GameObjectMyVirtualTurn(angle:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_007CCA74(ScriptCurGO, angle);
end;

{ $00646FBC }
procedure GameObjectMyLift(distance:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_004CACAC(distance);
end;

{ $00646FE4 }
procedure GameObjectLiftByHandle(gohandle:Integer;distance:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_004CACAC(distance);
end;

{ $00647004 }
procedure GameObjectMyMove(distance:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_004CACD4(distance);
end;

{ $0064702C }
procedure GameObjectMoveByHandle(gohandle:Integer;distance:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_004CACD4(distance);
end;

{ $0064704C }
procedure GameObjectMyTranslate(tx:Single;ty:Single;tz:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_004CC4B8(tx, ty, tz);
end;

{ $0064707C }
procedure GameObjectTranslateByHandle(gohandle:Integer;tx:Single;ty:Single;tz:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_004CC4B8(tx, ty, tz);
end;

{ $006470A4 }
procedure GameObjectMyMoveAround(Pitch,Turn,X,Y,Z:Single);
stdcall;
begin if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_007CCA84(Sub_004A21E8(X, Y, Z, 0), Pitch, Turn);
end;

{ $006470EC }
procedure GameObjectMoveAroundByHandle(Handle:Integer;
Pitch,Turn,X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then Obj.Sub_007CCA84(Sub_004A21E8(X, Y, Z, 0), Pitch, Turn);
end;

{ $00647130 }
procedure GameObjectMyPitch(angle:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_004CB0C8(angle);
end;

{ $00647158 }
procedure GameObjectPitchByHandle(gohandle:Integer;angle:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_004CB0C8(angle);
end;

{ $00647178 }
procedure GameObjectMyRoll(angle:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_004CB27C(angle);
end;

{ $006471A0 }
procedure GameObjectRollByHandle(gohandle:Integer;angle:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_004CB27C(angle);
end;

{ $006471C0 }
procedure GameObjectMyTurn(angle:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_004CB434(angle);
end;

{ $006471E8 }
procedure GameObjectTurnByHandle(gohandle:Integer;angle:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_004CB434(angle);
end;

{ $00647208 }
procedure GameObjectMyResetRotations();stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_004CAD30;
end;

{ $00647228 }
procedure GameObjectResetRotationsByHandle(gohandle:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_004CAD30;
end;

{ $00647248 }
procedure GameObjectMyResetAndPitchTurnRoll(degx:Single;degy:Single;degz:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_004CADB4(degx, degy, degz);
end;

{ $00647278 }
procedure GameObjectResetAndPitchTurnRollByHandle(gohandle:Integer;degx:Single;degy:Single;degz:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_004CADB4(degx, degy, degz);
end;

{ $006472A0 }
procedure GameObjectMyRotateAbsolute(rx:Single;ry:Single;rz:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_004CAF54(rx, ry, rz);
end;

{ $006472D0 }
procedure GameObjectRotateAbsoluteByHandle(gohandle:Integer;rx:Single;ry:Single;rz:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_004CAF54(rx, ry, rz);
end;

{ $006472F8 }
procedure GameObjectMySlide(distance:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_004CACFC(distance);
end;

{ $00647320 }
procedure GameObjectSlideByHandle(gohandle:Integer;distance:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_004CACFC(distance);
end;

{ $00647340 }
procedure GameObjectMyPointTo(X,Y,Z,UX,UY,UZ:Single);
stdcall;
begin if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_004CB614(Sub_004A21E8(X, Y, Z, 0), Sub_004A21E8(UX, UY, UZ, 0));
end;

{ $0064739C }
procedure GameObjectPointToByHandle(Handle:Integer;
X,Y,Z,UX,UY,UZ:Single);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then Obj.Sub_004CB614(Sub_004A21E8(X, Y, Z, 0), Sub_004A21E8(UX, UY, UZ, 0));
end;

{ $006473F4 }
function GetGameObjectMyPitchAngle():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.GetPitchAngle else Result := 0.0;
end;

{ $00647424 }
function GetGameObjectPitchAngleByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.GetPitchAngle else Result := 0.0;
end;

{ $00647454 }
procedure SetGameObjectMyPitchAngle(pitchangle:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.SetPitchAngle(pitchangle);
end;

{ $0064747C }
procedure SetGameObjectPitchAngleByHandle(gohandle:Integer;pitchangle:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.SetPitchAngle(pitchangle);
end;

{ $0064749C }
function GetGameObjectMyRollAngle():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.GetRollAngle else Result := 0.0;
end;

{ $006474CC }
function GetGameObjectRollAngleByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.GetRollAngle else Result := 0.0;
end;

{ $006474FC }
procedure SetGameObjectMyRollAngle(rollangle:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.SetRollAngle(rollangle);
end;

{ $00647524 }
procedure SetGameObjectRollAngleByHandle(gohandle:Integer;rollangle:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.SetRollAngle(rollangle);
end;

{ $00647544 }
function GetGameObjectMyTurnAngle():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.GetTurnAngle else Result := 0.0;
end;

{ $00647574 }
function GetGameObjectTurnAngleByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.GetTurnAngle else Result := 0.0;
end;

{ $006475A4 }
procedure SetGameObjectMyTurnAngle(turnangle:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.SetTurnAngle(turnangle);
end;

{ $006475CC }
procedure SetGameObjectTurnAngleByHandle(gohandle:Integer;turnangle:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.SetTurnAngle(turnangle);
end;

{ $006475EC }
function GetGameObjectMyScaleX():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Scale.DirectX else Result := 1.0;
end;

{ $0064761C }
function GetGameObjectScaleXByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Scale.DirectX else Result := 1.0;
end;

{ $0064764C }
function GetGameObjectMyScaleY():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Scale.DirectY else Result := 1.0;
end;

{ $0064767C }
function GetGameObjectScaleYByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Scale.DirectY else Result := 1.0;
end;

{ $006476AC }
function GetGameObjectMyScaleZ():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Scale.DirectZ else Result := 1.0;
end;

{ $006476DC }
function GetGameObjectScaleZByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Scale.DirectZ else Result := 1.0;
end;

{ $0064770C }
procedure SetGameObjectMyScale(x:Single;y:Single;z:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Scale.Sub_00890C10( x, y, z);
end;

{ $0064773C }
procedure SetGameObjectScaleByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Scale.Sub_00890C10( x, y, z);
end;

{ $00647768 }
function GetGameObjectMyTrackPointMoveStepInterval():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).F2C else Result := 0;
end;

{ $00647790 }
function GetGameObjectTrackPointMoveStepIntervalByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F2C else Result := 0;
end;

{ $006477B8 }
procedure SetGameObjectTrackPointMoveStepIntervalByHandle(gohandle:Integer;movestepinterval:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F2C:=movestepinterval;
end;

{ $006477DC }
function GetGameObjectPositionXByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Position.DirectX else Result := 0.0;
end;

{ $0064780C }
procedure SetGameObjectMyTrackPointMoveStepInterval(movestepinterval:Integer);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXTrackPoint(ScriptCurGO.FField0495).F2C:=movestepinterval;
end;

{ $00647838 }
function GetGameObjectMyTrackPointMoveStep():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).F30 else Result := 0.0;
end;

{ $0064786C }
function GetGameObjectTrackPointMoveStepByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F30 else Result := 0.0;
end;

{ $0064789C }
procedure SetGameObjectMyTrackPointMoveStep(movestep:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXTrackPoint(ScriptCurGO.FField0495).Sub_007D5CF4(movestep);
end;

{ $006478CC }
procedure SetGameObjectTrackPointMoveStepByHandle(gohandle:Integer;movestep:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).Sub_007D5CF4(movestep);
end;

{ $006478F4 }
function GetGameObjectMyTrackPointTurnStepInterval():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).F34 else Result := 0;
end;

{ $0064791C }
function GetGameObjectTrackPointTurnStepIntervalByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F34 else Result := 0;
end;

{ $00647944 }
procedure SetGameObjectMyTrackPointTurnStepInterval(turnstepinterval:Integer);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXTrackPoint(ScriptCurGO.FField0495).F34:=turnstepinterval;
end;

{ $00647970 }
procedure SetGameObjectTrackPointTurnStepIntervalByHandle(gohandle:Integer;turnstepinterval:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F34:=turnstepinterval;
end;

{ $00647994 }
function GetGameObjectMyTrackPointTurnStep():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).F38 else Result := 0.0;
end;

{ $006479C8 }
function GetGameObjectTrackPointTurnStepByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F38 else Result := 0.0;
end;

{ $006479F8 }
procedure SetGameObjectMyTrackPointTurnStep(turnstep:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXTrackPoint(ScriptCurGO.FField0495).F38:=turnstep;
end;

{ $00647A24 }
procedure SetGameObjectTrackPointTurnStepByHandle(gohandle:Integer;turnstep:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F38:=turnstep;
end;

{ $00647A48 }
procedure SetGameObjectTrackPointFollowAutoMovement(gohandle:Integer;bauto:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F134:=bauto;
end;

{ $00647A70 }
procedure SetGameObjectTrackPointFollowMinMoveStep(gohandle:Integer;min:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F138:=min;
end;

{ $00647A98 }
procedure SetGameObjectTrackPointFollowMaxMoveStep(gohandle:Integer;max:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F13C:=max;
end;

{ $00647AC0 }
procedure SetGameObjectTrackPointFollowMinTurnStep(gohandle:Integer;min:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F140:=min;
end;

{ $00647AE8 }
procedure SetGameObjectTrackPointFollowMaxTurnStep(gohandle:Integer;max:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F144:=max;
end;

{ $00647B10 }
procedure SetGameObjectTrackPointFollowMoveMaxRange(gohandle:Integer;range:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F148:=range;
end;

{ $00647B38 }
procedure SetGameObjectTrackPointFollowAnimMove(gohandle:Integer;const s:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F14C:=s;
end;

{ $00647B68 }
procedure SetGameObjectTrackPointFollowAnimStand(gohandle:Integer;const s:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F150:=s;
end;

{ $00647B98 }
procedure GameObjectTrackPointAddFollowPointByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Vector1: TAffineVector;
begin
 Owner0 := ScriptGO(gohandle);
 if Owner0=nil then goto Missing;
 Vector1 := Sub_004A2144(x, y, z);
 TXTrackPoint(Owner0.FField0495).Sub_007D5D38(Vector1);
 Missing:
 ;
end;

{ $00647BD8 }
procedure GameObjectTrackPointClearFollowPointsByHandle(gohandle:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).Sub_007D5DC8;
end;

{ $00647BFC }
procedure SetGameObjectTrackPointFollowTheFlagmanByHandle(gohandle:Integer;aindex:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F12C:=aindex;
end;

{ $00647C24 }
function GetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle(gohandle:Integer):Integer;stdcall;
label
  Missing,Branch1;
var
  Value0: TXGameObject;
begin
 Value0 := ScriptGO(gohandle);
 if (Value0=nil) then goto Missing;
 Result := TXTrackPoint(Value0.FField0495).F12C;
 goto Branch1;
 Missing:
 Result := -1;
 Branch1:
 ;
end;

{ $00647C50 }
procedure SetGameObjectOnStateFollowTargetMoveAway(gohandle:Integer;const aevent:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F154:=aevent;
end;

{ $00647C80 }
function GetGameObjectMyVirtualUpX():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.FField0433[0] else Result := 0.0;
end;

{ $00647CB0 }
function GetGameObjectMyVirtualUpY():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.FField0433[1] else Result := 0.0;
end;

{ $00647CE0 }
function GetGameObjectMyVirtualUpZ():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.FField0433[2] else Result := 0.0;
end;

{ $00647D10 }
function GetGameObjectVirtualUpXByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.FField0433[0] else Result := 0.0;
end;

{ $00647D40 }
function GetGameObjectVirtualUpYByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.FField0433[1] else Result := 0.0;
end;

{ $00647D70 }
function GetGameObjectVirtualUpZByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.FField0433[2] else Result := 0.0;
end;

{ $00647DA0 }
procedure SetGameObjectMyVirtualUp(X,Y,Z:Single);
stdcall;
begin if Sub_00705944.Sub_00705D48 then ScriptCurGO.Field0433:=Sub_004A2144(X, Y, Z);
end;

{ $00647DF0 }
procedure SetGameObjectVirtualUpByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Vector1: TAffineVector;
begin
 Owner0 := ScriptGO(gohandle);
 if Owner0<>nil then begin
 Vector1 := Sub_004A2144(x, y, z);
 Owner0.FField0433[0]:=Vector1[0];
 Owner0.FField0433[1]:=Vector1[1];
 Owner0.FField0433[2]:=Vector1[2];
 end;
 Missing:
 ;
end;

{ $00647E40 }
function GetGameObjectStateTargetPositionXByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.FStateTargetPosition[0] else Result := 0.0;
end;

{ $00647E70 }
function GetGameObjectStateTargetPositionYByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.FStateTargetPosition[1] else Result := 0.0;
end;

{ $00647EA0 }
function GetGameObjectStateTargetPositionZByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.FStateTargetPosition[2] else Result := 0.0;
end;

{ $00647ED0 }
function GetGameObjectMyStateTargetPositionX():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.FStateTargetPosition[0] else Result := 0.0;
end;

{ $00647F00 }
function GetGameObjectMyStateTargetPositionY():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.FStateTargetPosition[1] else Result := 0.0;
end;

{ $00647F30 }
function GetGameObjectMyStateTargetPositionZ():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.FStateTargetPosition[2] else Result := 0.0;
end;

{ $00647F60 }
procedure SetGameObjectMyStateTargetPosition(X,Y,Z:Single);
stdcall;
begin if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_007CA574(Sub_004A2144(X, Y, Z));
end;

{ $00647FA0 }
procedure SetGameObjectStateTargetPositionByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Vector1: TAffineVector;
begin
 Owner0 := ScriptGO(gohandle);
 if Owner0=nil then goto Missing;
 Vector1 := Sub_004A2144(x, y, z);
 Owner0.Sub_007CA574(Vector1);
 Missing:
 ;
end;

{ $00647FDC }
function GetGameObjectMyStateMachineInterval():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_007C3384(ScriptCurGO) else Result := 0;
end;

{ $00648000 }
function GetGameObjectStateMachineIntervalByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Sub_007C3384(Obj) else Result := 0;
end;

{ $00648024 }
procedure SetGameObjectMyStateMachineInterval(interval:Integer);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_007C33E0(interval);
end;

{ $0064804C }
procedure SetGameObjectStateMachineIntervalByHandle(gohandle:Integer;interval:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007C33E0(interval);
end;

{ $0064806C }
function GetGameObjectMyStateName():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Sub_007C342C else Result := '';
end;

{ $006480A0 }
function GetGameObjectStateNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007C342C else Result := '';
end;

{ $006480D4 }
procedure GameObjectMySwitchToState(const statename:AnsiString);stdcall;
label
  Missing;
var
  Text1: AnsiString;
  Value0: Boolean;
begin
 Text1 := statename;
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 Sub_007CA2FC(ScriptCurGO, Text1);
 Missing:
 ;
end;

{ $00648134 }
procedure GameObjectSwitchToStateByHandle(gohandle:Integer;const statename:AnsiString);stdcall;
label
  Missing;
var
  Text1: AnsiString;
  Owner1: TXGameObject;
begin
 Owner1 := ScriptGO(gohandle);
 Text1 := statename;
 if Owner1<>nil then begin
 Sub_007CA2FC(Owner1, Text1);
 end;
 Missing:
 ;
end;

{ $00648194 }
procedure ReloadGameObjectProperties(Handle:Integer;
const RaceName,NewBase:AnsiString);
stdcall;
var
  Obj: TXGameObject;
  Race: TXRace;
  Coll: TXObjectCollection;
  Item: TXObjectItem;
begin
  Obj := ScriptGO(Handle);
  if Obj = nil then Exit;
  if RaceName = '' then
    Race := TXRace(Obj.Sub_007C73FC)
  else
    Race := Sub_00705944.F4C.Sub_00710068.Sub_00572DF0(RaceName);
  if Race <> nil then Coll := Race.FObjectCollection else Coll := nil;
  if Coll <> nil then Item := Coll.Sub_00573F58(NewBase) else Item := nil;
  if Item <> nil then
  begin
    if Obj.Sub_004CC40C then Sub_004C4B00(Obj.GetBehaviours);
    if Obj.Sub_004CC458 then Sub_004C4B00(Obj.GetEffects);
    Obj.Sub_007C65A4(Item.GetProperties.FActorProperty);
    Obj.Sub_007C65A4(Item.GetProperties.FAutoChildrenProperty);
    Obj.Sub_007C65A4(Item.GetProperties.FScaleProperty);
    Obj.FField0741 := True;
    Obj.Sub_007C8170;
  end;
end;

{ $0064826C }
{ ReloadGameObjectBaseName }
procedure Sub_0064826C(Handle: Integer; const RaceName, BaseName: AnsiString); stdcall;
var
  Obj: TXGameObject;
  Race: TXRace;
  Coll: TXObjectCollection;
  Item: TXObjectItem;
  Dir, Up: TAffineVector;
  Pos: TAffineVector;
  PT: TProgressTimes;
begin
  Obj := ScriptGO(Handle);
  if Obj = nil then Exit;
  if RaceName = '' then
    Race := TXRace(Obj.Sub_007C73FC)
  else
    Race := Sub_00705944.F4C.Sub_00710068.Sub_00572DF0(RaceName);
  if Race <> nil then Coll := Race.FObjectCollection else Coll := nil;
  if Coll <> nil then Item := Coll.Sub_00573F58(BaseName) else Item := nil;
  if Item <> nil then
  begin
    if Obj.Sub_004CC40C then Sub_004C4B00(Obj.GetBehaviours);
    if Obj.Sub_004CC458 then Sub_004C4B00(Obj.GetEffects);
    Obj.Sub_007C76B8(Item.GetLODActor);
    Dir := Obj.FDirection.Sub_00890D28;
    Up := Obj.FUp.Sub_00890D28;
    Pos := Obj.FPosition.Sub_00890D28;
    Obj.Sub_007C6E28(Item.GetProperties, Pos, nil, nil, nil, nil, nil, nil, nil);
    Obj.Sub_007C8170;
    Obj.FDirection.Sub_00890C7C(Dir);
    Obj.FUp.Sub_00890D00(Up);
  end;
  PT.newTime := Sub_00705944.F4C.FNewTime;
  PT.deltaTime := 0.001;
  Obj.Sub_00890850(PT);
end;

{ $006483B0 }
function GetGameObjectBaseNameByIndex(const PlayerName:AnsiString;
Index:Integer):AnsiString;
stdcall;
var
  InputIndex: Integer;
  Player: Pointer;
  Obj: TXGameObject;
begin InputIndex := Index;
if Sub_00705944.Sub_00705DBC<>nil then Player := TXPlayers(Sub_00705944.Sub_00705DBC).Sub_0078F90C(PlayerName)else Player := nil;
if Player<>nil then Obj := TXPlayer(Player).Sub_0078E3E8(InputIndex)else Obj := nil;
if Obj<>nil then Result := Obj.Sub_007C7DB8 else Result := '';
end;

{ $0064840C }
function GetGameObjectMyBaseName():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Sub_007C7DB8 else Result := '';
end;

{ $00648440 }
function GetGameObjectPlayerNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007C7E58 else Result := '';
end;

{ $00648474 }
function GetGameObjectBaseNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007C7DB8 else Result := '';
end;

{ $006484A8 }
function GetGameObjectCustomNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007C7D48 else Result := '';
end;

{ $006484DC }
procedure SetGameObjectCustomNameByHandle(gohandle:Integer;const sname:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007C7D84(sname);
end;

{ $006484FC }
function GetGameObjectMyIndex():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Sub_004CB730 else Result := 0;
end;

{ $00648520 }
function GetGameObjectCustomNameByIndex(const PlayerName:AnsiString;
Index:Integer):AnsiString;
stdcall;
var
  InputIndex: Integer;
  Player: Pointer;
  Obj: TXGameObject;
begin InputIndex := Index;
if Sub_00705944.Sub_00705DBC<>nil then Player := TXPlayers(Sub_00705944.Sub_00705DBC).Sub_0078F90C(PlayerName)else Player := nil;
if Player<>nil then Obj := TXPlayer(Player).Sub_0078E3E8(InputIndex)else Obj := nil;
if Obj<>nil then Result := Obj.Sub_007C7D48 else Result := '';
end;

{ $0064857C }
procedure GameObjectByIndexSwitchToState(const playername:AnsiString;index:Integer;const statename:AnsiString);stdcall;
label
  Missing,Branch1,Branch2,Branch3,Branch4;
var
  Text1: AnsiString;
  Input1: Integer;
  Value0: Pointer;
  Selected3: Pointer;
  Selected4: Pointer;
begin
 Input1 := index;
 Text1 := statename;
 Value0 := Sub_00705944.Sub_00705DBC;
 if (Value0=nil) then goto Missing;
 Selected3 := TXPlayers(Sub_00705944.Sub_00705DBC).Sub_0078F90C(playername);
 goto Branch1;
 Missing:
 Selected3 := nil;
 Branch1:
 if (Selected3=nil) then goto Branch2;
 Selected4 := TXPlayer(Selected3).Sub_0078E3E8(Input1);
 goto Branch3;
 Branch2:
 Selected4 := nil;
 Branch3:
 if (Selected4=nil) then goto Branch4;
 Sub_007CA2FC(Selected4, Text1);
 Branch4:
 ;
end;

{ $00648600 }
procedure SetGameObjectMyPlayerName(const newplayername:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_007C7E30(newplayername);
end;

{ $00648628 }
procedure SetGameObjectPlayerNameByHandle(gohandle:Integer;const newplayername:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007C7E30(newplayername);
end;

{ $00648648 }
procedure SetGameObjectMyVirtualDirection(X,Y,Z:Single);
stdcall;
begin if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_007CC138(Sub_004A2144(X, Y, Z));
end;

{ $00648688 }
procedure SetGameObjectVirtualDirectionByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Vector1: TAffineVector;
begin
 Owner0 := ScriptGO(gohandle);
 if Owner0=nil then goto Missing;
 Vector1 := Sub_004A2144(x, y, z);
 Owner0.Sub_007CC138(Vector1);
 Missing:
 ;
end;

{ $006486C4 }
function GetGameObjectMyEpsilonDistance():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).F3C else Result := 1.0;
end;

{ $006486F8 }
function GetGameObjectEpsilonDistanceByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F3C else Result := 1.0;
end;

{ $0064872C }
procedure SetGameObjectMyEpsilonDistance(epsilondistance:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXTrackPoint(ScriptCurGO.FField0495).F3C:=epsilondistance;
end;

{ $00648758 }
procedure SetGameObjectEpsilonDistanceByHandle(gohandle:Integer;epsilondistance:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F3C:=epsilondistance;
end;

{ $0064877C }
function GetGameObjectMyEpsilonAngle():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).F40 else Result := 1.0;
end;

{ $006487B0 }
function GetGameObjectEpsilonAngleByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F40 else Result := 1.0;
end;

{ $006487E4 }
procedure SetGameObjectMyEpsilonAngle(epsilonangle:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXTrackPoint(ScriptCurGO.FField0495).F40:=epsilonangle;
end;

{ $00648810 }
procedure SetGameObjectEpsilonAngleByHandle(gohandle:Integer;epsilonangle:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F40:=epsilonangle;
end;

{ $00648834 }
{ GameObjectMyCreatePath }
procedure Sub_00648834(X1, Y1, Z1, X2, Y2, Z2: Single); stdcall;
var
  V: TAffineVector;
  P: TPoint;
  Path: TXPath;
begin
  if Sub_00705944.Sub_00705D48 then
  begin
    ScriptCurGO.FCollisionData.FPath.FWorld := TXPlayer(ScriptCurGO.FOwnerPlayer).Sub_0078E2D4;
    TXCollisionInterface(ScriptCurGO.FCollisionData.FPath.FCollision).SetWorld(TXPlayer(ScriptCurGO.FOwnerPlayer).Sub_0078E2D4);
    TXCollisionInterface(ScriptCurGO.FCollisionData.FPath.FCollision).FGameObject := ScriptCurGO;
    Sub_004A2188(V, X1, 0, Z1);
    P := TXWorld(ScriptCurGO.FCollisionData.FWorld).Sub_007D9374(V);
    Path := ScriptCurGO.FCollisionData.FPath;
    Path.FStart.X := P.X;
    Path.FStart.Y := P.Y;
    Sub_004A2188(V, X2, 0, Z2);
    P := TXWorld(ScriptCurGO.FCollisionData.FWorld).Sub_007D9374(V);
    Path := ScriptCurGO.FCollisionData.FPath;
    Path.FGoal.X := P.X;
    Path.FGoal.Y := P.Y;
    if ScriptCurGO.FCollisionData.FPath.Sub_0085DDF0 then
      ScriptCurGO.FCollisionData.FPath.Sub_0085F618;
  end;
end;

{ $006489A8 }
{ GameObjectMyAddPath }
procedure Sub_006489A8(EndX,EndY,EndZ:Single); stdcall;
var
  Count: Integer;
  V: TAffineVector;
  P: TPoint;
  Path: TXPath;
begin
  if Sub_00705944.Sub_00705D48 then
  begin
    ScriptCurGO.FCollisionData.FPath.FWorld := TXPlayer(ScriptCurGO.FOwnerPlayer).Sub_0078E2D4;
    TXCollisionInterface(ScriptCurGO.FCollisionData.FPath.FCollision).SetWorld(TXPlayer(ScriptCurGO.FOwnerPlayer).Sub_0078E2D4);
    TXCollisionInterface(ScriptCurGO.FCollisionData.FPath.FCollision).FGameObject := ScriptCurGO;
    Count := TXTrackPoint(ScriptCurGO.FField0495).Sub_007D1E20;
    if Count > 0 then
      V := TXTrackPoint(ScriptCurGO.FField0495).Sub_007D5A2C(Count - 1).FPosition
    else
      V := ScriptCurGO.FPosition.Sub_00890D28;
    V[1] := 0;
    P := TXWorld(ScriptCurGO.FCollisionData.FWorld).Sub_007D9374(V);
    Path := ScriptCurGO.FCollisionData.FPath;
    Path.FStart.X := P.X;
    Path.FStart.Y := P.Y;
    Sub_004A2188(V, EndX, 0, EndZ);
    P := TXWorld(ScriptCurGO.FCollisionData.FWorld).Sub_007D9374(V);
    Path := ScriptCurGO.FCollisionData.FPath;
    Path.FGoal.X := P.X;
    Path.FGoal.Y := P.Y;
    if ScriptCurGO.FCollisionData.FPath.Sub_0085DDF0 then
      ScriptCurGO.FCollisionData.FPath.Sub_0085F618;
  end;
end;

{ $00648B6C }
procedure SetGameObjectMyOffsetY(y:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.ObjectData.OffsetProperty.FOffset[1]:=y;
end;

{ $00648B9C }
procedure SetGameObjectOffsetYByHandle(gohandle:Integer;y:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.ObjectData.OffsetProperty.FOffset[1]:=y;
end;

{ $00648BC4 }
function GetGameObjectMyOffsetY():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Sub_007CA844 else Result := 0.0;
end;

{ $00648BF4 }
function GetGameObjectOffsetYByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CA844 else Result := 0.0;
end;

{ $00648C24 }
procedure SetGameObjectMyTargetObjectByHandle(gohandle:Integer);stdcall;
label
  Missing,Branch1;
var
  Value0: Boolean;
  Owner1: TXGameObject;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Branch1;
 Owner1 := ScriptGO(gohandle);
 if Owner1=nil then goto Missing;
 TXTrackPoint(ScriptCurGO.FField0495).F78:=Owner1;
 PortWatchTurnTarget(TXTrackPoint(ScriptCurGO.FField0495));
 goto Branch1;
 Missing:
 TXTrackPoint(ScriptCurGO.FField0495).F78:=nil;
 Branch1:
 ;
end;

{ $00648C78 }
procedure SetGameObjectTargetObjectByHandle(gohandle:Integer;targetgohandle:Integer);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Value1: TXGameObject;
begin
 Owner0 := ScriptGO(gohandle);
 Value1 := ScriptGO(targetgohandle);
 if Owner0=nil then goto Missing;
 TXTrackPoint(Owner0.FField0495).F78:=Value1;
 PortWatchTurnTarget(TXTrackPoint(Owner0.FField0495));
 Missing:
 ;
end;

{ $00648CAC }
procedure SetGameObjectMyTargetRotatingMode(const rotatingmode:AnsiString);stdcall;
label
  Missing;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 TXTrackPoint(ScriptCurGO.FField0495).Sub_007D2788(Sub_008470D4(rotatingmode));
 Missing:
 ;
end;

{ $00648CE0 }
procedure SetGameObjectTargetRotatingModeByHandle(gohandle:Integer;const rotatingmode:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).Sub_007D2788(Sub_008470D4(rotatingmode));
end;

{ $00648D14 }
function Sub_00648D14(VX, VY, VZ: Single; const S1, S2, S3: AnsiString; Spd: Single; Dur: Integer; MaxD: Single; Flag: Boolean): Boolean; stdcall;
var
  D: Single;
  W: TAffineVector;
  G: TXGameObject;
  K: Integer;
begin
  Result := False;
  if not Sub_00705944.Sub_00705D48 then Exit;
  G := ScriptCurGO;
  W[0] := VX;
  W[1] := VY;
  W[2] := VZ;
  
  begin
    TXTrackPoint(G.FField0495).F80 := W;
    D := Sub_004A67B8(TXTrackPoint(G.FField0495).Sub_007D2570(3)) * G008F4BE4;
  end;
  Result := D >= MaxD;
  if not Result then Exit;
  if TXTrackPoint(G.FField0495).Sub_007D2678(3) then
    TXTrackPoint(G.FField0495).F4C := S1
  else
    TXTrackPoint(G.FField0495).F4C := S2;
  TXTrackPoint(G.FField0495).F50 := S3;
  if Flag then
     TXTrackPoint(G.FField0495).F49 := TXTrackPoint(G.FField0495).F49 + [e0]
  else
     TXTrackPoint(G.FField0495).F49 := TXTrackPoint(G.FField0495).F49 - [e0];
  if Dur <= 0 then Dur := 1000;
  if NotTrue(Spd > 0) then Spd := 45;  { 648E30 }
  K := Sub_004A6A6C((Spd / 2 + D) / Spd);
  Dec(K);
  if K <= 0 then K := 1;
  
  begin
    TXTrackPoint(G.FField0495).F38 := TXTrackPoint(G.FField0495).F34 * D / (Dur * K);
    TXTrackPoint(G.FField0495).F128 := K;
    TXTrackPoint(G.FField0495).Sub_007D2788(3);
  end;
end;

{ $00648EA4 }
function Sub_00648EA4(PX, PY, PZ: Single; const S1, S2, S3: AnsiString; F: Single; N: Integer; Lim: Single; B: Boolean): Boolean; stdcall;
var
  D: Single;
  V: TAffineVector;
  M: TXGameObject;
  I: Integer;
begin
  Result := False;
  if Sub_00705944.Sub_00705D48 then begin
    M := ScriptCurGO;
    V[0] := PX;
    V[1] := PY;
    V[2] := PZ;
     begin
      TXTrackPoint(M.FField0495).F8C := V;
      D := Sub_004A67B8(TXTrackPoint(M.FField0495).Sub_007D2570(2)) * G008F4BE4;
    end;
    Result := D >= Lim;
    if Result then begin
      if TXTrackPoint(M.FField0495).Sub_007D2678(2) then
        TXTrackPoint(M.FField0495).F4C := S1
      else
        TXTrackPoint(M.FField0495).F4C := S2;
      TXTrackPoint(M.FField0495).F50 := S3;
      if B then
         TXTrackPoint(M.FField0495).F49 := TXTrackPoint(M.FField0495).F49 + [e0]
      else
         TXTrackPoint(M.FField0495).F49 := TXTrackPoint(M.FField0495).F49 - [e0];
      if N <= 0 then
        N := 1000;
      if NotTrue(F > 0) then  { 648FC0 }
        F := 45;
      I := Sub_004A6A6C((F / 2 + D) / F) - 1;
      if I <= 0 then
        I := 1;
      TXTrackPoint(M.FField0495).F38 := TXTrackPoint(M.FField0495).F34 * D / (N * I);
      TXTrackPoint(M.FField0495).F128 := I;
      TXTrackPoint(M.FField0495).Sub_007D2788(2);
    end;
  end;
end;

{ $00649034 }
function Sub_00649034(Id: Integer; X, Y, Z: Single; const S1, S2, S3: AnsiString; Angle: Single; N: Integer; MinD: Single; Flag: Boolean): Boolean; stdcall;
var
  D: Single;
  V: TAffineVector;
  O: TXGameObject;
  C: TXTrackPoint;
  K: Integer;
  C2: TXTrackPoint;
  C3: TXTrackPoint;
begin
  Result := False;
  O := ScriptGO(Id);
  if O = nil then Exit;
  V[0] := X; V[1] := Y; V[2] := Z;
  C := TXTrackPoint(O.FField0495);
  C.F80 := V;
  D := Sub_004A67B8(C.Sub_007D2570(3)) * G008F4BE4;
  Result := D >= MinD;
  if Result then begin
    if TXTrackPoint(O.FField0495).Sub_007D2678(3) then
      TXTrackPoint(O.FField0495).F4C := S1
    else
      TXTrackPoint(O.FField0495).F4C := S2;
    TXTrackPoint(O.FField0495).F50 := S3;
    if Flag then begin
      C2 := TXTrackPoint(O.FField0495); C2.F49 := C2.F49 + [e0];
    end else begin
      C2 := TXTrackPoint(O.FField0495); C2.F49 := C2.F49 - [e0];
    end;
    if N <= 0 then N := 1000;
    if NotTrue(Angle > 0) then Angle := 45;  { 649149 }
    K := Sub_004A6A6C((Angle / 2 + D) / Angle) - 1;
    if K <= 0 then K := 1;
    K := K; K := K;
    C3 := TXTrackPoint(O.FField0495);
    C3.F38 := C3.F34 * D / (N * K);
    C3.F128 := K;
    C3.Sub_007D2788(3);
  end;
end;

{ $006491BC }
function Sub_006491BC(Handle: Integer; X, Y, Z: Single; const S1, S2, S3: AnsiString;
  Speed: Single; N: Integer; Lim: Single; B: Boolean): Boolean; stdcall;
var
  K: Integer;
  D: Single;
  V: TAffineVector;
  O: TXGameObject;
  W: TXTrackPoint;
begin
  Result := False;
  O := ScriptGO(Handle);
  if O <> nil then begin
    V[0] := X;
    V[1] := Y;
    V[2] := Z;
    W := TXTrackPoint(O.FField0495);
    W.F8C := V;
    D := Sub_004A67B8(W.Sub_007D2570(2)) * G008F4BE4;
    Result := D >= Lim;
    if Result then begin
      if TXTrackPoint(O.FField0495).Sub_007D2678(2) then TXTrackPoint(O.FField0495).F4C := S1 else TXTrackPoint(O.FField0495).F4C := S2;
      TXTrackPoint(O.FField0495).F50 := S3;
      if B then TXTrackPoint(O.FField0495).F49 := TXTrackPoint(O.FField0495).F49 + [e0] else TXTrackPoint(O.FField0495).F49 := TXTrackPoint(O.FField0495).F49 - [e0];
      if N <= 0 then N := 1000;
      if NotTrue(Speed > 0) then Speed := 45;
      K := Sub_004A6A6C((Speed / 2 + D) / Speed) - 1;
      if K <= 0 then K := 1;
      TXTrackPoint(O.FField0495).F38 := TXTrackPoint(O.FField0495).F34 * D / (N * K);
      TXTrackPoint(O.FField0495).F128 := K;
      TXTrackPoint(O.FField0495).Sub_007D2788(2);
    end;
  end;
end;

{ $00649344 }
procedure SetGameObjectMyRotatingTargetVector(x:Single;y:Single;z:Single);stdcall;
label
  Missing;
var
  FrameVector0: TAffineVector;
  Value0: Boolean;
  Data2: TXTrackPoint;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 FrameVector0[0]:=x;
 FrameVector0[1]:=y;
 FrameVector0[2]:=z;
 Data2 := TXTrackPoint(ScriptCurGO.FField0495);
 Data2.F80[0]:=FrameVector0[0];
 Data2.F80[1]:=FrameVector0[1];
 Data2.F80[2]:=FrameVector0[2];
 Missing:
 ;
end;

{ $0064939C }
procedure SetGameObjectRotatingTargetVectorByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
label
  Missing;
var
  FrameVector0: TAffineVector;
  Value0: TXGameObject;
  Data2: TXTrackPoint;
begin
 Value0 := ScriptGO(gohandle);
 if (Value0=nil) then goto Missing;
 FrameVector0[0]:=x;
 FrameVector0[1]:=y;
 FrameVector0[2]:=z;
 Data2 := TXTrackPoint(Value0.FField0495);
 Data2.F80[0]:=FrameVector0[0];
 Data2.F80[1]:=FrameVector0[1];
 Data2.F80[2]:=FrameVector0[2];
 Missing:
 ;
end;

{ $006493EC }
procedure GetGameObjectMyRotatingTargetVector(var x:Single;var y:Single;var z:Single);stdcall;
label
  Missing;
var
  Value0: Boolean;
  Vector1: TAffineVector;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 Vector1 := TXTrackPoint(ScriptCurGO.FField0495).Sub_007D2404;
 x := Vector1[0];
 y := Vector1[1];
 z := Vector1[2];
 Missing:
 ;
end;

{ $00649438 }
procedure GetGameObjectRotatingTargetVectorByHandle(Handle:Integer;
var X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
  V: TAffineVector;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin V := TXTrackPoint(Obj.FField0495).Sub_007D2404;
X := V[0];
Y := V[1];
Z := V[2];
end;
end;

{ $00649480 }
procedure SetGameObjectMyRotatingTargetCoords(x:Single;y:Single;z:Single);stdcall;
label
  Missing;
var
  FrameVector0: TAffineVector;
  Value0: Boolean;
  Data2: TXTrackPoint;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 FrameVector0[0]:=x;
 FrameVector0[1]:=y;
 FrameVector0[2]:=z;
 Data2 := TXTrackPoint(ScriptCurGO.FField0495);
 Data2.F8C[0]:=FrameVector0[0];
 Data2.F8C[1]:=FrameVector0[1];
 Data2.F8C[2]:=FrameVector0[2];
 Missing:
 ;
end;

{ $006494D8 }
procedure SetGameObjectRotatingTargetCoordsByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
label
  Missing;
var
  FrameVector0: TAffineVector;
  Value0: TXGameObject;
  Data2: TXTrackPoint;
begin
 Value0 := ScriptGO(gohandle);
 if (Value0=nil) then goto Missing;
 FrameVector0[0]:=x;
 FrameVector0[1]:=y;
 FrameVector0[2]:=z;
 Data2 := TXTrackPoint(Value0.FField0495);
 Data2.F8C[0]:=FrameVector0[0];
 Data2.F8C[1]:=FrameVector0[1];
 Data2.F8C[2]:=FrameVector0[2];
 Missing:
 ;
end;

{ $00649528 }
procedure GetGameObjectMyRotatingTargetCoords(var X,Y,Z:Single);
stdcall;
var
  V: TAffineVector;
begin if Sub_00705944.Sub_00705D48 then begin V := TXTrackPoint(ScriptCurGO.FField0495).F8C;
X := V[0];
Y := V[1];
Z := V[2];
end;
end;

{ $00649588 }
procedure GetGameObjectRotatingTargetCoordsByHandle(Handle:Integer;
var X,Y,Z:Single);
stdcall;
var
  V: TAffineVector;
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin V := TXTrackPoint(Obj.FField0495).F8C;
X := V[0];
Y := V[1];
Z := V[2];
end;
end;

{ $006495E0 }
function GetGameObjectOnStateFrameChangedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Field0556 else Result := '';
end;

{ $00649618 }
procedure SetGameObjectOnStateFrameChangedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007D0570(state);
end;

{ $00649638 }
function GetGameObjectMyOnStateFrameChanged():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Field0556 else Result := '';
end;

{ $00649674 }
procedure SetGameObjectMyOnStateFrameChanged(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_007D0570(state);
end;

{ $0064969C }
function GetGameObjectOnStateEndFrameReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Field0553 else Result := '';
end;

{ $006496D4 }
procedure SetGameObjectOnStateEndFrameReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007D05A4(state);
end;

{ $006496F4 }
function GetGameObjectMyOnStateEndFrameReached():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Field0553 else Result := '';
end;

{ $00649730 }
procedure SetGameObjectMyOnStateEndFrameReached(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_007D05A4(state);
end;

{ $00649758 }
function GetGameObjectOnStateStartFrameReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Field0558 else Result := '';
end;

{ $00649790 }
procedure SetGameObjectOnStateStartFrameReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007D05D8(state);
end;

{ $006497B0 }
function GetGameObjectMyOnStateStartFrameReached():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Field0558 else Result := '';
end;

{ $006497EC }
procedure SetGameObjectMyOnStateStartFrameReached(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_007D05D8(state);
end;

{ $00649814 }
function GetGameObjectOnStatePointChangedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F58 else Result := '';
end;

{ $00649850 }
procedure SetGameObjectOnStatePointChangedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F58:=state;
end;

{ $00649880 }
function GetGameObjectMyOnStatePointChanged():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).F58 else Result := '';
end;

{ $006498C0 }
procedure SetGameObjectMyOnStatePointChanged(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXTrackPoint(ScriptCurGO.FField0495).F58:=state;
end;

{ $006498F0 }
function GetGameObjectOnStateEndPointReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F5C else Result := '';
end;

{ $0064992C }
procedure SetGameObjectOnStateEndPointReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).Sub_007D2070(state);
end;

{ $00649954 }
function GetGameObjectMyOnStateEndPointReached():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).F5C else Result := '';
end;

{ $00649994 }
procedure SetGameObjectMyOnStateEndPointReached(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXTrackPoint(ScriptCurGO.FField0495).Sub_007D2070(state);
end;

{ $006499C4 }
function GetGameObjectOnStateStartPointReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F60 else Result := '';
end;

{ $00649A00 }
procedure SetGameObjectOnStateStartPointReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F60:=state;
end;

{ $00649A30 }
function GetGameObjectMyOnStateStartPointReached():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).F60 else Result := '';
end;

{ $00649A70 }
procedure SetGameObjectMyOnStateStartPointReached(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXTrackPoint(ScriptCurGO.FField0495).F60:=state;
end;

{ $00649AA0 }
procedure SetGameObjectMyFly(fly:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXTrackPoint(ScriptCurGO.Sub_007CFE74).F9C:=fly;
end;

{ $00649AD0 }
procedure SetGameObjectFlyByHandle(gohandle:Integer;fly:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.Sub_007CFE74).F9C:=fly;
end;

{ $00649AFC }
procedure SetGameObjectMyArrow(X,Y,Z,DirX,DirY,DirZ,Angle,Speed,Time:Single);
stdcall;
var
  Obj: TXGameObject;
  V: TAffineVector;
begin if Sub_00705944.Sub_00705D48 then begin Obj := ScriptCurGO;
V[0]:=X;
V[1]:=Y;
V[2]:=Z;
TXTrackPoint(Obj.FField0495).FA0:=V;
Obj.Position.Sub_00890D00( V);
Obj.Sub_007C7FE8(Obj.Position);
V[0]:=DirX;
V[1]:=DirY;
V[2]:=DirZ;
begin TXTrackPoint(Obj.FField0495).FB8:=V;
TXTrackPoint(Obj.FField0495).FC4:=Angle;
TXTrackPoint(Obj.FField0495).FC8:=Speed;
TXTrackPoint(Obj.FField0495).FD4:=Time;
end;
end;
end;

{ $00649BC4 }
procedure SetGameObjectArrowByHandle(gohandle:Integer;startpositionx:Single;startpositiony:Single;startpositionz:Single;dirx:Single;diry:Single;dirz:Single;angle:Single;speed:Single;time:Single);stdcall;
label
  Missing;
var
  FrameVector0: TAffineVector;
  Data1: TXGameObject;
  Owner2: TXGameObject;
  Data3: TXTrackPoint;
  Data5: TXTrackPoint;
begin
 Data1 := ScriptGO(gohandle);
 Owner2 := Data1;
 if Owner2<>nil then begin
 FrameVector0[0]:=startpositionx;
 FrameVector0[1]:=startpositiony;
 FrameVector0[2]:=startpositionz;
 Data3 := TXTrackPoint(Owner2.FField0495);
 Data3.FA0[0]:=FrameVector0[0];
 Data3.FA0[1]:=FrameVector0[1];
 Data3.FA0[2]:=FrameVector0[2];
 Owner2.Position.Sub_00890D00( FrameVector0);
 Owner2.Sub_007C7FE8(Owner2.Position);
 FrameVector0[0]:=dirx;
 FrameVector0[1]:=diry;
 FrameVector0[2]:=dirz;
 Data5 := TXTrackPoint(Owner2.FField0495);
 Data5.FB8[0]:=FrameVector0[0];
 Data5.FB8[1]:=FrameVector0[1];
 Data5.FB8[2]:=FrameVector0[2];
 Data5.FC4:=angle;
 Data5.FC8:=speed;
 Data5.FD4:=time;
 end;
 Missing:
 ;
end;

{ $00649C84 }
function GetGameObjectMyTransformedVirtualDirectionX:Single;
stdcall;
var
  V: TAffineVector;
begin if Sub_00705944.Sub_00705D48 then begin V := ScriptCurGO.Sub_007CC45C;
Result := V[0];
end;
end;

{ $00649CB8 }
function GetGameObjectMyTransformedVirtualDirectionY:Single;
stdcall;
var
  V: TAffineVector;
begin if Sub_00705944.Sub_00705D48 then begin V := ScriptCurGO.Sub_007CC45C;
Result := V[1];
end;
end;

{ $00649CEC }
function GetGameObjectMyTransformedVirtualDirectionZ:Single;
stdcall;
var
  V: TAffineVector;
begin if Sub_00705944.Sub_00705D48 then begin V := ScriptCurGO.Sub_007CC45C;
Result := V[2];
end;
end;

{ $00649D20 }
function GetGameObjectMyInterval():Integer;stdcall;
begin
  if Sub_00705944.Sub_00705D48 then
    Result := TXBaseActor(ScriptCurGO.Sub_007C76A8).FInterval
  else
    Result := 0;
end;

{ $00649D48 }
procedure SetGameObjectMyInterval(interval:Integer);stdcall;
begin
  if Sub_00705944.Sub_00705D48 then
    TXBaseActor(ScriptCurGO.Sub_007C76A8).FInterval := interval;
end;

{ $00649D78 }
function GetGameObjectAnimationCyclesModeByHandle(gohandle:Integer):AnsiString;stdcall;
label
  Missing,Branch1;
var
  Owner0: TXGameObject;
begin
 Owner0 := ScriptGO(gohandle);
 if Owner0=nil then goto Missing;
 Result := Sub_00846E74(Owner0.AnimationController.CycleModeValue);
 goto Branch1;
 Missing:
 Result := '';
 Branch1:
 ;
end;

{ $00649DB4 }
procedure SetGameObjectAnimationCyclesModeByHandle(gohandle:Integer;const animationcyclesmode:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.AnimationController.Sub_0086F168(Sub_00846E94(animationcyclesmode));
end;

{ $00649DE8 }
function GetGameObjectMyAnimationCyclesMode():AnsiString;stdcall;
label
  Missing,Branch1;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 Result := Sub_00846E74(ScriptCurGO.AnimationController.CycleModeValue);
 goto Branch1;
 Missing:
 Result := '';
 Branch1:
 ;
end;

{ $00649E28 }
procedure SetGameObjectMyAnimationCyclesMode(const animationcyclesmode:AnsiString);stdcall;
label
  Missing;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 ScriptCurGO.AnimationController.Sub_0086F168(Sub_00846E94(animationcyclesmode));
 Missing:
 ;
end;

{ $00649E5C }
function GetGameObjectOnStateEndCyclesReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.AnimationController.OnStateEndCyclesReached else Result := '';
end;

{ $00649E98 }
procedure SetGameObjectOnStateEndCyclesReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.AnimationController.Sub_0086F3F8(state);
end;

{ $00649EC0 }
function GetGameObjectMyOnStateEndCyclesReached():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.AnimationController.OnStateEndCyclesReached else Result := '';
end;

{ $00649F00 }
procedure SetGameObjectMyOnStateEndCyclesReached(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.AnimationController.Sub_0086F3F8(state);
end;

{ $00649F30 }
function GetGameObjectOnStateStartCyclesReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.AnimationController.OnStateStartCyclesReached else Result := '';
end;

{ $00649F6C }
procedure SetGameObjectOnStateStartCyclesReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.AnimationController.Sub_0086F420(state);
end;

{ $00649F94 }
function GetGameObjectMyOnStateStartCyclesReached():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.AnimationController.OnStateStartCyclesReached else Result := '';
end;

{ $00649FD4 }
procedure SetGameObjectMyOnStateStartCyclesReached(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.AnimationController.Sub_0086F420(state);
end;

{ $0064A004 }
function GetGameObjectOnStateDistanceToPointByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F64 else Result := '';
end;

{ $0064A040 }
procedure SetGameObjectOnStateDistanceToPointByHandle(gohandle:Integer;const state:AnsiString;distance:Single);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
begin
 Owner0 := ScriptGO(gohandle);
 if Owner0=nil then goto Missing;
 TXTrackPoint(Owner0.FField0495).F64:=state;
 TXTrackPoint(Owner0.FField0495).F54:=distance;
 Missing:
 ;
end;

{ $0064A07C }
function GetGameObjectMyOnStateDistanceToPoint():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).F64 else Result := '';
end;

{ $0064A0BC }
procedure SetGameObjectMyOnStateDistanceToPoint(const state:AnsiString;distance:Single);stdcall;
label
  Missing;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 TXTrackPoint(ScriptCurGO.FField0495).F64:=state;
 TXTrackPoint(ScriptCurGO.FField0495).F54:=distance;
 Missing:
 ;
end;

{ $0064A104 }
procedure SetGameObjectMyArrowTargetCoords(startpositionx: Single;
startpositiony: Single;
startpositionz: Single;
targetcoordx: Single;
targetcoordy: Single;
targetcoordz: Single;
speed: Single;
time: Single);
stdcall;
var
  Obj: TXGameObject;
  Start: TAffineVector;
  Target: TAffineVector;
  Direction: TAffineVector;
begin
if Sub_00705944.Sub_00705D48 then begin Obj := ScriptCurGO;
Start[0]:=startpositionx;
Start[1]:=startpositiony;
Start[2]:=startpositionz;
Target[0]:=targetcoordx;
Target[1]:=targetcoordy;
Target[2]:=targetcoordz;
TXTrackPoint(Obj.FField0495).FAC:=Target;
TXTrackPoint(Obj.FField0495).FA0:=Start;
Obj.Position.Sub_00890D00( Start);
Obj.Sub_007C7FE8(Obj.Position);
Direction := Sub_004A2504(Target, Start);
Direction[1]:=0;
Sub_004A328C(Direction);
TXTrackPoint(Obj.FField0495).FB8:=Direction;
TXTrackPoint(Obj.FField0495).FC4:=Sub_00847314(Start, Target, speed);
TXTrackPoint(Obj.FField0495).FC8:=speed;
TXTrackPoint(Obj.FField0495).FD4:=time;
end;
end;

{ $0064A214 }
procedure SetGameObjectArrowTargetCoordsByHandle(gohandle: Integer;
startpositionx: Single;
startpositiony: Single;
startpositionz: Single;
targetcoordx: Single;
targetcoordy: Single;
targetcoordz: Single;
speed: Single;
time: Single);
stdcall;
var
  Obj: TXGameObject;
  Start: TAffineVector;
  Target: TAffineVector;
  Direction: TAffineVector;
begin
Obj := ScriptGO(gohandle);
if Obj<>nil then begin
Start[0]:=startpositionx;
Start[1]:=startpositiony;
Start[2]:=startpositionz;
Target[0]:=targetcoordx;
Target[1]:=targetcoordy;
Target[2]:=targetcoordz;
TXTrackPoint(Obj.FField0495).FAC:=Target;
TXTrackPoint(Obj.FField0495).FA0:=Start;
Obj.Position.Sub_00890D00( Start);
Obj.Sub_007C7FE8(Obj.Position);
Direction := Sub_004A2504(Target, Start);
Direction[1]:=0;
Sub_004A328C(Direction);
TXTrackPoint(Obj.FField0495).FB8:=Direction;
TXTrackPoint(Obj.FField0495).FC4:=Sub_00847314(Start, Target, speed);
TXTrackPoint(Obj.FField0495).FC8:=speed;
TXTrackPoint(Obj.FField0495).FD4:=time;
end;
end;

{ $0064A31C }
procedure SetGameObjectMyArrowTargetCoordsAngle(startpositionx: Single;
startpositiony: Single;
startpositionz: Single;
targetcoordx: Single;
targetcoordy: Single;
targetcoordz: Single;
angle: Single;
time: Single);
stdcall;
var
  Obj: TXGameObject;
  Start: TAffineVector;
  Target: TAffineVector;
  Direction: TAffineVector;
begin
if Sub_00705944.Sub_00705D48 then begin Obj := ScriptCurGO;
Start[0]:=startpositionx;
Start[1]:=startpositiony;
Start[2]:=startpositionz;
Target[0]:=targetcoordx;
Target[1]:=targetcoordy;
Target[2]:=targetcoordz;
TXTrackPoint(Obj.FField0495).FAC:=Target;
TXTrackPoint(Obj.FField0495).FA0:=Start;
Obj.Position.Sub_00890D00( Start);
Obj.Sub_007C7FE8(Obj.Position);
Direction := Sub_004A2504(Target, Start);
Direction[1]:=0;
Sub_004A328C(Direction);
TXTrackPoint(Obj.FField0495).FB8:=Direction;
TXTrackPoint(Obj.FField0495).FC4:=angle;
TXTrackPoint(Obj.FField0495).FC8:=Sub_008474B8(Start, Target, angle);
TXTrackPoint(Obj.FField0495).FCC:=7.0/TXTrackPoint(Obj.FField0495).FC8;
TXTrackPoint(Obj.FField0495).FD4:=time;
end;
end;

{ $0064A448 }
procedure SetGameObjectArrowTargetCoordsAngleByHandle(gohandle: Integer;
startpositionx: Single;
startpositiony: Single;
startpositionz: Single;
targetcoordx: Single;
targetcoordy: Single;
targetcoordz: Single;
angle: Single;
time: Single);
stdcall;
var
  Obj: TXGameObject;
  Start: TAffineVector;
  Target: TAffineVector;
  Direction: TAffineVector;
begin
Obj := ScriptGO(gohandle);
if Obj<>nil then begin
Start[0]:=startpositionx;
Start[1]:=startpositiony;
Start[2]:=startpositionz;
Target[0]:=targetcoordx;
Target[1]:=targetcoordy;
Target[2]:=targetcoordz;
TXTrackPoint(Obj.FField0495).FAC:=Target;
TXTrackPoint(Obj.FField0495).FA0:=Start;
Obj.Position.Sub_00890D00( Start);
Obj.Sub_007C7FE8(Obj.Position);
Direction := Sub_004A2504(Target, Start);
Direction[1]:=0;
Sub_004A328C(Direction);
TXTrackPoint(Obj.FField0495).FB8:=Direction;
TXTrackPoint(Obj.FField0495).FC4:=angle;
TXTrackPoint(Obj.FField0495).FC8:=Sub_008474B8(Start, Target, angle);
TXTrackPoint(Obj.FField0495).FCC:=7.0/TXTrackPoint(Obj.FField0495).FC8;
TXTrackPoint(Obj.FField0495).FD4:=time;
end;
end;

{ $0064A570 }
procedure SetGameObjectArrowTargetCoordsAngleExByHandle(gohandle: Integer;
startpositionx: Single;
startpositiony: Single;
startpositionz: Single;
targetcoordx: Single;
targetcoordy: Single;
targetcoordz: Single;
angle: Single;
time: Single;
visiblespeed: Single);
stdcall;
var
  Obj: TXGameObject;
  Start: TAffineVector;
  Target: TAffineVector;
  Direction: TAffineVector;
begin
Obj := ScriptGO(gohandle);
if Obj<>nil then begin
Start[0]:=startpositionx;
Start[1]:=startpositiony;
Start[2]:=startpositionz;
Target[0]:=targetcoordx;
Target[1]:=targetcoordy;
Target[2]:=targetcoordz;
TXTrackPoint(Obj.FField0495).FAC:=Target;
TXTrackPoint(Obj.FField0495).FA0:=Start;
Obj.Position.Sub_00890D00( Start);
Obj.Sub_007C7FE8(Obj.Position);
Direction := Sub_004A2504(Target, Start);
Direction[1]:=0;
Sub_004A328C(Direction);
TXTrackPoint(Obj.FField0495).FB8:=Direction;
TXTrackPoint(Obj.FField0495).FC4:=angle;
TXTrackPoint(Obj.FField0495).FC8:=Sub_008474B8(Start, Target, angle);
TXTrackPoint(Obj.FField0495).FCC:=visiblespeed/TXTrackPoint(Obj.FField0495).FC8;
TXTrackPoint(Obj.FField0495).FD4:=time;
end;
end;

{ $0064A690 }
procedure SetGameObjectMyOnStateDirectionReached(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXTrackPoint(ScriptCurGO.FField0495).F98:=state;
end;

{ $0064A6C4 }
function GetGameObjectMyOnStateDirectionReached():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).F98 else Result := '';
end;

{ $0064A704 }
function GetGameObjectOnStateDirectionReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F98 else Result := '';
end;

{ $0064A744 }
procedure SetGameObjectOnStateDirectionReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F98:=state;
end;

{ $0064A774 }
procedure SetGameObjectMyOnStateArrowTargetReached(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXTrackPoint(ScriptCurGO.FField0495).FE0:=state;
end;

{ $0064A7A8 }
procedure SetGameObjectOnStateArrowTargetReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).FE0:=state;
end;

{ $0064A7D8 }
function GetGameObjectOnStateArrowTargetReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).FE0;
end;

{ $0064A808 }
function GetGameObjectMyOnStateArrowTargetReached():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).FE0 else Result := '';
end;

{ $0064A848 }
procedure SetGameObjectMyArrowTargetEpsilonDistance(distance:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXTrackPoint(ScriptCurGO.FField0495).FD8:=distance;
end;

{ $0064A878 }
function GetGameObjectMyArrowTargetEpsilonDistance():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).FD8;
end;

{ $0064A8A8 }
procedure SetGameObjectArrowTargetEpsilonDistanceByHandle(gohandle:Integer;distance:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).FD8:=distance;
end;

{ $0064A8D0 }
function GetGameObjectMyTargetObjectPlayerName():AnsiString;stdcall;
label
  Missing,Branch1,Branch2;
var
  Value0: Boolean;
  Value1: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Branch1;
 Value1 := (TObject(TXTrackPoint(ScriptCurGO.FField0495).F78) is TXGameObject);
 if not (Value1) then goto Missing;
 Result := TXGameObject(TXTrackPoint(ScriptCurGO.FField0495).F78).Sub_007C7E58;
 goto Branch2;
 Missing:
 Result := '';
 goto Branch2;
 Branch1:
 Result := '';
 Branch2:
 ;
end;

{ $0064A938 }
function GetGameObjectMyTargetObjectCustomName():AnsiString;stdcall;
label
  Missing,Branch1,Branch2;
var
  Value0: Boolean;
  Value1: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Branch1;
 Value1 := (TObject(TXTrackPoint(ScriptCurGO.FField0495).F78) is TXGameObject);
 if not (Value1) then goto Missing;
 Result := TXGameObject(TXTrackPoint(ScriptCurGO.FField0495).F78).Sub_007C7D48;
 goto Branch2;
 Missing:
 Result := '';
 goto Branch2;
 Branch1:
 Result := '';
 Branch2:
 ;
end;

{ $0064A9A0 }
procedure GameObjectClearVariablesByHandle(gohandle:Integer);stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(gohandle);
  if Obj <> nil then Obj.Sub_007C32EC.FStack.Sub_00865314;
end;

{ $0064A9CC }
procedure GameObjectExecuteStateByHandle(gohandle:Integer;const state:AnsiString);stdcall;
label
  Missing;
var
  Text1: AnsiString;
  Owner1: TXGameObject;
begin
 Owner1 := ScriptGO(gohandle);
 Text1 := state;
 if Owner1<>nil then begin
 Owner1.Sub_007CA310(Text1);
 end;
 Missing:
 ;
end;

{ $0064AA2C }
function GetGameObjectDelayExecuteStateNameByHandle(Handle:Integer):AnsiString;
stdcall;
var
  Obj: TXGameObject;
begin Result := '';
Obj := ScriptGO(Handle);
if(Obj<>nil)and(Obj.Field0746>0)then Result := TXStateMachine(Sub_007C32EC(Obj)).Sub_00863E74(Obj.Field0746-1);
end;

{ $0064AA74 }
procedure GameObjectDelayExecuteStateByHandle(Handle:Integer;
const State:AnsiString;
Time:Single);
stdcall;
var
  Obj: TXGameObject;
begin
Obj := ScriptGO(Handle);
if Obj<>nil then begin
if Obj.Field0743>=0 then begin
if not SameText(TXStateMachine(Sub_007C32EC(Obj)).Sub_00863E74(Obj.Field0746-1), State)then Obj.Sub_007CA418(State, Time);
end else Obj.Sub_007CA418(State, Time);
end;
end;

{ $0064AB14 }
procedure GameObjectMyDelayExecuteState(const State:AnsiString;
Time:Single);
stdcall;
var
  Obj: TXGameObject;
begin
if Sub_00705944.Sub_00705D48 then begin Obj := ScriptCurGO;
if Obj<>nil then begin
if Obj.Field0743>=0 then begin
if not SameText(TXStateMachine(Sub_007C32EC(Obj)).Sub_00863E74(Obj.Field0746-1), State)then Obj.Sub_007CA418(State, Time);
end else Obj.Sub_007CA418(State, Time);
end;
end;
end;

{ $0064ABC0 }
procedure GameObjectCancelDelayExecuteStateByHandle(gohandle:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007CA4C0;
end;

{ $0064ABE0 }
procedure GameObjectMyCancelDelayExecuteState();stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_007CA4C0;
end;

{ $0064AC00 }
procedure SetGameObjectValueByHandle(gohandle:Integer;const key:AnsiString;const value:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin if Obj.Sub_007C330C then begin Sub_00863FD0(Sub_007C32EC(Obj), key, value); end; end;
end;

{ $0064AC3C }
function GetGameObjectValueByHandle(gohandle:Integer;const key:AnsiString):AnsiString;stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohandle);
 Result := '';
 if Owner0=nil then goto Missing;
 Value1 := Owner0.Sub_007C330C;
 if not (Value1) then goto Missing;
 Result := TXStateMachine(Sub_007C32EC(Owner0)).Sub_00863FB4(key);
 Missing:
 ;
end;

{ $0064AC80 }
function GetGameObjectPlayableObjectByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007C7EAC else Result := False;
end;

{ $0064ACA4 }
procedure SetGameObjectPlayableObjectByHandle(gohandle:Integer;playableobject:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007C7ED8(playableobject);
end;

{ $0064ACC4 }
function GetGameObjectMyPlayableObject():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Sub_007C7EAC else Result := False;
end;

{ $0064ACE8 }
procedure SetGameObjectMyPlayableObject(playableobject:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_007C7ED8(playableobject);
end;

{ $0064AD10 }
procedure SetGameObjectMyOnStateObservationTargetReached(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXTrackPoint(ScriptCurGO.FField0495).F98:=state;
end;

{ $0064AD44 }
function GetGameObjectMyOnStateObservationTargetReached():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).F98;
end;

{ $0064AD78 }
procedure SetGameObjectOnStateObservationTargetReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F98:=state;
end;

{ $0064ADA8 }
function GetGameObjectOnStateObservationTargetReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F98;
end;

{ $0064ADD8 }
function GetGameObjectMyGroupName():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Sub_007C73A8 else Result := '';
end;

{ $0064AE0C }
function GetGameObjectGroupNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007C73A8 else Result := '';
end;

{ $0064AE40 }
procedure SetGameObjectPickedByHandle(Handle:Integer;
Picked:Boolean);
stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if Obj = nil then Exit;
  Obj.FPicked := Picked;
  if Picked then
  begin
    if Sub_00705944.F4C.FEditManager <> nil then
      Sub_00705944.F4C.FEditManager.FField0164.Sub_0075DFE4(Obj);
    if Sub_00705944.F4C.FGameManager <> nil then
      Sub_00705944.F4C.FGameManager.FPickedObjects.Sub_0075DFE4(Obj);
  end
  else
  begin
    if Sub_00705944.F4C.FEditManager <> nil then
      Sub_00705944.F4C.FEditManager.FField0164.Sub_0075E054(Obj);
    if Sub_00705944.F4C.FGameManager <> nil then
      Sub_00705944.F4C.FGameManager.FPickedObjects.Sub_0075E054(Obj);
  end;
end;

{ $0064AF0C }
procedure SetGameObjectMyPicked(Picked:Boolean);
stdcall;
begin
  if not Sub_00705944.Sub_00705D48 then Exit;
  ScriptCurGO.FPicked := Picked;
  if Picked then
  begin
    if Sub_00705944.F4C.FEditManager <> nil then
      Sub_00705944.F4C.FEditManager.FField0164.Sub_0075DFE4(ScriptCurGO);
    if Sub_00705944.F4C.FGameManager <> nil then
      Sub_00705944.F4C.FGameManager.FPickedObjects.Sub_0075E72C(ScriptCurGO);   { 0x75E72C: virtual Add }
  end
  else
  begin
    if Sub_00705944.F4C.FEditManager <> nil then
      Sub_00705944.F4C.FEditManager.FField0164.Sub_0075E054(ScriptCurGO);
    if Sub_00705944.F4C.FGameManager <> nil then
      Sub_00705944.F4C.FGameManager.FPickedObjects.Sub_0075E734(ScriptCurGO);   { 0x75E734: removes the object only, not its group }
  end;
end;

{ $0064B004 }
function GetGameObjectPickedByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Picked else Result := False;
end;

{ $0064B028 }
function GetGameObjectMyPicked():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Picked else Result := False;
end;

{ $0064B04C }
procedure GameObjectMyExecuteState(const state:AnsiString);stdcall;
label
  Missing;
var
  Text1: AnsiString;
  Value0: Boolean;
begin
 Text1 := state;
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 ScriptCurGO.Sub_007CA310(Text1);
 Missing:
 ;
end;

{ $0064B0AC }
function GetGameObjectMyDistanceTo(const toplayername:AnsiString;const tocustomname:AnsiString):Single;stdcall;
label
  Missing,Branch1,Branch2,Branch3,Branch4;
var
  Value0: Boolean;
  Value1: Pointer;
  Owner2: Pointer;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Branch3;
 Value1 := Sub_00705944.Sub_00705DBC;
 if (Value1=nil) then goto Missing;
 Owner2 := TXPlayers(Sub_00705944.Sub_00705DBC).Sub_0078F998(toplayername, tocustomname);
 goto Branch1;
 Missing:
 Owner2 := nil;
 Branch1:
 if Owner2=nil then goto Branch2;
 Result := ScriptCurGO.Sub_004CA604(Owner2);
 goto Branch4;
 Branch2:
 Result := 0;
 goto Branch4;
 Branch3:
 Result := 0;
 Branch4:
 ;
end;

{ $0064B118 }
function GetGameObjectDistanceToByHandle(gohandle:Integer;togohandle:Integer):Single;stdcall;
label
  Missing,Branch1,Branch2;
var
  Owner0: TXGameObject;
  Value1: TXGameObject;
begin
 Owner0 := ScriptGO(gohandle);
 if Owner0<>nil then begin
 Value1 := ScriptGO(togohandle);
 if (Value1=nil) then goto Missing;
 Result := Owner0.Sub_004CA604(Value1);
 goto Branch2;
 Missing:
 Result := 0.0;
 goto Branch2;
 end;
 Branch1:
 Result := 0.0;
 Branch2:
 ;
end;

{ $0064B168 }
procedure GameObjectPFXCreateByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
begin
 Owner0 := ScriptGO(gohandle);
 if Owner0=nil then goto Missing;
 Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, Owner0, managername, key);
 Missing:
 ;
end;

{ $0064B1A4 }
procedure GameObjectPFXInitialVelocityByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;initialvelocityx:Single;initialvelocityy:Single;initialvelocityz:Single);stdcall;
label
  Missing;
var
  Owner0: TObject;
  Value1: Boolean;
  Owner2: TOSWSourcePFXEffect;
begin
 Owner0 := ScriptGO(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TObject(Owner0) is TOSWSourcePFXEffect);
 if not (Value1) then goto Missing;
 Owner2 := TOSWSourcePFXEffect(Owner0);
 Owner2.InitialVelocity.SetX(0, initialvelocityx);
 Owner2.InitialVelocity.SetX(1, initialvelocityy);
 Owner2.InitialVelocity.SetX(2, initialvelocityz);
 Missing:
 ;
end;

{ $0064B224 }
procedure GameObjectPFXVelocityDispersionByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;velocitydispersion:Single);stdcall;
label
  Missing;
var
  Owner0: TObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TObject(Owner0) is TOSWSourcePFXEffect);
 if not (Value1) then goto Missing;
 TOSWSourcePFXEffect(Owner0).VelocityDispersion:=velocitydispersion;
 Missing:
 ;
end;

{ $0064B278 }
procedure GameObjectPFXInitialPositionByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;initialpositionx:Single;initialpositiony:Single;initialpositionz:Single);stdcall;
label
  Missing;
var
  Owner0: TObject;
  Value1: Boolean;
  Owner2: TOSWSourcePFXEffect;
begin
 Owner0 := ScriptGO(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TObject(Owner0) is TOSWSourcePFXEffect);
 if not (Value1) then goto Missing;
 Owner2 := TOSWSourcePFXEffect(Owner0);
 Owner2.InitialPosition.SetX(0, initialpositionx);
 Owner2.InitialPosition.SetX(1, initialpositiony);
 Owner2.InitialPosition.SetX(2, initialpositionz);
 Missing:
 ;
end;

{ $0064B2F8 }
procedure GameObjectPFXPositionDispersionByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;positiondispersion:Single);stdcall;
label
  Missing;
var
  Owner0: TObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TObject(Owner0) is TOSWSourcePFXEffect);
 if not (Value1) then goto Missing;
 TOSWSourcePFXEffect(Owner0).PositionDispersion:=positiondispersion;
 Missing:
 ;
end;

{ $0064B34C }
procedure GameObjectPFXPositionDispersionRangeByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;positiondispersionrangex:Single;positiondispersionrangey:Single;positiondispersionrangez:Single);stdcall;
label
  Missing;
var
  Owner0: TObject;
  Value1: Boolean;
  Owner2: TOSWSourcePFXEffect;
begin
 Owner0 := ScriptGO(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TObject(Owner0) is TOSWSourcePFXEffect);
 if not (Value1) then goto Missing;
 Owner2 := TOSWSourcePFXEffect(Owner0);
 Owner2.PositionDispersionRange.SetX(0, positiondispersionrangex);
 Owner2.PositionDispersionRange.SetX(1, positiondispersionrangey);
 Owner2.PositionDispersionRange.SetX(2, positiondispersionrangez);
 Missing:
 ;
end;

{ $0064B3CC }
procedure GameObjectPFXParticleIntervalByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;particleinterval:Single);stdcall;
label
  Missing;
var
  Owner0: TObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TObject(Owner0) is TOSWSourcePFXEffect);
 if not (Value1) then goto Missing;
 TOSWSourcePFXEffect(Owner0).SetParticleInterval(particleinterval);
 Missing:
 ;
end;

{ $0064B424 }
procedure GameObjectPFXVelocityModeByHandle(Handle:Integer;
const ManagerName,Key,Value:AnsiString);
stdcall;
var
  Obj: TXGameObject;
  Effect: TObject;
begin
Obj := ScriptGO(Handle);
if Obj<>nil then begin
Effect := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, Obj, ManagerName, Key);
if Effect is TOSWSourcePFXEffect then TOSWSourcePFXEffect(Effect).VelocityMode:=Sub_00888A9C(Value, TOSWSourcePFXVelocityMode(0));
end;
end;

{ $0064B480 }
procedure GameObjectPFXDispersionModeByHandle(Handle:Integer;
const ManagerName,Key,Value:AnsiString);
stdcall;
var
  Obj: TXGameObject;
  Effect: TObject;
begin
Obj := ScriptGO(Handle);
if Obj<>nil then begin
Effect := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, Obj, ManagerName, Key);
if Effect is TOSWSourcePFXEffect then TOSWSourcePFXEffect(Effect).DispersionMode:=Sub_00888AEC(Value, TOSWSourcePFXDispersionMode(0));
end;
end;

{ $0064B4DC }
procedure GameObjectPFXEnabledByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;enabled:Boolean);stdcall;
label
  Missing;
var
  Owner0: TObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TObject(Owner0) is TOSWSourcePFXEffect);
 if not (Value1) then goto Missing;
 TOSWSourcePFXEffect(Owner0).Enabled:=enabled;
 Missing:
 ;
end;

{ $0064B530 }
procedure GameObjectPFXClearByHandle(gohandle:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Sub_004C4B00(Obj.GetEffects);
end;

{ $0064B558 }
procedure GameObjectPFXDeleteByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
begin
 Owner0 := ScriptGO(gohandle);
 if Owner0=nil then goto Missing;
 Sub_00760B5C(Sub_00705944.F4C.Resource.PFXCollection, Owner0, managername, key);
 Missing:
 ;
end;

{ $0064B594 }
procedure MyGameObjectPFXCreate(const managername:AnsiString;const key:AnsiString);stdcall;
label
  Missing;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, ScriptCurGO, managername, key);
 Missing:
 ;
end;

{ $0064B5D4 }
procedure MyGameObjectPFXInitialVelocity(const managername:AnsiString;const key:AnsiString;initialvelocityx:Single;initialvelocityy:Single;initialvelocityz:Single);stdcall;
var
  Effect: TObject;
begin
  if not Sub_00705944.Sub_00705D48 then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, ScriptCurGO, managername, key);
  if not (Effect is TOSWSourcePFXEffect) then Exit;
  TOSWSourcePFXEffect(Effect).FInitialVelocity.Sub_00890D34(0, initialvelocityx);
  TOSWSourcePFXEffect(Effect).FInitialVelocity.Sub_00890D34(1, initialvelocityy);
  TOSWSourcePFXEffect(Effect).FInitialVelocity.Sub_00890D34(2, initialvelocityz);
end;

{ $0064B658 }
procedure MyGameObjectPFXVelocityDispersion(const managername:AnsiString;const key:AnsiString;velocitydispersion:Single);stdcall;
var
  Effect: TObject;
begin
  if not Sub_00705944.Sub_00705D48 then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, ScriptCurGO, managername, key);
  if Effect is TOSWSourcePFXEffect then
    TOSWSourcePFXEffect(Effect).FVelocityDispersion := velocitydispersion;
end;

{ $0064B6B4 }
procedure MyGameObjectPFXInitialPosition(const managername:AnsiString;const key:AnsiString;initialpositionx:Single;initialpositiony:Single;initialpositionz:Single);stdcall;
var
  Effect: TObject;
begin
  if not Sub_00705944.Sub_00705D48 then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, ScriptCurGO, managername, key);
  if not (Effect is TOSWSourcePFXEffect) then Exit;
  TOSWSourcePFXEffect(Effect).FInitialPosition.Sub_00890D34(0, initialpositionx);
  TOSWSourcePFXEffect(Effect).FInitialPosition.Sub_00890D34(1, initialpositiony);
  TOSWSourcePFXEffect(Effect).FInitialPosition.Sub_00890D34(2, initialpositionz);
end;

{ $0064B738 }
procedure MyGameObjectPFXPositionDispersion(const managername:AnsiString;const key:AnsiString;positiondispersion:Single);stdcall;
var
  Effect: TObject;
begin
  if not Sub_00705944.Sub_00705D48 then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, ScriptCurGO, managername, key);
  if Effect is TOSWSourcePFXEffect then
    TOSWSourcePFXEffect(Effect).FPositionDispersion := positiondispersion;
end;

{ $0064B794 }
procedure MyGameObjectPFXPositionDispersionRange(const managername:AnsiString;const key:AnsiString;positiondispersionrangex:Single;positiondispersionrangey:Single;positiondispersionrangez:Single);stdcall;
var
  Effect: TObject;
begin
  if not Sub_00705944.Sub_00705D48 then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, ScriptCurGO, managername, key);
  if not (Effect is TOSWSourcePFXEffect) then Exit;
  TOSWSourcePFXEffect(Effect).FPositionDispersionRange.Sub_00890D34(0, positiondispersionrangex);
  TOSWSourcePFXEffect(Effect).FPositionDispersionRange.Sub_00890D34(1, positiondispersionrangey);
  TOSWSourcePFXEffect(Effect).FPositionDispersionRange.Sub_00890D34(2, positiondispersionrangez);
end;

{ $0064B818 }
procedure MyGameObjectPFXParticleInterval(const managername:AnsiString;const key:AnsiString;particleinterval:Single);stdcall;
label
  Missing;
var
  Value0: Boolean;
  Owner1: Pointer;
  Value2: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 Owner1 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, ScriptCurGO, managername, key);
 Value2 := (TObject(Owner1) is TOSWSourcePFXEffect);
 if not (Value2) then goto Missing;
 TOSWSourcePFXEffect(Owner1).SetParticleInterval(particleinterval);
 Missing:
 ;
end;

{ $0064B878 }
procedure MyGameObjectPFXVelocityMode(const ManagerName,Key,Value:AnsiString);
stdcall;
var
  Effect: TObject;
begin
if Sub_00705944.Sub_00705D48 then begin
Effect := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, ScriptCurGO, ManagerName, Key);
if Effect is TOSWSourcePFXEffect then TOSWSourcePFXEffect(Effect).VelocityMode:=Sub_00888A9C(Value, TOSWSourcePFXVelocityMode(0));
end;
end;

{ $0064B8D8 }
procedure MyGameObjectPFXDispersionMode(const ManagerName,Key,Value:AnsiString);
stdcall;
var
  Effect: TObject;
begin
if Sub_00705944.Sub_00705D48 then begin
Effect := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, ScriptCurGO, ManagerName, Key);
if Effect is TOSWSourcePFXEffect then TOSWSourcePFXEffect(Effect).DispersionMode:=Sub_00888AEC(Value, TOSWSourcePFXDispersionMode(0));
end;
end;

{ $0064B938 }
procedure MyGameObjectPFXEnabled(const managername:AnsiString;const key:AnsiString;enabled:Boolean);stdcall;
var
  Effect: TObject;
begin
  if not Sub_00705944.Sub_00705D48 then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, ScriptCurGO, managername, key);
  if Effect is TOSWSourcePFXEffect then
    TOSWSourcePFXEffect(Effect).FEnabled := enabled;
end;

{ $0064B994 }
procedure MyGameObjectPFXClear();stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_004C4B00(ScriptCurGO.GetEffects);
end;

{ $0064B9B8 }
procedure MyGameObjectPFXDelete(const managername:AnsiString;const key:AnsiString);stdcall;
label
  Missing;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 Sub_00760B5C(Sub_00705944.F4C.Resource.PFXCollection, ScriptCurGO, managername, key);
 Missing:
 ;
end;

{ $0064B9F8 }
function GetGameObjectMyGrHandle():Integer;stdcall;
label
  Missing;
var
  Value0: Boolean;
begin
 Result := 0;
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 if (ScriptCurGO.Group=nil) then goto Missing;
 Result := TXGroup(ScriptCurGO.Group).Sub_007B03C0;
 Missing:
 ;
end;

{ $0064BA38 }
function GetGameObjectMyFBAnimationCycleName():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.AnimationController.Sub_0086F66C else Result := '';
end;

{ $0064BA74 }
function GetGameObjectFBAnimationCycleNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.AnimationController.Sub_0086F66C else Result := '';
end;

{ $0064BAAC }
procedure SetGameObjectMyLODActorName(const lodactorname:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_007C74E8(lodactorname);
end;

{ $0064BAD4 }
procedure SetGameObjectLODActorNameByHandle(gohandle:Integer;const lodactorname:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007C74E8(lodactorname);
end;

{ $0064BAF4 }
function Sub_0064BAF4(const A, B: AnsiString): Boolean; stdcall;
begin
  Result := Pos(LowerCase(B),  LowerCase(A)) > 0;
end;

{ $0064BB60 }
{ nested routine of 0x64BC24: renames the actor of a game object and of its children (recursively, only below a
  match); FromStr/ToStr are the parameters of the outer routine }
procedure Sub_0064BB60(Obj: TXGameObject; const FromStr, ToStr: AnsiString);
var
  I: Integer;
begin
  if Obj = nil then Exit;
  if not Sub_0064BAF4(Obj.Sub_007C74C8, FromStr) then Exit;
  Obj.Sub_007C74E8(StringReplace(Obj.Sub_007C74C8, FromStr, ToStr, [rfReplaceAll, rfIgnoreCase]));
  for I := Obj.Sub_007CCC18 - 1 downto 0 do
    Sub_0064BB60(Obj.Sub_007CCE00(I), FromStr, ToStr);
end;

{ $0064BC24 }
{ ReloadGameObjectLodActorByHandle }
procedure Sub_0064BC24(Handle: Integer; const FromStr, ToStr: AnsiString); stdcall;
begin
  Sub_0064BB60(ScriptGO(Handle), FromStr, ToStr);
end;

{ $0064BC40 }
function GetGameObjectMyCountChild():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Sub_007CCC18 else Result := 0;
end;

{ $0064BC64 }
function GetGameObjectAllChildByCustomNameToArrayByHandle(Handle:Integer;
const Name:AnsiString):Integer;
stdcall;
var
  Obj: TXGameObject;
  Child: TOSWBaseSceneObject;
  I, N: Integer;
begin
  Sub_00705944.F54.Clear;
  Obj := ScriptGO(Handle);
  if Obj <> nil then
  begin
    N := Obj.Sub_004C9D90;
    for I := 0 to N - 1 do
    begin
      Child := Obj.Sub_004C9D70(I);
      if Child is TXGameObject then
        if SameText(TXGameObject(Child).Sub_007C7D48, Name) then
          Sub_00705944.F54.Sub_0089E558(Child);
    end;
  end;
  Result := Sub_00705944.F54.FCount;
end;

{ $0064BD34 }
function GetGameObjectCountChildByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CCC18 else Result := 0;
end;

{ $0064BD58 }
function GetGameObjectGOHandleChildByHandle(Handle,Index:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
Result := 0;
if Obj<>nil then Result := Integer(PtrInt(Obj.Sub_007CCE00(Index)));
end;

{ $0064BD80 }
function GetGameObjectGOHandleChildByBaseName(Handle:Integer;
const Race,Base:AnsiString):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
Result := 0;
if Obj<>nil then Result := Integer(PtrInt(Obj.Sub_007CCC28(Race, Base, True)));
end;

{ $0064BDB0 }
function GetGameObjectGOHandleChildByCustomName(Handle:Integer;
const Name:AnsiString):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
Result := 0;
if Obj<>nil then Result := Integer(PtrInt(Obj.Sub_007CCD38(Name, True)));
end;

{ $0064BDDC }
function GetGameObjectMyLODActorName():AnsiString;stdcall;
label
  Missing;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 Result := ScriptCurGO.Sub_007C74C8;
 Missing:
 ;
end;

{ $0064BE04 }
function GetGameObjectLODActorNameByHandle(gohandle:Integer):AnsiString;stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
begin
 Owner0 := ScriptGO(gohandle);
 if Owner0=nil then goto Missing;
 Result := Owner0.Sub_007C74C8;
 Missing:
 ;
end;

{ $0064BE2C }
function GetGameObjectMyTrackPointCount():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).Sub_007D1E20 else Result := 0;
end;

{ $0064BE54 }
function GetGameObjectTrackPointCountByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).Sub_007D1E20 else Result := 0;
end;

{ $0064BE7C }
function GetGameObjectTrackPointCurrentPointDirectionXByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin VectorValue := TXTrackPoint(Obj.FField0495).Sub_007D4D78;Result := VectorValue[0]; end else Result := 1.0;
end;

{ $0064BEC0 }
function GetGameObjectTrackPointCurrentPointDirectionYByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin VectorValue := TXTrackPoint(Obj.FField0495).Sub_007D4D78;Result := VectorValue[1]; end else Result := 0.0;
end;

{ $0064BF00 }
function GetGameObjectTrackPointCurrentPointDirectionZByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin VectorValue := TXTrackPoint(Obj.FField0495).Sub_007D4D78;Result := VectorValue[2]; end else Result := 0.0;
end;

{ $0064BF40 }
function GetGameObjectTrackPointIndexDirectionXByHandle(Handle,Index:Integer):Single;
stdcall;
var
  Obj: TXGameObject;
  V: TAffineVector;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin V := TXTrackPoint(Obj.FField0495).Sub_007D4C44(Index);
Result := V[0];
end else Result := 1;
end;

{ $0064BF84 }
function GetGameObjectTrackPointIndexDirectionYByHandle(Handle,Index:Integer):Single;
stdcall;
var
  Obj: TXGameObject;
  V: TAffineVector;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin V := TXTrackPoint(Obj.FField0495).Sub_007D4C44(Index);
Result := V[1];
end else Result := 0;
end;

{ $0064BFC8 }
function GetGameObjectTrackPointIndexDirectionZByHandle(Handle,Index:Integer):Single;
stdcall;
var
  Obj: TXGameObject;
  V: TAffineVector;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin V := TXTrackPoint(Obj.FField0495).Sub_007D4C44(Index);
Result := V[2];
end else Result := 0;
end;

{ $0064C00C }
function GetGameObjectMyLODActorNameExists(const Input:AnsiString):Boolean;
stdcall;
begin Result := False;
if Sub_00705944.Sub_00705D48 then if Pos(LowerCase(Input), LowerCase(ScriptCurGO.Sub_007C74C8))>0 then Result := True;
end;

{ $0064C09C }
function GetGameObjectLODActorNameExistsByHandle(Handle:Integer;
const Input:AnsiString):Boolean;
stdcall;
var
  Obj: TXGameObject;
begin Result := False;
Obj := ScriptGO(Handle);
if Obj<>nil then if Pos(LowerCase(Input), LowerCase(Obj.Sub_007C74C8))>0 then Result := True;
end;

{ $0064C12C }
function GetGameObjectRelativePositionByHandle(gohandle:Integer;gohandlesecond:Integer):AnsiString;stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Owner1: TXGameObject;
begin
 Owner0 := ScriptGO(gohandle);
 Owner1 := ScriptGO(gohandlesecond);
 if Owner0=nil then goto Missing;
 if Owner1=nil then goto Missing;
 Result := Sub_00847164(Owner0.Sub_007CC638(Owner1));
 Missing:
 ;
end;

{ $0064C170 }
function GetGameObjectMyRelativePositionByHandle(gohandle:Integer):AnsiString;stdcall;
label
  Missing;
var
  Value0: Boolean;
  Owner1: TXGameObject;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 Owner1 := ScriptGO(gohandle);
 if Owner1=nil then goto Missing;
 Result := Sub_00847164(ScriptCurGO.Sub_007CC638(Owner1));
 Missing:
 ;
end;

{ $0064C1B4 }
function GetGameObjectRelativeAngleByHandle(gohandle:Integer;gohandlesecond:Integer):Single;stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Value1: TXGameObject;
begin
 Owner0 := ScriptGO(gohandle);
 Value1 := ScriptGO(gohandlesecond);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 Result := Owner0.Sub_007CC6B8(Value1);
 Missing:
 ;
end;

{ $0064C1F4 }
function GetGameObjectMyRelativeAngleByHandle(gohandle:Integer):Single;stdcall;
var
  Target0: TXGameObject;
begin

 if Sub_00705944.Sub_00705D48 then begin Target0 := ScriptGO(gohandle);if Target0<>nil then begin Result := ScriptCurGO.Sub_007CC6B8(Target0); end; end;
end;

{ $0064C238 }
procedure SetGameObjectIntValueByHandle(gohandle:Integer;const key:AnsiString;value:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin if Obj.Sub_007C330C then begin TXStateMachine(Sub_007C32EC(Obj)).Sub_008640F4(key, value); end; end;
end;

{ $0064C274 }
function GetGameObjectIntValueByHandle(gohandle:Integer;const key:AnsiString):Integer;stdcall;
label
  Missing;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if not (Obj<>nil) then goto Missing;
 if not (Obj.Sub_007C330C) then goto Missing;
 Result := TXStateMachine(Sub_007C32EC(Obj)).Sub_0086409C(key);
 Exit;
Missing: Result := 0;
end;

{ $0064C2B0 }
procedure SetGameObjectFloatValueByHandle(gohandle:Integer;const key:AnsiString;value:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin if Obj.Sub_007C330C then begin TXStateMachine(Sub_007C32EC(Obj)).Sub_00864040(key, value); end; end;
end;

{ $0064C2EC }
function GetGameObjectFloatValueByHandle(gohandle:Integer;const key:AnsiString):Single;stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohandle);
 Result := 0;
 if Owner0=nil then goto Missing;
 Value1 := Owner0.Sub_007C330C;
 if not (Value1) then goto Missing;
 Result := Sub_00863FDC(Sub_007C32EC(Owner0), key);
 Missing:
 ;
end;

{ $0064C330 }
function GetGameObjectGrHandleByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXGroup(Obj.Group).Sub_007B03C0 else Result := 0;
end;

{ $0064C358 }
procedure SetGameObjectMyArrowSpeedFactor(speedfactor:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXTrackPoint(ScriptCurGO.FField0495).FCC:=speedfactor;
end;

{ $0064C388 }
procedure SetGameObjectArrowSpeedFactorByHandle(gohandle:Integer;speedfactor:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).FCC:=speedfactor;
end;

{ $0064C3B0 }
function GetGameObjectRelativeQuarterIntByHandleToPoint(Handle:Integer;
X,Y,Z,Fov:Single):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then Result := Obj.Sub_007CC928(X, Y, Z, Fov)and $7F else Result := 0;
end;

{ $0064C3E8 }
function GetGameObjectQuarterDistanceByHandleToPoint(Handle:Integer;
X,Y,Z:Single):Single;
stdcall;
var
  Obj: TXGameObject;
  Point: TVector;
  Plane: TVector;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin
Point := Obj.Sub_004CA428;
Plane := Sub_004A5758(Point, Obj.Sub_004CA410);
Point[0]:=X;
Point[1]:=Y;
Point[2]:=Z;
Point[3]:=0;
Result := Sub_004A5810(Plane, Point);
end else Result := 0;
end;

{ $0064C45C }
function GetGameObjectMyRelativeQuarterByHandle(targetgohandle:Integer):AnsiString;stdcall;
label
  Missing,Branch1,Branch2;
var
  Value0: Boolean;
  Owner1: TXGameObject;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 Owner1 := ScriptGO(targetgohandle);
 goto Branch1;
 Missing:
 Owner1 := nil;
 Branch1:
 if Owner1=nil then goto Branch2;
 Result := Sub_00847184(ScriptCurGO.Sub_007CC714(Owner1));
 Branch2:
 ;
end;

{ $0064C4A4 }
function GetGameObjectMyRelativeQuarterIntByHandle(Handle:Integer):Integer;
stdcall;
var
  Target: TXGameObject;
begin if Sub_00705944.Sub_00705D48 then Target := ScriptGO(Handle)else Target := nil;
if Target<>nil then Result := ScriptCurGO.Sub_007CC714(Target)and $7F;
end;

{ $0064C4EC }
function GetGameObjectRelativeQuarterByHandle(gohandle:Integer;targetgohandle:Integer):AnsiString;stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Owner1: TXGameObject;
begin
 Owner0 := ScriptGO(gohandle);
 Owner1 := ScriptGO(targetgohandle);
 if Owner0=nil then goto Missing;
 if Owner1=nil then goto Missing;
 Result := Sub_00847184(Owner0.Sub_007CC714(Owner1));
 Missing:
 ;
end;

{ $0064C530 }
function GetGameObjectRelativeQuarterIntByHandle(Handle,TargetHandle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
  Target: TXGameObject;
begin Obj := ScriptGO(Handle);
Target := ScriptGO(TargetHandle);
if(Obj<>nil)and(Target<>nil)then Result := Obj.Sub_007CC714(Target)and $7F;
end;

{ $0064C574 }
function GetGameObjectMyEnemyUnit(Handle:Integer):Boolean;
stdcall;
var
  Target: TXGameObject;
begin Target := ScriptGO(Handle);
Result := False;
if Sub_00705944.Sub_00705D48 and(Target<>nil)then Result := TXPlayer(ScriptCurGO.OwnerPlayer).Sub_0078EBD8(TXPlayer(Target.OwnerPlayer));
end;

{ $0064C5C4 }
function GetGameObjectMyOnStateFBEndCyclesReached():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.AnimationController.OnStateFBEndCyclesReached else Result := '';
end;

{ $0064C604 }
procedure SetGameObjectMyOnStateFBEndCyclesReached(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.AnimationController.Sub_0086F448(state);
end;

{ $0064C634 }
procedure SetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.AnimationController.Sub_0086F448(state);
end;

{ $0064C65C }
function GetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.AnimationController.OnStateFBEndCyclesReached else Result := '';
end;

{ $0064C698 }
function GetGameObjectMySqrDistanceTo(const toplayername:AnsiString;const tocustomname:AnsiString):Single;stdcall;
label
  Missing,Branch1,Branch2,Branch3,Branch4;
var
  Value0: Boolean;
  Value1: Pointer;
  Owner2: Pointer;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Branch3;
 Value1 := Sub_00705944.Sub_00705DBC;
 if (Value1=nil) then goto Missing;
 Owner2 := TXPlayers(Sub_00705944.Sub_00705DBC).Sub_0078F998(toplayername, tocustomname);
 goto Branch1;
 Missing:
 Owner2 := nil;
 Branch1:
 if Owner2=nil then goto Branch2;
 Result := ScriptCurGO.Sub_004CA5AC(Owner2);
 goto Branch4;
 Branch2:
 Result := 0;
 goto Branch4;
 Branch3:
 Result := 0;
 Branch4:
 ;
end;

{ $0064C704 }
function GetGameObjectSqrDistanceToByHandle(gohandle:Integer;togohandle:Integer):Single;stdcall;
label
  Missing,Branch1,Branch2;
var
  Owner0: TXGameObject;
  Value1: TXGameObject;
begin
 Owner0 := ScriptGO(gohandle);
 if Owner0<>nil then begin
 Value1 := ScriptGO(togohandle);
 if (Value1=nil) then goto Missing;
 Result := Owner0.Sub_004CA5AC(Value1);
 goto Branch2;
 Missing:
 Result := 0.0;
 goto Branch2;
 end;
 Branch1:
 Result := 0.0;
 Branch2:
 ;
end;

{ $0064C754 }
function GetGameObjectMySqrDistanceToByHandle(togohandle:Integer):Single;stdcall;
label
  Missing,Branch1,Branch2;
var
  Value0: Boolean;
  Owner1: TXGameObject;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Branch1;
 Owner1 := ScriptGO(togohandle);
 if Owner1=nil then goto Missing;
 Result := ScriptCurGO.Sub_004CA5AC(Owner1);
 goto Branch2;
 Missing:
 Result := 0;
 goto Branch2;
 Branch1:
 Result := 0;
 Branch2:
 ;
end;

{ $0064C7A8 }
function GetGameObjectTransformedVirtualDirectionXByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin VectorValue := Obj.Sub_007CC45C;Result := VectorValue[0]; end else Result := 0.0;
end;

{ $0064C7E4 }
function GetGameObjectTransformedVirtualDirectionYByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin VectorValue := Obj.Sub_007CC45C;Result := VectorValue[1]; end else Result := 0.0;
end;

{ $0064C820 }
function GetGameObjectTransformedVirtualDirectionZByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin VectorValue := Obj.Sub_007CC45C;Result := VectorValue[2]; end else Result := 0.0;
end;

{ $0064C85C }
function GetGameObjectTransformedVirtualUpXByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin VectorValue := Obj.Sub_007CC340;Result := VectorValue[0]; end else Result := 0.0;
end;

{ $0064C898 }
function GetGameObjectTransformedVirtualUpYByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin VectorValue := Obj.Sub_007CC340;Result := VectorValue[1]; end else Result := 0.0;
end;

{ $0064C8D4 }
function GetGameObjectTransformedVirtualUpZByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin VectorValue := Obj.Sub_007CC340;Result := VectorValue[2]; end else Result := 0.0;
end;

{ $0064C910 }
function GetGameObjectMyRelativeQuarterExtByHandle(targetgohandle:Integer;fov:Single):AnsiString;stdcall;
label
  Missing,Branch1,Branch2;
var
  Value0: Boolean;
  Owner1: TXGameObject;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 Owner1 := ScriptGO(targetgohandle);
 goto Branch1;
 Missing:
 Owner1 := nil;
 Branch1:
 if Owner1=nil then goto Branch2;
 Result := Sub_00847184(ScriptCurGO.Sub_007CC808(Owner1, fov));
 Branch2:
 ;
end;

{ $0064C95C }
function GetGameObjectMyRelativeQuarterIntExtByHandle(Handle:Integer;
Fov:Single):Integer;
stdcall;
var
  Target: TXGameObject;
begin if Sub_00705944.Sub_00705D48 then Target := ScriptGO(Handle)else Target := nil;
if Target<>nil then Result := ScriptCurGO.Sub_007CC808(Target, Fov)and $7F;
end;

{ $0064C9A8 }
function GetGameObjectRelativeQuarterExtByHandle(gohandle:Integer;targetgohandle:Integer;fov:Single):AnsiString;stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Owner1: TXGameObject;
begin
 Owner0 := ScriptGO(gohandle);
 Owner1 := ScriptGO(targetgohandle);
 if Owner0=nil then goto Missing;
 if Owner1=nil then goto Missing;
 Result := Sub_00847184(Owner0.Sub_007CC808(Owner1, fov));
 Missing:
 ;
end;

{ $0064C9F0 }
function GetGameObjectRelativeQuarterIntExtByHandle(Handle,TargetHandle:Integer;
Fov:Single):Integer;
stdcall;
var
  Obj: TXGameObject;
  Target: TXGameObject;
begin Obj := ScriptGO(Handle);
Target := ScriptGO(TargetHandle);
if(Obj<>nil)and(Target<>nil)then Result := Obj.Sub_007CC808(Target, Fov)and $7F;
end;

{ $0064CA38 }
function GetGameObjectMyCountCollidedObjects():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_007CE3C0(ScriptCurGO) else Result := 0;
end;

{ $0064CA5C }
function GetGameObjectCountCollidedObjectsByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Sub_007CE3C0(Obj) else Result := 0;
end;

{ $0064CA80 }
function GetGameObjectMyCollidedGOHandle(index:Integer):Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Integer(PtrInt(ScriptCurGO.Sub_007CE3CC(index))) else Result := 0;
end;

{ $0064CAAC }
function GetGameObjectCollidedGOHandleByHandle(Handle,Index:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then Result := Integer(PtrInt(Obj.Sub_007CE3CC(Index)))else Result := 0;
end;

{ $0064CAD8 }
function GetGameObjectSTOHandleByHandle(Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin if Obj.StateTargetObject is TXGameObject then Result := Integer(PtrInt(Obj.StateTargetObject))else Result := 0;
end else Result := 0;
end;

{ $0064CB18 }
procedure SetGameObjectSTOHandleByHandle(gohandle:Integer;stohandle:Integer);stdcall;
label
  Missing,Branch1;
var
  Owner0: TXGameObject;
  Value1: Integer;
  Value2: TXGameObject;
begin
 Owner0 := ScriptGO(gohandle);
 if Owner0<>nil then begin
 Value1 := stohandle;
 Value2 := ScriptGO(Value1);
 if (Value2=nil) then goto Missing;
 Owner0.Sub_007CA548(TObject(PtrInt(Value1)));
 goto Branch1;
 Missing:
 Owner0.Sub_007CA548(nil);
 end;
 Branch1:
 ;
end;

{ $0064CB60 }
function GetGameObjectSTOTypeByHandle(Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin if Obj.StateTargetObject is TXGroup then Result := 1 else if Obj.StateTargetObject is TXGameObject then Result := 2 else Result := 0;
end else Result := 0;
end;

{ $0064CBBC }
function GetGameObjectSTArrowAngleByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CA648 else Result := 0.0;
end;

{ $0064CBEC }
procedure SetGameObjectSTArrowAngleByHandle(gohandle:Integer;angle:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007CA66C(angle);
end;

{ $0064CC0C }
function GetGameObjectSTArrowAngleLastByteByHandle(gohandle:Integer):Byte;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CA6C4 else Result := 0;
end;

{ $0064CC30 }
procedure SetGameObjectSTArrowAngleLastByteByHandle(gohandle:Integer;b:Byte);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007CA6D0(b);
end;

{ $0064CC50 }
function GetGameObjectMyOnStateCollectingPointReached():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).F74 else Result := '';
end;

{ $0064CC90 }
procedure SetGameObjectMyOnStateCollectingPointReached(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXTrackPoint(ScriptCurGO.FField0495).Sub_007D208C(state);
end;

{ $0064CCC0 }
function GetGameObjectOnStateCollectingPointReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F74 else Result := '';
end;

{ $0064CCFC }
procedure SetGameObjectOnStateCollectingPointReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).Sub_007D208C(state);
end;

{ $0064CD24 }
function GetGameObjectFromGroupDirectionXByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin VectorValue := ScriptCurGO.Sub_007CC15C;Result := VectorValue[0]; end;
end;

{ $0064CD5C }
function GetGameObjectFromGroupDirectionYByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin VectorValue := ScriptCurGO.Sub_007CC15C;Result := VectorValue[1]; end;
end;

{ $0064CD94 }
function GetGameObjectFromGroupDirectionZByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin VectorValue := ScriptCurGO.Sub_007CC15C;Result := VectorValue[2]; end;
end;

{ $0064CDCC }
function GetGameObjectMyFromGroupDirectionX:Single;
stdcall;
var
  V: TAffineVector;
begin if Sub_00705944.Sub_00705D48 then begin V := ScriptCurGO.Sub_007CC15C;
Result := V[0];
end;
end;

{ $0064CE00 }
function GetGameObjectMyFromGroupDirectionY:Single;
stdcall;
var
  V: TAffineVector;
begin if Sub_00705944.Sub_00705D48 then begin V := ScriptCurGO.Sub_007CC15C;
Result := V[1];
end;
end;

{ $0064CE34 }
function GetGameObjectMyFromGroupDirectionZ:Single;
stdcall;
var
  V: TAffineVector;
begin if Sub_00705944.Sub_00705D48 then begin V := ScriptCurGO.Sub_007CC15C;
Result := V[2];
end;
end;

{ $0064CE68 }
function GetGameObjectBoolValueByHandle(gohandle:Integer;const key:AnsiString):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXStateMachine(Sub_007C32EC(Obj)).Sub_0086414C(key) else Result := False;
end;

{ $0064CE98 }
procedure SetGameObjectBoolValueByHandle(gohandle:Integer;const key:AnsiString;value:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXStateMachine(Sub_007C32EC(Obj)).Sub_008641D8(key, value);
end;

{ $0064CEC8 }
procedure SetGameObjectValueIndByHandle(gohandle:Integer;index:Integer;const value:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Sub_0086422C(Sub_007C32EC(Obj), index, value);
end;

{ $0064CEF8 }
function GetGameObjectValueIndByHandle(gohandle:Integer;index:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXStateMachine(Sub_007C32EC(Obj)).Sub_00864210(index) else Result := '';
end;

{ $0064CF34 }
function GetGameObjectIntValueIndByHandle(gohandle:Integer;index:Integer):Integer;stdcall;
label
  Missing;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if not (Obj<>nil) then goto Missing;
 if not (Obj.Sub_007C330C) then goto Missing;
 Result := TXStateMachine(Sub_007C32EC(Obj)).Sub_008642F8(index);
 Exit;
Missing: Result := 0;
end;

{ $0064CF70 }
procedure SetGameObjectIntValueIndByHandle(gohandle:Integer;index:Integer;value:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin if Obj.Sub_007C330C then begin TXStateMachine(Sub_007C32EC(Obj)).Sub_00864350(index, value); end; end;
end;

{ $0064CFAC }
function GetGameObjectFloatValueIndByHandle(gohandle:Integer;index:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Sub_00864238(Sub_007C32EC(Obj), index) else Result := 0.0;
end;

{ $0064CFE8 }
procedure SetGameObjectFloatValueIndByHandle(gohandle:Integer;index:Integer;value:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXStateMachine(Sub_007C32EC(Obj)).Sub_0086429C(index, value);
end;

{ $0064D018 }
function GetGameObjectBoolValueIndByHandle(gohandle:Integer;index:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXStateMachine(Sub_007C32EC(Obj)).Sub_008643A8(index) else Result := False;
end;

{ $0064D048 }
procedure SetGameObjectBoolValueIndByHandle(gohandle:Integer;index:Integer;value:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXStateMachine(Sub_007C32EC(Obj)).Sub_0086444C(index, value);
end;

{ $0064D078 }
function GetGameObjectKeyNameIndByHandle(gohandle:Integer;index:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXStateMachine(Sub_007C32EC(Obj)).Sub_00864484(index) else Result := '';
end;

{ $0064D0B4 }
procedure SetGameObjectKeyNameIndByHandle(gohandle:Integer;index:Integer;const name:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Sub_008644A0(Sub_007C32EC(Obj), index, name);
end;

{ $0064D0E4 }
function GetGameObjectMyBoolValue(const key:AnsiString):Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXStateMachine(Sub_007C32EC(ScriptCurGO)).Sub_0086414C(key) else Result := False;
end;

{ $0064D114 }
procedure SetGameObjectMyBoolValue(const key:AnsiString;value:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXStateMachine(Sub_007C32EC(ScriptCurGO)).Sub_008641D8(key, value);
end;

{ $0064D144 }
procedure SetGameObjectMyValueInd(index:Integer;const value:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_0086422C(Sub_007C32EC(ScriptCurGO), index, value);
end;

{ $0064D174 }
function GetGameObjectMyValueInd(index:Integer):AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXStateMachine(Sub_007C32EC(ScriptCurGO)).Sub_00864210(index) else Result := '';
end;

{ $0064D1B0 }
function GetGameObjectMyIntValueInd(index:Integer):Integer;stdcall;
label
  Missing;
begin

 if not (Sub_00705944.Sub_00705D48) then goto Missing;
 if not (ScriptCurGO.Sub_007C330C) then goto Missing;
 Result := TXStateMachine(Sub_007C32EC(ScriptCurGO)).Sub_008642F8(index);
 Exit;
Missing: Result := 0;
end;

{ $0064D1F4 }
procedure SetGameObjectMyIntValueInd(index:Integer;value:Integer);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then begin if ScriptCurGO.Sub_007C330C then begin TXStateMachine(Sub_007C32EC(ScriptCurGO)).Sub_00864350(index, value); end; end;
end;

{ $0064D238 }
function GetGameObjectMyFloatValueInd(index:Integer):Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00864238(Sub_007C32EC(ScriptCurGO), index) else Result := 0.0;
end;

{ $0064D274 }
procedure SetGameObjectMyFloatValueInd(index:Integer;value:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXStateMachine(Sub_007C32EC(ScriptCurGO)).Sub_0086429C(index, value);
end;

{ $0064D2A4 }
function GetGameObjectMyBoolValueInd(index:Integer):Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXStateMachine(Sub_007C32EC(ScriptCurGO)).Sub_008643A8(index) else Result := False;
end;

{ $0064D2D4 }
procedure SetGameObjectMyBoolValueInd(index:Integer;value:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXStateMachine(Sub_007C32EC(ScriptCurGO)).Sub_0086444C(index, value);
end;

{ $0064D304 }
function GetGameObjectMyKeyNameInd(index:Integer):AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXStateMachine(Sub_007C32EC(ScriptCurGO)).Sub_00864484(index) else Result := '';
end;

{ $0064D340 }
procedure SetGameObjectMyKeyNameInd(index:Integer;const name:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_008644A0(Sub_007C32EC(ScriptCurGO), index, name);
end;

{ $0064D370 }
function GetGameObjectMyCollidedStateName():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_007CE430(ScriptCurGO) else Result := '';
end;

{ $0064D3A4 }
procedure SetGameObjectMyCollidedStateName(const statename:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_007CE44C(statename);
end;

{ $0064D3CC }
function GetGameObjectCollidedStateNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Sub_007CE430(Obj) else Result := '';
end;

{ $0064D400 }
procedure SetGameObjectCollidedStateNameByHandle(gohandle:Integer;const statename:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007CE44C(statename);
end;

{ $0064D420 }
function GetGameObjectMyUncollidedStateName():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_007CE4B0(ScriptCurGO) else Result := '';
end;

{ $0064D454 }
procedure SetGameObjectMyUncollidedStateName(const statename:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_007CE4CC(statename);
end;

{ $0064D47C }
function GetGameObjectUncollidedStateNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Sub_007CE4B0(Obj) else Result := '';
end;

{ $0064D4B0 }
procedure SetGameObjectUncollidedStateNameByHandle(gohandle:Integer;const statename:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007CE4CC(statename);
end;

{ $0064D4D0 }
function GetGameObjectMyCollisionExecAsFunc():Boolean;stdcall;
label
  Missing,Branch1;
var
  Value0: Boolean;
  Value1: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 Value1 := Sub_007CE4FC(ScriptCurGO);
 if (Value1) then goto Branch1;
 Missing:
 Result := False;
 Exit;
 Branch1:
 Result := Boolean(Byte(1));
 ;
end;

{ $0064D4F8 }
procedure SetGameObjectMyCollisionExecAsFunc(val:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_007CE50C(ScriptCurGO, val);
end;

{ $0064D520 }
function GetGameObjectCollisionExecAsFuncByHandle(Handle:Integer):Boolean;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if(Obj=nil)or not Sub_007CE4FC(Obj) then Result := False else Result := True;
end;

{ $0064D550 }
procedure SetGameObjectCollisionExecAsFuncByHandle(hnd:Integer;val:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(hnd);
 if Obj<>nil then Sub_007CE50C(Obj, val);
end;

{ $0064D570 }
function GetGameObjectVarsCountByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Sub_008644AC(Sub_007C32EC(Obj)) else Result := 0;
end;

{ $0064D59C }
function GetGameObjectMyVarsCount():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_008644AC(Sub_007C32EC(ScriptCurGO)) else Result := 0;
end;

{ $0064D5C4 }
procedure SetGameObjectVarsCountByHandle(gohandle:Integer;count:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXStateMachine(Sub_007C32EC(Obj)).Sub_008644B8(count);
end;

{ $0064D5F0 }
procedure SetGameObjectMyVarsCount(count:Integer);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXStateMachine(Sub_007C32EC(ScriptCurGO)).Sub_008644B8(count);
end;

{ $0064D61C }
function GetGameObjectPlayerHandleByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Integer(PtrInt(Obj.OwnerPlayer)) else Result := 0;
end;

{ $0064D640 }
function GetGameObjectMyStateCollisionObject():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Integer(PtrInt(ScriptCurGO.Field0408)) else Result := 0;
end;

{ $0064D664 }
function GetGameObjectStateCollisionObjectByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Integer(PtrInt(Obj.Field0408)) else Result := 0;
end;

{ $0064D688 }
procedure SetGameObjectStateCollisionObjectByHandle(gohandle:Integer;goscohandle:Integer);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Value1: TXGameObject;
begin
 Owner0 := ScriptGO(gohandle);
 Value1 := ScriptGO(goscohandle);
 if Owner0=nil then goto Missing;
 Owner0.Field0408:=Value1;
 Missing:
 ;
end;

{ $0064D6B8 }
function GetGameObjectMyCollisionRadius():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Sub_007CDACC else Result := 0.0;
end;

{ $0064D6E8 }
function GetGameObjectCollisionRadiusByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CDACC else Result := 0.0;
end;

{ $0064D718 }
function GetGameObjectVisibleByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Visible else Result := False;
end;

{ $0064D738 }
procedure SetGameObjectVisibleByHandle(gohandle:Integer;visible:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.SetVisible(visible);
end;

{ $0064D758 }
procedure SetGameObjectMyChildVisibleByBaseName(const BaseName:AnsiString;
Visible:Boolean);
stdcall;
var
  I: Integer;
begin
if Sub_00705944.Sub_00705D48 then
for I := 0 to ScriptCurGO.Sub_007CCC18-1 do
if SameText(ScriptCurGO.Sub_007CCE00(I).Sub_007C7DB8, BaseName)then begin
ScriptCurGO.Sub_007CCE00(I).SetVisible(Visible);
Break;
end;
end;

{ $0064D804 }
procedure SetGameObjectMyVisible(visible:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.SetVisible(visible);
end;

{ $0064D82C }
function GetGameObjectMyVisible():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Visible else Result := False;
end;

{ $0064D84C }
function GetGameObjectMyCollisionDetection():Boolean;stdcall;
begin
  if Sub_00705944.Sub_00705D48 then
    Result := TXSpaceChild(ScriptCurGO.FTagObject).FField0162
  else
    Result := False;
end;

{ $0064D874 }
procedure SetGameObjectMyCollisionDetection(collisiondetection:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXSpaceChild(ScriptCurGO.TagObject).SetEnabled(collisiondetection);
end;

{ $0064D8A4 }
function GetGameObjectCollisionDetectionByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(gohandle);
  if Obj <> nil then
    Result := TXSpaceChild(Obj.FTagObject).FField0162
  else
    Result := False;
end;

{ $0064D8CC }
procedure SetGameObjectCollisionDetectionByHandle(gohandle:Integer;collisiondetection:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXSpaceChild(Obj.TagObject).SetEnabled(collisiondetection);
end;

{ $0064D8F4 }
function GetGameObjectMyIsObservationRotatingEnd():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).Sub_007D2458 else Result := False;
end;

{ $0064D91C }
function GetGameObjectIsObservationRotatingEndByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).Sub_007D2458 else Result := False;
end;

{ $0064D944 }
function GetGameObjectMyIsEndPointIndex():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).Sub_007D1824 else Result := False;
end;

{ $0064D96C }
function GetGameObjectIsEndPointIndexByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).Sub_007D1824 else Result := False;
end;

{ $0064D994 }
function GetGameObjectStateMachineEnabledByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007C330C else Result := False;
end;

{ $0064D9B8 }
function SetGameObjectMyCollisionRadius(Radius:Single):Single;
stdcall;
begin
 Result := 0;  { the native returns an unset FPU stack slot }
 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_007CDAF8(Radius);
end;

{ $0064D9E4 }
procedure SetGameObjectCollisionRadiusByHandle(gohandle:Integer;r:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007CDAF8(r);
end;

{ $0064DA04 }
procedure GetGameObjectTrackPointCoordsByIndexByHandle(Handle:Integer;
Index:Integer;
var X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
  V: TAffineVector;
begin
  Obj := ScriptGO(Handle);
  if (Obj <> nil) and (Index > -1) and (Index < TXTrackPoint(Obj.FField0495).Sub_007D1E20) then
  begin
    V := TXTrackPoint(Obj.FField0495).Sub_007D5A2C(Index).FPosition;
    X := V[0];
    Y := V[1];
    Z := V[2];
  end;
end;

{ $0064DA78 }
procedure GetGameObjectMyTrackPointCoordsByIndex(Index:Integer;
var X,Y,Z:Single);
stdcall;
var
  V: TAffineVector;
begin
  if Sub_00705944.Sub_00705D48 then
    if (Index > -1) and (Index < TXTrackPoint(ScriptCurGO.FField0495).Sub_007D1E20) then
    begin
      V := TXTrackPoint(ScriptCurGO.FField0495).Sub_007D5A2C(Index).FPosition;
      X := V[0];
      Y := V[1];
      Z := V[2];
    end;
end;

{ $0064DAF8 }
function GetGameObjectMyAutoOffset():Boolean;stdcall;
label
  Missing;
var
  Value0: Boolean;
  Value1: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 Value1 := ScriptCurGO.Sub_007CA824;
 Missing:
 Result := Value1;
 ;
end;

{ $0064DB1C }
procedure SetGameObjectMyAutoOffset(autooffset:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_007CA724(autooffset);
end;

{ $0064DB44 }
function GetGameObjectAutoOffsetByHandle(gohandle:Integer):Boolean;stdcall;
label
  Missing,Branch1;
var
  Value0: TXGameObject;
begin
 Value0 := ScriptGO(gohandle);
 if (Value0=nil) then goto Missing;
 Result := Value0.Sub_007CA824;
 goto Branch1;
 Missing:
 Result := Boolean(Byte(1));
 Branch1:
 ;
end;

{ $0064DB68 }
procedure SetGameObjectAutoOffsetByHandle(gohandle:Integer;autooffset:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007CA724(autooffset);
end;

{ $0064DB88 }
function GetGameObjectMyTrackPointAutoChangeDirection():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).FDC;
end;

{ $0064DBB4 }
function SetGameObjectMyArrowAutoChangeDir(arrowautochangedir:Boolean):Boolean;stdcall;
begin
 Result := False;  { the native returns the caller's EBX }
 if Sub_00705944.Sub_00705D48 then TXTrackPoint(ScriptCurGO.FField0495).FDC:=arrowautochangedir;
end;

{ $0064DBE8 }
function GetGameObjectMyFeedBackPlayed():Boolean;stdcall;
label
  Missing;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 if (ScriptCurGO.AnimationController.Blend=nil) then goto Missing;
 Result := Boolean(Byte(1));
 Exit;
 Missing:
 Result := False;
 ;
end;

{ $0064DC14 }
function GetGameObjectFeedBackPlayedByHandle(gohandle:Integer):Boolean;stdcall;
label
  Missing,Branch1;
var
  Value0: TXGameObject;
  Selected1: Byte;
begin
 Value0 := ScriptGO(gohandle);
 if (Value0=nil) then goto Missing;
 if (Value0.AnimationController.Blend=nil) then goto Missing;
 Selected1 := Byte(1);
 Result := Boolean(Selected1);
 goto Branch1;
 Missing:
 Selected1 := Byte(0);
 Result := Boolean(Selected1);
 Branch1:
 ;
end;

{ $0064DC40 }
function GetGameObjectMyIsGreenPointIndex():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).Sub_007D1968 else Result := False;
end;

{ $0064DC68 }
function GetGameObjectIsGreenPointIndexByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).Sub_007D1968 else Result := False;
end;

{ $0064DC90 }
function GetGameObjectMyIsStartPointIndex():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).Sub_007D1A24 else Result := False;
end;

{ $0064DCB8 }
function GetGameObjectIsStartPointIndexByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).Sub_007D1A24 else Result := False;
end;

{ $0064DCE0 }
function GetGameObjectMyEnemyInCollisionList():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Sub_007CE51C else Result := False;
end;

{ $0064DD04 }
function GetGameObjectEnemyInCollisionListByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CE51C else Result := False;
end;

{ $0064DD28 }
function GetGameObjectMyPositionInWater():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Sub_007CE60C else Result := False;
end;

{ $0064DD4C }
function GetGameObjectPositionInWaterByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CE60C else Result := False;
end;

{ $0064DD70 }
function GetGameObjectMyDepthUnderWater():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Sub_007CE56C else Result := -1.0;
end;

{ $0064DDA0 }
function GetGameObjectDepthUnderWaterByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CE56C else Result := -1.0;
end;

{ $0064DDD0 }
function GetGameObjectCollidedMySTOCountByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CE744 else Result := 0;
end;

{ $0064DDF4 }
function GetGameObjectMyCollidedMySTOCount():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Sub_007CE744 else Result := 0;
end;

{ $0064DE18 }
function GetGameObjectCollidedFrontFriendsCountByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CE6CC else Result := 0;
end;

{ $0064DE3C }
function GetGameObjectMyCollidedFrontFriendsCount():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Sub_007CE6CC else Result := 0;
end;

{ $0064DE60 }
procedure SetGameObjectMyRuleCollidedExecFr(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then begin Sub_007D02A8(ScriptCurGO, Byte(cerq));Sub_007D02D0(ScriptCurGO, fov);Sub_007D02FC(ScriptCurGO, bignoremovemode); end;
end;

{ $0064DEAC }
procedure SetGameObjectMyRuleCollidedExecEn(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then begin Sub_007D031C(ScriptCurGO, Byte(cerq));Sub_007D0344(ScriptCurGO, fov);Sub_007D0370(ScriptCurGO, bignoremovemode); end;
end;

{ $0064DEF8 }
procedure SetGameObjectMyRuleCollidedExecNl(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then begin Sub_007D0390(ScriptCurGO, Byte(cerq));Sub_007D03B8(ScriptCurGO, fov);Sub_007D03E4(ScriptCurGO, bignoremovemode); end;
end;

{ $0064DF44 }
procedure SetGameObjectRuleCollidedExecFrByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin Sub_007D02A8(Obj, Byte(cerq));Sub_007D02D0(Obj, fov);Sub_007D02FC(Obj, bignoremovemode); end;
end;

{ $0064DF80 }
procedure SetGameObjectRuleCollidedExecEnByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin Sub_007D031C(Obj, Byte(cerq));Sub_007D0344(Obj, fov);Sub_007D0370(Obj, bignoremovemode); end;
end;

{ $0064DFBC }
procedure SetGameObjectRuleCollidedExecNlByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin Sub_007D0390(Obj, Byte(cerq));Sub_007D03B8(Obj, fov);Sub_007D03E4(Obj, bignoremovemode); end;
end;

{ $0064DFF8 }
procedure SetGameObjectMyRuleUnCollidedExecFr(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then begin Sub_007D0404(ScriptCurGO, Byte(cerq));Sub_007D042C(ScriptCurGO, fov);Sub_007D0458(ScriptCurGO, bignoremovemode); end;
end;

{ $0064E044 }
procedure SetGameObjectMyRuleUnCollidedExecEn(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then begin Sub_007D0498(ScriptCurGO, Byte(cerq));Sub_007D04C0(ScriptCurGO, fov);Sub_007D04EC(ScriptCurGO, bignoremovemode); end;
end;

{ $0064E090 }
procedure SetGameObjectMyRuleUnCollidedExecNl(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then begin Sub_007D050C(ScriptCurGO, Byte(cerq));Sub_007D0534(ScriptCurGO, fov);Sub_007D0560(ScriptCurGO, bignoremovemode); end;
end;

{ $0064E0DC }
procedure SetGameObjectRuleUnCollidedExecFrByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin Sub_007D0404(Obj, Byte(cerq));Sub_007D042C(Obj, fov);Sub_007D0458(Obj, bignoremovemode); end;
end;

{ $0064E118 }
procedure SetGameObjectRuleUnCollidedExecEnByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin Sub_007D0498(Obj, Byte(cerq));Sub_007D04C0(Obj, fov);Sub_007D04EC(Obj, bignoremovemode); end;
end;

{ $0064E154 }
procedure SetGameObjectRuleUnCollidedExecNlByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin Sub_007D050C(Obj, Byte(cerq));Sub_007D0534(Obj, fov);Sub_007D0560(Obj, bignoremovemode); end;
end;

{ $0064E190 }
procedure SetGameObjectMyExecuteStateCollidedGameObjects(const State:AnsiString);
stdcall;
var
  Obj: TXGameObject;
  Other: TXGameObject;
  Machine: Pointer;
  I: Integer;
  CopyState: AnsiString;
  StateIndex: Integer;
begin Obj := ScriptCurGO;
if Sub_00705944.Sub_00705D48 then begin StateIndex := -1;
CopyState := State;
for I := Sub_007CE3C0(Obj)-1 downto 0 do begin Other:=Obj.Sub_007CE3CC(I);
if Other.Sub_007C330C and Sub_007C3328(Other) then begin Machine := Other.ObjectData.StateMachineProperty.FStateMachine;
if not SameText(TXStateMachine(Machine).Sub_00863E74(StateIndex), CopyState)then StateIndex := TXStateMachine(Machine).Sub_00863C3C(CopyState);
Other.Field0408:=Obj;
Other.Sub_007CA4F8(StateIndex);
end;
end;
end;
end;

{ $0064E290 }
procedure SetGameObjectExecuteStateCollidedGameObjectsByHandle(Handle:Integer;
const State:AnsiString);
stdcall;
var
  Obj: TXGameObject;
  Other: TXGameObject;
  Machine: Pointer;
  I: Integer;
  CopyState: AnsiString;
  StateIndex: Integer;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin StateIndex := -1;
CopyState := State;
for I := Sub_007CE3C0(Obj)-1 downto 0 do begin Other:=Obj.Sub_007CE3CC(I);
if Other.Sub_007C330C and Sub_007C3328(Other) then begin Machine := Other.ObjectData.StateMachineProperty.FStateMachine;
if not SameText(TXStateMachine(Machine).Sub_00863E74(StateIndex), CopyState)then StateIndex := TXStateMachine(Machine).Sub_00863C3C(CopyState);
Other.Field0408:=Obj;
Other.Sub_007CA4F8(StateIndex);
end;
end;
end;
end;

{ $0064E388 }
procedure SetGameObjectLODActorIndexByHandle(gohandle:Integer;index:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007C75C8(index);
end;

{ $0064E3A8 }
procedure Sub_0064E3A8(A: Integer); stdcall;
var
  L: Integer;
begin
  L := 0;  { the native passes the caller's EBX, not A }
  if Sub_00705944.Sub_00705D48 then
    ScriptCurGO.Sub_007C75C8( L);
end;

{ $0064E3D0 }
function GetGameObjectSelectionSizeByHandle(Handle:Integer):Single;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
Result := 0;
if(Obj<>nil)and Sub_00846754(Obj.ObjectData, Obj.ObjectData.SelectionProperty)then Result := Obj.ObjectData.SelectionProperty.SelectionSize*Obj.Scale.FCoords[0];
end;

{ $0064E424 }
procedure GameObjectPFXDisabledIfOwnerInvisibleByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;disabledifownerinvisible:Boolean);stdcall;
label
  Missing;
var
  Owner0: TObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TObject(Owner0) is TOSWSourcePFXEffect);
 if not (Value1) then goto Missing;
 TOSWSourcePFXEffect(Owner0).DisabledIfOwnerInvisible:=disabledifownerinvisible;
 Missing:
 ;
end;

{ $0064E478 }
function GameObjectEffectBehaviourByHandle(gohandle:Integer;const key:AnsiString):Integer;stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Owner1: Integer;
begin
 Result := 0;
 Owner0 := ScriptGO(gohandle);
 if Owner0=nil then goto Missing;
 Owner1 := Sub_004C4BF0(Owner0.GetEffects, key);
 if (Owner1<0) then goto Missing;
 Result := Integer(PtrInt(Owner0.GetEffects.Sub_004CCCA0(Owner1)));
 Missing:
 ;
end;

{ $0064E4C4 }
procedure GameObjectPFXEffectScaleByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;effectscale:Single);stdcall;
label
  Missing;
var
  Owner0: TObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TObject(Owner0) is TOSWSourcePFXEffect);
 if not (Value1) then goto Missing;
 TOSWSourcePFXEffect(Owner0).EffectScale := effectscale;
 Missing:
 ;
end;

{ $0064E51C }
procedure GameObjectPFXRotationDispersionByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;rotationdispersion:Single);stdcall;
label
  Missing;
var
  Owner0: TObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TObject(Owner0) is TOSWSourcePFXEffect);
 if not (Value1) then goto Missing;
 TOSWSourcePFXEffect(Owner0).RotationDispersion:=rotationdispersion;
 Missing:
 ;
end;

{ $0064E570 }
procedure MyGameObjectPFXDisabledIfOwnerInvisible(const managername:AnsiString;const key:AnsiString;disabledifownerinvisible:Boolean);stdcall;
var
  Effect: TObject;
begin
  if not Sub_00705944.Sub_00705D48 then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, ScriptCurGO, managername, key);
  if Effect is TOSWSourcePFXEffect then
    TOSWSourcePFXEffect(Effect).FDisabledIfOwnerInvisible := disabledifownerinvisible;
end;

{ $0064E5CC }
procedure MyGameObjectPFXEffectScale(const managername:AnsiString;const key:AnsiString;effectscale:Single);stdcall;
label
  Missing;
var
  Value0: Boolean;
  Owner1: Pointer;
  Value2: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 Owner1 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, ScriptCurGO, managername, key);
 Value2 := (TObject(Owner1) is TOSWSourcePFXEffect);
 if not (Value2) then goto Missing;
 TOSWParticleFXEffect(Owner1).EffectScale := effectscale;
 Missing:
 ;
end;

{ $0064E62C }
procedure MyGameObjectPFXRotationDispersion(const managername:AnsiString;const key:AnsiString;rotationdispersion:Single);stdcall;
var
  Effect: TObject;
begin
  if not Sub_00705944.Sub_00705D48 then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, ScriptCurGO, managername, key);
  if Effect is TOSWSourcePFXEffect then
    TOSWSourcePFXEffect(Effect).FRotationDispersion := rotationdispersion;
end;

{ $0064E688 }
function GetGameObjectHandleByCustomName(const Name:AnsiString;
PlayerHandle:Integer):Integer;
stdcall;
var
  Player: Pointer;
begin Player := Sub_00705944.Sub_00706180(TObject(PtrInt(PlayerHandle)));
if Player<>nil then Result := Integer(PtrInt(TXPlayer(Player).Sub_0078E3F4(Name)))else Result := 0;
end;

{ $0064E6B4 }
function GetGameObjectHandleByIndex(Index,PlayerHandle:Integer):Integer;
stdcall;
var
  Player: Pointer;
begin Player := Sub_00705944.Sub_00706180(TObject(PtrInt(PlayerHandle)));
if Player<>nil then Result := Integer(PtrInt(TXPlayer(Player).Sub_0078E3E8(Index)))else Result := 0;
end;

{ $0064E6E0 }
function GetGameObjectIndexByHandle(gohandle:Integer):Integer;stdcall;
label
  Missing,Branch1;
var
  Value0: TXGameObject;
begin
 Value0 := ScriptGO(gohandle);
 if (Value0=nil) then goto Missing;
 Result := TXPlayer(Value0.OwnerPlayer).Sub_0078EDF8(Value0);
 goto Branch1;
 Missing:
 Result := -1;
 Branch1:
 ;
end;

{ $0064E70C }
procedure MyGameObjectPFXSrcLibCreate(const libsourcename:AnsiString;const key:AnsiString);stdcall;
label
  Missing;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 Sub_00761BF8(Sub_00705944.F4C.Resource.F90, ScriptCurGO, libsourcename, key);
 Missing:
 ;
end;

{ $0064E74C }
procedure GameObjectPFXSrcLibCreateByHandle(gohandle:Integer;const libsourcename:AnsiString;const key:AnsiString);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
begin
 Owner0 := ScriptGO(gohandle);
 if Owner0=nil then goto Missing;
 Sub_00761BF8(Sub_00705944.F4C.Resource.F90, Owner0, libsourcename, key);
 Missing:
 ;
end;

{ $0064E788 }
procedure GameObjectPFXScaleByHandle(Handle:Integer;const ManagerName,Key:AnsiString;X,Y,Z:Single);stdcall;
var
  Obj: TXGameObject;
  Effect: TObject;
begin
  Obj := ScriptGO(Handle);
  if Obj = nil then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, Obj, ManagerName, Key);
  if Effect is TOSWSourcePFXEffect then
    ScalePFXEffect(TOSWSourcePFXEffect(Effect), X, Y, Z);
end;

{ $0064E8A4 }
procedure MyGameObjectPFXScale(const ManagerName,Key:AnsiString;X,Y,Z:Single);stdcall;
var
  Effect: TObject;
begin
  if not Sub_00705944.Sub_00705D48 then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, ScriptCurGO, ManagerName, Key);
  if Effect is TOSWSourcePFXEffect then
    ScalePFXEffect(TOSWSourcePFXEffect(Effect), X, Y, Z);
end;

{ $0064E9C4 }
function GameObjectPFXIsCreatedHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString):Boolean;stdcall;
label
  Missing,Branch1,Branch2,Branch3,Branch4,Branch5,Branch6,Branch7,Branch8;
var
  Owner0: TXGameObject;
  Owner1: TXPFXItem;
  Value2: TOSWSourcePFXEffect;
  Value3: TOSWBFireFX;
  Value4: TXTracerFX;
  Value5: TOSWBThorFX;
  Value6: TOSWBFountainFX;
  Value7: TOSWBTrailFX;
  Value8: TOSWBAtmosphereFX;
  Value9: TOSWBSpriteFX;
  Value10: TOSWBAnimatedSpriteFX;
begin
 Result := False;
 Owner0 := ScriptGO(gohandle);
 if Owner0<>nil then begin
 Owner1 := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if Owner1<>nil then begin
 if (Ord(Owner1.GetPFXType)<>1) then goto Missing;
 Value2 := Sub_00888A38(Owner0, key);
 Result := (Value2<>nil);
 goto Branch8;
 Missing:
 if (Ord(Owner1.GetPFXType)<>2) then goto Branch1;
 Value3 := Sub_00885498(Owner0, key);
 Result := (Value3<>nil);
 goto Branch8;
 Branch1:
 if (Ord(Owner1.GetPFXType)<>3) then goto Branch2;
 Value4 := Sub_008819AC(Owner0, key);
 Result := (Value4<>nil);
 goto Branch8;
 Branch2:
 if (Ord(Owner1.GetPFXType)<>4) then goto Branch3;
 Value5 := Sub_008813AC(Owner0, key);
 Result := (Value5<>nil);
 goto Branch8;
 Branch3:
 if (Ord(Owner1.GetPFXType)<>5) then goto Branch4;
 Value6 := Sub_00879928(Owner0, key);
 Result := (Value6<>nil);
 goto Branch8;
 Branch4:
 if (Ord(Owner1.GetPFXType)<>6) then goto Branch5;
 Value7 := Sub_00805484(Owner0, key);
 Result := (Value7<>nil);
 goto Branch8;
 Branch5:
 if (Ord(Owner1.GetPFXType)<>7) then goto Branch6;
 Value8 := Sub_0080184C(Owner0, key);
 Result := (Value8<>nil);
 goto Branch8;
 Branch6:
 if (Ord(Owner1.GetPFXType)<>8) then goto Branch7;
 Value9 := Sub_007FE3A8(Owner0, key);
 Result := (Value9<>nil);
 goto Branch8;
 Branch7:
 if (Ord(Owner1.GetPFXType)<>9) then goto Branch8;
 Value10 := Sub_007F8710(Owner0, key);
 Result := (Value10<>nil);
 end;
 end;
 Branch8:
 ;
end;

{ $0064EB18 }
function MyGameObjectPFXIsCreated(const ManagerName,Key:AnsiString):Boolean;stdcall;
var
  Item: TXPFXItem;
begin
  Result := False;
  if not Sub_00705944.Sub_00705D48 then Exit;
  Item := Sub_00705944.F4C.FResource.FPFXCollection.Sub_0076046C(ManagerName);
  if Item = nil then Exit;
  Result := PFXEffectExists(Item, ScriptCurGO, Key);
end;

{ $0064ECB0 }
procedure GetGameObjectDirectionByHandle(Handle:Integer;var X,Y,Z:Single);stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if Obj <> nil then
  begin
    X := Obj.FDirection.FCoords[0];
    Y := Obj.FDirection.FCoords[1];
    Z := Obj.FDirection.FCoords[2];
  end;
end;

{ $0064ECE8 }
procedure MyGameObjectPFXSetLifeTime(const managername:AnsiString;const key:AnsiString;lifetime:Single);stdcall;
var
  Effect: TObject;
begin
  if not Sub_00705944.Sub_00705D48 then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, ScriptCurGO, managername, key);
  if Effect is TOSWSourcePFXEffect then
    TOSWSourcePFXEffect(Effect).FLifeTime := lifetime;
end;

{ $0064ED44 }
procedure GameObjectPFXSetLifeTimeByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;lifetime:Single);stdcall;
label
  Missing;
var
  Owner0: TObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TObject(Owner0) is TOSWSourcePFXEffect);
 if not (Value1) then goto Missing;
 TOSWSourcePFXEffect(Owner0).LifeTime:=lifetime;
 Missing:
 ;
end;

{ $0064ED98 }
function GetGameObjectMyTileInPosition():Integer;stdcall;
var
  B: TXTileBlock;
begin
  if Sub_00705944.Sub_00705D48 then
  begin
    B := GameObjectTileBlock(ScriptCurGO);
    if B <> nil then Result := B.FLibMatIndex else Result := 0;
  end
  else
    Result := 0;
end;

{ $0064EDC4 }
function GetGameObjectTileInPositionByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
  B: TXTileBlock;
begin
  Obj := ScriptGO(gohandle);
  if Obj <> nil then
  begin
    B := GameObjectTileBlock(Obj);
    if B <> nil then Result := B.FLibMatIndex else Result := 0;
  end
  else
    Result := 0;
end;

{ $0064EDF0 }
procedure SetGameObjectCollidedTagByHandle(gohandle:Integer;tag:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.CollidedTag:=tag;
end;

{ $0064EE14 }
function GetGameObjectCollidedTagByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.CollidedTag else Result := 0;
end;

{ $0064EE38 }
function GetGameObjectAnimationCycleIndexByName(gohandle:Integer;const animname:AnsiString):Integer;stdcall;
label
  Missing,Branch1;
var
  Owner0: TXGameObject;
begin
 Owner0 := ScriptGO(gohandle);
 if Owner0=nil then goto Missing;
 Result := TXAnimationCyclesList(Owner0.Sub_007CBE5C).Sub_0086EB58(animname);
 goto Branch1;
 Missing:
 Result := -1;
 Branch1:
 ;
end;

{ $0064EE68 }
function GetGameObjectAnimationCycleNameByIndex(gohandle:Integer;animindex:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(gohandle);
  if (Obj <> nil) and (Obj.Sub_007CBE5C <> nil) and (animindex >= 0) and
    (animindex < TXAnimationCyclesList(Obj.Sub_007CBE5C).Sub_0086EAD0) then
    Result := TXAnimationCyclesList(Obj.Sub_007CBE5C).Sub_0086E800(animindex).FName
  else
    Result := '';
end;

{ $0064EED0 }
function GetGameObjectUniqueIdByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.UniqueID else Result := 0;
end;

{ $0064EEF4 }
function GetGameObjectHandleByUniqueId(uniqueid:Integer):Integer;stdcall;
begin

 Result := Integer(PtrInt(Sub_00705944.F4C.Players.Sub_0078FA24(uniqueid)));
end;

{ $0064EF10 }
procedure ClearGameObjectsUniqId();stdcall;
begin

 TXSpacePartition(Sub_00705944.F4C.GetSpacePartition).ClearGameObjects;
end;

{ $0064EF24 }
function GameObjectMakeUniqId(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXSpacePartition(Sub_00705944.F4C.GetSpacePartition).RegisterGameObject(Obj) else Result := 0;
end;

{ $0064EF58 }
function GetGameObjectRaceNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007C7DF4 else Result := '';
end;

{ $0064EF8C }
procedure SetGameObjectMyStatesTag(astatestag:Integer);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Sub_007CEE7C(astatestag);
end;

{ $0064EFB4 }
procedure SetGameObjectStatesTagByHandle(gohandle:Integer;astatestag:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007CEE7C(astatestag);
end;

{ $0064EFD4 }
procedure SetGameObjectMyStatesTagDirect(statestag:Integer);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.Field0808:=statestag;
end;

{ $0064EFFC }
procedure SetGameObjectStatesTagDirectByHandle(gohnd:Integer;statestag:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then Obj.Field0808:=statestag;
end;

{ $0064F020 }
function GetGameObjectMyStatesTag():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Field0808 else Result := 0;
end;

{ $0064F044 }
function GetGameObjectStatesTagByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Field0808 else Result := 0;
end;

{ $0064F068 }
function GetGameObjectMyPrevStatesTag():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := ScriptCurGO.Field0638 else Result := 0;
end;

{ $0064F08C }
function GetGameObjectPrevStatesTagByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Field0638 else Result := 0;
end;

{ $0064F0B0 }
function GetGameObjectMyStatesTagForceUpdate():Boolean;stdcall;
label
  Missing;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 Result := ((ScriptCurGO.Field0799 and 8)<>0);
 Exit;
 Missing:
 Result := False;
 ;
end;

{ $0064F0D8 }
function GetGameObjectStatesTagForceUpdateByHandle(gohandle:Integer):Boolean;stdcall;
label
  Missing,Branch1;
var
  Value0: TXGameObject;
  Selected1: Boolean;
begin
 Value0 := ScriptGO(gohandle);
 if (Value0=nil) then goto Missing;
 Selected1 := ((Value0.Field0799 and 8)<>0);
 Result := Selected1;
 goto Branch1;
 Missing:
 Selected1 := False;
 Result := Selected1;
 Branch1:
 ;
end;

{ $0064F100 }
procedure SetGameObjectMyStatesTagForceUpdate;stdcall;
var
  B: Byte;
begin
  if Sub_00705944.Sub_00705D48 then
  begin
    B := ScriptCurGO.FField0799 or $08;
    ScriptCurGO.FField0799 := B;
  end;
end;

{ $0064F13C }
procedure SetGameObjectStatesTagForceUpdateByHandle(gohandle:Integer);stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(gohandle);
  if Obj <> nil then Obj.FField0799 := Obj.FField0799 or $08;
end;

{ $0064F170 }
procedure ResetGameObjectPrevStatesTagByHandle(gohandle:Integer);stdcall;
label
  Missing;
var
  Value0: TXGameObject;
begin
 Value0 := ScriptGO(gohandle);
 if (Value0=nil) then goto Missing;
 Value0.Field0638:=0;
 Missing:
 ;
end;

{ $0064F190 }
function GetGameObjectStatesTagUpdateSTOByHandle(gohnd:Integer):Boolean;stdcall;
label
  Missing,Branch1;
var
  Value0: TXGameObject;
  Selected1: Boolean;
begin
 Value0 := ScriptGO(gohnd);
 if (Value0=nil) then goto Missing;
 Selected1 := ((Value0.Field0799 and 1)<>0);
 Result := Selected1;
 goto Branch1;
 Missing:
 Selected1 := False;
 Result := Selected1;
 Branch1:
 ;
end;

{ $0064F1B8 }
procedure SetGameObjectStatesTagUpdateSTOByHandle(gohnd:Integer;val:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(gohnd);
  if Obj <> nil then
    if val then Obj.FField0799 := Obj.FField0799 or $01
    else Obj.FField0799 := Obj.FField0799 and not Byte($01);
end;

{ $0064F204 }
function GetGameObjectStatesTagUpdateSTPByHandle(gohnd:Integer):Boolean;stdcall;
label
  Missing,Branch1;
var
  Value0: TXGameObject;
  Selected1: Boolean;
begin
 Value0 := ScriptGO(gohnd);
 if (Value0=nil) then goto Missing;
 Selected1 := ((Value0.Field0799 and 2)<>0);
 Result := Selected1;
 goto Branch1;
 Missing:
 Selected1 := False;
 Result := Selected1;
 Branch1:
 ;
end;

{ $0064F22C }
procedure SetGameObjectStatesTagUpdateSTPByHandle(gohnd:Integer;val:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(gohnd);
  if Obj <> nil then
    if val then Obj.FField0799 := Obj.FField0799 or $02
    else Obj.FField0799 := Obj.FField0799 and not Byte($02);
end;

{ $0064F278 }
function GetGameObjectStatesTagUpdateSTAByHandle(gohnd:Integer):Boolean;stdcall;
label
  Missing,Branch1;
var
  Value0: TXGameObject;
  Selected1: Boolean;
begin
 Value0 := ScriptGO(gohnd);
 if (Value0=nil) then goto Missing;
 Selected1 := ((Value0.Field0799 and 4)<>0);
 Result := Selected1;
 goto Branch1;
 Missing:
 Selected1 := False;
 Result := Selected1;
 Branch1:
 ;
end;

{ $0064F2A0 }
procedure SetGameObjectStatesTagUpdateSTAByHandle(gohnd:Integer;val:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(gohnd);
  if Obj <> nil then
    if val then Obj.FField0799 := Obj.FField0799 or $04
    else Obj.FField0799 := Obj.FField0799 and not Byte($04);
end;

{ $0064F2EC }
function GetGameObjectStatesTagUpdateTSByHandle(gohnd:Integer):Boolean;stdcall;
label
  Missing,Branch1;
var
  Value0: TXGameObject;
  Selected1: Boolean;
begin
 Value0 := ScriptGO(gohnd);
 if (Value0=nil) then goto Missing;
 Selected1 := ((Value0.Field0799 and 8)<>0);
 Result := Selected1;
 goto Branch1;
 Missing:
 Selected1 := False;
 Result := Selected1;
 Branch1:
 ;
end;

{ $0064F314 }
procedure SetGameObjectStatesTagUpdateTSByHandle(gohnd:Integer;val:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(gohnd);
  if Obj <> nil then
    if val then Obj.FField0799 := Obj.FField0799 or $08
    else Obj.FField0799 := Obj.FField0799 and not Byte($08);
end;

{ $0064F360 }
function GetGameObjectStatesTagUpdateRECByHandle(gohnd:Integer):Boolean;stdcall;
label
  Missing,Branch1;
var
  Value0: TXGameObject;
  Selected1: Boolean;
begin
 Value0 := ScriptGO(gohnd);
 if (Value0=nil) then goto Missing;
 Selected1 := ((Value0.Field0799 and 16)<>0);
 Result := Selected1;
 goto Branch1;
 Missing:
 Selected1 := False;
 Result := Selected1;
 Branch1:
 ;
end;

{ $0064F388 }
procedure SetGameObjectStatesTagUpdateRECByHandle(gohnd:Integer;val:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(gohnd);
  if Obj <> nil then
    if val then Obj.FField0799 := Obj.FField0799 or $10
    else Obj.FField0799 := Obj.FField0799 and not Byte($10);
end;

{ $0064F3D4 }
procedure GameObjectMySetFrameAnimation(const frameanimationname:AnsiString;randomoffsetframeanimation:Boolean);stdcall;
label
  Missing;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 ScriptCurGO.AnimationController.Sub_0086FCB0(frameanimationname, randomoffsetframeanimation, True);
 Missing:
 ;
end;

{ $0064F408 }
procedure GameObjectSetFrameAnimationByHandle(gohandle:Integer;const frameanimationname:AnsiString;randomoffsetframeanimation:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.AnimationController.Sub_0086FCB0(frameanimationname, randomoffsetframeanimation, True);
end;

{ $0064F434 }
procedure GameObjectMySetFBFrameAnimation(const frameanimationname:AnsiString;randomoffsetframeanimation:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then ScriptCurGO.AnimationController.Sub_0086FD08(frameanimationname);
end;

{ $0064F464 }
procedure GameObjectSetFBFrameAnimationByHandle(gohandle:Integer;const frameanimationname:AnsiString;randomoffsetframeanimation:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.AnimationController.Sub_0086FD08(frameanimationname);
end;

{ $0064F48C }
procedure GameObjectMySwitchToFrameAnimation(const frameanimationname:AnsiString;randomoffsetframeanimation:Boolean);stdcall;
label
  Missing;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 ScriptCurGO.AnimationController.Sub_0086FC3C(frameanimationname, randomoffsetframeanimation, True);
 Missing:
 ;
end;

{ $0064F4C0 }
procedure GameObjectSwitchToFrameAnimationByHandle(gohandle:Integer;const frameanimationname:AnsiString;randomoffsetframeanimation:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.AnimationController.Sub_0086FC3C(frameanimationname, randomoffsetframeanimation, True);
end;

{ $0064F4EC }
procedure GameObjectMySwitchToAnimationCycles(const Name:AnsiString;
RandomCycles,RandomFrame:Boolean);
stdcall;
var
  CycleMode: Byte;
  FrameMode: Byte;
begin
if Sub_00705944.Sub_00705D48 then begin
if RandomCycles then CycleMode := 2 else CycleMode := 1;
if RandomFrame then FrameMode := 2 else FrameMode := 1;
ScriptCurGO.AnimationController.Sub_0086FB08(Name, CycleMode, FrameMode);
end;
end;

{ $0064F540 }
procedure GameObjectSwitchToAnimationCyclesByHandle(Handle:Integer;
const Name:AnsiString;
RandomCycles,RandomFrame:Boolean);
stdcall;
var
  CycleMode: Byte;
  FrameMode: Byte;
  Obj: TXGameObject;
begin
Obj := ScriptGO(Handle);
if Obj<>nil then begin
if RandomCycles then CycleMode := 2 else CycleMode := 1;
if RandomFrame then FrameMode := 2 else FrameMode := 1;
Obj.AnimationController.Sub_0086FB08(Name, CycleMode, FrameMode);
end;
end;

{ $0064F584 }
procedure GameObjectMySwitchToTreeAnimationCycles(const Name:AnsiString;
RandomCycles,RandomFrame,RandomFBCycles,RandomFBFrame:Boolean);
stdcall;
var
  CycleMode: Byte;
  FrameMode: Byte;
  FBCycleMode: Byte;
  FBFrameMode: Byte;
begin
if Sub_00705944.Sub_00705D48 then begin
if RandomCycles then CycleMode := 2 else CycleMode := 1;
if RandomFrame then FrameMode := 2 else FrameMode := 1;
if RandomFBCycles then FBCycleMode := 2 else FBCycleMode := 1;
if RandomFBFrame then FBFrameMode := 2 else FBFrameMode := 1;
ScriptCurGO.AnimationController.Sub_0086F894(Name, CycleMode, FrameMode, FBCycleMode, FBFrameMode);
end;
end;

{ $0064F600 }
procedure GameObjectSwitchToTreeAnimationCyclesByHandle(Handle:Integer;
const Name:AnsiString;
RandomCycles,RandomFrame,RandomFBCycles,RandomFBFrame:Boolean);
stdcall;
var
  CycleMode: Byte;
  FrameMode: Byte;
  FBCycleMode: Byte;
  FBFrameMode: Byte;
  Obj: TXGameObject;
begin
Obj := ScriptGO(Handle);
if Obj<>nil then begin
if RandomCycles then CycleMode := 2 else CycleMode := 1;
if RandomFrame then FrameMode := 2 else FrameMode := 1;
if RandomFBCycles then FBCycleMode := 2 else FBCycleMode := 1;
if RandomFBFrame then FBFrameMode := 2 else FBFrameMode := 1;
Obj.AnimationController.Sub_0086F894(Name, CycleMode, FrameMode, FBCycleMode, FBFrameMode);
end;
end;

{ $0064F668 }
procedure GameObjectMySwitchToFBAnimationCycles(const Name:AnsiString;
RandomCycles,RandomFrame:Boolean);
stdcall;
var
  CycleMode: Byte;
  FrameMode: Byte;
begin
if Sub_00705944.Sub_00705D48 then begin
if RandomCycles then CycleMode := 2 else CycleMode := 1;
if RandomFrame then FrameMode := 2 else FrameMode := 1;
ScriptCurGO.AnimationController.Sub_0086F770(Name, CycleMode, FrameMode);
end;
end;

{ $0064F6BC }
procedure GameObjectSwitchToFBAnimationCyclesByHandle(Handle:Integer;
const Name:AnsiString;
RandomCycles,RandomFrame:Boolean);
stdcall;
var
  CycleMode: Byte;
  FrameMode: Byte;
  Obj: TXGameObject;
begin
Obj := ScriptGO(Handle);
if Obj<>nil then begin
if RandomCycles then CycleMode := 2 else CycleMode := 1;
if RandomFrame then FrameMode := 2 else FrameMode := 1;
Obj.AnimationController.Sub_0086F770(Name, CycleMode, FrameMode);
end;
end;

{ $0064F700 }
procedure GameObjectMySwitchToAnimationCyclesDefault(const name:AnsiString);stdcall;
label
  Missing;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 ScriptCurGO.AnimationController.Sub_0086FB08(name, 0, 0);
 Missing:
 ;
end;

{ $0064F734 }
procedure GameObjectSwitchToAnimationCyclesDefaultByHandle(gohandle:Integer;const name:AnsiString);stdcall;
label
  Missing;
var
  Value0: TXGameObject;
begin
 Value0 := ScriptGO(gohandle);
 if (Value0=nil) then goto Missing;
 Value0.AnimationController.Sub_0086FB08(name, 0, 0);
 Missing:
 ;
end;

{ $0064F760 }
procedure GameObjectMySwitchToTreeAnimationCyclesDefault(const name:AnsiString);stdcall;
label
  Missing;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 ScriptCurGO.AnimationController.Sub_0086F894(name, 0, 0, 0, 0);
 Missing:
 ;
end;

{ $0064F798 }
procedure GameObjectSwitchToTreeAnimationCyclesDefaultByHandle(gohandle:Integer;const name:AnsiString);stdcall;
label
  Missing;
var
  Value0: TXGameObject;
begin
 Value0 := ScriptGO(gohandle);
 if (Value0=nil) then goto Missing;
 Value0.AnimationController.Sub_0086F894(name, 0, 0, 0, 0);
 Missing:
 ;
end;

{ $0064F7C8 }
procedure GameObjectMySwitchToFBAnimationCyclesDefault(const name:AnsiString);stdcall;
label
  Missing;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 ScriptCurGO.AnimationController.Sub_0086F770(name, 0, 0);
 Missing:
 ;
end;

{ $0064F7FC }
procedure GameObjectSwitchToFBAnimationCyclesDefaultByHandle(Handle:Integer;
const Name:AnsiString);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
Obj.AnimationController.Sub_0086F770(Name, 0, 0);
end;

{ $0064F824 }
procedure GameObjectMySwitchToFrameAnimationBlend(const Name:AnsiString;
RandomFrame,Smooth:Boolean;
MinFrame,MaxFrame:Integer);
stdcall;
var
  Obj: TXGameObject;
  OldMin: Integer;
  OldMax: Integer;
begin
if Sub_00705944.Sub_00705D48 then begin
Obj := ScriptCurGO;
OldMin := Obj.Actor.MinFrameBlend;
OldMax := Obj.Actor.MaxFrameBlend;
Obj.Actor.MinFrameBlend:=MinFrame;
Obj.Actor.MaxFrameBlend:=MaxFrame;
Obj.AnimationController.Sub_0086FC3C(Name, RandomFrame, Smooth);
Obj.Actor.MinFrameBlend:=OldMin;
Obj.Actor.MaxFrameBlend:=OldMax;
end;
end;

{ $0064F89C }
procedure GameObjectSwitchToFrameAnimationBlendByHandle(Handle:Integer;
const Name:AnsiString;
RandomFrame,Smooth:Boolean;
MinFrame,MaxFrame:Integer);
stdcall;
var
  Obj: TXGameObject;
  OldMin: Integer;
  OldMax: Integer;
begin
Obj := ScriptGO(Handle);
if Obj<>nil then begin
OldMin := Obj.Actor.MinFrameBlend;
OldMax := Obj.Actor.MaxFrameBlend;
Obj.Actor.MinFrameBlend:=MinFrame;
Obj.Actor.MaxFrameBlend:=MaxFrame;
Obj.AnimationController.Sub_0086FC3C(Name, RandomFrame, Smooth);
Obj.Actor.MinFrameBlend:=OldMin;
Obj.Actor.MaxFrameBlend:=OldMax;
end;
end;

{ $0064F910 }
procedure GameObjectMySwitchToAnimationCyclesBlend(const Name:AnsiString;
RandomCycles,RandomFrame:Boolean;
MinFrame,MaxFrame:Integer);
stdcall;
var
  CycleMode: Byte;
  FrameMode: Byte;
  Obj: TXGameObject;
  OldMin: Integer;
  OldMax: Integer;
begin
if Sub_00705944.Sub_00705D48 then begin
if RandomCycles then CycleMode := 2 else CycleMode := 1;
if RandomFrame then FrameMode := 2 else FrameMode := 1;
Obj := ScriptCurGO;
OldMin := Obj.Actor.MinFrameBlend;
OldMax := Obj.Actor.MaxFrameBlend;
Obj.Actor.MinFrameBlend:=MinFrame;
Obj.Actor.MaxFrameBlend:=MaxFrame;
Obj.AnimationController.Sub_0086FB08(Name, CycleMode, FrameMode);
Obj.Actor.MinFrameBlend:=OldMin;
Obj.Actor.MaxFrameBlend:=OldMax;
end;
end;

{ $0064F9AC }
procedure GameObjectSwitchToAnimationCyclesBlendByHandle(Handle:Integer;
const Name:AnsiString;
RandomCycles,RandomFrame:Boolean;
MinFrame,MaxFrame:Integer);
stdcall;
var
  CycleMode: Byte;
  FrameMode: Byte;
  Obj: TXGameObject;
  OldMin: Integer;
  OldMax: Integer;
begin
Obj := ScriptGO(Handle);
if Obj<>nil then begin
if RandomCycles then CycleMode := 2 else CycleMode := 1;
if RandomFrame then FrameMode := 2 else FrameMode := 1;
OldMin := Obj.Actor.MinFrameBlend;
OldMax := Obj.Actor.MaxFrameBlend;
Obj.Actor.MinFrameBlend:=MinFrame;
Obj.Actor.MaxFrameBlend:=MaxFrame;
Obj.AnimationController.Sub_0086FB08(Name, CycleMode, FrameMode);
Obj.Actor.MinFrameBlend:=OldMin;
Obj.Actor.MaxFrameBlend:=OldMax;
end;
end;

{ $0064FA3C }
procedure GameObjectMySwitchToFBAnimationCyclesBlend(const Name:AnsiString;
RandomCycles,RandomFrame:Boolean;
MinFrame,MaxFrame:Integer);
stdcall;
var
  CycleMode: Byte;
  FrameMode: Byte;
  Obj: TXGameObject;
  OldMin: Integer;
  OldMax: Integer;
begin
if Sub_00705944.Sub_00705D48 then begin
if RandomCycles then CycleMode := 2 else CycleMode := 1;
if RandomFrame then FrameMode := 2 else FrameMode := 1;
Obj := ScriptCurGO;
OldMin := Obj.Actor.MinFrameBlend;
OldMax := Obj.Actor.MaxFrameBlend;
Obj.Actor.MinFrameBlend:=MinFrame;
Obj.Actor.MaxFrameBlend:=MaxFrame;
Obj.AnimationController.Sub_0086F770(Name, CycleMode, FrameMode);
Obj.Actor.MinFrameBlend:=OldMin;
Obj.Actor.MaxFrameBlend:=OldMax;
end;
end;

{ $0064FAD8 }
procedure GameObjectSwitchToFBAnimationCyclesBlendByHandle(Handle:Integer;
const Name:AnsiString;
RandomCycles,RandomFrame:Boolean;
MinFrame,MaxFrame:Integer);
stdcall;
var
  CycleMode: Byte;
  FrameMode: Byte;
  Obj: TXGameObject;
  OldMin: Integer;
  OldMax: Integer;
begin
Obj := ScriptGO(Handle);
if Obj<>nil then begin
if RandomCycles then CycleMode := 2 else CycleMode := 1;
if RandomFrame then FrameMode := 2 else FrameMode := 1;
OldMin := Obj.Actor.MinFrameBlend;
OldMax := Obj.Actor.MaxFrameBlend;
Obj.Actor.MinFrameBlend:=MinFrame;
Obj.Actor.MaxFrameBlend:=MaxFrame;
Obj.AnimationController.Sub_0086F770(Name, CycleMode, FrameMode);
Obj.Actor.MinFrameBlend:=OldMin;
Obj.Actor.MaxFrameBlend:=OldMax;
end;
end;

{ $0064FB68 }
procedure GameObjectMySwitchToTreeAnimationCyclesBlend(const Name:AnsiString;
RandomCycles,RandomFrame,RandomFBCycles,RandomFBFrame:Boolean;
MinFrame,MaxFrame:Integer);
stdcall;
var
  CycleMode: Byte;
  FrameMode: Byte;
  FBCycleMode: Byte;
  FBFrameMode: Byte;
  Obj: TXGameObject;
  OldMin: Integer;
  OldMax: Integer;
begin
if Sub_00705944.Sub_00705D48 then begin
if RandomCycles then CycleMode := 2 else CycleMode := 1;
if RandomFrame then FrameMode := 2 else FrameMode := 1;
if RandomFBCycles then FBCycleMode := 2 else FBCycleMode := 1;
if RandomFBFrame then FBFrameMode := 2 else FBFrameMode := 1;
Obj := ScriptCurGO;
OldMin := Obj.Actor.MinFrameBlend;
OldMax := Obj.Actor.MaxFrameBlend;
Obj.Actor.MinFrameBlend:=MinFrame;
Obj.Actor.MaxFrameBlend:=MaxFrame;
Obj.AnimationController.Sub_0086F894(Name, CycleMode, FrameMode, FBCycleMode, FBFrameMode);
Obj.Actor.MinFrameBlend:=OldMin;
Obj.Actor.MaxFrameBlend:=OldMax;
end;
end;

{ $0064FC30 }
procedure GameObjectSwitchToTreeAnimationCyclesBlendByHandle(Handle:Integer;
const Name:AnsiString;
RandomCycles,RandomFrame,RandomFBCycles,RandomFBFrame:Boolean;
MinFrame,MaxFrame:Integer);
stdcall;
var
  CycleMode: Byte;
  FrameMode: Byte;
  FBCycleMode: Byte;
  FBFrameMode: Byte;
  Obj: TXGameObject;
  OldMin: Integer;
  OldMax: Integer;
begin
Obj := ScriptGO(Handle);
if Obj<>nil then begin
if RandomCycles then CycleMode := 2 else CycleMode := 1;
if RandomFrame then FrameMode := 2 else FrameMode := 1;
if RandomFBCycles then FBCycleMode := 2 else FBCycleMode := 1;
if RandomFBFrame then FBFrameMode := 2 else FBFrameMode := 1;
OldMin := Obj.Actor.MinFrameBlend;
OldMax := Obj.Actor.MaxFrameBlend;
Obj.Actor.MinFrameBlend:=MinFrame;
Obj.Actor.MaxFrameBlend:=MaxFrame;
Obj.AnimationController.Sub_0086F894(Name, CycleMode, FrameMode, FBCycleMode, FBFrameMode);
Obj.Actor.MinFrameBlend:=OldMin;
Obj.Actor.MaxFrameBlend:=OldMax;
end;
end;

{ $0064FCEC }
procedure GameObjectMySwitchToAnimationCyclesBlendDefault(const Name:AnsiString;
MinFrame,MaxFrame:Integer);
stdcall;
var
  Obj: TXGameObject;
  OldMin: Integer;
  OldMax: Integer;
begin
if Sub_00705944.Sub_00705D48 then begin Obj := ScriptCurGO;
OldMin := Obj.Actor.MinFrameBlend;
OldMax := Obj.Actor.MaxFrameBlend;
Obj.Actor.MinFrameBlend:=MinFrame;
Obj.Actor.MaxFrameBlend:=MaxFrame;
Obj.AnimationController.Sub_0086FB08(Name, 0, 0);
Obj.Actor.MinFrameBlend:=OldMin;
Obj.Actor.MaxFrameBlend:=OldMax;
end;
end;

{ $0064FD64 }
procedure GameObjectSwitchToAnimationCyclesBlendDefaultByHandle(Handle:Integer;
const Name:AnsiString;
MinFrame,MaxFrame:Integer);
stdcall;
var
  Obj: TXGameObject;
  OldMin: Integer;
  OldMax: Integer;
begin
Obj := ScriptGO(Handle);
if Obj<>nil then begin
OldMin := Obj.Actor.MinFrameBlend;
OldMax := Obj.Actor.MaxFrameBlend;
Obj.Actor.MinFrameBlend:=MinFrame;
Obj.Actor.MaxFrameBlend:=MaxFrame;
Obj.AnimationController.Sub_0086FB08(Name, 0, 0);
Obj.Actor.MinFrameBlend:=OldMin;
Obj.Actor.MaxFrameBlend:=OldMax;
end;
end;

{ $0064FDD4 }
procedure GameObjectMySwitchToFBAnimationCyclesBlendDefault(const Name:AnsiString;
MinFrame,MaxFrame:Integer);
stdcall;
var
  Obj: TXGameObject;
  OldMin: Integer;
  OldMax: Integer;
begin
if Sub_00705944.Sub_00705D48 then begin Obj := ScriptCurGO;
OldMin := Obj.Actor.MinFrameBlend;
OldMax := Obj.Actor.MaxFrameBlend;
Obj.Actor.MinFrameBlend:=MinFrame;
Obj.Actor.MaxFrameBlend:=MaxFrame;
Obj.AnimationController.Sub_0086F770(Name, 0, 0);
Obj.Actor.MinFrameBlend:=OldMin;
Obj.Actor.MaxFrameBlend:=OldMax;
end;
end;

{ $0064FE4C }
procedure GameObjectSwitchToFBAnimationCyclesBlendDefaultByHandle(Handle:Integer;
const Name:AnsiString;
MinFrame,MaxFrame:Integer);
stdcall;
var
  Obj: TXGameObject;
  OldMin: Integer;
  OldMax: Integer;
begin
Obj := ScriptGO(Handle);
if Obj<>nil then begin
OldMin := Obj.Actor.MinFrameBlend;
OldMax := Obj.Actor.MaxFrameBlend;
Obj.Actor.MinFrameBlend:=MinFrame;
Obj.Actor.MaxFrameBlend:=MaxFrame;
Obj.AnimationController.Sub_0086F770(Name, 0, 0);
Obj.Actor.MinFrameBlend:=OldMin;
Obj.Actor.MaxFrameBlend:=OldMax;
end;
end;

{ $0064FEBC }
procedure GameObjectMySwitchToTreeAnimationCyclesBlendDefault(const Name:AnsiString;
const Min,Max:Integer);
stdcall;
var
  Obj: TXGameObject;
  OldMin: Integer;
  OldMax: Integer;
begin if Sub_00705944.Sub_00705D48 then begin Obj := ScriptCurGO;
OldMin := Obj.Actor.MinFrameBlend;
OldMax := Obj.Actor.MaxFrameBlend;
Obj.Actor.MinFrameBlend:=Min;
Obj.Actor.MaxFrameBlend:=Max;
Obj.AnimationController.Sub_0086F894(Name, 0, 0, 0, 0);
Obj.Actor.MinFrameBlend:=OldMin;
Obj.Actor.MaxFrameBlend:=OldMax;
end;
end;

{ $0064FF38 }
procedure GameObjectSwitchToTreeAnimationCyclesBlendDefaultByHandle(Handle:Integer;
const Name:AnsiString;
MinFrame,MaxFrame:Integer);
stdcall;
var
  Obj: TXGameObject;
  OldMin: Integer;
  OldMax: Integer;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin OldMin := Obj.Actor.MinFrameBlend;
OldMax := Obj.Actor.MaxFrameBlend;
Obj.Actor.MinFrameBlend:=MinFrame;
Obj.Actor.MaxFrameBlend:=MaxFrame;
Obj.AnimationController.Sub_0086F894(Name, 0, 0, 0, 0);
Obj.Actor.MinFrameBlend:=OldMin;
Obj.Actor.MaxFrameBlend:=OldMax;
end;
end;

{ $0064FFAC }
function GetGameObjectDefaultFrameAnimationCyclesNameByHandle(Handle:Integer):AnsiString;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and(Obj.ObjectData.FrameAnimationProperty<>nil)then Result := Obj.ObjectData.FrameAnimationProperty.DefaultFrameAnimationCycles else Result := '';
end;

{ $0064FFF8 }
procedure GameObjectDoFastFrmAnimProgressChildrenByHandle(Handle:Integer);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then Obj.Sub_007C4EA4(Sub_00705944.F4C.Cadencer.Sub_0050B6D4);
end;

{ $00650038 }
procedure GameObjectLocalToAbsoluteByHandle(Handle:Integer;
var X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
  V: TAffineVector;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin V[0]:=X;
V[1]:=Y;
V[2]:=Z;
V := Obj.Sub_004CA538(V);
X := V[0];
Y := V[1];
Z := V[2];
end;
end;

{ $006500A8 }
procedure GameObjectAbsoluteToLocalByHandle(Handle:Integer;
var X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
  V: TAffineVector;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin V[0]:=X;
V[1]:=Y;
V[2]:=Z;
V := Obj.Sub_004CA4F8(V);
X := V[0];
Y := V[1];
Z := V[2];
end;
end;

{ $00650118 }
function GetGameObjectStringPropertyClassificationValueByKey(Handle:Integer;
const Key:AnsiString):AnsiString;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and(Obj.ObjectData.StringProperty<>nil)then Result := Obj.ObjectData.StringProperty.Classification.Values[Key]else Result := '';
end;

{ $00650164 }
function GetGameObjectStringPropertyClassificationValueByIndex(Handle:Integer;
const Index:Integer):AnsiString;
stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if (Obj <> nil) and (Obj.FObjectData.FStringProperty <> nil) and
    (Int64(Cardinal(Index)) < Int64(Obj.FObjectData.FStringProperty.FClassification.Count)) then
    Result := Obj.FObjectData.FStringProperty.FClassification.ValueFromIndex[Index]
  else
    Result := '';
end;

{ $006501E0 }
function GetGameObjectStringPropertyClassificationsCount(Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if (Obj <> nil) and (Obj.FObjectData.FStringProperty <> nil) then
    Result := Obj.FObjectData.FStringProperty.FClassification.Count
  else
    Result := 0;
end;

{ $0065021C }
function GetGameObjectStringPropertyTag(Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and(Obj.ObjectData.StringProperty<>nil)then Result := Obj.ObjectData.StringProperty.StringTag else Result := 0;
end;

{ $00650250 }
function GetGameObjectFrameAnimationSynchronizeOptionByHandle(Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and(Obj.ObjectData.FrameAnimationProperty<>nil)then Result := Integer(PtrInt(Obj.ObjectData.FrameAnimationProperty.FrameAnimationSynchronizeOption)) else Result := 0;
end;

{ $00650288 }
procedure SetGameObjectFrameAnimationSynchronizeOptionByHandle(Handle,Option:Integer);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and(Obj.ObjectData.FrameAnimationProperty<>nil)then Obj.ObjectData.FrameAnimationProperty.FrameAnimationSynchronizeOption:=TXFrameAnimationSynchronizeOption(Option);
end;

{ $006502BC }
function GetGameObjectActorIndexByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Sub_007C749C(Obj) else Result := 0;
end;

{ $006502E0 }
procedure SetGameObjectActorIndexByHandle(gohandle:Integer;aindex:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007C74AC(aindex);
end;

{ $00650300 }
function GetGameObjectInLoadStateNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.ObjectData.StateMachineProperty.InLoadStateName else Result := '';
end;

{ $00650340 }
procedure SetGameObjectInLoadStateNameByHandle(gohandle:Integer;state:AnsiString);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
begin
 Owner0 := ScriptGO(gohandle);
 if Owner0<>nil then begin
 Owner0.ObjectData.StateMachineProperty.InLoadStateName:=state;
 end;
 Missing:
 ;
end;

{ $006503A4 }
procedure SetGameObjectTrackPointOnStateExtPointReached(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F68:=state;
end;

{ $006503D4 }
function GetGameObjectTrackPointOnStateExtPointReached(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F68;
end;

{ $00650404 }
procedure SetGameObjectTrackPointPresetFBAnimationByHandle(gohandle:Integer;const aanim:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F120:=aanim;
end;

{ $00650434 }
function GetGameObjectTrackPointPresetFBAnimationByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F120 else Result := '';
end;

{ $00650474 }
procedure SetGameObjectTrackPointOnStatePresetSwitchReached(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F118:=state;
end;

{ $006504A4 }
function GetGameObjectTrackPointOnStatePresetSwitchReached(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F118;
end;

{ $006504D4 }
procedure SetGameObjectTrackPointExtPointEnabled(gohandle:Integer;enabled:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).Sub_007D23CC(enabled);
end;

{ $006504FC }
function GetGameObjectTrackPointExtPointEnabled(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F1C;
end;

{ $00650524 }
procedure SetGameObjectTrackPointCurrentPresetByHandle(gohandle:Integer;const apreset:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).Sub_007D2144(Sub_00705944.F4C.Resource.TrackPointLibrary.Sub_00872708(apreset));
end;

{ $00650568 }
function GetGameObjectTrackPointCurrentPresetByHandle(Handle:Integer):AnsiString;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and(TXTrackPoint(Obj.FField0495).FEC<>nil)then Result := TXTrackPoint(Obj.FField0495).FEC.FName;
end;

{ $006505AC }
procedure SetGameObjectTrackPointNewPresetByHandle(gohandle:Integer;const apreset:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).Sub_007D20F8(Sub_00705944.F4C.Resource.TrackPointLibrary.Sub_00872708(apreset));
end;

{ $006505F0 }
function GetGameObjectTrackPointNewPresetByHandle(Handle:Integer):AnsiString;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and(TXTrackPoint(Obj.FField0495).F11C<>nil)then Result := TXTrackPoint(Obj.FField0495).F11C.FName;
end;

{ $00650634 }
procedure SetGameObjectTrackPointPresetForceUpdate(Handle:Integer);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and(TXTrackPoint(Obj.FField0495).FEC<>nil)then TXTrackPoint(Obj.FField0495).Sub_007D4714;
end;

{ $00650668 }
procedure SetGameObjectTrackPointExtPoint(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Vector1: TAffineVector;
begin
 Owner0 := ScriptGO(gohandle);
 if Owner0=nil then goto Missing;
 Vector1 := Sub_004A2188(x, y, z);
 TXTrackPoint(Owner0.FField0495).Sub_007D23D8(Vector1);
 Missing:
 ;
end;

{ $006506A8 }
procedure GetGameObjectTrackPointExtPoint(Handle:Integer;var OutX,OutY,OutZ:Single);stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if Obj <> nil then
  begin
    OutX := TXTrackPoint(Obj.FField0495).F10[0];
    OutY := TXTrackPoint(Obj.FField0495).F10[1];
    OutZ := TXTrackPoint(Obj.FField0495).F10[2];
  end;
end;

{ $006506E0 }
procedure GameObjectDoRayCastTerrainByHandle(gohandle:Integer);stdcall;
label
  Missing;
var
  Value0: TXGameObject;
begin
 Value0 := ScriptGO(gohandle);
 if (Value0=nil) then goto Missing;
 Value0.Field0379:=False;
 Value0.Sub_007CBA68(True);
 Missing:
 ;
end;

{ $00650708 }
procedure GameObjectMyDoRayCastTerrain();stdcall;
label
  Missing;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 ScriptCurGO.Field0379:=False;
 ScriptCurGO.Sub_007CBA68(True);
 Missing:
 ;
end;

{ $0065073C }
procedure GameObjectMyFriendCollidedObjectsExecState(Tag:Integer;
const State:AnsiString);
stdcall;
var
  Other: TXGameObject;
  StateIndex: Integer;
  Player: Pointer;
  OtherPlayer: Pointer;
  I: Integer;
begin StateIndex := -1;
if Sub_00705944.Sub_00705D48 then begin Player := ScriptCurGO.OwnerPlayer;
for I := Sub_007CE3C0(ScriptCurGO)-1 downto 0 do begin Other:=ScriptCurGO.Sub_007CE3CC(I);
OtherPlayer := Other.OwnerPlayer;
if Other.Sub_007C7EAC and(Other.CollidedTag=Tag)and((OtherPlayer=Player)or TXPlayer(Player).Sub_0078EB78(OtherPlayer))then begin if SameText(TXStateMachine(Other.ObjectData.StateMachineProperty.FStateMachine).Sub_00863E74(StateIndex), State)then Other.Sub_007CA4F8(StateIndex)else begin StateIndex := TXStateMachine(Other.ObjectData.StateMachineProperty.FStateMachine).Sub_00863C3C(State);
Other.Sub_007CA4F8(StateIndex);
end;
end;
end;
end;
end;

{ $00650864 }
{ (script: game objects of the same category and an allied owner, children of the object: set their state by name) }
procedure Sub_00650864(Handle: Integer; Kind: Integer; const S: AnsiString); stdcall;
var
  Idx, I: Integer;
  O, It: TXGameObject;
  A, B: TObject;
begin
  Idx := -1;
  O := ScriptGO(Handle);
  if O = nil then Exit;
  A := O.FOwnerPlayer;
  for I := O.Sub_007CE3C0 - 1 downto 0 do
  begin
    It := O.Sub_007CE3CC(I);
    B := It.FOwnerPlayer;
    if It.Sub_007C7EAC and (It.FCollidedTag = Kind) and ((A = B) or TXPlayer(A).Sub_0078EB78(TXPlayer(B))) then
    begin
      if SameText(It.FObjectData.FStateMachineProperty.FStateMachine.Sub_00863E74(Idx), S) then
        It.Sub_007CA4F8(Idx)
      else
      begin
        Idx := It.FObjectData.FStateMachineProperty.FStateMachine.Sub_00863C3C(S);
        It.Sub_007CA4F8(Idx);
      end;
    end;
  end;
end;

{ $00650980 }
{ nested routine of 0x6509C0: the first active game object up the parent chain (stops below a non-game-object parent) }
function Sub_00650980(X: TXGameObject): TXGameObject;
var
  P: TOSWBaseSceneObject;
begin
  P := X.FParent;
  if (P <> nil) and (P is TXGameObject) then
  begin
    if X.FActive then
      Result := X
    else
      Result := Sub_00650980(TXGameObject(P));
  end
  else
    Result := X;
end;

{ $006509C0 }
{ GetGameObjectRootHandleByHandle }
function Sub_006509C0(Handle: Integer): Integer; stdcall;
var
  X: TXGameObject;
begin
  X := ScriptGO(Handle);
  if X <> nil then
    Result := Integer(PtrInt(Sub_00650980(X)))
  else
    Result := 0;
end;

{ $006509E8 }
procedure SetGameObjectRayCastNormalizeFrameChangedByHandle(Handle: Integer; Mode: Boolean); stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if Obj = nil then Exit;
  if Mode then
  begin
    TMethod(Obj.FField0544).Data := Obj;
    TMethod(Obj.FField0544).Code := @TXGameObject.Sub_007CF4DC;
  end
  else
  begin
    TMethod(Obj.FField0544).Code := nil;
    TMethod(Obj.FField0544).Data := nil;
  end;
end;

{ $00650A28 }
procedure SetGameObjectMyRayCastNormalizeFrameChanged(Mode: Boolean); stdcall;
var
  Owner: TXGameObject;
begin
  if not Sub_00705944.Sub_00705D48 then Exit;
  if Mode then
  begin
    Owner := ScriptCurGO;
    TMethod(ScriptCurGO.FField0544).Data := Owner;
    TMethod(ScriptCurGO.FField0544).Code := @TXGameObject.Sub_007CF4DC;
  end
  else
  begin
    TMethod(ScriptCurGO.FField0544).Code := nil;
    TMethod(ScriptCurGO.FField0544).Data := nil;
  end;
end;

{ $00650A88 }
function GetGameObjectRayCastNormalizeFrameChangedByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Assigned(Obj.FField0544) else Result := False;
end;

{ $00650AB0 }
function GetGameObjectMyRayCastNormalizeFrameChanged():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Assigned(ScriptCurGO.FField0544) else Result := False;
end;

{ $00650AD8 }
procedure GameObjectDoRayCastNormalize(gohandle:Integer;useanimation:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007CEF80(Sub_007C772C(Obj), useanimation);
end;

{ $00650B08 }
procedure GameObjectMyDoRayCastNormalize(useanimation:Boolean);stdcall;
label
  Missing;
var
  Value0: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 ScriptCurGO.Sub_007CEF80(Sub_007C772C(ScriptCurGO), useanimation);
 Missing:
 ;
end;

{ $00650B40 }
procedure SetGameObjectPCBFullProgressByHandle(Handle:Integer;
const FullProgress:Boolean);
stdcall;
var
  Obj: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin Obj := ScriptGO(Handle);
Behaviour := nil;
if Obj<>nil then Behaviour := TXProgressChildrenBehaviour(Sub_004C4A80(Obj.GetBehaviours, TXProgressChildrenBehaviour));
if Behaviour<>nil then Behaviour.FFullProgress:=FullProgress;
end;

{ $00650B7C }
function GetGameObjectPCBFullProgressByHandle(Handle:Integer):Boolean;
stdcall;
var
  Obj: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin Obj := ScriptGO(Handle);
Behaviour := nil;
if Obj<>nil then Behaviour := TXProgressChildrenBehaviour(Sub_004C4A80(Obj.GetBehaviours, TXProgressChildrenBehaviour));
if Behaviour<>nil then Result := Behaviour.FFullProgress else Result := False;
end;

{ $00650BB8 }
function GameObjectPCBAddPOByHandle(Handle:Integer;
const Go:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin Obj := ScriptGO(Handle);
Result := 0;  { the native returns an unset stack slot }
Behaviour := nil;
if Obj<>nil then Behaviour := TXProgressChildrenBehaviour(Sub_004C4A80(Obj.GetBehaviours, TXProgressChildrenBehaviour));
if(Behaviour<>nil)and(ScriptGO(Go)<>nil)then Behaviour.Sub_00614EA0(TObject(PtrInt(Go)));
end;

{ $00650C14 }
procedure GameObjectPCBDeletePOByHandle(Handle:Integer;
const Index:Integer);
stdcall;
var
  Obj: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin Obj := ScriptGO(Handle);
Behaviour := nil;
if Obj<>nil then Behaviour := TXProgressChildrenBehaviour(Sub_004C4A80(Obj.GetBehaviours, TXProgressChildrenBehaviour));
if Behaviour<>nil then Behaviour.Sub_00614EAC(Index);
end;

{ $00650C50 }
function GameObjectPCBRemovePOByHandle(Handle:Integer;
const Go:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin Obj := ScriptGO(Handle);
Result := 0;  { the native returns the caller's ESI }
Behaviour := nil;
if Obj<>nil then Behaviour := TXProgressChildrenBehaviour(Sub_004C4A80(Obj.GetBehaviours, TXProgressChildrenBehaviour));
if Behaviour<>nil then Behaviour.Sub_00614EB8(TObject(PtrInt(Go)));
end;

{ $00650C90 }
procedure GameObjectPCBClearPOByHandle(Handle:Integer);
stdcall;
var
  Obj: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin Obj := ScriptGO(Handle);
Behaviour := nil;
if Obj<>nil then Behaviour := TXProgressChildrenBehaviour(Sub_004C4A80(Obj.GetBehaviours, TXProgressChildrenBehaviour));
if Behaviour<>nil then Behaviour.Sub_00614EC4;
end;

{ $00650CCC }
function GameObjectPCBCountPOByHandle(Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin Obj := ScriptGO(Handle);
Behaviour := nil;
if Obj<>nil then Behaviour := TXProgressChildrenBehaviour(Sub_004C4A80(Obj.GetBehaviours, TXProgressChildrenBehaviour));
if Behaviour<>nil then Result := Behaviour.Sub_00614ED0 else Result := 0;
end;

{ $00650D0C }
function GameObjectPCBIndexOfPOByHandle(Handle:Integer;
const Go:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin Obj := ScriptGO(Handle);
Behaviour := nil;
if Obj<>nil then Behaviour := TXProgressChildrenBehaviour(Sub_004C4A80(Obj.GetBehaviours, TXProgressChildrenBehaviour));
if(Behaviour<>nil)and(ScriptGO(Go)<>nil)then Result := Behaviour.Sub_00614ED8(TObject(PtrInt(Go)))else Result := -1;
end;

{ $00650D68 }
function GameObjectPCBGetPOByHandle(Handle:Integer;
const Index:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin Obj := ScriptGO(Handle);
Behaviour := nil;
if Obj<>nil then Behaviour := TXProgressChildrenBehaviour(Sub_004C4A80(Obj.GetBehaviours, TXProgressChildrenBehaviour));
if Behaviour<>nil then Result := Integer(PtrInt(Behaviour.Sub_006148CC(Index)))else Result := 0;
end;

{ $00650DB0 }
procedure GameObjectPFXProgressModeByHandle(Handle:Integer;
const ManagerName,Key,Value:AnsiString);
stdcall;
var
  Obj: TXGameObject;
  Effect: TObject;
begin
Obj := ScriptGO(Handle);
if Obj<>nil then begin
Effect := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, Obj, ManagerName, Key);
if Effect is TOSWSourcePFXEffect then TOSWSourcePFXEffect(Effect).ProgressMode:=Sub_00888B3C(Value, TOSWSourcePFXProgressMode(0));
end;
end;

{ $00650E0C }
procedure GameObjectPFXMinExpInitSpeedByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;minexpinitspeed:Single);stdcall;
label
  Missing;
var
  Owner0: TObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TObject(Owner0) is TOSWSourcePFXEffect);
 if not (Value1) then goto Missing;
 TOSWSourcePFXEffect(Owner0).MinExpInitSpeed:=minexpinitspeed;
 Missing:
 ;
end;

{ $00650E60 }
procedure GameObjectPFXMaxExpInitSpeedByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;maxexpinitspeed:Single);stdcall;
label
  Missing;
var
  Owner0: TObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TObject(Owner0) is TOSWSourcePFXEffect);
 if not (Value1) then goto Missing;
 TOSWSourcePFXEffect(Owner0).MaxExpInitSpeed:=maxexpinitspeed;
 Missing:
 ;
end;

{ $00650EB4 }
procedure GameObjectPFXExpNumbParticlesByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;expnumbparticles:Integer);stdcall;
label
  Missing;
var
  Owner0: TObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TObject(Owner0) is TOSWSourcePFXEffect);
 if not (Value1) then goto Missing;
 TOSWSourcePFXEffect(Owner0).ExpNumbParticles:=expnumbparticles;
 Missing:
 ;
end;

{ $00650F08 }
procedure GameObjectPFXSleepTimeByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;sleeptime:Single);stdcall;
label
  Missing;
var
  Owner0: TObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TObject(Owner0) is TOSWSourcePFXEffect);
 if not (Value1) then goto Missing;
 TOSWSourcePFXEffect(Owner0).SleepTime:=sleeptime;
 Missing:
 ;
end;

{ $00650F5C }
procedure MyGameObjectPFXProgressMode(const ManagerName,Key,Value:AnsiString);
stdcall;
var
  Obj: TXGameObject;
  Effect: TObject;
begin
if Sub_00705944.Sub_00705D48 then Obj := ScriptCurGO else Obj := nil;
if Obj<>nil then begin
Effect := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, Obj, ManagerName, Key);
if Effect is TOSWSourcePFXEffect then TOSWSourcePFXEffect(Effect).ProgressMode:=Sub_00888B3C(Value, TOSWSourcePFXProgressMode(0));
end;
end;

{ $00650FC8 }
procedure MyGameObjectPFXMinExpInitSpeed(const managername:AnsiString;const key:AnsiString;minexpinitspeed:Single);stdcall;
label
  Missing,Branch1,Branch2;
var
  Value0: Boolean;
  Owner1: TObject;
  Value2: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 Owner1 := ScriptCurGO;
 goto Branch1;
 Missing:
 Owner1 := nil;
 Branch1:
 if TXGameObject(Owner1)=nil then goto Branch2;
 Owner1 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner1), managername, key);
 Value2 := (TObject(Owner1) is TOSWSourcePFXEffect);
 if not (Value2) then goto Branch2;
 TOSWSourcePFXEffect(Owner1).MinExpInitSpeed:=minexpinitspeed;
 Branch2:
 ;
end;

{ $0065102C }
procedure MyGameObjectPFXMaxExpInitSpeed(const managername:AnsiString;const key:AnsiString;maxexpinitspeed:Single);stdcall;
label
  Missing,Branch1,Branch2;
var
  Value0: Boolean;
  Owner1: TObject;
  Value2: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 Owner1 := ScriptCurGO;
 goto Branch1;
 Missing:
 Owner1 := nil;
 Branch1:
 if TXGameObject(Owner1)=nil then goto Branch2;
 Owner1 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner1), managername, key);
 Value2 := (TObject(Owner1) is TOSWSourcePFXEffect);
 if not (Value2) then goto Branch2;
 TOSWSourcePFXEffect(Owner1).MaxExpInitSpeed:=maxexpinitspeed;
 Branch2:
 ;
end;

{ $00651090 }
procedure MyGameObjectPFXExpNumbParticles(const managername:AnsiString;const key:AnsiString;expnumbparticles:Integer);stdcall;
label
  Missing,Branch1,Branch2;
var
  Value0: Boolean;
  Owner1: TObject;
  Value2: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 Owner1 := ScriptCurGO;
 goto Branch1;
 Missing:
 Owner1 := nil;
 Branch1:
 if TXGameObject(Owner1)=nil then goto Branch2;
 Owner1 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner1), managername, key);
 Value2 := (TObject(Owner1) is TOSWSourcePFXEffect);
 if not (Value2) then goto Branch2;
 TOSWSourcePFXEffect(Owner1).ExpNumbParticles:=expnumbparticles;
 Branch2:
 ;
end;

{ $006510F4 }
procedure MyGameObjectPFXSleepTime(const managername:AnsiString;const key:AnsiString;sleeptime:Single);stdcall;
label
  Missing,Branch1,Branch2;
var
  Value0: Boolean;
  Owner1: TObject;
  Value2: Boolean;
begin
 Value0 := Sub_00705944.Sub_00705D48;
 if not (Value0) then goto Missing;
 Owner1 := ScriptCurGO;
 goto Branch1;
 Missing:
 Owner1 := nil;
 Branch1:
 if TXGameObject(Owner1)=nil then goto Branch2;
 Owner1 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner1), managername, key);
 Value2 := (TObject(Owner1) is TOSWSourcePFXEffect);
 if not (Value2) then goto Branch2;
 TOSWSourcePFXEffect(Owner1).SleepTime:=sleeptime;
 Branch2:
 ;
end;

{ $00651158 }
function GameObjectGetTrackPointMoveDistanceToEndByHandle(gohandle:Integer):Single;stdcall;
label
  Missing,Branch1;
var
  Owner0: TXGameObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohandle);
 Value1 := TXTrackPoint(Owner0.FField0495).Sub_007D1CF8;
 if (Value1) then goto Missing;
 Result := 0;
 goto Branch1;
 Missing:
 Result := TXTrackPoint(Owner0.FField0495).FF4;
 Branch1:
 ;
end;

{ $0065119C }
function GameObjectGetTrackPointMoveDistanceToAlignByHandle(gohandle:Integer):Single;stdcall;
label
  Missing,Branch1;
var
  Owner0: TXGameObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohandle);
 Value1 := TXTrackPoint(Owner0.FField0495).Sub_007D1CF8;
 if (Value1) then goto Missing;
 Result := 0;
 goto Branch1;
 Missing:
 Result := TXTrackPoint(Owner0.FField0495).FF8;
 Branch1:
 ;
end;

{ $006511E0 }
procedure SetGameObjectAlignmentToFlagmanByHandle(gohandle:Integer;aenabled:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F114:=aenabled;
end;

{ $00651208 }
function GetGameObjectAlignmentToFlagmanByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F114 else Result := False;
end;

{ $00651230 }
procedure GameObjectChildToParent(Handle:Integer);stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if Obj <> nil then GameObjectChildToParentDo(Obj);
end;

{ $00651370 }
procedure GameObjectMyChildToParent;stdcall;
begin
  if Sub_00705944.Sub_00705D48 then GameObjectChildToParentDo(ScriptCurGO);
end;

{ $006514B0 }
function IsGameObjectWithTLF(Handle:Integer):Boolean;
stdcall;
var
  Obj: TXGameObject;
  A: TXBaseActor;
begin
  Obj := ScriptGO(Handle);
  if Obj <> nil then
  begin
    A := TXBaseActor(Obj.Sub_007C76A8);
    Result := (Ord(A.FReference) = 3) and (A.FTransformationFrameList.Sub_004F8010 > 0);
  end
  else
    Result := False;
end;

{ $006514F4 }
procedure GameObjectTLFToMatrix(gohandle:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007CF588;
end;

{ $00651514 }
procedure GameObjectTLFAnimationStop(gohandle:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007CF808;
end;

{ $00651534 }
procedure AssignTrackPointFromParent(gohandle:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007CF89C;
end;

{ $00651554 }
procedure SetGameObjectUniform1f(const Handle:Integer;
const Index:Integer;
F:Single;
Children:Boolean);
stdcall;
var
  Obj: TXGameObject;
  Child: TXGameObject;
  J: Integer;
begin
Obj := ScriptGO(Handle);
if Obj<>nil then begin
if(Obj.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Obj.DynamicUniformsValue))then Sub_00858DB0(Sub_008590E0(Obj.DynamicUniformsValue, Index), F);
if Children then for J := 1 to Obj.Sub_004C9D90-1 do begin
Child:=TXGameObject(Obj.Sub_004C9D70( J));
if(Child.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Child.DynamicUniformsValue))then Sub_00858DB0(Sub_008590E0(Child.DynamicUniformsValue, Index), F);
end;
end;
end;

{ $00651610 }
procedure SetGameObjectMyUniform1f(const Index:Integer;
F:Single;
Children:Boolean);
stdcall;
var
  Obj: TXGameObject;
  Child: TXGameObject;
  J: Integer;
begin
if Sub_00705944.Sub_00705D48 then begin Obj := ScriptCurGO;
if Obj<>nil then begin
if(Obj.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Obj.DynamicUniformsValue))then Sub_00858DB0(Sub_008590E0(Obj.DynamicUniformsValue, Index), F);
if Children then for J := 1 to Obj.Sub_004C9D90-1 do begin
Child:=TXGameObject(Obj.Sub_004C9D70( J));
if(Child.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Child.DynamicUniformsValue))then Sub_00858DB0(Sub_008590E0(Child.DynamicUniformsValue, Index), F);
end;
end;
end;
end;

{ $006516DC }
procedure SetGameObjectUniform4f(const Handle:Integer;
const Index:Integer;
X,Y,Z,W:Single;
Children:Boolean);
stdcall;
var
  Obj: TXGameObject;
  Child: TXGameObject;
  J: Integer;
  Value: TVector;
begin
Obj := ScriptGO(Handle);
if Obj<>nil then begin
Value := Sub_004A21E8(X, Y, Z, W);
if(Obj.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Obj.DynamicUniformsValue))then Sub_00858DD4(Sub_008590E0(Obj.DynamicUniformsValue, Index), Value);
if Children then for J := 1 to Obj.Sub_004C9D90-1 do begin
Child:=TXGameObject(Obj.Sub_004C9D70( J));
if(Child.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Child.DynamicUniformsValue))then Sub_00858DD4(Sub_008590E0(Child.DynamicUniformsValue, Index), Value);
end;
end;
end;

{ $006517AC }
procedure SetGameObjectMyUniform4f(const Index:Integer;
X,Y,Z,W:Single;
Children:Boolean);
stdcall;
var
  Obj: TXGameObject;
  Child: TXGameObject;
  J: Integer;
  Value: TVector;
begin
if Sub_00705944.Sub_00705D48 then begin Obj := ScriptCurGO;
if Obj<>nil then begin
Value := Sub_004A21E8(X, Y, Z, W);
if(Obj.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Obj.DynamicUniformsValue))then Sub_00858DD4(Sub_008590E0(Obj.DynamicUniformsValue, Index), Value);
if Children then for J := 1 to Obj.Sub_004C9D90-1 do begin
Child:=TXGameObject(Obj.Sub_004C9D70( J));
if(Child.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Child.DynamicUniformsValue))then Sub_00858DD4(Sub_008590E0(Child.DynamicUniformsValue, Index), Value);
end;
end;
end;
end;

{ $0065188C }
procedure SetGameObjectUniform1fByHandle(const Handle:Integer;
const Index:Integer;
F:Single;
Children:Boolean);
stdcall;
var
  Obj: TXGameObject;
  Child: TXGameObject;
  J: Integer;
begin
Obj := ScriptGO(Handle);
if Obj<>nil then begin
if(Obj.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Obj.DynamicUniformsValue))then Sub_00858DB0(Sub_008590E0(Obj.DynamicUniformsValue, Index), F);
if Children then for J := 1 to Obj.Sub_004C9D90-1 do begin
Child:=TXGameObject(Obj.Sub_004C9D70( J));
if(Child.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Child.DynamicUniformsValue))then Sub_00858DB0(Sub_008590E0(Child.DynamicUniformsValue, Index), F);
end;
end;
end;

{ $00651948 }
function GetGameObjectUniform1fByHandle(Handle,Index:Integer):Single;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and(Obj.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Obj.DynamicUniformsValue))then Result := Sub_00858DE4(Sub_008590E0(Obj.DynamicUniformsValue, Index)) else Result := 0;
end;

{ $006519A8 }
procedure SetGameObjectUniform3fByHandle(const Handle:Integer;
const Index:Integer;
X,Y,Z:Single;
Children:Boolean);
stdcall;
var
  Obj: TXGameObject;
  Child: TXGameObject;
  J: Integer;
begin
Obj := ScriptGO(Handle);
if Obj<>nil then begin
if(Obj.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Obj.DynamicUniformsValue))then TXLightShader(Sub_008590E0(Obj.DynamicUniformsValue, Index)).Sub_00858DC0(Sub_004A2144(X, Y, Z));
if Children then for J := 1 to Obj.Sub_004C9D90-1 do begin
Child:=TXGameObject(Obj.Sub_004C9D70( J));
if(Child.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Child.DynamicUniformsValue))then TXLightShader(Sub_008590E0(Child.DynamicUniformsValue, Index)).Sub_00858DC0(Sub_004A2144(X, Y, Z));
end;
end;
end;

{ $00651A8C }
procedure GetGameObjectUniform3fByHandle(Handle,Index:Integer;
var X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
  V: TAffineVector;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and(Obj.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Obj.DynamicUniformsValue))then V := TXLightShader(Sub_008590E0(Obj.DynamicUniformsValue, Index)).Sub_00858DF0 else V := NullVector;
X := V[0];
Y := V[1];
Z := V[2];
end;

{ $00651B14 }
procedure SetGameObjectUniform4fByHandle(const Handle:Integer;
const Index:Integer;
X,Y,Z,W:Single;
Children:Boolean);
stdcall;
var
  Obj: TXGameObject;
  Child: TXGameObject;
  J: Integer;
begin
Obj := ScriptGO(Handle);
if Obj<>nil then begin
if(Obj.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Obj.DynamicUniformsValue))then Sub_00858DD4(Sub_008590E0(Obj.DynamicUniformsValue, Index), Sub_004A21E8(X, Y, Z, W));
if Children then for J := 1 to Obj.Sub_004C9D90-1 do begin
Child:=TXGameObject(Obj.Sub_004C9D70( J));
if(Child.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Child.DynamicUniformsValue))then Sub_00858DD4(Sub_008590E0(Child.DynamicUniformsValue, Index), Sub_004A21E8(X, Y, Z, W));
end;
end;
end;

{ $00651BFC }
procedure GetGameObjectUniform4fByHandle(Handle,Index:Integer;
var X,Y,Z,W:Single);
stdcall;
var
  Obj: TXGameObject;
  V: TVector;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and(Obj.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Obj.DynamicUniformsValue))then V := Sub_00858E04(Sub_008590E0(Obj.DynamicUniformsValue, Index)) else V := NullHmgVector;
X := V[0];
Y := V[1];
Z := V[2];
W := V[3];
end;

{ $00651C88 }
function GetGameObjectCIAvoidPointMaxAngleByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if (Obj<>nil) and (Obj.Field0169) then Result := TXCollisionInertia(Obj.CollisionInertia).F34 else Result := 45.0;
end;

{ $00651CC4 }
procedure SetGameObjectCIAvoidPointMaxAngleByHandle(gohandle:Integer;maxangle:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if (Obj<>nil) and (Obj.Field0169) then TXCollisionInertia(Obj.CollisionInertia).F34:=maxangle;
end;

{ $00651CF4 }
function GetGameObjectCIMassByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if (Obj<>nil) and (Obj.Field0169) then Result := TXCollisionInertia(Obj.CollisionInertia).FC else Result := 0.0;
end;

{ $00651D30 }
procedure SetGameObjectCIMassByHandle(gohandle:Integer;mass:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if (Obj<>nil) and (Obj.Field0169) then TXCollisionInertia(Obj.CollisionInertia).FC:=mass;
end;

{ $00651D60 }
function GetGameObjectCIIntersectRadiusByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if (Obj<>nil) and (Obj.Field0169) then Result := TXCollisionInertia(Obj.CollisionInertia).F10 else Result := 0.0;
end;

{ $00651D9C }
procedure SetGameObjectCIIntersectRadiusByHandle(gohandle:Integer;radius:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if (Obj<>nil) and (Obj.Field0169) then TXCollisionInertia(Obj.CollisionInertia).F10:=radius;
end;

{ $00651DCC }
function GetGameObjectCIMovableByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if (Obj<>nil) and (Obj.Field0169) then Result := TXCollisionInertia(Obj.CollisionInertia).F8 else Result := False;
end;

{ $00651DFC }
procedure SetGameObjectCIMovableByHandle(gohandle:Integer;movable:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if (Obj<>nil) and (Obj.Field0169) then TXCollisionInertia(Obj.CollisionInertia).F8:=movable;
end;

{ $00651E2C }
function GetGameObjectCIMaxCollideCounterByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if (Obj<>nil) and (Obj.Field0169) then Result := TXCollisionInertia(Obj.CollisionInertia).F38 else Result := 0;
end;

{ $00651E5C }
procedure SetGameObjectCIMaxCollideCounterByHandle(gohandle:Integer;maxcollidecounter:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if (Obj<>nil) and (Obj.Field0169) then TXCollisionInertia(Obj.CollisionInertia).F38:=maxcollidecounter;
end;

{ $00651E8C }
function GetGameObjectCIMaxProcessObjectByHandle(hnd:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(hnd);
 if (Obj<>nil) and (Obj.Field0169) then Result := TXCollisionInertia(Obj.CollisionInertia).F40 else Result := 0;
end;

{ $00651EBC }
procedure SetGameObjectCIMaxProcessObjectByHandle(hnd:Integer;val:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(hnd);
 if (Obj<>nil) and (Obj.Field0169) then TXCollisionInertia(Obj.CollisionInertia).F40:=val;
end;

{ $00651EEC }
function GetGameObjectCollisionInertiaByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Field0169 else Result := False;
end;

{ $00651F10 }
procedure SetGameObjectCollisionInertiaByHandle(gohandle:Integer;collisioninertia:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007CFA24(collisioninertia);
end;

{ $00651F30 }
function GetGameObjectRayCastIntersectEnabledByHandle(gohnd:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then Result := Obj.Sub_007CCFF8 else Result := False;
end;

{ $00651F54 }
procedure SetGameObjectRayCastIntersectEnabledByHandle(const Handle:Integer;
Value:Boolean);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and Sub_00846754(Obj.ObjectData, Obj.ObjectData.CollisionMeshProperty)then Obj.ObjectData.CollisionMeshProperty.RayCastIntersect:=Value;
end;

{ $00651F98 }
function GetGameObjectBoundingModeByHandle(const Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and(Obj.TagObject is TXSpaceChild)then Result := TXSpaceChild(Obj.TagObject).FBoundingMode else Result := 0;
end;

{ $00651FD8 }
procedure SetGameObjectBoundingModeByHandle(gohnd:Integer;val:Integer);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohnd);
 if Owner0=nil then goto Missing;
 Value1 := (Owner0.TagObject is TXSpaceChild);
 if not (Value1) then goto Missing;
 TXSpaceChild(Owner0.TagObject).SetBoundingMode(val);
 TXSpaceChild(Owner0.TagObject).UpdateSectors;
 Missing:
 ;
end;

{ $00652024 }
function GetGameObjectBoundingDataByHandle(const Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and(Obj.TagObject is TXSpaceChild)then Result := TXSpaceChild(Obj.TagObject).FBoundingData else Result := 0;
end;

{ $00652064 }
procedure SetGameObjectBoundingDataByHandle(gohnd:Integer;val:Integer);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohnd);
 if Owner0=nil then goto Missing;
 Value1 := (Owner0.TagObject is TXSpaceChild);
 if not (Value1) then goto Missing;
 TXSpaceChild(Owner0.TagObject).SetBoundingData(val);
 TXSpaceChild(Owner0.TagObject).UpdateSectors;
 Missing:
 ;
end;

{ $006520B0 }
function GetGameObjectBoundingSpaceByHandle(const Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and(Obj.TagObject is TXSpaceChild)then Result := TXSpaceChild(Obj.TagObject).FBoundingSpace else Result := 0;
end;

{ $006520F0 }
procedure SetGameObjectBoundingSpaceByHandle(gohnd:Integer;val:Integer);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohnd);
 if Owner0=nil then goto Missing;
 Value1 := (Owner0.TagObject is TXSpaceChild);
 if not (Value1) then goto Missing;
 TXSpaceChild(Owner0.TagObject).SetBoundingSpace(val);
 TXSpaceChild(Owner0.TagObject).UpdateSectors;
 Missing:
 ;
end;

{ $0065213C }
procedure GetGameObjectCustomBoundingAABBByHandle(const Handle:Integer;
var MinX,MinY,MinZ,MaxX,MaxY,MaxZ:Single);
stdcall;
var
  Obj: TXGameObject;
  C: TXSpaceChild;
begin
  Obj := ScriptGO(Handle);
  if (Obj <> nil) and (Obj.FTagObject is TXSpaceChild) then
  begin
    C := TXSpaceChild(Obj.FTagObject);
    MinX := C.FBoundsMin[0];
    MinY := C.FBoundsMin[1];
    MinZ := C.FBoundsMin[2];
    MaxX := C.FBoundsMax[0];
    MaxY := C.FBoundsMax[1];
    MaxZ := C.FBoundsMax[2];
  end
  else
  begin
    MinX := 0;
    MinY := 0;
    MinZ := 0;
    MaxX := 0;
    MaxY := 0;
    MaxZ := 0;
  end;
end;

{ $006521D0 }
procedure SetGameObjectCustomBoundingAABBByHandle(const Handle:Integer;
const MinX,MinY,MinZ,MaxX,MaxY,MaxZ:Single);
stdcall;
var
  Obj: TXGameObject;
  Box: TXSpaceAABB;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and(Obj.TagObject is TXSpaceChild)then begin Box.Min[0]:=MinX;
Box.Min[1]:=MinY;
Box.Min[2]:=MinZ;
Box.Max[0]:=MaxX;
Box.Max[1]:=MaxY;
Box.Max[2]:=MaxZ;
TXSpaceChild(Obj.TagObject).SetBox(Box);
TXSpaceChild(Obj.TagObject).UpdateSectors;
end;
end;

{ $00652244 }
function GetGameObjectRayCastAABBByHandle(Handle: Integer; X1, Y1, Z1, X2, Y2, Z2: Single): Boolean; stdcall;
var
  Obj: TXGameObject;
  RayStart, RayVector: TAffineVector;
  AABB: TAABB;
  BB: THmgBoundingBox;
  C: TXSpaceChild;
  Proxy: TXLODProxyActor;
begin
  Result := False;
  Obj := ScriptGO(Handle);
  if (Obj = nil) or not (Obj.FTagObject is TXSpaceChild) then Exit;
  RayStart := Sub_004A2144(X1, Y1, Z1);
  RayVector := Sub_004A2144(X2, Y2, Z2);
  C := TXSpaceChild(Obj.FTagObject);
  if C.FBoundingData = 1 then
    BB := THmgBoundingBox(C.Cube)
  else
  begin
    Proxy := Obj.FActor;
    if (Ord(Proxy.FMasterObject.FReference) = 2) or
      ((Ord(Proxy.FMasterObject.FReference) = 0) and (Proxy.Sub_0056A530 - 1 <= 0)) then
      AABB := Obj.Sub_004CA740
    else
      Proxy.FMasterObject.Sub_005658F4(Proxy.FLOD).Sub_005624F4(Obj.Sub_007C772C, AABB.Min, AABB.Max);
    BB := Sub_004C5390(AABB);
    Sub_004C4F10(BB, Obj.Sub_004CA134);
  end;
  Result := Sub_004C5798(BB, RayStart, RayVector);
end;

{ $0065236C }
function GetGameObjectRayCastCustAABBByHandle(const Handle:Integer;
X1,Y1,Z1,X2,Y2,Z2,MinX,MinY,MinZ,MaxX,MaxY,MaxZ:Single):Boolean;
stdcall;
var
  Obj: TXGameObject;
  Box: TAABB;
  First: TAffineVector;
  Last: TAffineVector;
  Cube: THmgBoundingBox;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin First := Sub_004A2144(X1, Y1, Z1);
Last := Sub_004A2144(X2, Y2, Z2);
Box.Min[0]:=MinX;
Box.Min[1]:=MinY;
Box.Min[2]:=MinZ;
Box.Max[0]:=MaxX;
Box.Max[1]:=MaxY;
Box.Max[2]:=MaxZ;
Cube := Sub_004C5390(Box);
Sub_004C4F10(Cube, Obj.Sub_004CA134);
Result := Sub_004C5798(Cube, First, Last);
end else Result := False;
end;

{ $0065241C }
function GetGameObjectCustomBoundingSphereByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(gohnd);
  if (Obj <> nil) and (Obj.FTagObject is TXSpaceChild) then
    Result := TXSpaceChild(Obj.FTagObject).FRadius
  else
    Result := 0;
end;

{ $00652468 }
procedure SetGameObjectCustomBoundingSphereByHandle(gohnd:Integer;val:Single);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohnd);
 if Owner0=nil then goto Missing;
 Value1 := (Owner0.TagObject is TXSpaceChild);
 if not (Value1) then goto Missing;
 TXSpaceChild(Owner0.TagObject).SetRadius(val);
 TXSpaceChild(Owner0.TagObject).UpdateSectors;
 Missing:
 ;
end;

{ $006524B4 }
function GetGameObjectUseCustAABBinSPByHandle(gohnd:Integer):Boolean;stdcall;
label
  Missing,Branch1;
var
  Owner0: TXGameObject;
  Value1: Boolean;
  Selected2: Pointer;
begin
 Owner0 := ScriptGO(gohnd);
 if Owner0=nil then goto Missing;
 Value1 := (Owner0.TagObject is TXSpaceChild);
 if not (Value1) then goto Missing;
 Result := TXSpaceChild(Owner0.TagObject).CustomBox;
 goto Branch1;
 Missing:
 Selected2 := nil;
 Result := Boolean(Cardinal(PtrInt(Selected2)));
 Branch1:
 ;
end;

{ $006524F4 }
procedure SetGameObjectUseCustAABBinSPByHandle(gohnd:Integer;val:Boolean);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohnd);
 if Owner0=nil then goto Missing;
 Value1 := (Owner0.TagObject is TXSpaceChild);
 if not (Value1) then goto Missing;
 TXSpaceChild(Owner0.TagObject).SetCustomBoxAndRefresh(val);
 Missing:
 ;
end;

{ $00652534 }
function GetGameObjectUseCameraCollisionByHandle(Handle: Integer): Boolean; stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if (Obj <> nil) and (Obj.FTagObject is TXSpaceChild) then
    Result := TXSpaceChild(Obj.FTagObject).CameraCollision
  else
    Result := False;
end;

{ $00652574 }
procedure SetGameObjectUseCameraCollisionByHandle(Handle: Integer; Value: Boolean); stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if (Obj <> nil) and (Obj.FTagObject is TXSpaceChild) then
    TXSpaceChild(Obj.FTagObject).SetCameraCollision(Value);
end;

{ $006525B4 }
function GetGameObjectUseNoSPCullByHandle(gohnd:Integer):Boolean;stdcall;
label
  Missing,Branch1;
var
  Owner0: TXGameObject;
  Value1: Boolean;
  Selected2: Pointer;
begin
 Owner0 := ScriptGO(gohnd);
 if Owner0=nil then goto Missing;
 Value1 := (Owner0.TagObject is TXSpaceChild);
 if not (Value1) then goto Missing;
 Result := TXSpaceChild(Owner0.TagObject).BypassCull;
 goto Branch1;
 Missing:
 Selected2 := nil;
 Result := Boolean(Cardinal(PtrInt(Selected2)));
 Branch1:
 ;
end;

{ $006525F4 }
procedure SetGameObjectUseNoSPCullByHandle(gohnd:Integer;val:Boolean);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohnd);
 if Owner0=nil then goto Missing;
 Value1 := (Owner0.TagObject is TXSpaceChild);
 if not (Value1) then goto Missing;
 TXSpaceChild(Owner0.TagObject).SetBypassCull(val);
 Missing:
 ;
end;

{ $00652634 }
function GetGameObjectUseCustTransformedByHandle(gohnd:Integer):Boolean;stdcall;
label
  Missing,Branch1;
var
  Owner0: TXGameObject;
  Value1: Boolean;
  Selected2: Pointer;
begin
 Owner0 := ScriptGO(gohnd);
 if Owner0=nil then goto Missing;
 Value1 := (Owner0.TagObject is TXSpaceChild);
 if not (Value1) then goto Missing;
 Result := TXSpaceChild(Owner0.TagObject).CustomTransform;
 goto Branch1;
 Missing:
 Selected2 := nil;
 Result := Boolean(Cardinal(PtrInt(Selected2)));
 Branch1:
 ;
end;

{ $00652674 }
procedure SetGameObjectUseCustTransformedByHandle(gohnd:Integer;val:Boolean);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Value1: Boolean;
begin
 Owner0 := ScriptGO(gohnd);
 if Owner0=nil then goto Missing;
 Value1 := (Owner0.TagObject is TXSpaceChild);
 if not (Value1) then goto Missing;
 TXSpaceChild(Owner0.TagObject).SetCustomTransform(val);
 Missing:
 ;
end;

{ $006526B4 }
function GetGameObjectUncollideDeltaByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(gohnd);
  if (Obj <> nil) and (Obj.FTagObject is TXSpaceChild) then
    Result := TXSpaceChild(Obj.FTagObject).FField0167
  else
    Result := 0;
end;

{ $00652700 }
procedure SetGameObjectUncollideDeltaByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(gohnd);
  if (Obj <> nil) and (Obj.FTagObject is TXSpaceChild) then
    TXSpaceChild(Obj.FTagObject).FField0167 := val;
end;

{ $00652740 }
function GetGameObjectRayCastUsingTLFByHandle(const Handle:Integer):Boolean;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if (Obj<>nil)and Sub_00846754(Obj.ObjectData, Obj.ObjectData.CollisionMeshProperty)then Result := Obj.ObjectData.CollisionMeshProperty.RayCastUsingTLF else Result := False;
end;

{ $00652784 }
procedure SetGameObjectRayCastUsingTLFByHandle(Handle: Integer; Value: Boolean); stdcall;
var
  Obj: TXGameObject;
  P: TXCollisionMeshProperty;
begin
  Obj := ScriptGO(Handle);
  if Obj = nil then Exit;
  if not Obj.FObjectData.Sub_00846754(Obj.FObjectData.FCollisionMeshProperty) then Exit;
  Obj.FObjectData.FCollisionMeshProperty.FRayCastUsingTLF := Value;
  P := Obj.FObjectData.FCollisionMeshProperty;
  if P.FDetection and P.FRayCastIntersect and P.FRayCastUsingTLF then
  begin
    TMethod(Obj.FField0544).Data := Obj;
    TMethod(Obj.FField0544).Code := @TXGameObject.Sub_007CF4F4;
  end
  else
  begin
    TMethod(Obj.FField0544).Code := nil;
    TMethod(Obj.FField0544).Data := nil;
  end;
end;

{ $00652800 }
function GetGameObjectRayCastNotifyStateByHandle(const Handle:Integer):AnsiString;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if (Obj<>nil)and Sub_00846754(Obj.ObjectData, Obj.ObjectData.CollisionMeshProperty)then Result := Obj.ObjectData.CollisionMeshProperty.RayCastNotifyState else Result := '';
end;

{ $00652854 }
procedure SetGameObjectRayCastNotifyStateByHandle(const Handle:Integer;
Value:AnsiString);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if (Obj<>nil)and Sub_00846754(Obj.ObjectData, Obj.ObjectData.CollisionMeshProperty)then Obj.ObjectData.CollisionMeshProperty.RayCastNotifyState:=Value;
end;

{ $006528D0 }
function GetGameObjectCIMaxDistKoefByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Result := TXCollisionInertia(Obj.CollisionInertia).F14 else Result := 0.0;
end;

{ $0065290C }
procedure SetGameObjectCIMaxDistKoefByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then TXCollisionInertia(Obj.CollisionInertia).F14:=val;
end;

{ $0065293C }
function GetGameObjectCIDeltaStepByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Result := TXCollisionInertia(Obj.CollisionInertia).F18 else Result := 0.0;
end;

{ $00652978 }
procedure SetGameObjectCIDeltaStepByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then TXCollisionInertia(Obj.CollisionInertia).F18:=val;
end;

{ $006529A8 }
function GetGameObjectCIRotationSpeedByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Result := TXCollisionInertia(Obj.CollisionInertia).F1C else Result := 0.0;
end;

{ $006529E4 }
procedure SetGameObjectCIRotationSpeedByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then TXCollisionInertia(Obj.CollisionInertia).F1C:=val;
end;

{ $00652A14 }
function GetGameObjectCIStuckAngleByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Result := TXCollisionInertia(Obj.CollisionInertia).F20 else Result := 0.0;
end;

{ $00652A50 }
procedure SetGameObjectCIStuckAngleByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then TXCollisionInertia(Obj.CollisionInertia).F20:=val;
end;

{ $00652A80 }
function GetGameObjectCIEpsilonAngleByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Result := TXCollisionInertia(Obj.CollisionInertia).F24 else Result := 0.0;
end;

{ $00652ABC }
procedure SetGameObjectCIEpsilonAngleByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then TXCollisionInertia(Obj.CollisionInertia).F24:=val;
end;

{ $00652AEC }
function GetGameObjectCIEpsilonShiftByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Result := TXCollisionInertia(Obj.CollisionInertia).F28 else Result := 0.0;
end;

{ $00652B28 }
procedure SetGameObjectCIEpsilonShiftByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then TXCollisionInertia(Obj.CollisionInertia).F28:=val;
end;

{ $00652B58 }
function GetGameObjectCIEpsilonMoveByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Result := TXCollisionInertia(Obj.CollisionInertia).F2C else Result := 0.0;
end;

{ $00652B94 }
procedure SetGameObjectCIEpsilonMoveByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then TXCollisionInertia(Obj.CollisionInertia).F2C:=val;
end;

{ $00652BC4 }
function GetGameObjectCIDistExtPointEpsilonByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Result := TXCollisionInertia(Obj.CollisionInertia).F30 else Result := 0.0;
end;

{ $00652C00 }
procedure SetGameObjectCIDistExtPointEpsilonByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then TXCollisionInertia(Obj.CollisionInertia).F30:=val;
end;

{ $00652C30 }
function GetGameObjectCIBuildExtPointsByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXCollisionInertia(Obj.CollisionInertia).F3C else Result := False;
end;

{ $00652C58 }
procedure SetGameObjectCIBuildExtPointsByHandle(gohandle:Integer;build:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then TXCollisionInertia(Obj.CollisionInertia).F3C:=build;
end;

{ $00652C7C }
function GetGameObjectMyMoveRelativeQuarter:Integer;
stdcall;
begin if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).Sub_007D5D0C and $7F else Result := 0;
end;

{ $00652CA8 }
function GetGameObjectMoveRelativeQuarterByHandle(const Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).Sub_007D5D0C and $7F else Result := 0;
end;

{ $00652CD8 }
function GetGameObjectMyIsVolumeClipped: Boolean; stdcall;
var
  Obj: TXGameObject;
begin
  if Sub_00705944.Sub_00705D48 then
  begin
    Obj := ScriptCurGO;
    if Obj.FActive then
      Result := Sub_00705944.F4C.GetRender.FRenderTree.FSpacePartition.FRenderStamp <=
        TXSpaceChild(Obj.FTagObject).FRenderStamp
    else
      Result := False;
  end
  else
    Result := False;
end;

{ $00652D30 }
function GetGameObjectIsVolumeClippedByHandle(Handle: Integer): Boolean; stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if Obj <> nil then
  begin
    if Obj.FActive then
      Result := Sub_00705944.F4C.GetRender.FRenderTree.FSpacePartition.FRenderStamp <=
        TXSpaceChild(Obj.FTagObject).FRenderStamp
    else
      Result := False;
  end
  else
    Result := False;
end;

{ $00652D88 }
procedure GameObjectParentToChildAbsolute(gochild:Integer;goparent:Integer);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Value1: TXGameObject;
begin
 Owner0 := ScriptGO(gochild);
 Value1 := ScriptGO(goparent);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 if not Owner0.Active then goto Missing;
 if not Value1.Active then goto Missing;
 Owner0.Sub_007CFED0(Value1);
 Missing:
 ;
end;

{ $00652DD0 }
procedure GameObjectParentToChild(Handle,ParentHandle:Integer);stdcall;
var
  Obj, Parent: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  Parent := ScriptGO(ParentHandle);
  if (Obj <> nil) and (Parent <> nil) then GameObjectParentToChildDo(Obj, Parent);
end;

{ $00652EDC }
procedure GameObjectMyParentToChild(ParentHandle:Integer);stdcall;
var
  Obj, Parent: TXGameObject;
begin
  if not Sub_00705944.Sub_00705D48 then Exit;
  Obj := ScriptCurGO;
  Parent := ScriptGO(ParentHandle);
  if (Obj <> nil) and (Parent <> nil) then GameObjectParentToChildDo(Obj, Parent);
end;

{ $00652FF8 }
function GetGameObjectValueIndExistedByHandle(gohandle:Integer;index:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := TXStateMachine(Sub_007C32EC(Obj)).Sub_00864524(index) else Result := False;
end;

{ $00653028 }
function GetGameObjectMyValueIndExisted(index:Integer):Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXStateMachine(Sub_007C32EC(ScriptCurGO)).Sub_00864524(index) else Result := False;
end;

{ $00653058 }
function GetGameObjectIsParent(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Active else Result := False;
end;

{ $0065307C }
procedure GameObjectMyResetDirUp;
stdcall;
var
  Obj: TXGameObject;
begin if Sub_00705944.Sub_00705D48 then begin Obj := ScriptCurGO;
if Sub_00846754(Obj.ObjectData, Obj.ObjectData.DirectionUpProperty)then begin Obj.Direction.Sub_00890CD0( Obj.ObjectData.DirectionUpProperty.DefaultDirection);
Obj.Up.Sub_00890CD0( Obj.ObjectData.DirectionUpProperty.DefaultUp);
end;
end;
end;

{ $006530D8 }
procedure GameObjectResetDirUpByHandle(const Handle:Integer);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin if Sub_00846754(Obj.ObjectData, Obj.ObjectData.DirectionUpProperty)then begin Obj.Direction.Sub_00890CD0( Obj.ObjectData.DirectionUpProperty.DefaultDirection);
Obj.Up.Sub_00890CD0( Obj.ObjectData.DirectionUpProperty.DefaultUp);
end;
end;
end;

{ $00653134 }
function GetGameObjectChildStrExistsBaseNameByHandle(Handle:Integer;
const SubName:AnsiString):Integer;
stdcall;
var
  Obj: TXGameObject;
  Item: TXGameObject;
  I: Integer;
begin Obj := ScriptGO(Handle);
Result := 0;
if Obj<>nil then for I := Obj.Sub_007CCC18-1 downto 0 do begin Item:=Obj.Sub_007CCE00(I);
if Pos(LowerCase(SubName), LowerCase(Item.Sub_007C7DB8))>0 then begin Result := Integer(PtrInt(Item));
Break;
end;
end;
end;

{ $006531EC }
function GetGameObjectMyChildStrExistsBaseName(const SubName:AnsiString):Integer;
stdcall;
var
  Obj: TXGameObject;
  Item: TXGameObject;
  I: Integer;
begin Result := 0;
if Sub_00705944.Sub_00705D48 then begin Obj := ScriptCurGO;
for I := Obj.Sub_007CCC18-1 downto 0 do begin Item:=Obj.Sub_007CCE00(I);
if Pos(LowerCase(SubName), LowerCase(Item.Sub_007C7DB8))>0 then begin Result := Integer(PtrInt(Item));
Break;
end;
end;
end;
end;

{ $006532AC }
procedure GameObjectAnimationControllerStatesInclude(const Handle,State:Integer);
stdcall;
var
  Obj: TXGameObject;
  Input: Byte;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin Input := Byte(State);
if (Input <= 7) and ((Obj.AnimationController.Flags and (1 shl Input)) = 0) then Obj.AnimationController.Flags := Obj.AnimationController.Flags or (1 shl Input);
end;
end;

{ $00653304 }
procedure GameObjectAnimationControllerStatesExclude(const Handle,State:Integer);
stdcall;
var
  Obj: TXGameObject;
  Input: Byte;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin Input := Byte(State);
if (Input <= 7) and ((Obj.AnimationController.Flags and (1 shl Input)) <> 0) then Obj.AnimationController.Flags := Obj.AnimationController.Flags and not (1 shl Input);
end;
end;

{ $0065335C }
function GameObjectAddNewChild(gohandle:Integer;const racename:AnsiString;const basename:AnsiString):Integer;stdcall;
label
  Missing,Branch1;
var
  Value0: TXGameObject;
  Value1: Pointer;
  Owner2: Pointer;
begin
 Value0 := ScriptGO(gohandle);
 if (Value0=nil) then goto Branch1;
 Value1 := Value0.Sub_007C52E4(basename, racename);
 if (Value1=nil) then goto Missing;
 Owner2 := Value1;
 goto Branch1;
 Missing:
 Owner2 := nil;
 Branch1:
 Result := Integer(PtrInt(Owner2));
 ;
end;

{ $00653390 }
function GameObjectCreateTLFAnimationChildrenBehaviour(const Handle,BehaviourHandle,TLFHandle:Integer):Integer;
stdcall;
var
  Obj, BObj, TLF: TXGameObject;
  C: TOSWBehaviours;
  Found: TXTLFAnimationChildrenBehaviour;
  I: Integer;
begin
  Result := 0;
  Obj := ScriptGO(Handle);
  BObj := ScriptGO(BehaviourHandle);
  TLF := ScriptGO(TLFHandle);
  if (Obj = nil) or (BObj = nil) or (TLF = nil) then Exit;
  Found := nil;
  C := Obj.GetBehaviours;
  for I := C.Count - 1 downto 0 do
    if (Sub_004C49A8(C, I) is TXTLFAnimationChildrenBehaviour) and
      (TXTLFAnimationChildrenBehaviour(Sub_004C49A8(C, I)).FTLFObject = TLF) then
    begin
      Found := TXTLFAnimationChildrenBehaviour(Sub_004C49A8(C, I));
      Break;
    end;
  if Found = nil then
  begin
    Found := TXTLFAnimationChildrenBehaviour.Create(Obj.GetBehaviours);
    Found.FTLFObject := TLF;
  end;
  Found.Sub_0062504C(BObj);
  Result := Integer(PtrInt(Found));
end;

{ $00653474 }
function GetGameObjectCountInTLFAnimationChildrenBehaviour(gohandle:Integer):Integer;stdcall;
label
  Missing,Branch1,Branch2,Branch3,Branch4;
var
  Owner0: TXGameObject;
  Value1: Boolean;
  Selected2: Pointer;
  Selected3: Integer;
begin
 Owner0 := ScriptGO(gohandle);
 if Owner0<>nil then begin
 Value1 := Owner0.Sub_004CC40C;
 if not (Value1) then goto Missing;
 Selected2 := Sub_004C4BA0(Owner0.GetBehaviours, TXTLFAnimationChildrenBehaviour);
 goto Branch1;
 Missing:
 Selected2 := nil;
 Branch1:
 if (Selected2=nil) then goto Branch2;
 Result := TXTLFAnimationChildrenBehaviour(Selected2).Sub_006256EC;
 goto Branch4;
 Branch2:
 Selected3 := 0;
 Result := Selected3;
 goto Branch4;
 end;
 Branch3:
 Selected3 := 0;
 Result := Selected3;
 Branch4:
 ;
end;

{ $006534C4 }
procedure GameObjectDestroyTLFAnimationChildrenBehaviour(const Handle:Integer);
stdcall;
var
  Obj: TXGameObject;
  I: Integer;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and Obj.Sub_004CC40C then begin for I := Obj.GetBehaviours.FC-1 downto 0 do if Sub_004C49A8(Obj.GetBehaviours, I) is TXTLFAnimationChildrenBehaviour then begin TXTLFAnimationChildrenBehaviour(Sub_004C49A8(Obj.GetBehaviours, I)).Sub_00625188;
Sub_004C49A8(Obj.GetBehaviours, I).Destroy;
end;
end;
end;

{ $00653548 }
function GameObjectCreateTLFAnimationBehaviour(const Handle,BehaviourHandle,TLFHandle:Integer):Integer;
stdcall;
var
  Obj, BObj, TLF: TXGameObject;
  C: TOSWBehaviours;
  Found: TXTLFAnimationBehaviour;
  I: Integer;
begin
  Result := 0;
  Obj := ScriptGO(Handle);
  BObj := ScriptGO(BehaviourHandle);
  TLF := ScriptGO(TLFHandle);
  if (Obj = nil) or (BObj = nil) or (TLF = nil) then Exit;
  Found := nil;
  C := Obj.GetBehaviours;
  for I := C.Count - 1 downto 0 do
    if (Sub_004C49A8(C, I) is TXTLFAnimationBehaviour) and
      (TXTLFAnimationBehaviour(Sub_004C49A8(C, I)).FTLFObject = TLF) then
    begin
      Found := TXTLFAnimationBehaviour(Sub_004C49A8(C, I));
      Break;
    end;
  if Found = nil then
  begin
    Found := TXTLFAnimationBehaviour.Create(Obj.GetBehaviours);
    Found.FTLFObject := TLF;
  end;
  Found.Sub_00622194(BObj);
  Result := Integer(PtrInt(Found));
end;

{ $0065362C }
procedure SetGameObjectMatrixByHandle(const Handle:Integer;
X,Y,Z,DirX,DirY,DirZ,UpX,UpY,UpZ:Single);
stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if Obj = nil then Exit;
  Obj.FPosition.FCoords[0] := X;
  Obj.FPosition.FCoords[1] := Y;
  Obj.FPosition.FCoords[2] := Z;
  Obj.FDirection.FCoords[0] := DirX;
  Obj.FDirection.FCoords[1] := DirY;
  Obj.FDirection.FCoords[2] := DirZ;
  Obj.FUp.FCoords[0] := UpX;
  Obj.FUp.FCoords[1] := UpY;
  Obj.FUp.FCoords[2] := UpZ;
  Obj.Sub_007CFD08;
  if Sub_004A3858(Obj.FPosition.Sub_00890C98, NullVector) and
    Sub_004A3858(Obj.FDirection.Sub_00890C98, ZVector) and
    Sub_004A3858(Obj.FUp.Sub_00890C98, YVector) and
    Sub_004A3858(Obj.FScaling.Sub_00890C98, XYZVector) then
  begin
    Obj.Sub_004C9DF0(True);
    Obj.Sub_007CFDA0;
  end
  else
    Obj.Sub_004C9DF0(False);
  Obj.Sub_004CB948(Obj.FUp);
end;

{ $00653734 }
procedure SetGameObjectUseIdentityMatrix(gohnd:Integer;val:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then Obj.Sub_004C9DF0(val);
end;

{ $00653754 }
function GetGameObjectUseIdentityMatrix(gohnd:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then Result := Obj.Sub_004C9DE8 else Result := False;
end;

{ $00653778 }
procedure SetGameObjectUseNoChildrenRecTransformationChanged(gohnd:Integer;val:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then Obj.Sub_004C9E38(val);
end;

{ $00653798 }
function GetGameObjectUseNoChildrenRecTransformationChanged(gohnd:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then Result := Obj.Sub_004C9E30 else Result := False;
end;

{ $006537BC }
function GetGameObjectCountInTLFAnimationBehaviour(gohandle:Integer):Integer;stdcall;
label
  Missing,Branch1,Branch2,Branch3,Branch4;
var
  Owner0: TXGameObject;
  Value1: Boolean;
  Selected2: Pointer;
  Selected3: Integer;
begin
 Owner0 := ScriptGO(gohandle);
 if Owner0<>nil then begin
 Value1 := Owner0.Sub_004CC40C;
 if not (Value1) then goto Missing;
 Selected2 := Sub_004C4BA0(Owner0.GetBehaviours, TXTLFAnimationBehaviour);
 goto Branch1;
 Missing:
 Selected2 := nil;
 Branch1:
 if (Selected2=nil) then goto Branch2;
 Result := TXTLFAnimationBehaviour(Selected2).Sub_00622824;
 goto Branch4;
 Branch2:
 Selected3 := 0;
 Result := Selected3;
 goto Branch4;
 end;
 Branch3:
 Selected3 := 0;
 Result := Selected3;
 Branch4:
 ;
end;

{ $0065380C }
procedure GameObjectDestroyTLFAnimationBehaviour(const Handle:Integer);
stdcall;
var
  Obj: TXGameObject;
  I: Integer;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and Obj.Sub_004CC40C then begin for I := Obj.GetBehaviours.FC-1 downto 0 do if Sub_004C49A8(Obj.GetBehaviours, I) is TXTLFAnimationBehaviour then begin TXTLFAnimationBehaviour(Sub_004C49A8(Obj.GetBehaviours, I)).Sub_006222D0;
Sub_004C49A8(Obj.GetBehaviours, I).Destroy;
end;
Obj.Sub_007CFDA0;
end;
end;

{ $00653898 }
procedure GameObjectDestroyByHandle(const Handle:Integer);
stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if Obj <> nil then Obj.Destroy;
end;

{ $006538B8 }
procedure GameObjectRequestToDestroyByHandle(gohnd:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then Sub_00705944.F4C.RecordManager.Sub_00731E5C(Obj);
end;

{ $006538E8 }
{ GameObjectGetUseableSeasonMaterialCount }
function Sub_006538E8(const Handle, Season: Integer): Integer; stdcall;
var
  O: TXGameObject;
  E: TXMeshMaterialProperty;
begin
  Result := 0;
  O := ScriptGO(Handle);
  if (O <> nil) and O.FObjectData.Sub_00846754(O.FObjectData.FMaterialProperty) and (O.Sub_007C7CD4 >= 0) then
  begin
    E := O.FObjectData.FMaterialProperty.Sub_0083F060(O.Sub_007C749C);
    if (E <> nil) and E.FUseSeasonMaterial then
      case Season of
        0: Result := E.FUseableSummerMaterials.Count;
        1: Result := E.FUseableAutumnMaterials.Count;
        2: Result := E.FUseableWinterMaterials.Count;
        3: Result := E.FUseableSpringMaterials.Count;
      end;
  end;
end;

{ $00653990 }
{ GameObjectIsSeasonMaterialCompatible }
function Sub_00653990(const Handle, Season: Integer): Boolean; stdcall;
var
  O: TXGameObject;
  D: TXMeshMaterialProperty;
begin
  Result := False;
  O := ScriptGO(Handle);
  if O = nil then Exit;
  if not O.FObjectData.Sub_00846754(O.FObjectData.FMaterialProperty) then Exit;
  if O.Sub_007C7CD4 < 0 then Exit;
  D := O.FObjectData.FMaterialProperty.Sub_0083F060(O.Sub_007C749C);
  if (D = nil) or not D.FUseSeasonMaterial then Exit;
  case Season of
    0: Result := D.FUseableSummerMaterials.IndexOf(O.Sub_007C7CA4) + 1 > 0;
    1: Result := D.FUseableAutumnMaterials.IndexOf(O.Sub_007C7CA4) + 1 > 0;
    2: Result := D.FUseableWinterMaterials.IndexOf(O.Sub_007C7CA4) + 1 > 0;
    3: Result := D.FUseableSpringMaterials.IndexOf(O.Sub_007C7CA4) + 1 > 0;
  end;
end;

{ $00653ABC }
{ GameObjectIsSeasonMaterialSame }
function Sub_00653ABC(const Handle: Integer): Boolean; stdcall;
var
  O: TXGameObject;
  D: TXMeshMaterialProperty;
begin
  Result := False;
  O := ScriptGO(Handle);
  if O = nil then Exit;
  if not O.FObjectData.Sub_00846754(O.FObjectData.FMaterialProperty) then Exit;
  if O.Sub_007C7CD4 < 0 then Exit;
  D := O.FObjectData.FMaterialProperty.Sub_0083F060(O.Sub_007C749C);
  if (D <> nil) and D.FUseSeasonMaterial and (D.FUseableSummerMaterials.Count > 0) and
    (D.FUseableAutumnMaterials.Count > 0) and (D.FUseableWinterMaterials.Count > 0) and
    (D.FUseableSpringMaterials.Count > 0) and SameText(D.FUseableSummerMaterials[0], O.Sub_007C7CA4) and
    SameText(D.FUseableAutumnMaterials[0], O.Sub_007C7CA4) and SameText(D.FUseableWinterMaterials[0], O.Sub_007C7CA4) and
    SameText(D.FUseableSpringMaterials[0], O.Sub_007C7CA4) then
    Result := True;
end;

{ $00653C5C }
procedure GameObjectRestartAutoChildrenProperty(const Handle:Integer);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and Sub_00846754(Obj.ObjectData, Obj.ObjectData.AutoChildrenProperty)then Obj.Sub_007C5958(Obj.ObjectData.AutoChildrenProperty);
end;

{ $00653CA0 }
function GetGameObjectsBetweenGroupHandle(Handle,OtherHandle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
  Other: TXGameObject;
  Group: TXGroup;
begin Result := 0;
Obj := ScriptGO(Handle);
Other := ScriptGO(OtherHandle);
if(Obj<>nil)and(Other<>nil)then begin Group := Obj.Group;
if Group<>nil then Result := Group.Sub_007B372C(Obj.Position.Sub_00890D28, Other.Position.Sub_00890D28).Sub_007B03C0;
end;
end;

{ $00653D18 }
function Sub_00653D18(N: Integer; S0C, S10: Single; B14, B18: Boolean; I1C, I20, I24: Integer; const I28: AnsiString; B2C: Boolean): Integer; stdcall;
var
  V: TAffineVector;
  W: TAffineVector;
  O: TXGameObject;
begin
  O := ScriptGO(N);
  if O <> nil then
  begin
    Sub_004A21B4(V,  O.Position.Sub_00890D28);
    Sub_004A2188(W,  S0C,  0,  S10);
    if B14 then
    begin
      Sub_00705944.F4C.Map.World.Sub_007D7524(O.CollisionData,  V,  W,  B18,  I1C,  I20,  I24,  I28,  B2C);
      Result := O.Field0843;
    end
    else
      Result := O.Sub_007CFAFC(V,  W,  B18,  I1C,  I20,  I24);
  end
  else
    Result := 0;
end;

{ $00653DCC }
function Sub_00653DCC(Id: Integer; X, Z: Single; Flag, B: Boolean): Integer; stdcall;
var
  O: TXGameObject;
  R: TAffineVector;
  L: TAffineVector;
  A: TAffineVector;
begin
  O := ScriptGO(Id);
  if O <> nil then
  begin
    A := O.Position.Sub_00890D28;
    Sub_004A21B4(L, A);
    R := Sub_004A2188(X,  0,  Z);
    if Flag then
    begin
      Sub_00705944.F4C.Map.World.Sub_007D7524(O.CollisionData,  L,  R,  True,  0,  0,  60,  '',  False);
      Result := O.Field0843;
    end
    else
      Result := O.Sub_007CFAFC(L,  R,  B,  0,  0,  60);
  end
  else
    Result := 0;
end;

{ $00653E68 }
function GameObjectCalcPathExtByHandle(const Handle:Integer;
const StartX,StartZ,EndX,EndZ:Single;
Thread,Clear:Boolean):Integer;
stdcall;
var
  Obj: TXGameObject;
  First: TAffineVector;
  Last: TAffineVector;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin First := Sub_004A2188(StartX, 0, StartZ);
Last := Sub_004A2188(EndX, 0, EndZ);
if Thread then begin Sub_00705944.F4C.Map.World.Sub_007D7524(Obj.CollisionData, First, Last, True, 0, 0, 60, '', False);
Result := Obj.Field0843;
end else Result := Obj.Sub_007CFAFC(First, Last, Clear, 0, 0, 60);
end else Result := 0;
end;

{ $00653F00 }
procedure SetGameObjectTagPathDataThread(gohandle:Integer;tag:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Field0843:=tag;
end;

{ $00653F24 }
function GetGameObjectTagPathDataThread(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Field0843 else Result := 0;
end;

{ $00653F48 }
function GetGameObjectDoProcessFriendsStateLogic0(const Handle,Fov,MinCount,NotTag,MinTag:Integer;
EndPoint:Boolean;
NotQuarter:Integer):Boolean;
stdcall;
var
  Obj: TXGameObject;
  Other: TXGameObject;
  Player: Pointer;
  OtherPlayer: Pointer;
  I: Integer;
  Quarter: Integer;
  Tag: Integer;
begin Obj := ScriptGO(Handle);
Result := True;
if Obj<>nil then if Sub_007CE3C0(Obj)>MinCount then begin Player := Obj.OwnerPlayer;
Quarter := TXTrackPoint(Obj.FField0495).Sub_007D5D0C and $7F;
for I := Sub_007CE3C0(Obj)-1 downto 0 do begin Other:=Obj.Sub_007CE3CC(I);
OtherPlayer := Other.OwnerPlayer;
if Other.Sub_007C7EAC and((OtherPlayer=Player)or TXPlayer(Player).Sub_0078EB78(OtherPlayer))and((Obj.Sub_007CC808(Other, Fov)and $7F)=Quarter)then begin Tag := Other.CollidedTag;
if(Tag<>NotTag)and((Tag>=MinTag)or((TXTrackPoint(Other.FField0495).Sub_007D1824=EndPoint)and((Other.Sub_007CC808(Obj, Fov)and $7F)<>NotQuarter)))then begin Result := False;
Break;
end;
end;
end;
end;
end;

{ $0065405C }
{ GameObjectDoProcessFriendsStateLogic1 }
procedure Sub_0065405C(const Handle, FFov, ColTagEqual, CountGreater, StackIndex, ColTagToSet: Integer;
  const ExecuteState: AnsiString; HisRelQuartEqual, MyRelQuartEqual: Integer); stdcall;
var
  U, V: TXGameObject;
  G, H: TObject;
  T: TXGroup;
  K, J: Integer;
begin
  U := ScriptGO(Handle);
  if (U = nil) or not U.Sub_007C7EAC or (U.FCollidedTag <> ColTagEqual) or (U.Sub_007CE3C0 <= CountGreater) then Exit;
  T := TXGroup(U.FGroup);
  if T <> nil then
    T.FStateMachine.Sub_00864350(StackIndex, T.FStateMachine.Sub_008642F8(StackIndex) + 1);
  U.FCollidedTag := ColTagToSet;
  K := U.FObjectData.FStateMachineProperty.FStateMachine.Sub_00863C3C(ExecuteState);
  if K <> -1 then U.Sub_007C32EC.Sub_00863934(K);
  Sub_00705944.F54.Clear;
  while U <> nil do
  begin
    G := U.FOwnerPlayer;
    for J := U.Sub_007CE3C0 - 1 downto 0 do
    begin
      V := U.Sub_007CE3CC(J);
      if V.Sub_007C7EAC and (V.FCollidedTag = ColTagEqual) and (V.Sub_007CE3C0 > CountGreater) then
      begin
        H := V.FOwnerPlayer;
        if ((G = H) or TXPlayer(G).Sub_0078EB78(TXPlayer(H))) and
          ((V.Sub_007CC808(U, FFov) and $7F) = HisRelQuartEqual) and
          ((U.Sub_007CC808(V, FFov) and $7F) = MyRelQuartEqual) then
        begin
          Sub_00705944.F54.Sub_0089E558(V);
          T := TXGroup(V.FGroup);
          if T <> nil then
            T.FStateMachine.Sub_00864350(StackIndex, T.FStateMachine.Sub_008642F8(StackIndex) + 1);
          V.FCollidedTag := ColTagToSet;
          if SameText(V.FObjectData.FStateMachineProperty.FStateMachine.Sub_00863E74(K), ExecuteState) then
            V.Sub_007CA4F8(K)
          else
          begin
            K := V.FObjectData.FStateMachineProperty.FStateMachine.Sub_00863C3C(ExecuteState);
            if K <> -1 then V.Sub_007CA4F8(K);
          end;
        end;
      end;
    end;
    U := TXGameObject(Sub_00705944.F54.Sub_0089E560);
  end;
end;

{ $006542CC }
{ 0x6542CC is the nested routine of 0x6543D8 (Sub_006543D8.Friendly) }

{ $006543D8 }
{ GObjDoProcFrndsStLog2 }
procedure Sub_006543D8(const Handle: Integer; FFov, ColTagEqual: Integer; IsEndPIndEqual: Boolean;
  CountGreater, RelQuartNotEqual, StackIndexToDec, ColTagToSet: Integer;
  ExecEndPIndTrue, ExecEndPIndFalse: AnsiString); stdcall;

  { 0x6542CC: False if a friendly collided object with the same end-point state sees A in the same quarter and is
    seen from another quarter than RelQuartNotEqual }
  function Friendly(A: TXGameObject; B: TObject; C: TXGameObject): Boolean;
  var
    Q, I: Integer;
    It: TXGameObject;
    P: TObject;
  begin
    Result := True;
    if (TXTrackPoint(A.FField0495).Sub_007D1824 = IsEndPIndEqual) and (A.Sub_007CE3C0 > CountGreater) then
    begin
      Q := TXTrackPoint(A.FField0495).Sub_007D5D0C and $7F;
      for I := A.Sub_007CE3C0 - 1 downto 0 do
      begin
        It := A.Sub_007CE3CC(I);
        P := It.FOwnerPlayer;
        if (It <> C) and It.Sub_007C7EAC and ((P = B) or TXPlayer(B).Sub_0078EB78(TXPlayer(P))) and
          (TXTrackPoint(It.FField0495).Sub_007D1824 = IsEndPIndEqual) and
          ((A.Sub_007CC808(It, FFov) and $7F) = Q) and
          ((It.Sub_007CC808(A, FFov) and $7F) <> RelQuartNotEqual) then
        begin
          Result := False;
          Exit;
        end;
      end;
    end;
  end;

var
  U, V: TXGameObject;
  G, H: TObject;
  T: TXGroup;
  K, K2, J: Integer;
begin
  U := ScriptGO(Handle);
  if U = nil then Exit;
  K := -1;
  K2 := -1; { PORT: the original leaves this index uninitialised when the first branch is not taken }
  G := U.FOwnerPlayer;
  if U.Sub_007C7EAC and (U.FCollidedTag = ColTagEqual) and Friendly(U, G, nil) then
  begin
    T := TXGroup(U.FGroup);
    if T <> nil then
      T.FStateMachine.Sub_00864350(StackIndexToDec, T.FStateMachine.Sub_008642F8(StackIndexToDec) - 1);
    U.FCollidedTag := ColTagToSet;
    K2 := U.FObjectData.FStateMachineProperty.FStateMachine.Sub_00863C3C(ExecEndPIndFalse);
    if K2 <> -1 then U.Sub_007C32EC.Sub_00863934(K2);
  end;
  for J := U.Sub_007CE3C0 - 1 downto 0 do
  begin
    V := U.Sub_007CE3CC(J);
    H := V.FOwnerPlayer;
    if V.Sub_007C7EAC and (V.FCollidedTag = ColTagEqual) and ((G = H) or TXPlayer(G).Sub_0078EB78(TXPlayer(H))) and
      (V.Sub_007CC808(U, FFov) = TXTrackPoint(V.FField0495).Sub_007D5D0C) and Friendly(V, H, U) then
    begin
      T := TXGroup(V.FGroup);
      if T <> nil then
        T.FStateMachine.Sub_00864350(StackIndexToDec, T.FStateMachine.Sub_008642F8(StackIndexToDec) - 1);
      V.FCollidedTag := ColTagToSet;
      if TXTrackPoint(V.FField0495).Sub_007D1824 then
      begin
        if SameText(V.FObjectData.FStateMachineProperty.FStateMachine.Sub_00863E74(K), ExecEndPIndTrue) then
          V.Sub_007CA4F8(K)
        else
        begin
          K := V.FObjectData.FStateMachineProperty.FStateMachine.Sub_00863C3C(ExecEndPIndTrue);
          if K <> -1 then V.Sub_007CA4F8(K);
        end;
      end
      else
      begin
        if SameText(V.FObjectData.FStateMachineProperty.FStateMachine.Sub_00863E74(K2), ExecEndPIndFalse) then
          V.Sub_007CA4F8(K2)
        else
        begin
          K2 := V.FObjectData.FStateMachineProperty.FStateMachine.Sub_00863C3C(ExecEndPIndFalse);
          if K2 <> -1 then V.Sub_007CA4F8(K2);
        end;
      end;
    end;
  end;
end;

{ $00654690 }
function GetGameObjectDoProcessFriendsStateLogic3(const MyHandle,Handle:Integer;
Fov,MinCount:Integer;
EndPoint:Boolean;
NotQuarter:Integer):Integer;
stdcall;
var
  MyObj: TXGameObject;
  Obj: TXGameObject;
  Other: TXGameObject;
  Player: Pointer;
  Quarter: Integer;
  OtherPlayer: Pointer;
  I: Integer;
begin MyObj := ScriptGO(MyHandle);
Obj := ScriptGO(Handle);
Result := 1;
if(MyObj<>nil)and(Obj<>nil)then begin Player := Obj.OwnerPlayer;
if Sub_007CE3C0(Obj)>MinCount then begin Quarter := TXTrackPoint(Obj.FField0495).Sub_007D5D0C and $7F;
for I := Sub_007CE3C0(Obj)-1 downto 0 do begin Other:=Obj.Sub_007CE3CC(I);
OtherPlayer := Other.OwnerPlayer;
if(Other<>MyObj)and Other.Sub_007C7EAC and(TXTrackPoint(Other.FField0495).Sub_007D1824=EndPoint)and((OtherPlayer=Player)or TXPlayer(Player).Sub_0078EB78(OtherPlayer))and((Obj.Sub_007CC808(Other, Fov)and $7F)=Quarter)and((Other.Sub_007CC808(Obj, Fov)and $7F)<>NotQuarter)then begin Result := 0;
Break;
end;
end;
end;
end;
end;

{ $006547AC }
{ GetGameObjectDoFindEnemyStateLogic0 }
function Sub_006547AC(const Handle: Integer; StackIndex, StackValNotEqual, StackValEqual, StateTagAnd,
  MoveWalkLEqual: Integer): Integer; stdcall;
var
  O, It, Found: TXGameObject;
  I, V: Integer;
  LC, L8: TObject;
begin
  O := ScriptGO(Handle);
  Found := nil;
  if O <> nil then
  begin
    LC := O.FOwnerPlayer;
    for I := O.Sub_007CE3C0 - 1 downto 0 do
    begin
      It := O.Sub_007CE3CC(I);
      if It.Sub_007C7EAC then
      begin
        L8 := It.FOwnerPlayer;
        if TXPlayer(LC).Sub_0078EBD8(TXPlayer(L8)) then
        begin
          V := It.Sub_007C32EC.Sub_008642F8(StackIndex);
          if (V <> StackValNotEqual) or ((V = StackValEqual) and ((It.FField0808 and StateTagAnd) <= MoveWalkLEqual)) then
          begin
            Found := It;
            Break;
          end;
        end;
      end;
    end;
  end;
  Result := Integer(PtrInt(Found));
end;

{ $00654854 }
procedure Sub_00654854(P1, P2: Integer; const P3, P4, P5: AnsiString); stdcall;
var
  O: TXGameObject;
  M: Integer;
  K: Integer;
  S: TObject;
begin
  if Sub_00705944.Sub_00705D48 then begin
    O := ScriptCurGO;
    M := O.Field0808;
    if O.Sub_007C7EAC then begin
      K := O.CollidedTag;
      if K > 1 then begin
        O.Sub_007CEE7C(M and not P1);
        case K of
          3: TXStateMachine(Sub_00705944.F50).Sub_008638E0(P3);
          4: begin
               S := O.StateTargetObject;
               if not (S is TXGameObject) then S := nil;
               if (S <> nil) and TXGameObject(S).Sub_007C7EAC then
                 TXStateMachine(Sub_00705944.F50).Sub_008638E0(P4)
               else
                 TXStateMachine(Sub_00705944.F50).Sub_008638E0(P3);
             end;
          2: begin
               S := O.StateTargetObject;
               if not (S is TXGameObject) then S := nil;
               if (S = nil) or not TXGameObject(S).Sub_007C7EAC then
                 TXStateMachine(Sub_00705944.F50).Sub_008638E0(P3);
             end;
        end;
        if (O.AnimationController.Flags and 2) <> 0 then O.AnimationController.Flags := O.AnimationController.Flags and not 2;
      end;
    end else if (P2 and M) <> 0 then
      TXStateMachine(Sub_00705944.F50).Sub_008638E0(P5);
  end;
end;

{ $00654998 }
procedure Sub_00654998(P1, P2, P3: Integer; const P4, P5, P6, P7: AnsiString); stdcall;
var
  O: TXGameObject;
  M: Integer;
  N: Integer;
  Q: TObject;
begin
  if Sub_00705944.Sub_00705D48 then
  begin
    O := ScriptCurGO;
    M := O.Field0808;
    if O.Sub_007C7EAC then
    begin
      N := O.CollidedTag;
      if N > 1 then
      begin
        O.Sub_007CEE7C(M and not P1);
        case N of
          3: TXStateMachine(Sub_00705944.F50).Sub_008638E0(P4);
          4:
            begin
              Q := O.StateTargetObject;
              if not (Q is TXGameObject) then Q := nil;
              if (Q <> nil) and TXGameObject(Q).Sub_007C7EAC then
                TXStateMachine(Sub_00705944.F50).Sub_008638E0(P5)
              else
                TXStateMachine(Sub_00705944.F50).Sub_008638E0(P4);
            end;
          2:
            begin
              Q := O.StateTargetObject;
              if not (Q is TXGameObject) then Q := nil;
              if (Q = nil) or not TXGameObject(Q).Sub_007C7EAC then
                TXStateMachine(Sub_00705944.F50).Sub_008638E0(P4);
            end;
        end;
        if (O.AnimationController.Flags and 2) <> 0 then O.AnimationController.Flags := O.AnimationController.Flags and not 2;
      end
      else
      begin
        if TXStateMachine(Sub_00705944.F50).Sub_008642F8(P3) <> 0 then
        begin
          TXStateMachine(Sub_00705944.F50).Sub_008638E0(P7);
          if (O.AnimationController.Flags and 2) <> 0 then O.AnimationController.Flags := O.AnimationController.Flags and not 2;
        end;
      end;
    end
    else if P2 and M <> 0 then
      TXStateMachine(Sub_00705944.F50).Sub_008638E0(P6);
  end;
end;

{ $00654B20 }
procedure Sub_00654B20(Mask, P2, Lo, Hi: Integer; const P5, P6, P7: AnsiString); stdcall;
var
  U: TXGameObject;
  Flags: Integer;
  K: Integer;
  V: Integer;
  S: TObject;
begin
  if Sub_00705944.Sub_00705D48 then
  begin
    U := ScriptCurGO;
    if U.Sub_007C7EAC then
    begin
      Flags := U.Field0808;
      K := U.CollidedTag;
      if K > 1 then
      begin
        U.Sub_007CEE7C(not Mask and Flags);
        case K of
          3: TXStateMachine(Sub_00705944.F50).Sub_008638E0(P5);
          4:
            begin
              S := U.StateTargetObject;
              if not (S is TXGameObject) then S := nil;
              if (S <> nil) and TXGameObject(S).Sub_007C7EAC then
                TXStateMachine(Sub_00705944.F50).Sub_008638E0(P6)
              else
                TXStateMachine(Sub_00705944.F50).Sub_008638E0(P5);
            end;
          2:
            begin
              S := U.StateTargetObject;
              if not (S is TXGameObject) then S := nil;
              if (S = nil) or not TXGameObject(S).Sub_007C7EAC then
                TXStateMachine(Sub_00705944.F50).Sub_008638E0(P5);
            end;
        end;
        if (U.AnimationController.Flags and 2) <> 0 then U.AnimationController.Flags := U.AnimationController.Flags and not 2;
      end
      else
      begin
        U.Sub_007CEE7C(not Mask and Flags);
        V := TXStateMachine(Sub_00705944.F50).Sub_008642F8(P2);
        if (V >= Lo) and (V <= Hi) then
          TXStateMachine(Sub_00705944.F50).Sub_008638E0(P7);
      end;
    end;
  end;
end;

{ $00654C84 }
procedure Sub_00654C84(P1, P2, P3, P4, P5: Integer; const P6, P7, P8, P9: AnsiString); stdcall;
var
  O: TXGameObject;
  M: Integer;
  N: Integer;
  X: Integer;
  Q: TObject;
begin
  if Sub_00705944.Sub_00705D48 then begin
    O := ScriptCurGO;
    if O.Sub_007C7EAC then begin
      M := O.Field0808;
      N := O.CollidedTag;
      if N > 1 then begin
        O.Sub_007CEE7C(M and not P1);
        case N of
          3: TXStateMachine(Sub_00705944.F50).Sub_008638E0(P6);
          4: begin
               Q := O.StateTargetObject;
               if not (Q is TXGameObject) then Q := nil;
               if (Q <> nil) and TXGameObject(Q).Sub_007C7EAC then
                 TXStateMachine(Sub_00705944.F50).Sub_008638E0(P7)
               else
                 TXStateMachine(Sub_00705944.F50).Sub_008638E0(P6);
             end;
          2: begin
               Q := O.StateTargetObject;
               if not (Q is TXGameObject) then Q := nil;
               if (Q = nil) or not TXGameObject(Q).Sub_007C7EAC then
                 TXStateMachine(Sub_00705944.F50).Sub_008638E0(P6);
             end;
        end;
        if (O.AnimationController.Flags and 2) <> 0 then O.AnimationController.Flags := O.AnimationController.Flags and not 2;
      end else begin
        O.Sub_007CEE7C(M and not P1);
        X := TXStateMachine(Sub_00705944.F50).Sub_008642F8(P2);
        if (X >= P4) and (X <= P5) then
          TXStateMachine(Sub_00705944.F50).Sub_008638E0(P8);
        if TXStateMachine(Sub_00705944.F50).Sub_008642F8(P3) <> 0 then
          TXStateMachine(Sub_00705944.F50).Sub_008638E0(P9);
      end;
    end;
  end;
end;

{ $00654E0C }
function CreatePoolGameObjectHandle(const Race,Base:AnsiString;
X,Y,Z:Single):Integer;
stdcall;
var
  Pl: TXPlayer;
  Group: TXGroup;
  Obj: TXGameObject;
  Position: TAffineVector;
begin
  Pl := TXPlayers(Sub_00705944.Sub_00705DBC).Sub_0078F90C('@pool');
  if Pl = nil then Pl := CreatePoolPlayer;
  Group := TXGroups(Pl.FGroups).Sub_007C0104(Base);
  Position[0] := X;
  Position[1] := Y;
  Position[2] := Z;
  if (Group <> nil) and (Group.Sub_007B1F4C > 0) then
  begin
    Obj := Group.Sub_007B1D58(Group.Sub_007B1F4C - 1);
    Group.Sub_007B1DD0(Obj);
    Obj.FPosition.Sub_00890D00(Position);
  end
  else
    Obj := Pl.Sub_0078EC3C(Race, Base, Position, 0, 0, 0, 0, 0, 0, 0);
  Result := Integer(PtrInt(Obj));
end;

{ $00654F24 }
{ FreeToPoolGameObjectHandle }
procedure Sub_00654F24(Handle: Integer); stdcall;
var
  O: TXGameObject;
  Q: TXGroup;
  Pl: TXPlayer;
begin
  O := ScriptGO(Handle);
  if O = nil then Exit;
  Pl := TXPlayers(Sub_00705944.Sub_00705DBC).Sub_0078F90C('@pool');
  if Pl = nil then Pl := CreatePoolPlayer;
  Q := TXGroups(Pl.FGroups).Sub_007C0104(O.Sub_007C7DB8);
  if Q = nil then
  begin
    Q := Pl.Sub_0078EE04;
    Q.FName := O.Sub_007C7DB8;
    Q.FEnabled := False;
    Q.FNoRebuildCmds := True;
  end;
  Q.Sub_007B1D74(O);
end;

{ $00655058 }
procedure FreeToPoolGameObjectTimeoutHandle(gohandle:Integer;Timeout:Single);stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(gohandle);
  if Obj <> nil then
    TXPoolBehaviour(Sub_004C4A80(Obj.GetBehaviours, TXPoolBehaviour)).FTimeOut := Timeout;
end;

{ $0065508C }
function GetGameObjectRaceTag(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(gohandle);
  if Obj <> nil then Result := TXRace(Obj.Sub_007C73FC).FTag else Result := 0;
end;

{ $006550B8 }
{ OctreeRayCastIntersect }
function Sub_006550B8(Handle: Integer; RSX, RSY, RSZ, DirX, DirY, DirZ: Single; var PX, PY, PZ: Single;
  var NX, NY, NZ: Single): Boolean; stdcall;
var
  O: TXGameObject;
  P, N: TVector;
begin
  Result := False;
  O := ScriptGO(Handle);
  if O <> nil then
  begin
    Result := O.Sub_007CD1E0(Sub_004A21E8(RSX, RSY, RSZ, 1), Sub_004A21E8(DirX, DirY, DirZ, 0), @P, @N);
    PX := P[0];
    PY := P[1];
    PZ := P[2];
    NX := N[0];
    NY := N[1];
    NZ := N[2];
  end;
end;

{ $00655150 }
{ OctreeRayCastIntersectChildren }
function Sub_00655150(Handle: Integer; RSX, RSY, RSZ, DirX, DirY, DirZ: Single; var PX, PY, PZ: Single;
  var NX, NY, NZ: Single): Boolean; stdcall;
var
  O: TXGameObject;
  P, N: TVector;
begin
  Result := False;
  O := ScriptGO(Handle);
  if O <> nil then
  begin
    Result := O.Sub_007CD1FC(Sub_004A21E8(RSX, RSY, RSZ, 1), Sub_004A21E8(DirX, DirY, DirZ, 0), P, N);
    PX := P[0];
    PY := P[1];
    PZ := P[2];
    NX := N[0];
    NY := N[1];
    NZ := N[2];
  end;
end;

{ $006551E8 }
procedure GameObjectResetFrameAnimationBlend(gohandle:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007C8170;
end;

{ $00655208 }
procedure SetGameObjectOrientationByHandle(gohandle:Integer;up_x:Single;up_y:Single;up_z:Single;dir_x:Single;dir_y:Single;dir_z:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin Obj.Up.DirectX:=up_x;Obj.Up.DirectY:=up_y;Obj.Up.DirectZ:=up_z;Obj.Direction.Sub_00890C10( dir_x, dir_y, dir_z); end;
end;

{ $00655248 }
procedure GetGameObjectOrientationByHandle(Handle:Integer;
var UpX,UpY,UpZ,DirX,DirY,DirZ:Single);
stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if Obj <> nil then
  begin
    DirX := Obj.FDirection.FCoords[0];
    DirY := Obj.FDirection.FCoords[1];
    DirZ := Obj.FDirection.FCoords[2];
    UpX := Obj.FUp.FCoords[0];
    UpY := Obj.FUp.FCoords[1];
    UpZ := Obj.FUp.FCoords[2];
  end
  else
  begin
    DirX := 1;
    DirY := 0;
    DirZ := 0;
    UpX := 0;
    UpY := 1;
    UpZ := 0;
  end;
end;

{ $006552C8 }
function GetGameObjectParentHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Integer(PtrInt(Obj.Parent)) else Result := 0;
end;

{ $006552E8 }
procedure SetGameObjectBVTestEnabledByHandle(gohandle:Integer;val:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007CD140(val);
end;

{ $00655308 }
function GetGameObjectBVTestEnabledByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CD0D0 else Result := False;
end;

{ $0065532C }
procedure SetGameObjectBVTestShpereRadiusByHandle(gohandle:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007CD170(val);
end;

{ $0065534C }
function GetGameObjectBVTestShpereRadiusByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CD104 else Result := 0.0;
end;

{ $0065537C }
procedure SetGameObjectCollisionPriorityByHandle(gohandle:Integer;aprior:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Sub_007CFEBC(aprior);
end;

{ $0065539C }
function GetGameObjectCollisionPriorityByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CFEA4 else Result := 0;
end;

{ $006553C0 }
function GameObjectCheckLine(Handle:Integer;
X1,Z1,X2,Z2:Single;
var X,Z:Single):Integer;
stdcall;
var
  Obj: TXGameObject;
  Hit: TAffineVector;
begin Hit := NullVector;
Obj := ScriptGO(Handle);
if(Obj<>nil)and(Obj.CollisionData<>nil)then Result := Obj.CollisionData.Sub_0084BC8C(Sub_004A2144(X1, 0, Z1), Sub_004A2144(X2, 0, Z2), Hit)and $7F else Result := 0;
X := Hit[0];
Z := Hit[2];
end;

{ $00655450 }
{ GetWallCollidedCount }
function Sub_00655450(Handle: Integer): Integer; stdcall;
var
  B: TXGameObject;
  Q: TXMainWallBlockItem;
  R: TXCastleWall;
begin
  Result := 0;
  B := ScriptGO(Handle);
  if B = nil then Exit;
  Q := Sub_00705944.F4C.FWallConstructor.Sub_00747558(B.Sub_007C7D48);
  if Q = nil then Exit;
  R := Sub_00705944.F4C.FWallConstructor.Sub_007481E0(Q);
  if R = nil then Exit;
  Result := R.FOccupiedCount;
end;

{ $006554E4 }
function Sub_006554E4(N: Integer): Integer; stdcall;
var
  O: TXGameObject;
  P: TXMainWallBlockItem;
  Q: TXCastleWall;
begin
  Result := 0;
  O := ScriptGO(N);
  if O <> nil then
  begin
    P := Sub_00747558(Sub_00705944.F4C.WallConstructor, O.Sub_007C7D48);
    if P <> nil then
    begin
      Q := Sub_00705944.F4C.WallConstructor.Sub_007481E0(P);
      if Q <> nil then
        Result := Q.Sub_0074B068 * Q.Sub_0074B05C;
    end;
  end;
end;

{ $0065558C }
procedure SetGameObjectColIntMaskOptionsByHandle(const Handle:Integer;
const Test,Write:Boolean);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin Obj.CollisionData.FOptions:=[];
if Test then Obj.CollisionData.FOptions:=Obj.CollisionData.FOptions+[coTest];
if Write then Obj.CollisionData.FOptions:=Obj.CollisionData.FOptions+[coWrite];
Obj.Sub_007CBD3C;
end;
end;

{ $006555FC }
procedure SetGameObjectColIntMaskTestTypeOptionByHandle(const Handle:Integer;
const Name:AnsiString);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin Obj.CollisionData.FTestTypeOption:=TXCollisionTestTypeOption(Sub_00895358(CollisionTestTypeOptionNames, Name, Ord(Obj.CollisionData.FTestTypeOption)));
Obj.Sub_007CBD3C;
end;
end;

{ $00655648 }
procedure SetGameObjectColIntMaskTestPriorityOptionByHandle(const Handle:Integer;
const Name:AnsiString);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin Obj.CollisionData.FTestPriorityOption:=TXCollisionTestPriorityOption(Sub_00895358(CollisionTestPriorityOptionNames, Name, Ord(Obj.CollisionData.FTestPriorityOption)));
Obj.Sub_007CBD3C;
end;
end;

{ $00655694 }
{ SetGameObjectVisualPropertiesByHandle }
procedure Sub_00655694(const Handle: Integer; const NewRace, NewBase: AnsiString); stdcall;
var
  O: TXGameObject;
  Race: TXRace;
  Coll: TXObjectCollection;
  Z: TXObjectItem;
  V1, V2: TAffineVector;
  PT: TProgressTimes;
begin
  O := ScriptGO(Handle);
  if O = nil then Exit;
  if NewRace = '' then
    Race := TXRace(O.Sub_007C73FC)
  else
    Race := Sub_00705944.F4C.Sub_00710068.Sub_00572DF0(NewRace);
  if Race <> nil then Coll := Race.FObjectCollection else Coll := nil;
  if Coll <> nil then Z := Coll.Sub_00573F58(NewBase) else Z := nil;
  if Z = nil then Exit;
  V1 := O.FDirection.Sub_00890D28;
  V2 := O.FUp.Sub_00890D28;
  if O.Sub_004CC40C then Sub_004C4B00(O.GetBehaviours);
  if O.Sub_004CC458 then Sub_004C4B00(O.GetEffects);
  O.Sub_007C39A0;
  O.Sub_007CED58;
  O.Sub_007C76B8(Z.GetLODActor);
  O.Sub_007C5368(Z.GetProperties.FActorProperty);
  O.Sub_007C5444(Z.GetProperties.FMaterialProperty);
  O.Sub_007C5958(Z.GetProperties.FAutoChildrenProperty);
  O.Sub_007C5594(Z.GetProperties.FScaleProperty);
  O.Sub_007C6464(Z.GetProperties.FCollisionMeshProperty);
  O.Sub_007C6368(Z.GetProperties.FFrameAnimationProperty);
  O.Sub_007C5640(Z.GetProperties.FDirectionUpProperty);
  O.Sub_007C5E44(Z.GetProperties.FMoveProperty);
  O.Sub_007C5EC8(Z.GetProperties.FRotateProperty);
  O.Sub_007C5F54(Z.GetProperties.FSoundProperty);
  O.Sub_007C5FE8(Z.GetProperties.FPFXProperty);
  O.Sub_007C63F0(Z.GetProperties.FSelectionProperty);
  O.Sub_007CED34;
  O.FDirection.Sub_00890C7C(V1);
  O.FUp.Sub_00890D00(V2);
  PT.newTime := Sub_00705944.F4C.FNewTime;
  PT.deltaTime := 0.001;
  O.Sub_00890850(PT);
end;

{ $00655884 }
function Sub_00655884(Id1, Id2: Integer): Integer; stdcall;
var
  I: Integer;
  Best: Single;
  D: Single;
  A: TXGameObject;
  B: TXPlayer;
  C: TXGameObject;
begin
  Result := 0;
  A := ScriptGO(Id1);
  B := TXPlayer(Sub_00705944.Sub_00706180(TObject(PtrInt(Id2))));
  if (A <> nil) and (B <> nil) then
  begin
    Best := 3.4E38;
    for I := 0 to B.Sub_0078EDEC - 1 do
    begin
      C := B.Sub_0078E3E8(I);
      D := Sub_004A396C(A.Sub_004CA428,  C.Sub_004CA428);
      if NotTrue(D >= Best) then  { 655913 }
      begin
        Best := D;
        Result := Integer(PtrInt(C));
      end;
    end;
  end;
end;

{ $00655930 }
function Sub_00655930(Id1, Id2: Integer; R: Single): Boolean; stdcall;
var
  O1: TXGameObject;
  R2: Single;
  D: Single;
  O2: TXPlayer;
  It: TXGameObject;
  I: Integer;
begin

  Result := False;
  O1 := ScriptGO(Id1);
  O2 := TXPlayer(Sub_00705944.Sub_00706180(TObject(PtrInt(Id2))));
  if (O1 <> nil) and (O2 <> nil) then
  begin
    R2 := R * R;
    for I := 0 to O2.Sub_0078EDEC - 1 do
    begin
      It := O2.Sub_0078E3E8(I);
      D := Sub_004A396C(O1.Sub_004CA428,  It.Sub_004CA428);
      if NotTrue(D >= R2) then  { 6559C1 }
      begin
        Result := True;
        Break;
      end;
    end;
  end;
end;

{ $006559DC }
procedure GetGameObjectAxisAlignedDimensionsByHandle(const Handle:Integer;
var X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
  V: TVector;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin V := Obj.Sub_004CA664;
X := V[0];
Y := V[1];
Z := V[2];
end else begin X := 0;
Y := 0;
Z := 0;
end;
end;

{ $00655A34 }
function GetGameObjectOnStateDestroyByHandle(gohandle:Integer):AnsiString;stdcall;
label
  Missing;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if not (Obj<>nil) then goto Missing;
 if not (Obj.Sub_007C330C) then goto Missing;
 Result := Obj.ObjectData.StateMachineProperty.DestroyStateName;
 Exit;
Missing: Result := '';
end;

{ $00655A7C }
procedure SetGameObjectOnStateDestroyByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin if Obj.Sub_007C330C then begin Obj.ObjectData.StateMachineProperty.DestroyStateName:=state; end; end;
end;

{ $00655AB8 }
procedure SetGameObjectPlayerHandleByHandle(const Handle,NewPlayer:Integer);
stdcall;
var
  Obj: TXGameObject;
  Player: Pointer;
begin Obj := ScriptGO(Handle);
Player := Sub_00705944.Sub_00706180(TObject(PtrInt(NewPlayer)));
if(Obj<>nil)and(Player<>nil)and(Obj.OwnerPlayer<>nil)then TXPlayer(Obj.OwnerPlayer).Sub_0078ED10(Obj, TXPlayer(Player));
end;

{ $00655B00 }
function GetGameObjectWantWallCellHandleByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Integer(PtrInt(TXTrackPoint(Obj.FField0495).F160)) else Result := 0;
end;

{ $00655B28 }
function GetGameObjectWantWallHandleByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
  Cell: TObject;
begin
  Obj := ScriptGO(gohandle);
  if Obj <> nil then
  begin
    Cell := TXTrackPoint(Obj.FField0495).F160;
    if Cell <> nil then
      Result := Integer(PtrInt(TXCastleWallCell(Cell).FWall))
    else
      Result := 0;
  end
  else
    Result := 0;
end;

{ $00655B5C }
function Sub_00655B5C(A1: Integer): TObject; stdcall;
var
  O: TXGameObject;
begin
  O := ScriptGO(A1);
  if O <> nil then begin
    Result := Sub_00747558(Sub_00705944.F4C.WallConstructor, O.Sub_007C7D48);
    Result := Sub_00705944.F4C.WallConstructor.Sub_007481E0(TXMainWallBlockItem(Result));
  end else
    Result := nil;
end;

{ $00655BE8 }
function GetGameObjectActiveWallCellHandleByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Integer(PtrInt(TXTrackPoint(Obj.FField0495).F15C)) else Result := 0;
end;

{ $00655C10 }
procedure GameObjectDeleteWantWallCellByHandle(gohandle:Integer);stdcall;
label
  Missing;
var
  Value0: TXGameObject;
begin
 Value0 := ScriptGO(gohandle);
 if (Value0=nil) then goto Missing;
 TXTrackPoint(Value0.FField0495).Sub_007D6E70(nil);
 Missing:
 ;
end;

{ $00655C38 }
function GameObjectCreateProgressStateMachineBehaviour(Handle:Integer;
const FileName,StateName:AnsiString;
Static,Enabled:Boolean;
Interval:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
  C: TOSWBehaviours;
  Item: TXProgressStateMachineBehaviour;
  SM: TXStateMachine;
  I: Integer;
begin
  Result := 0;
  Obj := ScriptGO(Handle);
  if Obj = nil then Exit;
  Item := nil;
  C := Obj.GetBehaviours;
  for I := C.Count - 1 downto 0 do
    if Sub_004C49A8(C, I) is TXProgressStateMachineBehaviour then
    begin
      Item := TXProgressStateMachineBehaviour(Sub_004C49A8(C, I));
      Break;
    end;
  if Item = nil then
  begin
    Item := TXProgressStateMachineBehaviour.Create(Obj.GetBehaviours);
    if (FileName = '') and (Obj.Sub_007C32EC <> nil) then
      SM := Obj.Sub_007C32EC
    else
      SM := Obj.Sub_007D0280.Sub_0056A838(FileName);
    if Static then
      Item.Sub_00618C1C(SM)
    else
      Item.Sub_00618C34(SM);
    Item.Sub_00618CA8(StateName);
    Item.FInterval := Interval;
    Item.FEnabled := Enabled;
  end;
  Result := Integer(PtrInt(Item));
end;

{ $00655D20 }
procedure GameObjectDestroyProgressStateMachineBehaviour(Handle:Integer);
stdcall;
var
  Obj: TXGameObject;
  I: Integer;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and Obj.Sub_004CC40C then for I := Obj.GetBehaviours.FC-1 downto 0 do if Sub_004C49A8(Obj.GetBehaviours, I) is TXProgressStateMachineBehaviour then Sub_004C49A8(Obj.GetBehaviours, I).Destroy;
end;

{ $00655D94 }
function GetGameObjectBVRayCastIntersectEnabledByHandle(gohandle:Integer):Boolean;stdcall;
label
  Missing;
var
  Value0: TXGameObject;
  Value1: Boolean;
begin
 Value0 := ScriptGO(gohandle);
 if (Value0=nil) then goto Missing;
 Value1 := Value0.Sub_007CD02C;
 Missing:
 Result := Value1;
 ;
end;

{ $00655DB8 }
procedure SetGameObjectBVRayCastIntersectEnabledByHandle(const Handle:Integer;
const Value:Boolean);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and Sub_00846754(Obj.ObjectData, Obj.ObjectData.CollisionMeshProperty)then Obj.ObjectData.CollisionMeshProperty.BVRayCastIntersect:=Value;
end;

{ $00655DFC }
function GetGameObjectBVUseTrackNodeByHandle(gohandle:Integer):Boolean;stdcall;
label
  Missing;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if not (Obj<>nil) then goto Missing;
 if not (Obj.Sub_007CD02C) then goto Missing;
 Result := Obj.ObjectData.CollisionMeshProperty.BVUseTrackNode;
 Exit;
Missing: Result := False;
end;

{ $00655E38 }
procedure SetGameObjectBVUseTrackNodeByHandle(gohandle:Integer;cbvusetracknode:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin if Obj.Sub_007CD02C then begin Obj.ObjectData.CollisionMeshProperty.BVUseTrackNode:=cbvusetracknode; end; end;
end;

{ $00655E74 }
function GetGameObjectIntervalFactorByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Actor.IntervalFactor else Result := 1.0;
end;

{ $00655EAC }
procedure SetGameObjectIntervalFactorByHandle(gohandle:Integer;intervalfactor:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if (Obj<>nil) and SyncGuardOn[sgKeepBlowSpeed] and (intervalfactor = 1) then   { PORT }
  with Sub_00705944.F4C.FRecordManager do
   if SyncKeepsBlowSpeed(Obj.FField0808, Obj.FField0808, Obj.Actor.IntervalFactor, 1, FField0328, FMode) then Exit;
 if Obj<>nil then Obj.Actor.IntervalFactor:=intervalfactor;
end;

{ $00655ED4 }
function GetGameObjectTrackPointCorrectIntervalByHandle(gohnd:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F108 else Result := False;
end;

{ $00655EFC }
procedure SetGameObjectTrackPointCorrectIntervalByHandle(gohnd:Integer;val:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F108:=val;
end;

{ $00655F24 }
function GetGameObjectStartFrameByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Sub_007C76EC(Obj) else Result := 0;
end;

{ $00655F48 }
procedure SetGameObjectStartFrameByHandle(const Handle,Value:Integer);
stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if Obj = nil then Exit;
  Obj.Sub_007C76FC(Value);
  if Pointer(TXBaseActor(Obj.Sub_007C76A8).FTagObject) = Pointer(Obj.FActor) then
    TXBaseActor(Obj.Sub_007C76A8).FStartFrame := Value;
end;

{ $00655F94 }
function GetGameObjectEndFrameByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Sub_007C770C(Obj) else Result := 0;
end;

{ $00655FB8 }
procedure SetGameObjectEndFrameByHandle(const Handle,Value:Integer);
stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if Obj = nil then Exit;
  Obj.Sub_007C771C(Value);
  if Pointer(TXBaseActor(Obj.Sub_007C76A8).FTagObject) = Pointer(Obj.FActor) then
    TXBaseActor(Obj.Sub_007C76A8).FEndFrame := Value;
end;

{ $00656004 }
function GetGameObjectCurrentFrameBlendByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Sub_007C774C(Obj) else Result := 0;
end;

{ $00656028 }
procedure SetGameObjectCurrentFrameBlendByHandle(const Handle,Value:Integer);
stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if Obj = nil then Exit;
  Obj.Sub_007C775C(Value);
  if Pointer(TXBaseActor(Obj.Sub_007C76A8).FTagObject) = Pointer(Obj.FActor) then
    TXBaseActor(Obj.Sub_007C76A8).FCurrentFrameBlend := Value;
end;

{ $00656074 }
function GetGameObjectMaxFrameBlendByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Actor.MaxFrameBlend else Result := 0;
end;

{ $0065609C }
procedure SetGameObjectMaxFrameBlendByHandle(gohandle:Integer;maxframeblend:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Actor.MaxFrameBlend:=maxframeblend;
end;

{ $006560C4 }
function GetGameObjectMinFrameBlendByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Actor.MinFrameBlend else Result := 0;
end;

{ $006560EC }
procedure SetGameObjectMinFrameBlendByHandle(gohandle:Integer;minframeblend:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Actor.MinFrameBlend:=minframeblend;
end;

{ $00656114 }
function GetGameObjectStartFrameBlendByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Actor.StartFrame else Result := 0;
end;

{ $0065613C }
procedure SetGameObjectStartFrameBlendByHandle(const Handle:Integer;
const Value:Integer);
stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if Obj = nil then Exit;
  Obj.FActor.FStartFrame := Value;
  if Pointer(TXBaseActor(Obj.Sub_007C76A8).FTagObject) = Pointer(Obj.FActor) then
    TXBaseActor(Obj.Sub_007C76A8).FStartFrameBlend := Value;
end;

{ $0065618C }
function GetGameObjectEndFrameBlendByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Actor.EndFrame else Result := 0;
end;

{ $006561B4 }
procedure SetGameObjectEndFrameBlendByHandle(const Handle:Integer;
const Value:Integer);
stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if Obj = nil then Exit;
  Obj.FActor.FEndFrame := Value;
  if Pointer(TXBaseActor(Obj.Sub_007C76A8).FTagObject) = Pointer(Obj.FActor) then
    TXBaseActor(Obj.Sub_007C76A8).FEndFrameBlend := Value;
end;

{ $00656204 }
function GetGameObjectOrignIntervalByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(gohandle);
  if Obj <> nil then Result := TXBaseActor(Obj.Sub_007C76A8).FOrignInterval else Result := 0;
end;

{ $00656234 }
procedure SetGameObjectOrignIntervalByHandle(gohandle:Integer;origninterval:Integer);stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(gohandle);
  if Obj <> nil then TXBaseActor(Obj.Sub_007C76A8).FOrignInterval := origninterval;
end;

{ $00656260 }
procedure SetGameObjectCurrentFrameDeltaByHandle(const Handle:Integer;
const Value:Single);
stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if Obj = nil then Exit;
  Obj.FActor.FFrameDelta := Value;
  if Pointer(TXBaseActor(Obj.Sub_007C76A8).FTagObject) = Pointer(Obj.FActor) then
    TXBaseActor(Obj.Sub_007C76A8).FCurrentFrameDelta := Value;
end;

{ $006562B0 }
function GetGameObjectFrameAnimationDataByHandle(const Handle:Integer;
const Name:AnsiString;
var First,Last:Integer):Boolean;
stdcall;
var
  Obj: TXGameObject;
  A: TXAnimation;
begin
  Obj := ScriptGO(Handle);
  if (Obj <> nil) and (Obj.Sub_007C76A8 <> nil) and (TXBaseActor(Obj.Sub_007C76A8).FAnimations <> nil) then
  begin
    A := TXBaseActor(Obj.Sub_007C76A8).FAnimations.Sub_005515A8(Name);
    if A <> nil then
    begin
      Result := True;
      First := A.FStartFrame;
      Last := A.FEndFrame;
    end
    else
    begin
      Result := False;
      First := 0;
      Last := 0;
    end;
  end
  else
  begin
    Result := False;
    First := 0;
    Last := 0;
  end;
end;

{ $00656330 }
function GetGameObjectAnimationCycleCountFrameByHandle(const Handle:Integer;
const Name:AnsiString):Integer;
stdcall;
var
  Obj: TXGameObject;
  Cycles: TXAnimationCycles;
  A: TXAnimation;
  I: Integer;
begin
  Result := 0;
  Obj := ScriptGO(Handle);
  if (Obj = nil) or (Obj.FAnimationController = nil) then Exit;
  Cycles := Obj.FAnimationController.Member0064.Sub_0086EB38(Name);
  if Cycles = nil then Exit;
  for I := 0 to Cycles.Sub_0086E5E4 - 1 do
  begin
    A := TXBaseActor(Obj.Sub_007C76A8).FAnimations.Sub_005515A8(Cycles.Sub_0086E560(I).FAnimationName);
    if A <> nil then
      Result := Result + Cycles.Sub_0086E560(I).FNumberCycle * Abs(A.FEndFrame - A.FStartFrame);
  end;
end;

{ $006563E8 }
{ (script: remaining frames of the running animation cycle) }
function Sub_006563E8(Handle: Integer): Integer; stdcall;
var
  O: TXGameObject;
  L: TXAnimationCycles;
  W, I: Integer;
  P: TXAnimation;
begin
  Result := 0;
  O := ScriptGO(Handle);
  if (O = nil) or (O.FAnimationController = nil) then Exit;
  L := O.FAnimationController.Sub_0086F740;
  if L = nil then Exit;
  W := Abs(O.Sub_007C770C - O.Sub_007C76EC) *
    (L.Sub_0086E560(O.FAnimationController.Sub_0086F750).FNumberCycle - O.FAnimationController.Sub_0086F760 + 1);
  W := W - Abs(O.Sub_007C772C - O.Sub_007C76EC);
  Inc(Result, W);
  for I := O.FAnimationController.Sub_0086F750 + 1 to L.Sub_0086E5E4 - 1 do
  begin
    P := TXBaseActor(O.Sub_007C76A8).FAnimations.Sub_005515A8(L.Sub_0086E560(I).FAnimationName);
    if P <> nil then
      Inc(Result, L.Sub_0086E560(I).FNumberCycle * Abs(P.FEndFrame - P.FStartFrame));
  end;
end;

{ $0065650C }
function GetGameObjectDeferredFrameBlendByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Result := Obj.Actor.Field0211 else Result := False;
end;

{ $00656534 }
procedure SetGameObjectDeferredFrameBlendByHandle(gohandle:Integer;def:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then Obj.Actor.Field0211:=def;
end;

{ $0065655C }
procedure GetGameObjectDeferredFramesByHandle(const Handle:Integer;var Current,First,Last:Integer);stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if Obj <> nil then
  begin
    Current := Obj.FActor.FLastFrame;
    First := Obj.FActor.FField0597;
    Last := Obj.FActor.FField0589;
  end
  else
  begin
    Current := -1;
    First := -1;
    Last := -1;
  end;
end;

{ $006565B8 }
procedure SetGameObjectDeferredFramesByHandle(gohandle:Integer;defcurrentframe:Integer;defstartframe:Integer;defendframe:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohandle);
 if Obj<>nil then begin Obj.Actor.LastFrame:=defcurrentframe;Obj.Actor.Field0597:=defstartframe;Obj.Actor.Field0589:=defendframe; end;
end;

{ $006565F4 }
function GameObjectGetOrCreateEffectFXSourceByHandle(gohnd:Integer;const sourcename:AnsiString;const key:AnsiString):Integer;stdcall;
label
  Missing,Branch1;
var
  Owner0: TXGameObject;
  Selected1: Pointer;
begin
 Owner0 := ScriptGO(gohnd);
 if Owner0=nil then goto Missing;
 Selected1 := Sub_00761BF8(Sub_00705944.F4C.Resource.F90, Owner0, sourcename, key);
 Result := Integer(PtrInt(Selected1));
 goto Branch1;
 Missing:
 Selected1 := nil;
 Result := Integer(PtrInt(Selected1));
 Branch1:
 ;
end;

{ $00656634 }
function GameObjectGetOrCreateEffectFXManagerByHandle(gohnd:Integer;const managername:AnsiString;const key:AnsiString):Integer;stdcall;
label
  Missing,Branch1;
var
  Owner0: TXGameObject;
  Selected1: Pointer;
begin
 Owner0 := ScriptGO(gohnd);
 if Owner0=nil then goto Missing;
 Selected1 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, Owner0, managername, key);
 Result := Integer(PtrInt(Selected1));
 goto Branch1;
 Missing:
 Selected1 := nil;
 Result := Integer(PtrInt(Selected1));
 Branch1:
 ;
end;

{ $00656674 }
function GameObjectThorFXTargetByHandle(gohnd:Integer;const managername:AnsiString;const key:AnsiString;x:Single;y:Single;z:Single):Integer;stdcall;
var
  Obj: TXGameObject;
  Effect: TObject;
begin
  Result := 0;
  Obj := ScriptGO(gohnd);
  if Obj = nil then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, Obj, managername, key);
  Result := Integer(PtrInt(Effect));
  if not (Effect is TOSWBThorFX) then Exit;
  TOSWBThorFX(Effect).FTarget.Sub_00890D34(0, x);
  TOSWBThorFX(Effect).FTarget.Sub_00890D34(1, y);
  TOSWBThorFX(Effect).FTarget.Sub_00890D34(2, z);
end;

{ $006566F8 }
function GameObjectThorFXGlowSizeByHandle(gohnd:Integer;const managername:AnsiString;const key:AnsiString;glowsize:Single):Integer;stdcall;
var
  Obj: TXGameObject;
  Effect: TObject;
begin
  Result := 0;
  Obj := ScriptGO(gohnd);
  if Obj = nil then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, Obj, managername, key);
  Result := Integer(PtrInt(Effect));
  if not (Effect is TOSWBThorFX) then Exit;
  TOSWBThorFX(Effect).FGlowSize := glowsize;
end;

{ $00656754 }
function GameObjectThorFXVibrate(gohnd:Integer;const managername:AnsiString;const key:AnsiString;vibrate:Single):Integer;stdcall;
var
  Obj: TXGameObject;
  Effect: TObject;
begin
  Result := 0;
  Obj := ScriptGO(gohnd);
  if Obj = nil then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, Obj, managername, key);
  Result := Integer(PtrInt(Effect));
  if not (Effect is TOSWBThorFX) then Exit;
  TOSWBThorFX(Effect).FVibrate := vibrate;
end;

{ $006567B0 }
function GameObjectThorFXInnerColor(gohnd:Integer;const managername:AnsiString;const key:AnsiString;r:Single;g:Single;b:Single;a:Single):Integer;stdcall;
var
  Obj: TXGameObject;
  Effect: TObject;
begin
  Result := 0;
  Obj := ScriptGO(gohnd);
  if Obj = nil then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, Obj, managername, key);
  Result := Integer(PtrInt(Effect));
  if not (Effect is TOSWBThorFX) then Exit;
  TOSWBThorFX(Effect).FInnerColor.dep_004E9A9C(0, r);
  TOSWBThorFX(Effect).FInnerColor.dep_004E9A9C(1, g);
  TOSWBThorFX(Effect).FInnerColor.dep_004E9A9C(2, b);
  TOSWBThorFX(Effect).FInnerColor.dep_004E9A9C(3, a);
end;

{ $00656844 }
function GameObjectThorFXOuterColor(gohnd:Integer;const managername:AnsiString;const key:AnsiString;r:Single;g:Single;b:Single;a:Single):Integer;stdcall;
var
  Obj: TXGameObject;
  Effect: TObject;
begin
  Result := 0;
  Obj := ScriptGO(gohnd);
  if Obj = nil then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, Obj, managername, key);
  Result := Integer(PtrInt(Effect));
  if not (Effect is TOSWBThorFX) then Exit;
  TOSWBThorFX(Effect).FOuterColor.dep_004E9A9C(0, r);
  TOSWBThorFX(Effect).FOuterColor.dep_004E9A9C(1, g);
  TOSWBThorFX(Effect).FOuterColor.dep_004E9A9C(2, b);
  TOSWBThorFX(Effect).FOuterColor.dep_004E9A9C(3, a);
end;

{ $006568D8 }
function GameObjectThorFXCoreColor(gohnd:Integer;const managername:AnsiString;const key:AnsiString;r:Single;g:Single;b:Single;a:Single):Integer;stdcall;
var
  Obj: TXGameObject;
  Effect: TObject;
begin
  Result := 0;
  Obj := ScriptGO(gohnd);
  if Obj = nil then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, Obj, managername, key);
  Result := Integer(PtrInt(Effect));
  if not (Effect is TOSWBThorFX) then Exit;
  TOSWBThorFX(Effect).FCoreColor.dep_004E9A9C(0, r);
  TOSWBThorFX(Effect).FCoreColor.dep_004E9A9C(1, g);
  TOSWBThorFX(Effect).FCoreColor.dep_004E9A9C(2, b);
  TOSWBThorFX(Effect).FCoreColor.dep_004E9A9C(3, a);
end;

{ $0065696C }
function GameObjectThorFXCore(gohnd:Integer;const managername:AnsiString;const key:AnsiString;core:Boolean):Integer;stdcall;
var
  Obj: TXGameObject;
  Effect: TObject;
begin
  Result := 0;
  Obj := ScriptGO(gohnd);
  if Obj = nil then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, Obj, managername, key);
  Result := Integer(PtrInt(Effect));
  if not (Effect is TOSWBThorFX) then Exit;
  TOSWBThorFX(Effect).FCore := core;
end;

{ $006569C8 }
function GameObjectThorFXGlow(gohnd:Integer;const managername:AnsiString;const key:AnsiString;glow:Boolean):Integer;stdcall;
var
  Obj: TXGameObject;
  Effect: TObject;
begin
  Result := 0;
  Obj := ScriptGO(gohnd);
  if Obj = nil then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, Obj, managername, key);
  Result := Integer(PtrInt(Effect));
  if not (Effect is TOSWBThorFX) then Exit;
  TOSWBThorFX(Effect).FGlow := glow;
end;

{ $00656A24 }
function GameObjectThorFXWildness(gohnd:Integer;const managername:AnsiString;const key:AnsiString;wildness:Single):Integer;stdcall;
var
  Obj: TXGameObject;
  Effect: TObject;
begin
  Result := 0;
  Obj := ScriptGO(gohnd);
  if Obj = nil then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, Obj, managername, key);
  Result := Integer(PtrInt(Effect));
  if not (Effect is TOSWBThorFX) then Exit;
  TOSWBThorFX(Effect).FWildness := wildness;
end;

{ $00656A80 }
function GameObjectThorFXZWrite(gohnd:Integer;const managername:AnsiString;const key:AnsiString;zwrite:Boolean):Integer;stdcall;
var
  Obj: TXGameObject;
  Effect: TObject;
begin
  Result := 0;
  Obj := ScriptGO(gohnd);
  if Obj = nil then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, Obj, managername, key);
  Result := Integer(PtrInt(Effect));
  if not (Effect is TOSWBThorFX) then Exit;
  TOSWBThorFX(Effect).FZWrite := zwrite;
end;

{ $00656ADC }
function GameObjectThorFXZTest(gohnd:Integer;const managername:AnsiString;const key:AnsiString;ztest:Boolean):Integer;stdcall;
var
  Obj: TXGameObject;
  Effect: TObject;
begin
  Result := 0;
  Obj := ScriptGO(gohnd);
  if Obj = nil then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, Obj, managername, key);
  Result := Integer(PtrInt(Effect));
  if not (Effect is TOSWBThorFX) then Exit;
  TOSWBThorFX(Effect).FZTest := ztest;
end;

{ $00656B38 }
function GameObjectThorFXOnCalcPointState(gohnd:Integer;const managername:AnsiString;const key:AnsiString;const oncalcpointstate:AnsiString):Integer;stdcall;
var
  Obj: TXGameObject;
  Effect: TObject;
begin
  Result := 0;
  Obj := ScriptGO(gohnd);
  if Obj = nil then Exit;
  Effect := Sub_007609A4(Sub_00705944.F4C.FResource.FPFXCollection, Obj, managername, key);
  Result := Integer(PtrInt(Effect));
  if not (Effect is TOSWBThorFX) then Exit;
  TOSWBThorFX(Effect).FOnCalcPointState := oncalcpointstate;
end;

{ $00656B98 }
function GameObjectThorFXCoreBlendingMode(const Handle:Integer;
const Manager,Key,Name:AnsiString):Integer;
stdcall;
var
  Obj: TXGameObject;
  Effect: TObject;
begin Effect := nil;
Obj := ScriptGO(Handle);
if Obj<>nil then begin Effect := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, Obj, Manager, Key);
if Effect is TOSWBThorFX then TOSWBThorFX(Effect).CoreBlendingMode:=TBlendingMode(Sub_00895358(cOSWBlendingModeNames, Name, Ord(TOSWBThorFX(Effect).CoreBlendingMode)));
end;
Result := Integer(PtrInt(Effect));
end;

{ $00656C0C }
function GameObjectThorFXGlowBlendingMode(const Handle:Integer;
const Manager,Key,Name:AnsiString):Integer;
stdcall;
var
  Obj: TXGameObject;
  Effect: TObject;
begin Effect := nil;
Obj := ScriptGO(Handle);
if Obj<>nil then begin Effect := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, Obj, Manager, Key);
if Effect is TOSWBThorFX then TOSWBThorFX(Effect).GlowBlendingMode:=TBlendingMode(Sub_00895358(cOSWBlendingModeNames, Name, Ord(TOSWBThorFX(Effect).GlowBlendingMode)));
end;
Result := Integer(PtrInt(Effect));
end;

{ $00656C80 }
{ SetGameObjectAnimationCyclesListByHandle }
procedure Sub_00656C80(const Handle: Integer; const Name: AnsiString); stdcall;
var
  X: TXGameObject;
  L: TXAnimationCyclesList;
begin
  X := ScriptGO(Handle);
  if (X <> nil) and (X.FAnimationController <> nil) then
  begin
    L := TXAnimationsLibrary(Sub_00705944.F4C.FResource.FAnimationsLibrary).Sub_00870094(Name);
    X.FAnimationController.Member0064 := L;
    if L = nil then
      X.FAnimationController.Member0064 := TXAnimationsLibrary(Sub_00705944.F4C.FResource.FAnimationsLibrary).FCyclesList;
  end;
end;

{ $00656CEC }
function GetGameObjectAnimationCyclesListByHandle(const Handle:Integer):AnsiString;
stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if (Obj <> nil) and (Obj.FAnimationController <> nil) and (Obj.FAnimationController.Member0064 <> nil) then
    Result := Obj.FAnimationController.Member0064.FName
  else
    Result := '';
end;

{ $00656D40 }
function GetGameObjectDecalHandleByHandle(gohnd:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then Result := Integer(PtrInt(Obj.Decal)) else Result := 0;
end;

{ $00656D64 }
procedure SetGameObjectDecalHandleByHandle(const Handle,DecalHandle:Integer);
stdcall;
var
  Obj: TXGameObject;
  Decal: TObject;
begin Decal := TObject(PtrInt(DecalHandle));
Obj := ScriptGO(Handle);
if Obj<>nil then begin if Obj.Decal<>nil then begin Sub_00705944.F4C.GetDecalManager.Sub_0080C7D0(Obj.Decal);
Obj.Decal:=nil;
end;
if(Decal<>nil)and(Decal is TXDecal)then begin Obj.Decal:=TXDecal(Decal);
Obj.Decal.Tag:=PtrInt(Obj);
Obj.Sub_007C7FE8(Obj.Position);
end;
end;
end;

{ $00656DDC }
procedure GameObjectDestroyDecalByHandle(const Handle:Integer);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and(Obj.Decal<>nil)then begin Sub_00705944.F4C.GetDecalManager.Sub_0080C7D0(Obj.Decal);
Obj.Decal:=nil;
end;
end;

{ $00656E24 }
procedure GameObjectDeattachDecalByHandle(const Handle:Integer);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if(Obj<>nil)and(Obj.Decal<>nil)then begin Obj.Decal.Tag:=0;
Obj.Decal:=nil;
end;
end;

{ $00656E58 }
procedure GetGameObjectAbsolutePositionByHandle(const Handle:Integer;
var X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin X := Obj.Sub_004CA428[0];
Y := Obj.Sub_004CA428[1];
Z := Obj.Sub_004CA428[2];
end;
end;

{ $00656EB0 }
procedure SetGameObjectAbsolutePositionByHandle(const Handle:Integer;
const X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then Obj.Sub_004CA444(Sub_004A21E8(X, Y, Z, Obj.Sub_004CA428[3]));
end;

{ $00656EFC }
procedure GetGameObjectAbsoluteScaleByHandle(const Handle:Integer;
var X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin X := Obj.Sub_004CA218[0];
Y := Obj.Sub_004CA218[1];
Z := Obj.Sub_004CA218[2];
end;
end;

{ PORT: the game's binary declares this script procedure next to GetGameObjectAbsoluteScaleByHandle; the port
  had no registration for it, and the scripts of the random map (texturemap.inc, generatemap.inc, dogenerate.inc)
  did not compile ("Unknown Name"). Written from its declaration: the scale property of the object
  (scaleproperty of its .prop: DefaultScale, RandomScale, MinScaleFactor, MaxScaleFactor, DefaultScaleFactor);
  an object without one gives the scale it has now and no random scale ($00657830). }
procedure GetGameObjectDefScalePropsByHandle(const Handle: Integer; var X, Y, Z: Single; var Rand: Boolean;
  var MinFact, MaxFact, DefFact: Single); stdcall;
var
  Obj: TXGameObject;
  P: TXScaleProperty;
begin
  X := 1; Y := 1; Z := 1;
  Rand := False;
  MinFact := 1; MaxFact := 1; DefFact := 1;
  Obj := ScriptGO(Handle);
  if Obj = nil then Exit;                { the original has no test and ends with an access violation }
  X := Obj.Scale.FCoords[0];             { $0065789F: without the property, the scale the object has now }
  Y := Obj.Scale.FCoords[1];
  Z := Obj.Scale.FCoords[2];
  if Obj.FObjectData = nil then Exit;
  P := Obj.FObjectData.ScaleProperty;
  if (P = nil) or not Obj.FObjectData.Sub_00846754(P) then Exit;
  X := P.DefaultScale[0];
  Y := P.DefaultScale[1];
  Z := P.DefaultScale[2];
  Rand := P.RandomScale;
  MinFact := P.MinScaleFactor;
  MaxFact := P.MaxScaleFactor;
  DefFact := P.DefaultScaleFactor;
end;

{ $00656F54 }
procedure GameObjectTryRootUseNoChildrenRecTransformationByHandle(gohnd:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then Obj.Sub_007CFDA0;
end;

{ $00656F74 }
function GameObjectSetupIdentityRecTransformationByHandle(const Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Result := 0;
Obj := ScriptGO(Handle);
if Obj<>nil then Obj.Sub_007CFDE0(Result);
end;

{ $00656FA0 }
function GameObjectRootSetupIdentityRecTransformationByHandle(const Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Result := 0;
Obj := ScriptGO(Handle);
if Obj<>nil then Obj.Sub_007CFD08.Sub_007CFDE0(Result);
end;

{ $00656FD8 }
function GetGameObjectD2ToCamByHandle(hnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(hnd);
  if (Obj <> nil) and Obj.FActive then
    Result := TXSpaceChild(Obj.FTagObject).FField1002
  else
    Result := 0.0;
end;

{ $00657014 }
function GetGameObjectProgressLastTimeByHandle(hnd:Integer):Single;stdcall;
label
  Missing,Branch1;
var
  Value0: TXGameObject;
begin
 Value0 := ScriptGO(hnd);
 if (Value0=nil) then goto Missing;
 Result := Value0.Field0418;
 goto Branch1;
 Missing:
 Result := 0.0;
 Branch1:
 ;
end;

{ $00657044 }
procedure GameObjectResetProgressLastTimeByHandle(const Handle:Integer);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then Obj.Field0418:=Sub_00705944.F4C.Cadencer.CurrentTime;
end;

{ $00657080 }
procedure ScriptObjectProgress(Obj: TObject); stdcall;
var
  GameObject: TXGameObject;
  pt: TProgressTimes;
begin
  GameObject := ScriptGO(Obj);
  if GameObject <> nil then
  begin
    pt := Sub_00705944.Project.Cadencer.Sub_0050B6D4;
    GameObject.Sub_00890850(pt);   { slot 12 }
  end;
end;

{ $006570C0 }
{ GameObjectDoProgressDeltaByHandle }
procedure ScriptObjectProgressDelta(Obj: Integer; Delta: Single); stdcall;
var
  GameObject: TXGameObject;
  PT: TProgressTimes;
begin
  GameObject := ScriptGO(Obj);
  if GameObject <> nil then
  begin
    PT := Sub_00705944.F4C.FCadencer.Sub_0050B6D4;
    GameObject.FField0418 := PT.newTime - Delta;
    PT.deltaTime := Delta;
    GameObject.Sub_00890850(PT);
  end;
end;

{ $00657114 }
procedure GameObjectChangeUniqIdByHandle(gohnd:Integer;newid:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then TXSpacePartition(Sub_00705944.F4C.GetSpacePartition).MoveGameObject(Obj, newid);
end;

{ $00657148 }
function GetGameObjectCollisionMaskWidthByHandle(const Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if (Obj<>nil)and(Obj.CollisionData<>nil)and(Obj.CollisionData.FMask<>nil)then Result := Obj.CollisionData.FMask.FWidth else Result := 0;
end;

{ $00657188 }
function GetGameObjectCollisionMaskHeightByHandle(const Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if (Obj<>nil)and(Obj.CollisionData<>nil)and(Obj.CollisionData.FMask<>nil)then Result := Obj.CollisionData.FMask.FHeight else Result := 0;
end;

{ $006571C8 }
function GetGameObjectCollisionMaskValueByHandle(const Handle,Row,Col:Integer):Boolean;
stdcall;
var
  Obj: TXGameObject;
  Mask: TXCollisionMask;
begin
  Obj := ScriptGO(Handle);
  if (Obj <> nil) and (Obj.FCollisionData <> nil) and (Obj.FCollisionData.FMask <> nil) then
  begin
    Mask := Obj.FCollisionData.FMask;
    if not Mask.FReflect then
      Result := Mask.Sub_0084A130(Row, Col)
    else
      Result := Mask.Sub_0084A130(Row, Mask.FWidth - Col);
  end
  else
    Result := False;
end;

{ $00657224 }
function GetGameObjectCollisionMaskReflectByHandle(const Handle:Integer):Boolean;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if (Obj<>nil)and(Obj.CollisionData<>nil)and(Obj.CollisionData.FMask<>nil)then Result := Obj.CollisionData.FMask.FReflect else Result := False;
end;

{ $00657264 }
procedure SetGameObjectCollisionMaskReflectByHandle(const Handle:Integer;
Value:Boolean);
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if (Obj<>nil)and(Obj.CollisionData<>nil)and(Obj.CollisionData.FMask<>nil)then Obj.CollisionData.FMask.FReflect:=Value;
end;

{ $006572A0 }
function GetGameObjectTrackPointVisibleByHandle(gohnd:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F4 else Result := False;
end;

{ $006572C8 }
procedure SetGameObjectTrackPointVisibleByHandle(gohnd:Integer;val:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F4:=val;
end;

{ $006572EC }
function GetGameObjectMyTrackPointSkipPoints():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).F168 else Result := False;
end;

{ $00657314 }
procedure SetGameObjectMyTrackPointSkipPoints(val:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXTrackPoint(ScriptCurGO.FField0495).F168:=val;
end;

{ $00657344 }
function GetGameObjectTrackPointSkipPointsByHandle(gohnd:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F168 else Result := False;
end;

{ $0065736C }
procedure SetGameObjectTrackPointSkipPointsByHandle(gohnd:Integer;val:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F168:=val;
end;

{ $00657394 }
function GetGameObjectMyTrackPointSkipFactor():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).F16C else Result := 0.0;
end;

{ $006573C8 }
procedure SetGameObjectMyTrackPointSkipFactor(val:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXTrackPoint(ScriptCurGO.FField0495).F16C:=val;
end;

{ $006573F8 }
function GetGameObjectTrackPointSkipFactorByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F16C else Result := 0.0;
end;

{ $0065742C }
procedure SetGameObjectTrackPointSkipFactorByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F16C:=val;
end;

{ $00657454 }
function GetGameObjectMyTrackPointSkipEpsilon():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).F170 else Result := 0.0;
end;

{ $00657488 }
procedure SetGameObjectMyTrackPointSkipEpsilon(val:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXTrackPoint(ScriptCurGO.FField0495).F170:=val;
end;

{ $006574B8 }
function GetGameObjectTrackPointSkipEpsilonByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F170 else Result := 0.0;
end;

{ $006574EC }
procedure SetGameObjectTrackPointSkipEpsilonByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F170:=val;
end;

{ $00657514 }
function GetGameObjectMyTrackPointSkipQuadTree():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXTrackPoint(ScriptCurGO.FField0495).F174 else Result := 0;
end;

{ $0065753C }
procedure SetGameObjectMyTrackPointSkipQuadTree(val:Integer);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXTrackPoint(ScriptCurGO.FField0495).F174:=val;
end;

{ $0065756C }
function GetGameObjectTrackPointSkipQuadTreeByHandle(gohnd:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then Result := TXTrackPoint(Obj.FField0495).F174 else Result := 0;
end;

{ $00657594 }
procedure SetGameObjectTrackPointSkipQuadTreeByHandle(gohnd:Integer;val:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then TXTrackPoint(Obj.FField0495).F174:=val;
end;

{ $006575BC }
function GetGameObjectTrackPointTagByIndexByHandle(gohnd:Integer;index:Integer):Byte;stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(gohnd);
  if (Obj <> nil) and (index >= 0) and (index < TXTrackPoint(Obj.FField0495).Sub_007D1E20) then
    Result := PByte(@TXTrackPoint(Obj.FField0495).Sub_007D5A2C(index).F14)^
  else
    Result := 0;
end;

{ $00657604 }
procedure SetGameObjectTrackPointTagByIndexByHandle(const Handle,Index:Integer;
const Value:Byte);
stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if (Obj <> nil) and (Index >= 0) and (Index < TXTrackPoint(Obj.FField0495).Sub_007D1E20) then
    PByte(@TXTrackPoint(Obj.FField0495).Sub_007D5A2C(Index).F14)^ := Value;
end;

{ $0065764C }
function GetTrackPointAddTraceDist():Single;stdcall;
begin
  Result := G_008FA5E8;
end;

{ $0065765C }
procedure SetTrackPointAddTraceDist(dist:Single);stdcall;
begin
  G_008FA5E8 := dist;
end;

{ $00657670 }
procedure SetGameObjectRotationDampingByHandle(Handle:Integer;
A,B,C:Single);
stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if Obj <> nil then Sub_005F1648(Obj).FRotationDamping.Sub_005F1868(A, B, C);
end;

{ $006576A0 }
procedure SetGameObjectTranslationDampingByHandle(Handle:Integer;
A,B,C:Single);
stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if Obj <> nil then Sub_005F1648(Obj).FTranslationDamping.Sub_005F1868(A, B, C);
end;

{ $006576D0 }
procedure SetGameObjectTurnSpeedByHandle(Handle:Integer;
Speed:Single);
stdcall;
var
  Obj: TXGameObject;
begin
  Obj := ScriptGO(Handle);
  if Obj <> nil then Sub_005F1648(Obj).FTurnSpeed := Speed;
end;

{ $006576F4 }
function GetGameObjectTagFloatByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then Result := Obj.TagFloat;
end;

{ $0065771C }
procedure SetGameObjectTagFloatByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := ScriptGO(gohnd);
 if Obj<>nil then Obj.TagFloat:=val;
end;

{ $00657740 }
procedure GetGameObjectEulerFromMatrixByHandle(Handle:Integer;
var Turn,Pitch,Roll:Single);
stdcall;
var
  Obj: TXGameObject;
  Matrix: TMatrix;
  Euler: TAffineVector;
begin Obj := ScriptGO(Handle);
if Obj<>nil then begin Matrix := Obj.Sub_004CA134;
Sub_004A5048(Matrix);
Sub_004A70FC(Matrix, Euler, TEulerOrder(0));
Turn := Sub_004A6520(Euler[0]);
Pitch := Sub_004A6520(Euler[1]);
Roll := Sub_004A6520(Euler[2]);
end;
end;

{ $006577AC }
function GetGameObjectLibMaterialByHandle(const Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := ScriptGO(Handle);
if Obj<>nil then Result := Integer(Obj.Sub_007CCF9C)else Result := 0;
end;

{ $006577D4 }
function Sub_006577D4(S0: Integer): Integer; stdcall;
var
  T0: TOSWLibMaterial;
begin
  T0 := TOSWLibMaterial(Sub_00705944.Sub_00706484(TObject(PtrInt(S0))));
  if (T0 <> nil) and (T0.ShaderTexEx <> nil) then begin
Result := T0.ShaderTexEx.Sub_004EEC64;
end else begin
Result := 0;
end;
end;

{ $00657804 }
function GetLibMaterialTextureFormat(mathnd:Integer):Integer;stdcall;
var
  Obj: TOSWLibMaterial;
begin
  Obj := TOSWLibMaterial(Sub_00705944.Sub_00706484(TObject(PtrInt(mathnd))));
  if Obj <> nil then
    Result := Ord(Obj.FMaterial.dep_004EF158.FTextureFormat)
  else
    Result := 0;
end;

{ $00657830 }
procedure Sub_00657830(N: Integer; var W0C, W10, W14: Single; var B18: Boolean; var W1C, W20, W24: Single); stdcall;
var
  U: TXGameObject;
begin
  U := ScriptGO(N);
  if (U <> nil) and Sub_00846754(U.ObjectData, U.ObjectData.ScaleProperty) then
    begin
      W0C := U.ObjectData.ScaleProperty.FDefaultScale[0];
      W10 := U.ObjectData.ScaleProperty.FDefaultScale[1];
      W14 := U.ObjectData.ScaleProperty.FDefaultScale[2];
      B18 := U.ObjectData.ScaleProperty.RandomScale;
      W1C := U.ObjectData.ScaleProperty.MinScaleFactor;
      W20 := U.ObjectData.ScaleProperty.MaxScaleFactor;
      W24 := U.ObjectData.ScaleProperty.DefaultScaleFactor;
    end
  else
  begin
    W0C := U.Scale.DirectX;
    W10 := U.Scale.DirectY;
    W14 := U.Scale.DirectZ;
    B18 := False;
    W1C := 1;
    W20 := 1;
    W24 := 1;
  end;
end;

{ $0062BA2C }
procedure RegisterObjectCore(Script: TDSUnit);
begin
  Script.Sub_0051A78C(' function GetGameObjectIsParent(const gohandle: Integer): Boolean', @GetGameObjectIsParent);
  Script.Sub_0051A78C('procedure GameObjectMyResetDirUp', @GameObjectMyResetDirUp);
  Script.Sub_0051A78C('procedure GameObjectResetDirUpByHandle(const gohandle: Integer)', @GameObjectResetDirUpByHandle);
  Script.Sub_0051A78C(' function GetGameObjectChildStrExistsBaseNameByHandle(const gohandle: Integer; const csubbasename: String): Integer', @GetGameObjectChildStrExistsBaseNameByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyChildStrExistsBaseName(const csubbasename: String): Integer', @GetGameObjectMyChildStrExistsBaseName);
  Script.Sub_0051A78C('procedure GameObjectAnimationControllerStatesInclude(const gohandle, state: Integer)', @GameObjectAnimationControllerStatesInclude);
  Script.Sub_0051A78C('procedure GameObjectAnimationControllerStatesExclude(const gohandle, state: Integer)', @GameObjectAnimationControllerStatesExclude);
  Script.Sub_0051A78C(' function GameObjectAddNewChild(const gohandle: integer; const racename: string; const basename: string): Integer', @GameObjectAddNewChild);
  Script.Sub_0051A78C(' function GameObjectCreateTLFAnimationChildrenBehaviour(const gohandle, gobehhandle, gotlfhandle: Integer): Integer', @GameObjectCreateTLFAnimationChildrenBehaviour);
  Script.Sub_0051A78C(' function GetGameObjectCountInTLFAnimationChildrenBehaviour(const gohandle: Integer): Integer', @GetGameObjectCountInTLFAnimationChildrenBehaviour);
  Script.Sub_0051A78C('procedure GameObjectDestroyTLFAnimationChildrenBehaviour(const gohandle: Integer)', @GameObjectDestroyTLFAnimationChildrenBehaviour);
  Script.Sub_0051A78C(' function GameObjectCreateTLFAnimationBehaviour(const gohandle, gobehhandle, gotlfhandle: Integer): Integer', @GameObjectCreateTLFAnimationBehaviour);
  Script.Sub_0051A78C('procedure SetGameObjectMatrixByHandle(const gohandle: integer; posx, posy, posz, dirx, diry, dirz, upx, upy, upz: Float)', @SetGameObjectMatrixByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectUseIdentityMatrix(const gohnd: Integer; const val: Boolean)', @SetGameObjectUseIdentityMatrix);
  Script.Sub_0051A78C(' function GetGameObjectUseIdentityMatrix(const gohnd: Integer): Boolean', @GetGameObjectUseIdentityMatrix);
  Script.Sub_0051A78C('procedure SetGameObjectUseNoChildrenRecTransformationChanged(const gohnd: Integer; const val: Boolean)', @SetGameObjectUseNoChildrenRecTransformationChanged);
  Script.Sub_0051A78C(' function GetGameObjectUseNoChildrenRecTransformationChanged(const gohnd: Integer): Boolean', @GetGameObjectUseNoChildrenRecTransformationChanged);
  Script.Sub_0051A78C(' function GetGameObjectCountInTLFAnimationBehaviour(const gohandle: Integer): Integer', @GetGameObjectCountInTLFAnimationBehaviour);
  Script.Sub_0051A78C('procedure GameObjectDestroyTLFAnimationBehaviour(const gohandle: Integer)', @GameObjectDestroyTLFAnimationBehaviour);
  Script.Sub_0051A78C('procedure GameObjectDestroyByHandle(const gohandle: Integer)', @GameObjectDestroyByHandle);
  Script.Sub_0051A78C('procedure GameObjectRequestToDestroyByHandle(const gohnd: Integer)', @GameObjectRequestToDestroyByHandle);
  Script.Sub_0051A78C(' function GameObjectGetUseableSeasonMaterialCount(const gohandle, season: Integer): Integer', @Sub_006538E8);
  Script.Sub_0051A78C(' function GameObjectIsSeasonMaterialCompatible(const gohandle, season: Integer): Boolean', @Sub_00653990);
  Script.Sub_0051A78C(' function GameObjectIsSeasonMaterialSame(const gohandle: Integer): Boolean', @Sub_00653ABC);
  Script.Sub_0051A78C('procedure GameObjectRestartAutoChildrenProperty(const gohandle: Integer)', @GameObjectRestartAutoChildrenProperty);
  Script.Sub_0051A78C(' function GetGameObjectsBetweenGroupHandle(const gohandle, targetgohandle: Integer): Integer', @GetGameObjectsBetweenGroupHandle);
  Script.Sub_0051A78C(' function GameObjectCalcPathAdvByHandle(const gohandle: Integer; const endx, endz: Float; const usethread, useclear: Boolean; const curind, skipcount, maxwavedepth: Integer; const onthreadstate: String; const calcasap: Boolean): Integer', @Sub_00653D18);
  Script.Sub_0051A78C(' function GameObjectCalcPathByHandle(const gohandle: Integer; const endx, endz: Float; usethread, useclear: Boolean): Integer', @Sub_00653DCC);
  Script.Sub_0051A78C(' function GameObjectCalcPathExtByHandle(const gohandle: Integer; const startx, startz, endx, endz: Float; usethread, useclear: Boolean): Integer', @GameObjectCalcPathExtByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectTagPathDataThread(const gohandle, tag: Integer)', @SetGameObjectTagPathDataThread);
  Script.Sub_0051A78C(' function GetGameObjectTagPathDataThread(const gohandle: Integer): Integer', @GetGameObjectTagPathDataThread);
  Script.Sub_0051A78C(' function GetGameObjectDoProcessFriendsStateLogic0(const gohandle, ffov, fmycountcollidedobjects_greater, fhiscollidedtag_equal, fhiscollidedtag_gequal: Integer; fhisisendpointindex_equal: Boolean; fhisrelativequarter_notequal: Integer): Boolean', @GetGameObjectDoProcessFriendsStateLogic0);
  Script.Sub_0051A78C('procedure GameObjectDoProcessFriendsStateLogic1(const gohandle, ffov, fcoltag_equal, fcountcolobjs_greater, fgroupstackindextoincval, fcoltagtoset: Integer; const fexecutestate: String; fhisrelquart_equal, fmyrelq_equal: Integer)', @Sub_0065405C);
  Script.Sub_0051A78C('procedure GObjDoProcFrndsStLog2(const gohandle: Integer; ffov, fcoltag_equal: Integer; fisendpind_equal: Boolean; fcountcolobjs_greater, frelquart_notequal, fgrstackindtodecv, fcoltagtoset: Integer; fexecstendpind_true, fexecstendpind_false: String)', @Sub_006543D8);
  Script.Sub_0051A78C(' function GetGameObjectDoProcessFriendsStateLogic3(const myhandle, gohandle: Integer; ffov, fcountcolobjs_greater: Integer; fisendpind_equal: Boolean; frelquart_notequal: Integer): Integer', @GetGameObjectDoProcessFriendsStateLogic3);
  Script.Sub_0051A78C(' function GetGameObjectDoFindEnemyStateLogic0(const gohandle: Integer; fgameobjectstackindex, fgameobjectstackval_notequal, fgameobjectstackval_equal, fcstatestagstatemove_and, fcenummovewalk_lequal: Integer): Integer', @Sub_006547AC);
  Script.Sub_0051A78C('procedure DoGameObjectProcLogic0AnimationReachedInf(const cenumactionfight, cenumactionresurrect: Integer; const continueteststate, dofightdefence2continuestate, resurrectstate: String)', @Sub_00654854);
  Script.Sub_0051A78C('procedure DoGameObjectProcLogic0AnimationReachedInfArch(const cenumactionfight, cenumactionresurrect, cgostack_wpnstate: Integer; const continueteststate, dofightdefence2continuestate, resurrectstate, firecontinuestate: String)', @Sub_00654998);
  Script.Sub_0051A78C('procedure DoGameObjectProcLogic0AnimationReachedCav(const cenumactionfight, cgostack_action, cenummovewalk, cenummoverun: Integer; const continueteststate, dofightdefence2continuestate, dospeedcontrolstate: String)', @Sub_00654B20);
  Script.Sub_0051A78C('procedure DoGameObjectProcLogic0AnimationReachedCavArch(const cenumactionfight, cgostack_action, cgostack_wpnstate, cenummovewalk, cenummoverun: Integer; const continuetest, dofightdefence2continue, dospeedcontrol, firecontinue: String)', @Sub_00654C84);
  Script.Sub_0051A78C(' function CreatePoolGameObjectHandle(const racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float): Integer', @CreatePoolGameObjectHandle);
  Script.Sub_0051A78C('procedure FreeToPoolGameObjectHandle(gohandle: Integer)', @Sub_00654F24);
  Script.Sub_0051A78C('procedure FreeToPoolGameObjectTimeoutHandle(gohandle: Integer; Timeout: Float)', @FreeToPoolGameObjectTimeoutHandle);
  Script.Sub_0051A78C(' function GetGameObjectRaceTag(gohandle: Integer): Integer', @GetGameObjectRaceTag);
  Script.Sub_0051A78C('procedure SetGameObjectBVTestEnabledByHandle(gohandle: Integer; val: Boolean)', @SetGameObjectBVTestEnabledByHandle);
  Script.Sub_0051A78C(' function GetGameObjectBVTestEnabledByHandle(gohandle: Integer): Boolean', @GetGameObjectBVTestEnabledByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectBVTestShpereRadiusByHandle(gohandle: Integer; val: Float)', @SetGameObjectBVTestShpereRadiusByHandle);
  Script.Sub_0051A78C(' function GetGameObjectBVTestShpereRadiusByHandle(gohandle: Integer): Float', @GetGameObjectBVTestShpereRadiusByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCollisionPriorityByHandle(gohandle: Integer; aprior: Integer)', @SetGameObjectCollisionPriorityByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCollisionPriorityByHandle(gohandle: Integer): Integer', @GetGameObjectCollisionPriorityByHandle);
  Script.Sub_0051A78C('procedure GameObjectMyTrackPointInsert(ind: Integer; x: Float; y: Float; z: Float)', @GameObjectMyTrackPointInsert);
  Script.Sub_0051A78C('procedure GameObjectTrackPointInsertByHandle(gohandle: Integer; ind: Integer; x: Float; y: Float; z: Float)', @GameObjectTrackPointInsertByHandle);
  Script.Sub_0051A78C('procedure GameObjectTrackPointSetByHandle(gohandle: Integer; ind: Integer; x: Float; y: Float; z: Float)', @GameObjectTrackPointSetByHandle);
  Script.Sub_0051A78C('procedure GameObjectTrackPointDeleteByHandle(gohandle: Integer; ind: Integer)', @GameObjectTrackPointDeleteByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyRuleUnCollidedExecFr(cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectMyRuleUnCollidedExecFr);
  Script.Sub_0051A78C('procedure SetGameObjectMyRuleUnCollidedExecEn(cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectMyRuleUnCollidedExecEn);
  Script.Sub_0051A78C('procedure SetGameObjectMyRuleUnCollidedExecNl(cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectMyRuleUnCollidedExecNl);
  Script.Sub_0051A78C('procedure SetGameObjectRuleUnCollidedExecFrByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectRuleUnCollidedExecFrByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectRuleUnCollidedExecEnByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectRuleUnCollidedExecEnByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectRuleUnCollidedExecNlByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectRuleUnCollidedExecNlByHandle);
  Script.Sub_0051A78C(' function GameObjectCheckLine(gohandle: Integer; lsx, lsz, lex, lez: Float; var resx: Float; var resz: Float): Integer', @GameObjectCheckLine);
  Script.Sub_0051A78C(' function GetWallCollidedCount(gohandle: Integer): Integer', @Sub_00655450);
  Script.Sub_0051A78C(' function GetWallMaxCollidedCount(gohandle: Integer): Integer', @Sub_006554E4);
  Script.Sub_0051A78C(' function OctreeRayCastIntersect(gohandle: Integer; rs_x, rs_y, rs_z: Float; dir_x, dir_y, dir_z: Float; var p_x, p_y, p_z: Float; var n_x, n_y, n_z: Float): Boolean', @Sub_006550B8);
  Script.Sub_0051A78C(' function OctreeRayCastIntersectChildren(gohandle: Integer; rs_x, rs_y, rs_z: Float; dir_x, dir_y, dir_z: Float; var p_x, p_y, p_z: Float; var n_x, n_y, n_z: Float): Boolean', @Sub_00655150);
  Script.Sub_0051A78C('procedure GameObjectResetFrameAnimationBlend(gohandle: Integer)', @GameObjectResetFrameAnimationBlend);
  Script.Sub_0051A78C('procedure SetGameObjectOrientationByHandle(gohandle: Integer; up_x: Float; up_y: Float; up_z: Float; dir_x: Float; dir_y: Float; dir_z: Float)', @SetGameObjectOrientationByHandle);
  Script.Sub_0051A78C('procedure GetGameObjectOrientationByHandle(gohandle: Integer; var up_x: Float; var up_y: Float; var up_z: Float; var dir_x: Float; var dir_y: Float; var dir_z: Float)', @GetGameObjectOrientationByHandle);
  Script.Sub_0051A78C(' function GetGameObjectParentHandle(gohandle: Integer): Integer', @GetGameObjectParentHandle);
  Script.Sub_0051A78C('procedure SetGameObjectColIntMaskOptionsByHandle(const gohandle: Integer; const optest, opwrite: Boolean)', @SetGameObjectColIntMaskOptionsByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectColIntMaskTestTypeOptionByHandle(const gohandle: Integer; const testtypeoption: String)', @SetGameObjectColIntMaskTestTypeOptionByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectColIntMaskTestPriorityOptionByHandle(const gohandle: Integer; const testpriorityoption: String)', @SetGameObjectColIntMaskTestPriorityOptionByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectVisualPropertiesByHandle(const gohandle: Integer; const newrace, newbase: String)', @Sub_00655694);
  Script.Sub_0051A78C(' function GetGameObjectNearestToPlayerByHandle(const gohandle: Integer; toplayerhnd: Integer): Integer', @Sub_00655884);
  Script.Sub_0051A78C(' function GetGameObjectExistPlayerInRadiusByHandle(const gohandle, toplayerhnd: Integer; const rad: Float): Boolean', @Sub_00655930);
  Script.Sub_0051A78C('procedure GetGameObjectAxisAlignedDimensionsByHandle(const gohandle: Integer; var x, y, z: Float)', @GetGameObjectAxisAlignedDimensionsByHandle);
  Script.Sub_0051A78C(' function GetGameObjectOnStateDestroyByHandle(const gohandle: Integer): String', @GetGameObjectOnStateDestroyByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectOnStateDestroyByHandle(const gohandle: Integer; const state: String)', @SetGameObjectOnStateDestroyByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectPlayerHandleByHandle(const gohandle, newplayerhandle: Integer)', @SetGameObjectPlayerHandleByHandle);
  Script.Sub_0051A78C(' function GetGameObjectWantWallCellHandleByHandle(const gohandle: Integer): Integer', @GetGameObjectWantWallCellHandleByHandle);
  Script.Sub_0051A78C(' function GetGameObjectWantWallHandleByHandle(const gohandle: Integer): Integer', @GetGameObjectWantWallHandleByHandle);
  Script.Sub_0051A78C(' function GetGameObjectWallHandleByHandle(const wallhandle: Integer): Integer', @Sub_00655B5C);
  Script.Sub_0051A78C(' function GetGameObjectActiveWallCellHandleByHandle(const gohandle: Integer): Integer', @GetGameObjectActiveWallCellHandleByHandle);
  Script.Sub_0051A78C('procedure GameObjectDeleteWantWallCellByHandle(const gohandle: Integer)', @GameObjectDeleteWantWallCellByHandle);
  Script.Sub_0051A78C(' function GameObjectCreateProgressStateMachineBehaviour(const gohandle: Integer; const filescript, statename: String; const static, enabled: Boolean; const interval: Integer): Integer', @GameObjectCreateProgressStateMachineBehaviour);
  Script.Sub_0051A78C('procedure GameObjectDestroyProgressStateMachineBehaviour(const gohandle: Integer)', @GameObjectDestroyProgressStateMachineBehaviour);
  Script.Sub_0051A78C(' function GetGameObjectBVRayCastIntersectEnabledByHandle(const gohandle: Integer): Boolean', @GetGameObjectBVRayCastIntersectEnabledByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectBVRayCastIntersectEnabledByHandle(const gohandle: Integer; const cenabled: Boolean)', @SetGameObjectBVRayCastIntersectEnabledByHandle);
  Script.Sub_0051A78C(' function GetGameObjectBVUseTrackNodeByHandle(const gohandle: Integer): Boolean', @GetGameObjectBVUseTrackNodeByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectBVUseTrackNodeByHandle(const gohandle: Integer; const cbvusetracknode: Boolean)', @SetGameObjectBVUseTrackNodeByHandle);
  Script.Sub_0051A78C(' function GetGameObjectIntervalFactorByHandle(const gohandle: Integer): Float', @GetGameObjectIntervalFactorByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectIntervalFactorByHandle(const gohandle: Integer; const intervalfactor: Float)', @SetGameObjectIntervalFactorByHandle);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointCorrectIntervalByHandle(const gohnd: Integer): Boolean', @GetGameObjectTrackPointCorrectIntervalByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointCorrectIntervalByHandle(const gohnd: Integer; const val: Boolean)', @SetGameObjectTrackPointCorrectIntervalByHandle);
  Script.Sub_0051A78C(' function GetGameObjectStartFrameByHandle(const gohandle: Integer): Integer', @GetGameObjectStartFrameByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectStartFrameByHandle(const gohandle, startframe: Integer)', @SetGameObjectStartFrameByHandle);
  Script.Sub_0051A78C(' function GetGameObjectEndFrameByHandle(const gohandle: Integer): Integer', @GetGameObjectEndFrameByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectEndFrameByHandle(const gohandle, endframe: Integer)', @SetGameObjectEndFrameByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCurrentFrameBlendByHandle(const gohandle: Integer): Integer', @GetGameObjectCurrentFrameBlendByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCurrentFrameBlendByHandle(const gohandle, currentframeblend: Integer)', @SetGameObjectCurrentFrameBlendByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMaxFrameBlendByHandle(const gohandle: Integer): Integer', @GetGameObjectMaxFrameBlendByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMaxFrameBlendByHandle(const gohandle, maxframeblend: Integer)', @SetGameObjectMaxFrameBlendByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMinFrameBlendByHandle(const gohandle: Integer): Integer', @GetGameObjectMinFrameBlendByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMinFrameBlendByHandle(const gohandle, minframeblend: Integer)', @SetGameObjectMinFrameBlendByHandle);
  Script.Sub_0051A78C(' function GetGameObjectStartFrameBlendByHandle(const gohandle: Integer): Integer', @GetGameObjectStartFrameBlendByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectStartFrameBlendByHandle(const gohandle, startframeblend: Integer)', @SetGameObjectStartFrameBlendByHandle);
  Script.Sub_0051A78C(' function GetGameObjectEndFrameBlendByHandle(const gohandle: Integer): Integer', @GetGameObjectEndFrameBlendByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectEndFrameBlendByHandle(const gohandle, endframeblend: Integer)', @SetGameObjectEndFrameBlendByHandle);
  Script.Sub_0051A78C(' function GetGameObjectOrignIntervalByHandle(const gohandle: Integer): Integer', @GetGameObjectOrignIntervalByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectOrignIntervalByHandle(const gohandle, origninterval: Integer)', @SetGameObjectOrignIntervalByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCurrentFrameDeltaByHandle(const gohandle: Integer; const delta: Float)', @SetGameObjectCurrentFrameDeltaByHandle);
  Script.Sub_0051A78C(' function GetGameObjectFrameAnimationDataByHandle(const gohandle: Integer; const name: String; var startframe: Integer; var endframe: Integer): Boolean', @GetGameObjectFrameAnimationDataByHandle);
  Script.Sub_0051A78C(' function GetGameObjectAnimationCycleCountFrameByHandle(const gohandle: Integer; const name: String): Integer', @GetGameObjectAnimationCycleCountFrameByHandle);
  Script.Sub_0051A78C(' function GetGameObjectAnimationCycleLeftFrameByHandle(const gohandle: Integer): Integer', @Sub_006563E8);
  Script.Sub_0051A78C('procedure GameObjectMySwitchToFrameAnimationBlend(const name: String; const randomframe, smooth: Boolean; const minframeblend, maxframeblend: Integer)', @GameObjectMySwitchToFrameAnimationBlend);
  Script.Sub_0051A78C('procedure GameObjectSwitchToFrameAnimationBlendByHandle(const gohnd: Integer; const name: String; const randomframe, smooth: Boolean; const minframeblend, maxframeblend: Integer)', @GameObjectSwitchToFrameAnimationBlendByHandle);
  Script.Sub_0051A78C('procedure GameObjectMySwitchToAnimationCyclesBlend(const name: String; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer)', @GameObjectMySwitchToAnimationCyclesBlend);
  Script.Sub_0051A78C('procedure GameObjectSwitchToAnimationCyclesBlendByHandle(const gohnd: Integer; const name: String; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer)', @GameObjectSwitchToAnimationCyclesBlendByHandle);
  Script.Sub_0051A78C('procedure GameObjectMySwitchToFBAnimationCyclesBlend(const name: String; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer)', @GameObjectMySwitchToFBAnimationCyclesBlend);
  Script.Sub_0051A78C('procedure GameObjectSwitchToFBAnimationCyclesBlendByHandle(const gohnd: Integer; const name: String; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer)', @GameObjectSwitchToFBAnimationCyclesBlendByHandle);
  Script.Sub_0051A78C('procedure GameObjectMySwitchToTreeAnimationCyclesBlend(const name: String; const randomcycles, randomframe, randomfbcycles, randomfbframe: Boolean; const minframeblend, maxframeblend: Integer)', @GameObjectMySwitchToTreeAnimationCyclesBlend);
  Script.Sub_0051A78C('procedure GameObjectSwitchToTreeAnimationCyclesBlendByHandle(const gohnd: Integer; const name: String; const randomcycles, randomframe, randomfbcycles, randomfbframe: Boolean; const minframeblend, maxframeblend: Integer)', @GameObjectSwitchToTreeAnimationCyclesBlendByHandle);
  Script.Sub_0051A78C('procedure GameObjectMySwitchToAnimationCyclesBlendDefault(const name: String; const minframeblend, maxframeblend: Integer)', @GameObjectMySwitchToAnimationCyclesBlendDefault);
  Script.Sub_0051A78C('procedure GameObjectSwitchToAnimationCyclesBlendDefaultByHandle(const gohnd: Integer; const name: String; const minframeblend, maxframeblend: Integer)', @GameObjectSwitchToAnimationCyclesBlendDefaultByHandle);
  Script.Sub_0051A78C('procedure GameObjectMySwitchToFBAnimationCyclesBlendDefault(const name: String; const minframeblend, maxframeblend: Integer)', @GameObjectMySwitchToFBAnimationCyclesBlendDefault);
  Script.Sub_0051A78C('procedure GameObjectSwitchToFBAnimationCyclesBlendDefaultByHandle(const gohnd: Integer; const name: String; const minframeblend, maxframeblend: Integer)', @GameObjectSwitchToFBAnimationCyclesBlendDefaultByHandle);
  Script.Sub_0051A78C('procedure GameObjectMySwitchToTreeAnimationCyclesBlendDefault(const name: String; const minframeblend, maxframeblend: Integer)', @GameObjectMySwitchToTreeAnimationCyclesBlendDefault);
  Script.Sub_0051A78C('procedure GameObjectSwitchToTreeAnimationCyclesBlendDefaultByHandle(const gohnd: Integer; const name: String; const minframeblend, maxframeblend: Integer)', @GameObjectSwitchToTreeAnimationCyclesBlendDefaultByHandle);
  Script.Sub_0051A78C(' function GetGameObjectDeferredFrameBlendByHandle(const gohandle: Integer): Boolean', @GetGameObjectDeferredFrameBlendByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectDeferredFrameBlendByHandle(const gohandle: Integer; const def: Boolean)', @SetGameObjectDeferredFrameBlendByHandle);
  Script.Sub_0051A78C('procedure GetGameObjectDeferredFramesByHandle(const gohandle: Integer; var defcurrentframe: Integer; var defstartframe: Integer; var defendframe: Integer)', @GetGameObjectDeferredFramesByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectDeferredFramesByHandle(const gohandle: Integer; const defcurrentframe, defstartframe, defendframe: Integer)', @SetGameObjectDeferredFramesByHandle);
  Script.Sub_0051A78C(' function GameObjectGetOrCreateEffectFXSourceByHandle(const gohnd: Integer; const sourcename, key: String): Integer', @GameObjectGetOrCreateEffectFXSourceByHandle);
  Script.Sub_0051A78C(' function GameObjectGetOrCreateEffectFXManagerByHandle(const gohnd: Integer; const managername, key: String): Integer', @GameObjectGetOrCreateEffectFXManagerByHandle);
  Script.Sub_0051A78C(' function GameObjectThorFXTargetByHandle(const gohnd: Integer; const managername, key: String; const x, y, z: Float): Integer', @GameObjectThorFXTargetByHandle);
  Script.Sub_0051A78C(' function GameObjectThorFXGlowSizeByHandle(const gohnd: Integer; const managername, key: String; const glowsize: Float): Integer', @GameObjectThorFXGlowSizeByHandle);
  Script.Sub_0051A78C(' function GameObjectThorFXVibrate(const gohnd: Integer; const managername, key: String; const vibrate: Float): Integer', @GameObjectThorFXVibrate);
  Script.Sub_0051A78C(' function GameObjectThorFXInnerColor(const gohnd: Integer; const managername, key: String; const r, g, b, a: Float): Integer', @GameObjectThorFXInnerColor);
  Script.Sub_0051A78C(' function GameObjectThorFXOuterColor(const gohnd: Integer; const managername, key: String; const r, g, b, a: Float): Integer', @GameObjectThorFXOuterColor);
  Script.Sub_0051A78C(' function GameObjectThorFXCoreColor(const gohnd: Integer; const managername, key: String; const r, g, b, a: Float): Integer', @GameObjectThorFXCoreColor);
  Script.Sub_0051A78C(' function GameObjectThorFXCore(const gohnd: Integer; const managername, key: String; const core: Boolean): Integer', @GameObjectThorFXCore);
  Script.Sub_0051A78C(' function GameObjectThorFXGlow(const gohnd: Integer; const managername, key: String; const glow: Boolean): Integer', @GameObjectThorFXGlow);
  Script.Sub_0051A78C(' function GameObjectThorFXWildness(const gohnd: Integer; const managername, key: String; const wildness: Float): Integer', @GameObjectThorFXWildness);
  Script.Sub_0051A78C(' function GameObjectThorFXZWrite(const gohnd: Integer; const managername, key: String; const zwrite: Boolean): Integer', @GameObjectThorFXZWrite);
  Script.Sub_0051A78C(' function GameObjectThorFXZTest(const gohnd: Integer; const managername, key: String; const ztest: Boolean): Integer', @GameObjectThorFXZTest);
  Script.Sub_0051A78C(' function GameObjectThorFXOnCalcPointState(const gohnd: Integer; const managername, key: String; const oncalcpointstate: String): Integer', @GameObjectThorFXOnCalcPointState);
  Script.Sub_0051A78C(' function GameObjectThorFXCoreBlendingMode(const gohnd: Integer; const managername, key: String; const coreblendingmode: String): Integer', @GameObjectThorFXCoreBlendingMode);
  Script.Sub_0051A78C(' function GameObjectThorFXGlowBlendingMode(const gohnd: Integer; const managername, key: String; const glowblendingmode: String): Integer', @GameObjectThorFXGlowBlendingMode);
  Script.Sub_0051A78C(' function GetGameObjectRayCastIntersectEnabledByHandle(const gohnd: Integer): Boolean', @GetGameObjectRayCastIntersectEnabledByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectRayCastIntersectEnabledByHandle(const gohnd: Integer; val: Boolean)', @SetGameObjectRayCastIntersectEnabledByHandle);
  Script.Sub_0051A78C(' function GetGameObjectBoundingModeByHandle(const gohnd: Integer): Integer', @GetGameObjectBoundingModeByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectBoundingModeByHandle(const gohnd: Integer; val: Integer)', @SetGameObjectBoundingModeByHandle);
  Script.Sub_0051A78C(' function GetGameObjectBoundingDataByHandle(const gohnd: Integer): Integer', @GetGameObjectBoundingDataByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectBoundingDataByHandle(const gohnd: Integer; val: Integer)', @SetGameObjectBoundingDataByHandle);
  Script.Sub_0051A78C(' function GetGameObjectBoundingSpaceByHandle(const gohnd: Integer): Integer', @GetGameObjectBoundingSpaceByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectBoundingSpaceByHandle(const gohnd: Integer; val: Integer)', @SetGameObjectBoundingSpaceByHandle);
  Script.Sub_0051A78C('procedure GetGameObjectCustomBoundingAABBByHandle(const gohnd: Integer; var minx: Float; var miny: Float; var minz: Float; var maxx: Float; var maxy: Float; var maxz: Float)', @GetGameObjectCustomBoundingAABBByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCustomBoundingAABBByHandle(const gohnd: Integer; const minx, miny, minz, maxx, maxy, maxz: Float)', @SetGameObjectCustomBoundingAABBByHandle);
  Script.Sub_0051A78C(' function GetGameObjectRayCastAABBByHandle(const gohnd: Integer; x1, y1, z1, x2, y2, z2: Float): Boolean', @GetGameObjectRayCastAABBByHandle);
  Script.Sub_0051A78C(' function GetGameObjectRayCastCustAABBByHandle(const hnd: Integer; x1, y1, z1, x2, y2, z2, minx, miny, minz, maxx, maxy, maxz: Float): Boolean', @GetGameObjectRayCastCustAABBByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer): Float', @GetGameObjectCustomBoundingSphereByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer; val: Float)', @SetGameObjectCustomBoundingSphereByHandle);
  Script.Sub_0051A78C(' function GetGameObjectUseCustAABBinSPByHandle(const gohnd: Integer): Boolean', @GetGameObjectUseCustAABBinSPByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectUseCustAABBinSPByHandle(const gohnd: Integer; val: Boolean)', @SetGameObjectUseCustAABBinSPByHandle);
  Script.Sub_0051A78C(' function GetGameObjectUseCameraCollisionByHandle(const gohnd: Integer): Boolean', @GetGameObjectUseCameraCollisionByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectUseCameraCollisionByHandle(const gohnd: Integer; val: Boolean)', @SetGameObjectUseCameraCollisionByHandle);
  Script.Sub_0051A78C(' function GetGameObjectUseNoSPCullByHandle(const gohnd: Integer): Boolean', @GetGameObjectUseNoSPCullByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectUseNoSPCullByHandle(const gohnd: Integer; val: Boolean)', @SetGameObjectUseNoSPCullByHandle);
  Script.Sub_0051A78C(' function GetGameObjectUseCustTransformedByHandle(const gohnd: Integer): Boolean', @GetGameObjectUseCustTransformedByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectUseCustTransformedByHandle(const gohnd: Integer; val: Boolean)', @SetGameObjectUseCustTransformedByHandle);
  Script.Sub_0051A78C(' function GetGameObjectUncollideDeltaByHandle(const gohnd: Integer): Float', @GetGameObjectUncollideDeltaByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectUncollideDeltaByHandle(const gohnd: Integer; val: Float)', @SetGameObjectUncollideDeltaByHandle);
  Script.Sub_0051A78C(' function GetGameObjectRayCastUsingTLFByHandle(const gohnd: Integer): Boolean', @GetGameObjectRayCastUsingTLFByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectRayCastUsingTLFByHandle(const gohnd: Integer; val: Boolean)', @SetGameObjectRayCastUsingTLFByHandle);
  Script.Sub_0051A78C(' function GetGameObjectRayCastNotifyStateByHandle(const gohnd: Integer): String', @GetGameObjectRayCastNotifyStateByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectRayCastNotifyStateByHandle(const gohnd: Integer; val: String)', @SetGameObjectRayCastNotifyStateByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer): Float', @GetGameObjectCIMaxDistKoefByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer; val: Float)', @SetGameObjectCIMaxDistKoefByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCIDeltaStepByHandle(const gohnd: Integer): Float', @GetGameObjectCIDeltaStepByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCIDeltaStepByHandle(const gohnd: Integer; val: Float)', @SetGameObjectCIDeltaStepByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCIRotationSpeedByHandle(const gohnd: Integer): Float', @GetGameObjectCIRotationSpeedByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCIRotationSpeedByHandle(const gohnd: Integer; val: Float)', @SetGameObjectCIRotationSpeedByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCIStuckAngleByHandle(const gohnd: Integer): Float', @GetGameObjectCIStuckAngleByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCIStuckAngleByHandle(const gohnd: Integer; val: Float)', @SetGameObjectCIStuckAngleByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCIEpsilonAngleByHandle(const gohnd: Integer): Float', @GetGameObjectCIEpsilonAngleByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCIEpsilonAngleByHandle(const gohnd: Integer; val: Float)', @SetGameObjectCIEpsilonAngleByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCIEpsilonShiftByHandle(const gohnd: Integer): Float', @GetGameObjectCIEpsilonShiftByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCIEpsilonShiftByHandle(const gohnd: Integer; val: Float)', @SetGameObjectCIEpsilonShiftByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCIEpsilonMoveByHandle(const gohnd: Integer): Float', @GetGameObjectCIEpsilonMoveByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCIEpsilonMoveByHandle(const gohnd: Integer; val: Float)', @SetGameObjectCIEpsilonMoveByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCIDistExtPointEpsilonByHandle(const gohnd: Integer): Float', @GetGameObjectCIDistExtPointEpsilonByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCIDistExtPointEpsilonByHandle(const gohnd: Integer; val: Float)', @SetGameObjectCIDistExtPointEpsilonByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectAnimationCyclesListByHandle(const gohnd: Integer; const animcycleslibname: String)', @Sub_00656C80);
  Script.Sub_0051A78C(' function GetGameObjectAnimationCyclesListByHandle(const gohnd: Integer): String', @GetGameObjectAnimationCyclesListByHandle);
  Script.Sub_0051A78C(' function GetGameObjectDecalHandleByHandle(const gohnd: Integer): Integer', @GetGameObjectDecalHandleByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectDecalHandleByHandle(const gohnd, dechnd: Integer)', @SetGameObjectDecalHandleByHandle);
  Script.Sub_0051A78C('procedure GameObjectDestroyDecalByHandle(const gohnd: Integer)', @GameObjectDestroyDecalByHandle);
  Script.Sub_0051A78C('procedure GameObjectDeattachDecalByHandle(const gohnd: Integer)', @GameObjectDeattachDecalByHandle);
  Script.Sub_0051A78C('procedure GetGameObjectAbsolutePositionByHandle(const gohnd: Integer; var x: Float; var y: Float; var z: Float)', @GetGameObjectAbsolutePositionByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectAbsolutePositionByHandle(const gohnd: Integer; const x, y, z: Float)', @SetGameObjectAbsolutePositionByHandle);
  Script.Sub_0051A78C('procedure GetGameObjectAbsoluteScaleByHandle(const gohnd: Integer; var x: Float; var y: Float; var z: Float)', @GetGameObjectAbsoluteScaleByHandle);
  Script.Sub_0051A78C('procedure GameObjectTryRootUseNoChildrenRecTransformationByHandle(const gohnd: Integer)', @GameObjectTryRootUseNoChildrenRecTransformationByHandle);
  Script.Sub_0051A78C(' function GameObjectSetupIdentityRecTransformationByHandle(const gohnd: Integer): Integer', @GameObjectSetupIdentityRecTransformationByHandle);
  Script.Sub_0051A78C(' function GameObjectRootSetupIdentityRecTransformationByHandle(const gohnd: Integer): Integer', @GameObjectRootSetupIdentityRecTransformationByHandle);
  Script.Sub_0051A78C(' function GetGameObjectD2ToCamByHandle(const hnd: Integer): Float', @GetGameObjectD2ToCamByHandle);
  Script.Sub_0051A78C(' function GetGameObjectProgressLastTimeByHandle(const hnd: Integer): Float', @GetGameObjectProgressLastTimeByHandle);
  Script.Sub_0051A78C('procedure GameObjectResetProgressLastTimeByHandle(const gohnd: Integer)', @GameObjectResetProgressLastTimeByHandle);
  Script.Sub_0051A78C('procedure GameObjectDoProgressByHandle(const gohnd: Integer)', @ScriptObjectProgress);
  Script.Sub_0051A78C('procedure GameObjectDoProgressDeltaByHandle(const gohnd: Integer; delta: Float)', @ScriptObjectProgressDelta);
  Script.Sub_0051A78C('procedure GameObjectChangeUniqIdByHandle(const gohnd, newid: Integer)', @GameObjectChangeUniqIdByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCollisionMaskWidthByHandle(const gohnd: Integer): Integer', @GetGameObjectCollisionMaskWidthByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCollisionMaskHeightByHandle(const gohnd: Integer): Integer', @GetGameObjectCollisionMaskHeightByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCollisionMaskValueByHandle(const gohnd, row, col: Integer): Boolean', @GetGameObjectCollisionMaskValueByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCollisionMaskReflectByHandle(const gohnd: Integer): Boolean', @GetGameObjectCollisionMaskReflectByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCollisionMaskReflectByHandle(const gohnd: Integer; val: Boolean)', @SetGameObjectCollisionMaskReflectByHandle);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointVisibleByHandle(const gohnd: Integer): Boolean', @GetGameObjectTrackPointVisibleByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointVisibleByHandle(const gohnd: Integer; const val: Boolean)', @SetGameObjectTrackPointVisibleByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyTrackPointSkipPoints: Boolean', @GetGameObjectMyTrackPointSkipPoints);
  Script.Sub_0051A78C('procedure SetGameObjectMyTrackPointSkipPoints(const val: Boolean)', @SetGameObjectMyTrackPointSkipPoints);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointSkipPointsByHandle(const gohnd: Integer): Boolean', @GetGameObjectTrackPointSkipPointsByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointSkipPointsByHandle(const gohnd: Integer; const val: Boolean)', @SetGameObjectTrackPointSkipPointsByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyTrackPointSkipFactor: Float', @GetGameObjectMyTrackPointSkipFactor);
  Script.Sub_0051A78C('procedure SetGameObjectMyTrackPointSkipFactor(const val: Float)', @SetGameObjectMyTrackPointSkipFactor);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointSkipFactorByHandle(const gohnd: Integer): Float', @GetGameObjectTrackPointSkipFactorByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointSkipFactorByHandle(const gohnd: Integer; const val: Float)', @SetGameObjectTrackPointSkipFactorByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyTrackPointSkipEpsilon: Float', @GetGameObjectMyTrackPointSkipEpsilon);
  Script.Sub_0051A78C('procedure SetGameObjectMyTrackPointSkipEpsilon(const val: Float)', @SetGameObjectMyTrackPointSkipEpsilon);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer): Float', @GetGameObjectTrackPointSkipEpsilonByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer; const val: Float)', @SetGameObjectTrackPointSkipEpsilonByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyTrackPointSkipQuadTree: Integer', @GetGameObjectMyTrackPointSkipQuadTree);
  Script.Sub_0051A78C('procedure SetGameObjectMyTrackPointSkipQuadTree(const val: Integer)', @SetGameObjectMyTrackPointSkipQuadTree);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointSkipQuadTreeByHandle(const gohnd: Integer): Integer', @GetGameObjectTrackPointSkipQuadTreeByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointSkipQuadTreeByHandle(const gohnd: Integer; const val: Integer)', @SetGameObjectTrackPointSkipQuadTreeByHandle);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointTagByIndexByHandle(const gohnd, index: Integer): Byte', @GetGameObjectTrackPointTagByIndexByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointTagByIndexByHandle(const gohnd, index: Integer; const val: Byte)', @SetGameObjectTrackPointTagByIndexByHandle);
  Script.Sub_0051A78C(' function GetTrackPointAddTraceDist: Float', @GetTrackPointAddTraceDist);
  Script.Sub_0051A78C('procedure SetTrackPointAddTraceDist(dist: Float)', @SetTrackPointAddTraceDist);
  Script.Sub_0051A78C('procedure SetGameObjectRotationDampingByHandle(hnd: Integer; constant, linear, quadratic: Float)', @SetGameObjectRotationDampingByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectTranslationDampingByHandle(hnd: Integer; constant, linear, quadratic: Float)', @SetGameObjectTranslationDampingByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectTurnSpeedByHandle(hnd: Integer; speed: Float)', @SetGameObjectTurnSpeedByHandle);
  Script.Sub_0051A78C(' function GetGameObjectTagFloatByHandle(const gohnd: Integer): Float', @GetGameObjectTagFloatByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectTagFloatByHandle(const gohnd: Integer; const val: Float)', @SetGameObjectTagFloatByHandle);
  Script.Sub_0051A78C('procedure GetGameObjectEulerFromMatrixByHandle(const gohnd: Integer; var turn, pitch, roll: Float)', @GetGameObjectEulerFromMatrixByHandle);
  Script.Sub_0051A78C(' function GetGameObjectLibMaterialByHandle(const gohnd: Integer): Integer', @GetGameObjectLibMaterialByHandle);
  Script.Sub_0051A78C(' function GetLibMaterialShaderTexExCount(const mathnd: Integer): Integer', @Sub_006577D4);
  Script.Sub_0051A78C(' function GetLibMaterialTextureFormat(const mathnd: Integer): Integer', @GetLibMaterialTextureFormat);
  Script.Sub_0051A78C('procedure GetGameObjectDefScalePropsByHandle(const gohnd: Integer; var x, y, z: Float; var rand: Boolean; var minfact, maxfact, deffact: Float)', @GetGameObjectDefScalePropsByHandle);
end;

{ $00633498 }
procedure RegisterGameObjects(Script: TDSUnit);
begin
  Script.Sub_0051A78C(' function GetGameObjectFrameAnimationNameByHandle(gohandle: Integer): String', @GetGameObjectFrameAnimationNameByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyFrameAnimationName(): String', @GetGameObjectMyFrameAnimationName);
  Script.Sub_0051A78C(' function GameObjectGetMyActorName(): String', @GameObjectGetMyActorName);
  Script.Sub_0051A78C(' function GameObjectGetActorNameByHandle(gohandle: Integer): String', @GameObjectGetActorNameByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyActorName(const actorname: String)', @SetGameObjectMyActorName);
  Script.Sub_0051A78C('procedure SetGameObjectActorNameByHandle(gohandle: Integer; const actorname: String)', @SetGameObjectActorNameByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyCurrentFrame(): Integer', @GetGameObjectMyCurrentFrame);
  Script.Sub_0051A78C(' function GetGameObjectCurrentFrameByHandle(gohandle: Integer): Integer', @GetGameObjectCurrentFrameByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyCurrentFrame(currentframe: Integer)', @SetGameObjectMyCurrentFrame);
  Script.Sub_0051A78C('procedure SetGameObjectCurrentFrameByHandle(gohandle: Integer; currentframe: Integer)', @SetGameObjectCurrentFrameByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyAnimationMode(): String', @GetGameObjectMyAnimationMode);
  Script.Sub_0051A78C(' function GetGameObjectAnimationModeByHandle(gohandle: Integer): String', @GetGameObjectAnimationModeByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyAnimationMode(const animationmode: String)', @SetGameObjectMyAnimationMode);
  Script.Sub_0051A78C('procedure SetGameObjectAnimationModeByHandle(gohandle: Integer; const animationmode: String)', @SetGameObjectAnimationModeByHandle);
  Script.Sub_0051A78C(' function GetGameObjectAnimationModeIntByHandle(hnd: Integer): Integer', @GetGameObjectAnimationModeIntByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectAnimationModeIntByHandle(hnd, mode: Integer)', @SetGameObjectAnimationModeIntByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyMaterialName(): String', @GetGameObjectMyMaterialName);
  Script.Sub_0051A78C(' function GetGameObjectMaterialNameByHandle(gohandle: Integer): String', @GetGameObjectMaterialNameByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyMaterialName(const materialname: String)', @SetGameObjectMyMaterialName);
  Script.Sub_0051A78C('procedure SetGameObjectMaterialNameByHandle(gohandle: Integer; const materialname: String)', @SetGameObjectMaterialNameByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyAnimationCycleName(): String', @GetGameObjectMyAnimationCycleName);
  Script.Sub_0051A78C(' function GetGameObjectAnimationCycleNameByHandle(gohandle: Integer): String', @GetGameObjectAnimationCycleNameByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyAnimationControlerEnabled(): Boolean', @GetGameObjectMyAnimationControlerEnabled);
  Script.Sub_0051A78C(' function GetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer): Boolean', @GetGameObjectAnimationControlerEnabledByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyAnimationControlerEnabled(enabled: Boolean)', @SetGameObjectMyAnimationControlerEnabled);
  Script.Sub_0051A78C('procedure SetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer; enabled: Boolean)', @SetGameObjectAnimationControlerEnabledByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyPlayerName(): String', @GetGameObjectMyPlayerName);
  Script.Sub_0051A78C(' function GetGameObjectMyCustomName(): String', @GetGameObjectMyCustomName);
  Script.Sub_0051A78C(' function GetGameObjectMyHandle(): Integer', @GetGameObjectMyHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyStateMachineActive(): Boolean', @GetGameObjectMyStateMachineActive);
  Script.Sub_0051A78C(' function GetGameObjectStateMachineActiveByHandle(gohandle: Integer): Boolean', @GetGameObjectStateMachineActiveByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyStateMachineActive(active: Boolean)', @SetGameObjectMyStateMachineActive);
  Script.Sub_0051A78C('procedure SetGameObjectStateMachineActiveByHandle(gohandle: Integer; active: Boolean)', @SetGameObjectStateMachineActiveByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyTrackPointMovementMode(): String', @GetGameObjectMyTrackPointMovementMode);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointMovementModeByHandle(gohandle: Integer): String', @GetGameObjectTrackPointMovementModeByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyTrackPointMovementModeInt(): Integer', @GetGameObjectMyTrackPointMovementModeInt);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointMovementModeIntByHandle(gohandle: Integer): Integer', @GetGameObjectTrackPointMovementModeIntByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyTrackPointMovementMode(const movementmode: String)', @SetGameObjectMyTrackPointMovementMode);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointMovementModeByHandle(gohandle: Integer; const movementmode: String)', @SetGameObjectTrackPointMovementModeByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyTrackPointCurrentPointIndex(): Integer', @GetGameObjectMyTrackPointCurrentPointIndex);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointCurrentPointIndexByHandle(gohandle: Integer): Integer', @GetGameObjectTrackPointCurrentPointIndexByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyTrackPointCurrentPointIndex(currentpointindex: Integer)', @SetGameObjectMyTrackPointCurrentPointIndex);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointCurrentPointIndexByHandle(gohandle: Integer; currentpointindex: Integer)', @SetGameObjectTrackPointCurrentPointIndexByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyTrackPointAnimationNameMove(): String', @GetGameObjectMyTrackPointAnimationNameMove);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointAnimationNameMoveByHandle(gohandle: Integer): String', @GetGameObjectTrackPointAnimationNameMoveByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyTrackPointAnimationNames(const animationnamemove: String; const animationnamestand: String)', @SetGameObjectMyTrackPointAnimationNames);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointAnimationNamesByHandle(gohandle: Integer; const animationnamemove: String; const animationnamestand: String)', @SetGameObjectTrackPointAnimationNamesByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyTrackPointAnimationNameStand(): String', @GetGameObjectMyTrackPointAnimationNameStand);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointAnimationNameStandByHandle(gohandle: Integer): String', @GetGameObjectTrackPointAnimationNameStandByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyTrackPointUseAnimationCycles(): Boolean', @GetGameObjectMyTrackPointUseAnimationCycles);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle: Integer): Boolean', @GetGameObjectTrackPointUseAnimationCyclesByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyTrackPointUseAnimationCycles(useanimationcycles: Boolean)', @SetGameObjectMyTrackPointUseAnimationCycles);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle: Integer; useanimationcycles: Boolean)', @SetGameObjectTrackPointUseAnimationCyclesByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyTrackPointStartPointIndex(): Integer', @GetGameObjectMyTrackPointStartPointIndex);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointStartPointIndexByHandle(gohandle: Integer): Integer', @GetGameObjectTrackPointStartPointIndexByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyTrackPointEndPointIndex(): Integer', @GetGameObjectMyTrackPointEndPointIndex);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointEndPointIndexByHandle(gohandle: Integer): Integer', @GetGameObjectTrackPointEndPointIndexByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointRaycastArrow(gohandle: Integer; araycast: Boolean)', @SetGameObjectTrackPointRaycastArrow);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointRaycastArrow(gohandle: Integer): Boolean', @GetGameObjectTrackPointRaycastArrow);
  Script.Sub_0051A78C('procedure GameObjectMyTrackPointClear()', @GameObjectMyTrackPointClear);
  Script.Sub_0051A78C('procedure GameObjectTrackPointClearByHandle(gohandle: Integer)', @GameObjectTrackPointClearByHandle);
  Script.Sub_0051A78C('procedure GameObjectMyTrackPointAdd(x: Float; y: Float; z: Float)', @GameObjectMyTrackPointAdd);
  Script.Sub_0051A78C('procedure GameObjectTrackPointAddByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @GameObjectTrackPointAddByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyPositionX(): Float', @GetGameObjectMyPositionX);
  Script.Sub_0051A78C(' function GetGameObjectMyPositionY(): Float', @GetGameObjectMyPositionY);
  Script.Sub_0051A78C(' function GetGameObjectMyPositionZ(): Float', @GetGameObjectMyPositionZ);
  Script.Sub_0051A78C(' function GetGameObjectPositionYByHandle(gohandle: Integer): Float', @GetGameObjectPositionYByHandle);
  Script.Sub_0051A78C(' function GetGameObjectPositionZByHandle(gohandle: Integer): Float', @GetGameObjectPositionZByHandle);
  Script.Sub_0051A78C(' function GetGameObjectBoundingSphereByHandle(gohandle: Integer): Float', @GetGameObjectBoundingSphereByHandle);
  Script.Sub_0051A78C('procedure GetGameObjectTLFTransformedPositionZByHandle(gohandle: Integer; var x, y, z: Float)', @GetGameObjectTLFTransformedPositionZByHandle);
  Script.Sub_0051A78C('procedure GetGameObjectTLFTransformedPositionLocalByHandle(gohnd: Integer; var x, y, z: Float)', @GetGameObjectTLFTransformedPositionLocalByHandle);
  Script.Sub_0051A78C('procedure GetGameObjectTLFPositionByHandle(gohnd: Integer; var x, y, z: Float)', @GetGameObjectTLFPositionByHandle);
  Script.Sub_0051A78C('procedure GetGameObjectVectorTransformByHandle(gohnd: Integer; var x, y, z: Float)', @GetGameObjectVectorTransformByHandle);
  Script.Sub_0051A78C('procedure GetGameObjectAbsoluteVectorTransformByHandle(gohnd: Integer; var x, y, z: Float)', @GetGameObjectAbsoluteVectorTransformByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyPosition(x: Float; y: Float; z: Float)', @SetGameObjectMyPosition);
  Script.Sub_0051A78C('procedure SetGameObjectPositionByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @SetGameObjectPositionByHandle);
  Script.Sub_0051A78C('procedure GameObjectMyVirtualMove(distance: Float)', @GameObjectMyVirtualMove);
  Script.Sub_0051A78C('procedure GameObjectVirtualMoveByHandle(gohandle: Integer; distance: Float)', @GameObjectVirtualMoveByHandle);
  Script.Sub_0051A78C('procedure GameObjectVirtualTurnByHandle(gohandle: Integer; angle: Float)', @GameObjectVirtualTurnByHandle);
  Script.Sub_0051A78C('procedure GameObjectMyVirtualTurn(angle: Float)', @GameObjectMyVirtualTurn);
  Script.Sub_0051A78C('procedure GameObjectMyLift(distance: Float)', @GameObjectMyLift);
  Script.Sub_0051A78C('procedure GameObjectLiftByHandle(gohandle: Integer; distance: Float)', @GameObjectLiftByHandle);
  Script.Sub_0051A78C('procedure GameObjectMyMove(distance: Float)', @GameObjectMyMove);
  Script.Sub_0051A78C('procedure GameObjectMoveByHandle(gohandle: Integer; distance: Float)', @GameObjectMoveByHandle);
  Script.Sub_0051A78C('procedure GameObjectMyTranslate(tx: Float; ty: Float; tz: Float)', @GameObjectMyTranslate);
  Script.Sub_0051A78C('procedure GameObjectTranslateByHandle(gohandle: Integer; tx: Float; ty: Float; tz: Float)', @GameObjectTranslateByHandle);
  Script.Sub_0051A78C('procedure GameObjectMyMoveAround(pitchdelta: Float; turndelta: Float; anx: Float; any: Float; anz: Float)', @GameObjectMyMoveAround);
  Script.Sub_0051A78C('procedure GameObjectMoveAroundByHandle(gohandle: Integer; pitchdelta: Float; turndelta: Float; anx: Float; any: Float; anz: Float)', @GameObjectMoveAroundByHandle);
  Script.Sub_0051A78C('procedure GameObjectMyPitch(angle: Float)', @GameObjectMyPitch);
  Script.Sub_0051A78C('procedure GameObjectPitchByHandle(gohandle: Integer; angle: Float)', @GameObjectPitchByHandle);
  Script.Sub_0051A78C('procedure GameObjectMyRoll(angle: Float)', @GameObjectMyRoll);
  Script.Sub_0051A78C('procedure GameObjectRollByHandle(gohandle: Integer; angle: Float)', @GameObjectRollByHandle);
  Script.Sub_0051A78C('procedure GameObjectMyTurn(angle: Float)', @GameObjectMyTurn);
  Script.Sub_0051A78C('procedure GameObjectTurnByHandle(gohandle: Integer; angle: Float)', @GameObjectTurnByHandle);
  Script.Sub_0051A78C('procedure GameObjectMyResetRotations()', @GameObjectMyResetRotations);
  Script.Sub_0051A78C('procedure GameObjectResetRotationsByHandle(gohandle: Integer)', @GameObjectResetRotationsByHandle);
  Script.Sub_0051A78C('procedure GameObjectMyResetAndPitchTurnRoll(degx: Float; degy: Float; degz: Float)', @GameObjectMyResetAndPitchTurnRoll);
  Script.Sub_0051A78C('procedure GameObjectResetAndPitchTurnRollByHandle(gohandle: Integer; degx: Float; degy: Float; degz: Float)', @GameObjectResetAndPitchTurnRollByHandle);
  Script.Sub_0051A78C('procedure GameObjectMyRotateAbsolute(rx: Float; ry: Float; rz: Float)', @GameObjectMyRotateAbsolute);
  Script.Sub_0051A78C('procedure GameObjectRotateAbsoluteByHandle(gohandle: Integer; rx: Float; ry: Float; rz: Float)', @GameObjectRotateAbsoluteByHandle);
  Script.Sub_0051A78C('procedure GameObjectMySlide(distance: Float)', @GameObjectMySlide);
  Script.Sub_0051A78C('procedure GameObjectSlideByHandle(gohandle: Integer; distance: Float)', @GameObjectSlideByHandle);
  Script.Sub_0051A78C('procedure GameObjectMyPointTo(px: Float; py: Float; pz: Float; upx: Float; upy: Float; upz: Float)', @GameObjectMyPointTo);
  Script.Sub_0051A78C('procedure GameObjectPointToByHandle(gohandle: Integer; px: Float; py: Float; pz: Float; upx: Float; upy: Float; upz: Float)', @GameObjectPointToByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyPitchAngle(): Float', @GetGameObjectMyPitchAngle);
  Script.Sub_0051A78C(' function GetGameObjectPitchAngleByHandle(gohandle: Integer): Float', @GetGameObjectPitchAngleByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyPitchAngle(pitchangle: Float)', @SetGameObjectMyPitchAngle);
  Script.Sub_0051A78C('procedure SetGameObjectPitchAngleByHandle(gohandle: Integer; pitchangle: Float)', @SetGameObjectPitchAngleByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyRollAngle(): Float', @GetGameObjectMyRollAngle);
  Script.Sub_0051A78C(' function GetGameObjectRollAngleByHandle(gohandle: Integer): Float', @GetGameObjectRollAngleByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyRollAngle(rollangle: Float)', @SetGameObjectMyRollAngle);
  Script.Sub_0051A78C('procedure SetGameObjectRollAngleByHandle(gohandle: Integer; rollangle: Float)', @SetGameObjectRollAngleByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyTurnAngle(): Float', @GetGameObjectMyTurnAngle);
  Script.Sub_0051A78C(' function GetGameObjectTurnAngleByHandle(gohandle: Integer): Float', @GetGameObjectTurnAngleByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyTurnAngle(turnangle: Float)', @SetGameObjectMyTurnAngle);
  Script.Sub_0051A78C('procedure SetGameObjectTurnAngleByHandle(gohandle: Integer; turnangle: Float)', @SetGameObjectTurnAngleByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyScaleX(): Float', @GetGameObjectMyScaleX);
  Script.Sub_0051A78C(' function GetGameObjectScaleXByHandle(gohandle: Integer): Float', @GetGameObjectScaleXByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyScaleY(): Float', @GetGameObjectMyScaleY);
  Script.Sub_0051A78C(' function GetGameObjectScaleYByHandle(gohandle: Integer): Float', @GetGameObjectScaleYByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyScaleZ(): Float', @GetGameObjectMyScaleZ);
  Script.Sub_0051A78C(' function GetGameObjectScaleZByHandle(gohandle: Integer): Float', @GetGameObjectScaleZByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyScale(x: Float; y: Float; z: Float)', @SetGameObjectMyScale);
  Script.Sub_0051A78C('procedure SetGameObjectScaleByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @SetGameObjectScaleByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyTrackPointMoveStepInterval(): Integer', @GetGameObjectMyTrackPointMoveStepInterval);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointMoveStepIntervalByHandle(gohandle: Integer): Integer', @GetGameObjectTrackPointMoveStepIntervalByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointMoveStepIntervalByHandle(gohandle: Integer; movestepinterval: Integer)', @SetGameObjectTrackPointMoveStepIntervalByHandle);
  Script.Sub_0051A78C(' function GetGameObjectPositionXByHandle(gohandle: Integer): Float', @GetGameObjectPositionXByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyTrackPointMoveStepInterval(movestepinterval: Integer)', @SetGameObjectMyTrackPointMoveStepInterval);
  Script.Sub_0051A78C(' function GetGameObjectMyTrackPointMoveStep(): Float', @GetGameObjectMyTrackPointMoveStep);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointMoveStepByHandle(gohandle: Integer): Float', @GetGameObjectTrackPointMoveStepByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyTrackPointMoveStep(movestep: Float)', @SetGameObjectMyTrackPointMoveStep);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointMoveStepByHandle(gohandle: Integer; movestep: Float)', @SetGameObjectTrackPointMoveStepByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyTrackPointTurnStepInterval(): Integer', @GetGameObjectMyTrackPointTurnStepInterval);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointTurnStepIntervalByHandle(gohandle: Integer): Integer', @GetGameObjectTrackPointTurnStepIntervalByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyTrackPointTurnStepInterval(turnstepinterval: Integer)', @SetGameObjectMyTrackPointTurnStepInterval);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointTurnStepIntervalByHandle(gohandle: Integer; turnstepinterval: Integer)', @SetGameObjectTrackPointTurnStepIntervalByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyTrackPointTurnStep(): Float', @GetGameObjectMyTrackPointTurnStep);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointTurnStepByHandle(gohandle: Integer): Float', @GetGameObjectTrackPointTurnStepByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyTrackPointTurnStep(turnstep: Float)', @SetGameObjectMyTrackPointTurnStep);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointTurnStepByHandle(gohandle: Integer; turnstep: Float)', @SetGameObjectTrackPointTurnStepByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointFollowAutoMovement(gohandle: Integer; bauto: Boolean)', @SetGameObjectTrackPointFollowAutoMovement);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointFollowMinMoveStep(gohandle: Integer; min: Float)', @SetGameObjectTrackPointFollowMinMoveStep);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointFollowMaxMoveStep(gohandle: Integer; max: Float)', @SetGameObjectTrackPointFollowMaxMoveStep);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointFollowMinTurnStep(gohandle: Integer; min: Float)', @SetGameObjectTrackPointFollowMinTurnStep);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointFollowMaxTurnStep(gohandle: Integer; max: Float)', @SetGameObjectTrackPointFollowMaxTurnStep);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointFollowMoveMaxRange(gohandle: Integer; range: Float)', @SetGameObjectTrackPointFollowMoveMaxRange);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointFollowAnimMove(gohandle: Integer; const s: String)', @SetGameObjectTrackPointFollowAnimMove);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointFollowAnimStand(gohandle: Integer; const s: String)', @SetGameObjectTrackPointFollowAnimStand);
  Script.Sub_0051A78C(' function GetGameObjectMyVirtualUpX(): Float', @GetGameObjectMyVirtualUpX);
  Script.Sub_0051A78C(' function GetGameObjectMyVirtualUpY(): Float', @GetGameObjectMyVirtualUpY);
  Script.Sub_0051A78C(' function GetGameObjectMyVirtualUpZ(): Float', @GetGameObjectMyVirtualUpZ);
  Script.Sub_0051A78C(' function GetGameObjectVirtualUpXByHandle(gohandle: Integer): Float', @GetGameObjectVirtualUpXByHandle);
  Script.Sub_0051A78C(' function GetGameObjectVirtualUpYByHandle(gohandle: Integer): Float', @GetGameObjectVirtualUpYByHandle);
  Script.Sub_0051A78C(' function GetGameObjectVirtualUpZByHandle(gohandle: Integer): Float', @GetGameObjectVirtualUpZByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyVirtualUp(x: Float; y: Float; z: Float)', @SetGameObjectMyVirtualUp);
  Script.Sub_0051A78C('procedure SetGameObjectVirtualUpByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @SetGameObjectVirtualUpByHandle);
  Script.Sub_0051A78C(' function GetGameObjectStateTargetPositionXByHandle(gohandle: Integer): Float', @GetGameObjectStateTargetPositionXByHandle);
  Script.Sub_0051A78C(' function GetGameObjectStateTargetPositionYByHandle(gohandle: Integer): Float', @GetGameObjectStateTargetPositionYByHandle);
  Script.Sub_0051A78C(' function GetGameObjectStateTargetPositionZByHandle(gohandle: Integer): Float', @GetGameObjectStateTargetPositionZByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyStateTargetPositionX(): Float', @GetGameObjectMyStateTargetPositionX);
  Script.Sub_0051A78C(' function GetGameObjectMyStateTargetPositionY(): Float', @GetGameObjectMyStateTargetPositionY);
  Script.Sub_0051A78C(' function GetGameObjectMyStateTargetPositionZ(): Float', @GetGameObjectMyStateTargetPositionZ);
  Script.Sub_0051A78C('procedure SetGameObjectMyStateTargetPosition(x: Float; y: Float; z: Float)', @SetGameObjectMyStateTargetPosition);
  Script.Sub_0051A78C('procedure SetGameObjectStateTargetPositionByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @SetGameObjectStateTargetPositionByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyStateMachineInterval(): Integer', @GetGameObjectMyStateMachineInterval);
  Script.Sub_0051A78C(' function GetGameObjectStateMachineIntervalByHandle(gohandle: Integer): Integer', @GetGameObjectStateMachineIntervalByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyStateMachineInterval(interval: Integer)', @SetGameObjectMyStateMachineInterval);
  Script.Sub_0051A78C('procedure SetGameObjectStateMachineIntervalByHandle(gohandle: Integer; interval: Integer)', @SetGameObjectStateMachineIntervalByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyStateName(): String', @GetGameObjectMyStateName);
  Script.Sub_0051A78C(' function GetGameObjectStateNameByHandle(gohandle: Integer): String', @GetGameObjectStateNameByHandle);
  Script.Sub_0051A78C('procedure GameObjectMySwitchToState(const statename: String)', @GameObjectMySwitchToState);
  Script.Sub_0051A78C('procedure GameObjectSwitchToStateByHandle(gohandle: Integer; const statename: String)', @GameObjectSwitchToStateByHandle);
  Script.Sub_0051A78C('procedure ReloadGameObjectBaseName(gohandle: Integer; const aracename, anewbase: String)', @Sub_0064826C);
  Script.Sub_0051A78C('procedure ReloadGameObjectProperties(gohandle: Integer; const aracename, anewbase: String)', @ReloadGameObjectProperties);
  Script.Sub_0051A78C(' function GetGameObjectBaseNameByIndex(const playername: String; index: Integer): String', @GetGameObjectBaseNameByIndex);
  Script.Sub_0051A78C(' function GetGameObjectMyBaseName(): String', @GetGameObjectMyBaseName);
  Script.Sub_0051A78C(' function GetGameObjectPlayerNameByHandle(gohandle: Integer): String', @GetGameObjectPlayerNameByHandle);
  Script.Sub_0051A78C(' function GetGameObjectBaseNameByHandle(gohandle: Integer): String', @GetGameObjectBaseNameByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCustomNameByHandle(gohandle: Integer): String', @GetGameObjectCustomNameByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCustomNameByHandle(gohandle: Integer; const sname: String)', @SetGameObjectCustomNameByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyIndex(): Integer', @GetGameObjectMyIndex);
  Script.Sub_0051A78C(' function GetGameObjectCustomNameByIndex(const playername: String; index: Integer): String', @GetGameObjectCustomNameByIndex);
  Script.Sub_0051A78C('procedure GameObjectByIndexSwitchToState(const playername: String; index: Integer; const statename: String)', @GameObjectByIndexSwitchToState);
  Script.Sub_0051A78C('procedure SetGameObjectMyPlayerName(const newplayername: String)', @SetGameObjectMyPlayerName);
  Script.Sub_0051A78C('procedure SetGameObjectPlayerNameByHandle(gohandle: Integer; const newplayername: String)', @SetGameObjectPlayerNameByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyVirtualDirection(x: Float; y: Float; z: Float)', @SetGameObjectMyVirtualDirection);
  Script.Sub_0051A78C('procedure SetGameObjectVirtualDirectionByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @SetGameObjectVirtualDirectionByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyEpsilonDistance(): Float', @GetGameObjectMyEpsilonDistance);
  Script.Sub_0051A78C(' function GetGameObjectEpsilonDistanceByHandle(gohandle: Integer): Float', @GetGameObjectEpsilonDistanceByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyEpsilonDistance(epsilondistance: Float)', @SetGameObjectMyEpsilonDistance);
  Script.Sub_0051A78C('procedure SetGameObjectEpsilonDistanceByHandle(gohandle: Integer; epsilondistance: Float)', @SetGameObjectEpsilonDistanceByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyEpsilonAngle(): Float', @GetGameObjectMyEpsilonAngle);
  Script.Sub_0051A78C(' function GetGameObjectEpsilonAngleByHandle(gohandle: Integer): Float', @GetGameObjectEpsilonAngleByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyEpsilonAngle(epsilonangle: Float)', @SetGameObjectMyEpsilonAngle);
  Script.Sub_0051A78C('procedure SetGameObjectEpsilonAngleByHandle(gohandle: Integer; epsilonangle: Float)', @SetGameObjectEpsilonAngleByHandle);
  Script.Sub_0051A78C('procedure GameObjectMyCreatePath(startx: Float; starty: Float; startz: Float; endx: Float; endy: Float; endz: Float)', @Sub_00648834);
  Script.Sub_0051A78C('procedure GameObjectMyAddPath(endx: Float; endy: Float; endz: Float)', @Sub_006489A8);
  Script.Sub_0051A78C('procedure SetGameObjectMyOffsetY(y: Float)', @SetGameObjectMyOffsetY);
  Script.Sub_0051A78C('procedure SetGameObjectOffsetYByHandle(gohandle: Integer; y: Float)', @SetGameObjectOffsetYByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyOffsetY: Float', @GetGameObjectMyOffsetY);
  Script.Sub_0051A78C(' function GetGameObjectOffsetYByHandle(const gohandle: Integer): Float', @GetGameObjectOffsetYByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyTargetObjectByHandle(gohandle: Integer)', @SetGameObjectMyTargetObjectByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectTargetObjectByHandle(gohandle: Integer; targetgohandle: Integer)', @SetGameObjectTargetObjectByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyTargetRotatingMode(const rotatingmode: String)', @SetGameObjectMyTargetRotatingMode);
  Script.Sub_0051A78C('procedure SetGameObjectTargetRotatingModeByHandle(gohandle: Integer; const rotatingmode: String)', @SetGameObjectTargetRotatingModeByHandle);
  Script.Sub_0051A78C(' function GameObjectMySetupRotatingToDirection(dirx, diry, dirz: Float; const sturnleft: String; const sturnright: String; const sidle: String; fanimangle: Float; animtimeinterval: Integer; fminturnangle: Float; busecycles: Boolean): Boolean', @Sub_00648D14);
  Script.Sub_0051A78C(' function GameObjectMySetupRotatingToTarget(posx, posy, posz: Float; const sturnleft: String; const sturnright: String; const sidle: String; fanimangle: Float; animtimeinterval: Integer; fminturnangle: Float; busecycles: Boolean): Boolean', @Sub_00648EA4);
  Script.Sub_0051A78C(' function GameObjectSetupRotatingToDirectionByHandle(gohnd: Integer; dirx, diry, dirz: Float; const turnleft, turnright, idle: String; animangle: Float; animtimeinterval: Integer; minturnangle: Float; usecycles: Boolean): Boolean', @Sub_00649034);
  Script.Sub_0051A78C(' function GameObjectSetupRotatingToTargetByHandle(gohnd: Integer; posx, posy, posz: Float; const turnleft, turnright, idle: String; animangle: Float; animtimeinterval: Integer; minturnangle: Float; usecycles: Boolean): Boolean', @Sub_006491BC);
  Script.Sub_0051A78C('procedure SetGameObjectMyRotatingTargetVector(x: Float; y: Float; z: Float)', @SetGameObjectMyRotatingTargetVector);
  Script.Sub_0051A78C('procedure SetGameObjectRotatingTargetVectorByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @SetGameObjectRotatingTargetVectorByHandle);
  Script.Sub_0051A78C('procedure GetGameObjectMyRotatingTargetVector(var x: Float; var y: Float; var z: Float)', @GetGameObjectMyRotatingTargetVector);
  Script.Sub_0051A78C('procedure GetGameObjectRotatingTargetVectorByHandle(gohandle: Integer; var x: Float; var y: Float; var z: Float)', @GetGameObjectRotatingTargetVectorByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyRotatingTargetCoords(x: Float; y: Float; z: Float)', @SetGameObjectMyRotatingTargetCoords);
  Script.Sub_0051A78C('procedure SetGameObjectRotatingTargetCoordsByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @SetGameObjectRotatingTargetCoordsByHandle);
  Script.Sub_0051A78C('procedure GetGameObjectMyRotatingTargetCoords(var x: Float;var y: Float;var  z: Float)', @GetGameObjectMyRotatingTargetCoords);
  Script.Sub_0051A78C('procedure GetGameObjectRotatingTargetCoordsByHandle(gohandle: Integer; var x: Float; var y: Float; var z: Float)', @GetGameObjectRotatingTargetCoordsByHandle);
  Script.Sub_0051A78C(' function GetGameObjectOnStateFrameChangedByHandle(gohandle: Integer): String', @GetGameObjectOnStateFrameChangedByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectOnStateFrameChangedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateFrameChangedByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyOnStateFrameChanged(): String', @GetGameObjectMyOnStateFrameChanged);
  Script.Sub_0051A78C('procedure SetGameObjectMyOnStateFrameChanged(const state: String)', @SetGameObjectMyOnStateFrameChanged);
  Script.Sub_0051A78C(' function GetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer): String', @GetGameObjectOnStateEndFrameReachedByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateEndFrameReachedByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyOnStateEndFrameReached(): String', @GetGameObjectMyOnStateEndFrameReached);
  Script.Sub_0051A78C('procedure SetGameObjectMyOnStateEndFrameReached(const state: String)', @SetGameObjectMyOnStateEndFrameReached);
  Script.Sub_0051A78C(' function GetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer): String', @GetGameObjectOnStateStartFrameReachedByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateStartFrameReachedByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyOnStateStartFrameReached(): String', @GetGameObjectMyOnStateStartFrameReached);
  Script.Sub_0051A78C('procedure SetGameObjectMyOnStateStartFrameReached(const state: String)', @SetGameObjectMyOnStateStartFrameReached);
  Script.Sub_0051A78C(' function GetGameObjectOnStatePointChangedByHandle(gohandle: Integer): String', @GetGameObjectOnStatePointChangedByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectOnStatePointChangedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStatePointChangedByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyOnStatePointChanged(): String', @GetGameObjectMyOnStatePointChanged);
  Script.Sub_0051A78C('procedure SetGameObjectMyOnStatePointChanged(const state: String)', @SetGameObjectMyOnStatePointChanged);
  Script.Sub_0051A78C(' function GetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer): String', @GetGameObjectOnStateEndPointReachedByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateEndPointReachedByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyOnStateEndPointReached(): String', @GetGameObjectMyOnStateEndPointReached);
  Script.Sub_0051A78C('procedure SetGameObjectMyOnStateEndPointReached(const state: String)', @SetGameObjectMyOnStateEndPointReached);
  Script.Sub_0051A78C(' function GetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer): String', @GetGameObjectOnStateStartPointReachedByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateStartPointReachedByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyOnStateStartPointReached(): String', @GetGameObjectMyOnStateStartPointReached);
  Script.Sub_0051A78C('procedure SetGameObjectMyOnStateStartPointReached(const state: String)', @SetGameObjectMyOnStateStartPointReached);
  Script.Sub_0051A78C('procedure SetGameObjectMyFly(fly: Boolean)', @SetGameObjectMyFly);
  Script.Sub_0051A78C('procedure SetGameObjectFlyByHandle(gohandle: Integer; fly: Boolean)', @SetGameObjectFlyByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyArrow(startpositionx: Float; startpositiony: Float; startpositionz: Float; dirx: Float; diry: Float; dirz: Float; angle: Float; speed: Float; time: Float)', @SetGameObjectMyArrow);
  Script.Sub_0051A78C('procedure SetGameObjectArrowByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; dirx: Float; diry: Float; dirz: Float; angle: Float; speed: Float; time: Float)', @SetGameObjectArrowByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyTransformedVirtualDirectionX(): Float', @GetGameObjectMyTransformedVirtualDirectionX);
  Script.Sub_0051A78C(' function GetGameObjectMyTransformedVirtualDirectionY(): Float', @GetGameObjectMyTransformedVirtualDirectionY);
  Script.Sub_0051A78C(' function GetGameObjectMyTransformedVirtualDirectionZ(): Float', @GetGameObjectMyTransformedVirtualDirectionZ);
  Script.Sub_0051A78C(' function GetGameObjectMyInterval(): Integer', @GetGameObjectMyInterval);
  Script.Sub_0051A78C('procedure SetGameObjectMyInterval(interval: Integer)', @SetGameObjectMyInterval);
  Script.Sub_0051A78C(' function GetGameObjectAnimationCyclesModeByHandle(gohandle: Integer): String', @GetGameObjectAnimationCyclesModeByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectAnimationCyclesModeByHandle(gohandle: Integer; const animationcyclesmode: String)', @SetGameObjectAnimationCyclesModeByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyAnimationCyclesMode(): String', @GetGameObjectMyAnimationCyclesMode);
  Script.Sub_0051A78C('procedure SetGameObjectMyAnimationCyclesMode(const animationcyclesmode: String)', @SetGameObjectMyAnimationCyclesMode);
  Script.Sub_0051A78C(' function GetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer): String', @GetGameObjectOnStateEndCyclesReachedByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateEndCyclesReachedByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyOnStateEndCyclesReached(): String', @GetGameObjectMyOnStateEndCyclesReached);
  Script.Sub_0051A78C('procedure SetGameObjectMyOnStateEndCyclesReached(const state: String)', @SetGameObjectMyOnStateEndCyclesReached);
  Script.Sub_0051A78C(' function GetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer): String', @GetGameObjectOnStateStartCyclesReachedByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateStartCyclesReachedByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyOnStateStartCyclesReached(): String', @GetGameObjectMyOnStateStartCyclesReached);
  Script.Sub_0051A78C('procedure SetGameObjectMyOnStateStartCyclesReached(const state: String)', @SetGameObjectMyOnStateStartCyclesReached);
  Script.Sub_0051A78C(' function GetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer): String', @GetGameObjectOnStateDistanceToPointByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer; const state: String; distance: Float)', @SetGameObjectOnStateDistanceToPointByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyOnStateDistanceToPoint(): String', @GetGameObjectMyOnStateDistanceToPoint);
  Script.Sub_0051A78C('procedure SetGameObjectMyOnStateDistanceToPoint(const state: String; distance: Float)', @SetGameObjectMyOnStateDistanceToPoint);
  Script.Sub_0051A78C('procedure SetGameObjectMyArrowTargetCoords(startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; speed: Float; time: Float)', @SetGameObjectMyArrowTargetCoords);
  Script.Sub_0051A78C('procedure SetGameObjectArrowTargetCoordsByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; speed: Float; time: Float)', @SetGameObjectArrowTargetCoordsByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyArrowTargetCoordsAngle(startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; angle: Float; time: Float)', @SetGameObjectMyArrowTargetCoordsAngle);
  Script.Sub_0051A78C('procedure SetGameObjectArrowTargetCoordsAngleByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; angle: Float; time: Float)', @SetGameObjectArrowTargetCoordsAngleByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectArrowTargetCoordsAngleExByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; angle: Float; time: Float; visiblespeed: Float)', @SetGameObjectArrowTargetCoordsAngleExByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyOnStateDirectionReached(const state: String)', @SetGameObjectMyOnStateDirectionReached);
  Script.Sub_0051A78C(' function GetGameObjectMyOnStateDirectionReached(): String', @GetGameObjectMyOnStateDirectionReached);
  Script.Sub_0051A78C(' function GetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer): String', @GetGameObjectOnStateDirectionReachedByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateDirectionReachedByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyOnStateArrowTargetReached(const state: String)', @SetGameObjectMyOnStateArrowTargetReached);
  Script.Sub_0051A78C('procedure SetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateArrowTargetReachedByHandle);
  Script.Sub_0051A78C(' function GetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer): String', @GetGameObjectOnStateArrowTargetReachedByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyOnStateArrowTargetReached(): String', @GetGameObjectMyOnStateArrowTargetReached);
  Script.Sub_0051A78C('procedure SetGameObjectMyArrowTargetEpsilonDistance(distance: Float)', @SetGameObjectMyArrowTargetEpsilonDistance);
  Script.Sub_0051A78C(' function GetGameObjectMyArrowTargetEpsilonDistance(): Float', @GetGameObjectMyArrowTargetEpsilonDistance);
  Script.Sub_0051A78C('procedure SetGameObjectArrowTargetEpsilonDistanceByHandle(gohandle: Integer; distance: Float)', @SetGameObjectArrowTargetEpsilonDistanceByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyTargetObjectPlayerName(): String', @GetGameObjectMyTargetObjectPlayerName);
  Script.Sub_0051A78C(' function GetGameObjectMyTargetObjectCustomName(): String', @GetGameObjectMyTargetObjectCustomName);
  Script.Sub_0051A78C('procedure GameObjectExecuteStateByHandle(gohandle: Integer; const state: String)', @GameObjectExecuteStateByHandle);
  Script.Sub_0051A78C(' function GetGameObjectDelayExecuteStateNameByHandle(gohandle: Integer): String', @GetGameObjectDelayExecuteStateNameByHandle);
  Script.Sub_0051A78C('procedure GameObjectClearVariablesByHandle(gohandle: Integer)', @GameObjectClearVariablesByHandle);
  Script.Sub_0051A78C('procedure GameObjectDelayExecuteStateByHandle(gohandle: Integer; const state: String; ftime: Float)', @GameObjectDelayExecuteStateByHandle);
  Script.Sub_0051A78C('procedure GameObjectMyDelayExecuteState(const state: String; ftime: Float)', @GameObjectMyDelayExecuteState);
  Script.Sub_0051A78C('procedure GameObjectCancelDelayExecuteStateByHandle(gohandle: Integer)', @GameObjectCancelDelayExecuteStateByHandle);
  Script.Sub_0051A78C('procedure GameObjectMyCancelDelayExecuteState', @GameObjectMyCancelDelayExecuteState);
  Script.Sub_0051A78C('procedure SetGameObjectValueByHandle(gohandle: Integer; const key: String; const value: String)', @SetGameObjectValueByHandle);
  Script.Sub_0051A78C(' function GetGameObjectValueByHandle(gohandle: Integer; const key: String): String', @GetGameObjectValueByHandle);
  Script.Sub_0051A78C(' function GetGameObjectPlayableObjectByHandle(gohandle: Integer): Boolean', @GetGameObjectPlayableObjectByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectPlayableObjectByHandle(gohandle: Integer; playableobject: Boolean)', @SetGameObjectPlayableObjectByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyPlayableObject(): Boolean', @GetGameObjectMyPlayableObject);
  Script.Sub_0051A78C('procedure SetGameObjectMyPlayableObject(playableobject: Boolean)', @SetGameObjectMyPlayableObject);
  Script.Sub_0051A78C('procedure SetGameObjectMyOnStateObservationTargetReached(const state: String)', @SetGameObjectMyOnStateObservationTargetReached);
  Script.Sub_0051A78C(' function GetGameObjectMyOnStateObservationTargetReached(): String', @GetGameObjectMyOnStateObservationTargetReached);
  Script.Sub_0051A78C('procedure SetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateObservationTargetReachedByHandle);
  Script.Sub_0051A78C(' function GetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer): String', @GetGameObjectOnStateObservationTargetReachedByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyGroupName(): String', @GetGameObjectMyGroupName);
  Script.Sub_0051A78C(' function GetGameObjectGroupNameByHandle(gohandle: Integer): String', @GetGameObjectGroupNameByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectPickedByHandle(gohandle: Integer; picked: Boolean)', @SetGameObjectPickedByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyPicked(picked: Boolean)', @SetGameObjectMyPicked);
  Script.Sub_0051A78C(' function GetGameObjectPickedByHandle(gohandle: Integer): Boolean', @GetGameObjectPickedByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyPicked(): Boolean', @GetGameObjectMyPicked);
  Script.Sub_0051A78C('procedure GameObjectMyExecuteState(const state: String)', @GameObjectMyExecuteState);
  Script.Sub_0051A78C(' function GetGameObjectMyDistanceTo(const toplayername: String; const tocustomname: String): Float', @GetGameObjectMyDistanceTo);
  Script.Sub_0051A78C(' function GetGameObjectDistanceToByHandle(gohandle: Integer; togohandle: Integer): Float', @GetGameObjectDistanceToByHandle);
  Script.Sub_0051A78C('procedure GameObjectPFXCreateByHandle(gohandle: Integer; const managername: String; const key: String)', @GameObjectPFXCreateByHandle);
  Script.Sub_0051A78C('procedure GameObjectPFXInitialVelocityByHandle(gohandle: Integer; const managername: String; const key: String; initialvelocityx: Float; initialvelocityy: Float; initialvelocityz: Float)', @GameObjectPFXInitialVelocityByHandle);
  Script.Sub_0051A78C('procedure GameObjectPFXVelocityDispersionByHandle(gohandle: Integer; const managername: String; const key: String; velocitydispersion: Float)', @GameObjectPFXVelocityDispersionByHandle);
  Script.Sub_0051A78C('procedure GameObjectPFXInitialPositionByHandle(gohandle: Integer; const managername: String; const key: String; initialpositionx: Float; initialpositiony: Float; initialpositionz: Float)', @GameObjectPFXInitialPositionByHandle);
  Script.Sub_0051A78C('procedure GameObjectPFXPositionDispersionByHandle(gohandle: Integer; const managername: String; const key: String; positiondispersion: Float)', @GameObjectPFXPositionDispersionByHandle);
  Script.Sub_0051A78C('procedure GameObjectPFXPositionDispersionRangeByHandle(gohandle: Integer; const managername: String; const key: String; positiondispersionrangex: Float; positiondispersionrangey: Float; positiondispersionrangez: Float)', @GameObjectPFXPositionDispersionRangeByHandle);
  Script.Sub_0051A78C('procedure GameObjectPFXParticleIntervalByHandle(gohandle: Integer; const managername: String; const key: String; particleinterval: Float)', @GameObjectPFXParticleIntervalByHandle);
  Script.Sub_0051A78C('procedure GameObjectPFXVelocityModeByHandle(gohandle: Integer; const managername: String; const key: String; const velocitymode: String)', @GameObjectPFXVelocityModeByHandle);
  Script.Sub_0051A78C('procedure GameObjectPFXDispersionModeByHandle(gohandle: Integer; const managername: String; const key: String; const dispersionmode: String)', @GameObjectPFXDispersionModeByHandle);
  Script.Sub_0051A78C('procedure GameObjectPFXEnabledByHandle(gohandle: Integer; const managername: String; const key: String; enabled: Boolean)', @GameObjectPFXEnabledByHandle);
  Script.Sub_0051A78C('procedure GameObjectPFXClearByHandle(gohandle: Integer)', @GameObjectPFXClearByHandle);
  Script.Sub_0051A78C('procedure GameObjectPFXDeleteByHandle(gohandle: Integer; const managername: String; const key: String)', @GameObjectPFXDeleteByHandle);
  Script.Sub_0051A78C('procedure MyGameObjectPFXCreate(const managername: String; const key: String)', @MyGameObjectPFXCreate);
  Script.Sub_0051A78C('procedure MyGameObjectPFXInitialVelocity(const managername: String; const key: String; initialvelocityx: Float; initialvelocityy: Float; initialvelocityz: Float)', @MyGameObjectPFXInitialVelocity);
  Script.Sub_0051A78C('procedure MyGameObjectPFXVelocityDispersion(const managername: String; const key: String; velocitydispersion: Float)', @MyGameObjectPFXVelocityDispersion);
  Script.Sub_0051A78C('procedure MyGameObjectPFXInitialPosition(const managername: String; const key: String; initialpositionx: Float; initialpositiony: Float; initialpositionz: Float)', @MyGameObjectPFXInitialPosition);
  Script.Sub_0051A78C('procedure MyGameObjectPFXPositionDispersion(const managername: String; const key: String; positiondispersion: Float)', @MyGameObjectPFXPositionDispersion);
  Script.Sub_0051A78C('procedure MyGameObjectPFXPositionDispersionRange(const managername: String; const key: String; positiondispersionrangex: Float; positiondispersionrangey: Float; positiondispersionrangez: Float)', @MyGameObjectPFXPositionDispersionRange);
  Script.Sub_0051A78C('procedure MyGameObjectPFXParticleInterval(const managername: String; const key: String; particleinterval: Float)', @MyGameObjectPFXParticleInterval);
  Script.Sub_0051A78C('procedure MyGameObjectPFXVelocityMode(const managername: String; const key: String; const velocitymode: String)', @MyGameObjectPFXVelocityMode);
  Script.Sub_0051A78C('procedure MyGameObjectPFXDispersionMode(const managername: String; const key: String; const dispersionmode: String)', @MyGameObjectPFXDispersionMode);
  Script.Sub_0051A78C('procedure MyGameObjectPFXEnabled(const managername: String; const key: String; enabled: Boolean)', @MyGameObjectPFXEnabled);
  Script.Sub_0051A78C('procedure MyGameObjectPFXClear()', @MyGameObjectPFXClear);
  Script.Sub_0051A78C('procedure MyGameObjectPFXDelete(const managername: String; const key: String)', @MyGameObjectPFXDelete);
  Script.Sub_0051A78C(' function GetGameObjectMyGrHandle(): Integer', @GetGameObjectMyGrHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyFBAnimationCycleName(): String', @GetGameObjectMyFBAnimationCycleName);
  Script.Sub_0051A78C(' function GetGameObjectFBAnimationCycleNameByHandle(gohandle: Integer): String', @GetGameObjectFBAnimationCycleNameByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyLODActorName(const lodactorname: String)', @SetGameObjectMyLODActorName);
  Script.Sub_0051A78C('procedure SetGameObjectLODActorNameByHandle(gohandle: Integer; const lodactorname: String)', @SetGameObjectLODActorNameByHandle);
  Script.Sub_0051A78C('procedure ReloadGameObjectLodActorByHandle(gohandle: Integer; const asubfrom, asubnew: String)', @Sub_0064BC24);
  Script.Sub_0051A78C(' function GetGameObjectMyCountChild(): Integer', @GetGameObjectMyCountChild);
  Script.Sub_0051A78C(' function GetGameObjectAllChildByCustomNameToArrayByHandle(gohandle: Integer; const scustom: String): Integer', @GetGameObjectAllChildByCustomNameToArrayByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCountChildByHandle(gohandle: Integer): Integer', @GetGameObjectCountChildByHandle);
  Script.Sub_0051A78C(' function GetGameObjectGOHandleChildByHandle(gohandle: Integer; index: Integer): Integer', @GetGameObjectGOHandleChildByHandle);
  Script.Sub_0051A78C(' function GetGameObjectGOHandleChildByBaseName(gohandle: Integer; const arace: String; const abase: String): Integer', @GetGameObjectGOHandleChildByBaseName);
  Script.Sub_0051A78C(' function GetGameObjectGOHandleChildByCustomName(gohandle: Integer; const aname: String): Integer', @GetGameObjectGOHandleChildByCustomName);
  Script.Sub_0051A78C(' function GetGameObjectMyLODActorName(): String', @GetGameObjectMyLODActorName);
  Script.Sub_0051A78C(' function GetGameObjectLODActorNameByHandle(gohandle: Integer): String', @GetGameObjectLODActorNameByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyTrackPointCount(): Integer', @GetGameObjectMyTrackPointCount);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointCountByHandle(gohandle: Integer): Integer', @GetGameObjectTrackPointCountByHandle);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointCurrentPointDirectionXByHandle(gohandle: Integer): Float', @GetGameObjectTrackPointCurrentPointDirectionXByHandle);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointCurrentPointDirectionYByHandle(gohandle: Integer): Float', @GetGameObjectTrackPointCurrentPointDirectionYByHandle);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointCurrentPointDirectionZByHandle(gohandle: Integer): Float', @GetGameObjectTrackPointCurrentPointDirectionZByHandle);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointIndexDirectionXByHandle(gohandle: Integer; index: Integer): Float', @GetGameObjectTrackPointIndexDirectionXByHandle);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointIndexDirectionYByHandle(gohandle: Integer; index: Integer): Float', @GetGameObjectTrackPointIndexDirectionYByHandle);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointIndexDirectionZByHandle(gohandle: Integer; index: Integer): Float', @GetGameObjectTrackPointIndexDirectionZByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyLODActorNameExists(const inputstr: String): Boolean', @GetGameObjectMyLODActorNameExists);
  Script.Sub_0051A78C(' function GetGameObjectLODActorNameExistsByHandle(gohandle: Integer; const inputstr: String): Boolean', @GetGameObjectLODActorNameExistsByHandle);
  Script.Sub_0051A78C(' function GetGameObjectRelativePositionByHandle(gohandle: Integer; gohandlesecond: Integer): String', @GetGameObjectRelativePositionByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyRelativePositionByHandle(gohandle: Integer): String', @GetGameObjectMyRelativePositionByHandle);
  Script.Sub_0051A78C(' function GetGameObjectRelativeAngleByHandle(gohandle: Integer; gohandlesecond: Integer): Float', @GetGameObjectRelativeAngleByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyRelativeAngleByHandle(gohandle: Integer): Float', @GetGameObjectMyRelativeAngleByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectIntValueByHandle(gohandle: Integer; const key: String; value: Integer)', @SetGameObjectIntValueByHandle);
  Script.Sub_0051A78C(' function GetGameObjectIntValueByHandle(gohandle: Integer; const key: String): Integer', @GetGameObjectIntValueByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectFloatValueByHandle(gohandle: Integer; const key: String; value: Float)', @SetGameObjectFloatValueByHandle);
  Script.Sub_0051A78C(' function GetGameObjectFloatValueByHandle(gohandle: Integer; const key: String): Float', @GetGameObjectFloatValueByHandle);
  Script.Sub_0051A78C(' function GetGameObjectGrHandleByHandle(gohandle: Integer): Integer', @GetGameObjectGrHandleByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyArrowSpeedFactor(speedfactor: Float)', @SetGameObjectMyArrowSpeedFactor);
  Script.Sub_0051A78C('procedure SetGameObjectArrowSpeedFactorByHandle(gohandle: Integer; speedfactor: Float)', @SetGameObjectArrowSpeedFactorByHandle);
  Script.Sub_0051A78C(' function GetGameObjectRelativeQuarterIntByHandleToPoint(gohandle: Integer; x, y, z, fov: Float): Integer', @GetGameObjectRelativeQuarterIntByHandleToPoint);
  Script.Sub_0051A78C(' function GetGameObjectQuarterDistanceByHandleToPoint(gohandle: Integer; x, y, z: Float): Float', @GetGameObjectQuarterDistanceByHandleToPoint);
  Script.Sub_0051A78C(' function GetGameObjectMyRelativeQuarterByHandle(targetgohandle: Integer): String', @GetGameObjectMyRelativeQuarterByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyRelativeQuarterIntByHandle(targetgohandle: Integer): Integer', @GetGameObjectMyRelativeQuarterIntByHandle);
  Script.Sub_0051A78C(' function GetGameObjectRelativeQuarterByHandle(gohandle: Integer; targetgohandle: Integer): String', @GetGameObjectRelativeQuarterByHandle);
  Script.Sub_0051A78C(' function GetGameObjectRelativeQuarterIntByHandle(gohandle: Integer; targetgohandle: Integer): Integer', @GetGameObjectRelativeQuarterIntByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyEnemyUnit(enemygohandle: Integer): Boolean', @GetGameObjectMyEnemyUnit);
  Script.Sub_0051A78C(' function GetGameObjectMyOnStateFBEndCyclesReached(): String', @GetGameObjectMyOnStateFBEndCyclesReached);
  Script.Sub_0051A78C('procedure SetGameObjectMyOnStateFBEndCyclesReached(const state: String)', @SetGameObjectMyOnStateFBEndCyclesReached);
  Script.Sub_0051A78C('procedure SetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateFBEndCyclesReachedByHandle);
  Script.Sub_0051A78C(' function GetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer): String', @GetGameObjectOnStateFBEndCyclesReachedByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMySqrDistanceTo(const toplayername: String; const tocustomname: String): Float', @GetGameObjectMySqrDistanceTo);
  Script.Sub_0051A78C(' function GetGameObjectSqrDistanceToByHandle(gohandle: Integer; togohandle: Integer): Float', @GetGameObjectSqrDistanceToByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMySqrDistanceToByHandle(togohandle: Integer): Float', @GetGameObjectMySqrDistanceToByHandle);
  Script.Sub_0051A78C(' function GetGameObjectTransformedVirtualDirectionXByHandle(gohandle: Integer): Float', @GetGameObjectTransformedVirtualDirectionXByHandle);
  Script.Sub_0051A78C(' function GetGameObjectTransformedVirtualDirectionYByHandle(gohandle: Integer): Float', @GetGameObjectTransformedVirtualDirectionYByHandle);
  Script.Sub_0051A78C(' function GetGameObjectTransformedVirtualDirectionZByHandle(gohandle: Integer): Float', @GetGameObjectTransformedVirtualDirectionZByHandle);
  Script.Sub_0051A78C(' function GetGameObjectTransformedVirtualUpXByHandle(gohandle: Integer): Float', @GetGameObjectTransformedVirtualUpXByHandle);
  Script.Sub_0051A78C(' function GetGameObjectTransformedVirtualUpYByHandle(gohandle: Integer): Float', @GetGameObjectTransformedVirtualUpYByHandle);
  Script.Sub_0051A78C(' function GetGameObjectTransformedVirtualUpZByHandle(gohandle: Integer): Float', @GetGameObjectTransformedVirtualUpZByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyRelativeQuarterExtByHandle(targetgohandle: Integer; fov: Float): String', @GetGameObjectMyRelativeQuarterExtByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyRelativeQuarterIntExtByHandle(targetgohandle: Integer; fov: Float): Integer', @GetGameObjectMyRelativeQuarterIntExtByHandle);
  Script.Sub_0051A78C(' function GetGameObjectRelativeQuarterExtByHandle(gohandle: Integer; targetgohandle: Integer; fov: Float): String', @GetGameObjectRelativeQuarterExtByHandle);
  Script.Sub_0051A78C(' function GetGameObjectRelativeQuarterIntExtByHandle(gohandle: Integer; targetgohandle: Integer; fov: Float): Integer', @GetGameObjectRelativeQuarterIntExtByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyCountCollidedObjects(): Integer', @GetGameObjectMyCountCollidedObjects);
  Script.Sub_0051A78C(' function GetGameObjectCountCollidedObjectsByHandle(gohandle: Integer): Integer', @GetGameObjectCountCollidedObjectsByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyCollidedGOHandle(index: Integer): Integer', @GetGameObjectMyCollidedGOHandle);
  Script.Sub_0051A78C(' function GetGameObjectCollidedGOHandleByHandle(gohandle: Integer; index: Integer): Integer', @GetGameObjectCollidedGOHandleByHandle);
  Script.Sub_0051A78C(' function GetGameObjectSTOHandleByHandle(gohandle: Integer): Integer', @GetGameObjectSTOHandleByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectSTOHandleByHandle(gohandle: Integer; stohandle: Integer)', @SetGameObjectSTOHandleByHandle);
  Script.Sub_0051A78C(' function GetGameObjectSTOTypeByHandle(gohandle: Integer): Integer', @GetGameObjectSTOTypeByHandle);
  Script.Sub_0051A78C(' function GetGameObjectSTArrowAngleByHandle(gohandle: Integer): Float', @GetGameObjectSTArrowAngleByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectSTArrowAngleByHandle(gohandle: Integer; angle: Float)', @SetGameObjectSTArrowAngleByHandle);
  Script.Sub_0051A78C(' function GetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer): Byte', @GetGameObjectSTArrowAngleLastByteByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer; b: Byte)', @SetGameObjectSTArrowAngleLastByteByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyOnStateCollectingPointReached(): String', @GetGameObjectMyOnStateCollectingPointReached);
  Script.Sub_0051A78C('procedure SetGameObjectMyOnStateCollectingPointReached(const state: String)', @SetGameObjectMyOnStateCollectingPointReached);
  Script.Sub_0051A78C(' function GetGameObjectOnStateCollectingPointReachedByHandle(gohandle: Integer): String', @GetGameObjectOnStateCollectingPointReachedByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectOnStateCollectingPointReachedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateCollectingPointReachedByHandle);
  Script.Sub_0051A78C(' function GetGameObjectFromGroupDirectionXByHandle(gohandle: Integer): Float', @GetGameObjectFromGroupDirectionXByHandle);
  Script.Sub_0051A78C(' function GetGameObjectFromGroupDirectionYByHandle(gohandle: Integer): Float', @GetGameObjectFromGroupDirectionYByHandle);
  Script.Sub_0051A78C(' function GetGameObjectFromGroupDirectionZByHandle(gohandle: Integer): Float', @GetGameObjectFromGroupDirectionZByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyFromGroupDirectionX(): Float', @GetGameObjectMyFromGroupDirectionX);
  Script.Sub_0051A78C(' function GetGameObjectMyFromGroupDirectionY(): Float', @GetGameObjectMyFromGroupDirectionY);
  Script.Sub_0051A78C(' function GetGameObjectMyFromGroupDirectionZ(): Float', @GetGameObjectMyFromGroupDirectionZ);
  Script.Sub_0051A78C(' function GetGameObjectBoolValueByHandle(gohandle: Integer; const key: String): Boolean', @GetGameObjectBoolValueByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectBoolValueByHandle(gohandle: Integer; const key: String; value: Boolean)', @SetGameObjectBoolValueByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectValueIndByHandle(gohandle: Integer; index: Integer; const value: String)', @SetGameObjectValueIndByHandle);
  Script.Sub_0051A78C(' function GetGameObjectValueIndByHandle(gohandle: Integer; index: Integer): String', @GetGameObjectValueIndByHandle);
  Script.Sub_0051A78C(' function GetGameObjectIntValueIndByHandle(gohandle: Integer; index: Integer): Integer', @GetGameObjectIntValueIndByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectIntValueIndByHandle(gohandle: Integer; index: Integer; value: Integer)', @SetGameObjectIntValueIndByHandle);
  Script.Sub_0051A78C(' function GetGameObjectFloatValueIndByHandle(gohandle: Integer; index: Integer): Float', @GetGameObjectFloatValueIndByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectFloatValueIndByHandle(gohandle: Integer; index: Integer; value: Float)', @SetGameObjectFloatValueIndByHandle);
  Script.Sub_0051A78C(' function GetGameObjectBoolValueIndByHandle(gohandle: Integer; index: Integer): Boolean', @GetGameObjectBoolValueIndByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectBoolValueIndByHandle(gohandle: Integer; index: Integer; value: Boolean)', @SetGameObjectBoolValueIndByHandle);
  Script.Sub_0051A78C(' function GetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer): String', @GetGameObjectKeyNameIndByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer; const name: String)', @SetGameObjectKeyNameIndByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyBoolValue(const key: String): Boolean', @GetGameObjectMyBoolValue);
  Script.Sub_0051A78C('procedure SetGameObjectMyBoolValue(const key: String; value: Boolean)', @SetGameObjectMyBoolValue);
  Script.Sub_0051A78C('procedure SetGameObjectMyValueInd(index: Integer; const value: String)', @SetGameObjectMyValueInd);
  Script.Sub_0051A78C(' function GetGameObjectMyValueInd(index: Integer): String', @GetGameObjectMyValueInd);
  Script.Sub_0051A78C(' function GetGameObjectMyIntValueInd(index: Integer): Integer', @GetGameObjectMyIntValueInd);
  Script.Sub_0051A78C('procedure SetGameObjectMyIntValueInd(index: Integer; value: Integer)', @SetGameObjectMyIntValueInd);
  Script.Sub_0051A78C(' function GetGameObjectMyFloatValueInd(index: Integer): Float', @GetGameObjectMyFloatValueInd);
  Script.Sub_0051A78C('procedure SetGameObjectMyFloatValueInd(index: Integer; value: Float)', @SetGameObjectMyFloatValueInd);
  Script.Sub_0051A78C(' function GetGameObjectMyBoolValueInd(index: Integer): Boolean', @GetGameObjectMyBoolValueInd);
  Script.Sub_0051A78C('procedure SetGameObjectMyBoolValueInd(index: Integer; value: Boolean)', @SetGameObjectMyBoolValueInd);
  Script.Sub_0051A78C(' function GetGameObjectMyKeyNameInd(index: Integer): String', @GetGameObjectMyKeyNameInd);
  Script.Sub_0051A78C('procedure SetGameObjectMyKeyNameInd(index: Integer; const name: String)', @SetGameObjectMyKeyNameInd);
  Script.Sub_0051A78C(' function GetGameObjectMyCollidedStateName(): String', @GetGameObjectMyCollidedStateName);
  Script.Sub_0051A78C('procedure SetGameObjectMyCollidedStateName(const statename: String)', @SetGameObjectMyCollidedStateName);
  Script.Sub_0051A78C(' function GetGameObjectCollidedStateNameByHandle(gohandle: Integer): String', @GetGameObjectCollidedStateNameByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCollidedStateNameByHandle(gohandle: Integer; const statename: String)', @SetGameObjectCollidedStateNameByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyUncollidedStateName(): String', @GetGameObjectMyUncollidedStateName);
  Script.Sub_0051A78C('procedure SetGameObjectMyUncollidedStateName(const statename: String)', @SetGameObjectMyUncollidedStateName);
  Script.Sub_0051A78C(' function GetGameObjectUncollidedStateNameByHandle(gohandle: Integer): String', @GetGameObjectUncollidedStateNameByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectUncollidedStateNameByHandle(gohandle: Integer; const statename: String)', @SetGameObjectUncollidedStateNameByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyCollisionExecAsFunc(): boolean', @GetGameObjectMyCollisionExecAsFunc);
  Script.Sub_0051A78C('procedure SetGameObjectMyCollisionExecAsFunc(val: boolean)', @SetGameObjectMyCollisionExecAsFunc);
  Script.Sub_0051A78C(' function GetGameObjectCollisionExecAsFuncByHandle(hnd: integer): boolean', @GetGameObjectCollisionExecAsFuncByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCollisionExecAsFuncByHandle(hnd: integer; val: boolean)', @SetGameObjectCollisionExecAsFuncByHandle);
  Script.Sub_0051A78C(' function GetGameObjectVarsCountByHandle(gohandle: Integer): Integer', @GetGameObjectVarsCountByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyVarsCount(): Integer', @GetGameObjectMyVarsCount);
  Script.Sub_0051A78C('procedure SetGameObjectVarsCountByHandle(gohandle: Integer; count: Integer)', @SetGameObjectVarsCountByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyVarsCount(count: Integer)', @SetGameObjectMyVarsCount);
  Script.Sub_0051A78C(' function GetGameObjectPlayerHandleByHandle(gohandle: Integer): Integer', @GetGameObjectPlayerHandleByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyStateCollisionObject(): Integer', @GetGameObjectMyStateCollisionObject);
  Script.Sub_0051A78C(' function GetGameObjectStateCollisionObjectByHandle(gohandle: Integer): Integer', @GetGameObjectStateCollisionObjectByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectStateCollisionObjectByHandle(gohandle, goscohandle: Integer)', @SetGameObjectStateCollisionObjectByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyCollisionRadius(): Float', @GetGameObjectMyCollisionRadius);
  Script.Sub_0051A78C(' function GetGameObjectCollisionRadiusByHandle(gohandle: Integer): Float', @GetGameObjectCollisionRadiusByHandle);
  Script.Sub_0051A78C(' function GetGameObjectVisibleByHandle(gohandle: Integer): Boolean', @GetGameObjectVisibleByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectVisibleByHandle(gohandle: Integer; visible: Boolean)', @SetGameObjectVisibleByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyChildVisibleByBaseName(const basename: String; visible: Boolean)', @SetGameObjectMyChildVisibleByBaseName);
  Script.Sub_0051A78C('procedure SetGameObjectMyVisible(visible: Boolean)', @SetGameObjectMyVisible);
  Script.Sub_0051A78C(' function GetGameObjectMyVisible(): Boolean', @GetGameObjectMyVisible);
  Script.Sub_0051A78C(' function GetGameObjectMyCollisionDetection(): Boolean', @GetGameObjectMyCollisionDetection);
  Script.Sub_0051A78C('procedure SetGameObjectMyCollisionDetection(collisiondetection: Boolean)', @SetGameObjectMyCollisionDetection);
  Script.Sub_0051A78C(' function GetGameObjectCollisionDetectionByHandle(gohandle: Integer): Boolean', @GetGameObjectCollisionDetectionByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCollisionDetectionByHandle(gohandle: Integer; collisiondetection: Boolean)', @SetGameObjectCollisionDetectionByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyIsObservationRotatingEnd(): Boolean', @GetGameObjectMyIsObservationRotatingEnd);
  Script.Sub_0051A78C(' function GetGameObjectIsObservationRotatingEndByHandle(gohandle: Integer): Boolean', @GetGameObjectIsObservationRotatingEndByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyIsEndPointIndex(): Boolean', @GetGameObjectMyIsEndPointIndex);
  Script.Sub_0051A78C(' function GetGameObjectIsEndPointIndexByHandle(gohandle: Integer): Boolean', @GetGameObjectIsEndPointIndexByHandle);
  Script.Sub_0051A78C(' function GetGameObjectStateMachineEnabledByHandle(gohandle: Integer): Boolean', @GetGameObjectStateMachineEnabledByHandle);
  Script.Sub_0051A78C(' function SetGameObjectMyCollisionRadius(r: Float): Float', @SetGameObjectMyCollisionRadius);
  Script.Sub_0051A78C('procedure SetGameObjectCollisionRadiusByHandle(gohandle: Integer; r: Float)', @SetGameObjectCollisionRadiusByHandle);
  Script.Sub_0051A78C('procedure GetGameObjectMyTrackPointCoordsByIndex(index: Integer; var x: Float; var y: Float; var z: Float)', @GetGameObjectMyTrackPointCoordsByIndex);
  Script.Sub_0051A78C('procedure GetGameObjectTrackPointCoordsByIndexByHandle(gohandle: Integer; index: Integer; var x: Float; var y: Float; var z: Float)', @GetGameObjectTrackPointCoordsByIndexByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyAutoOffset(): Boolean', @GetGameObjectMyAutoOffset);
  Script.Sub_0051A78C('procedure SetGameObjectMyAutoOffset(autooffset: Boolean)', @SetGameObjectMyAutoOffset);
  Script.Sub_0051A78C(' function GetGameObjectAutoOffsetByHandle(gohandle: Integer): Boolean', @GetGameObjectAutoOffsetByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectAutoOffsetByHandle(gohandle: Integer; autooffset: Boolean)', @SetGameObjectAutoOffsetByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyTrackPointAutoChangeDirection(): Boolean', @GetGameObjectMyTrackPointAutoChangeDirection);
  Script.Sub_0051A78C(' function SetGameObjectMyArrowAutoChangeDir(arrowautochangedir: Boolean): Boolean', @SetGameObjectMyArrowAutoChangeDir);
  Script.Sub_0051A78C(' function GetGameObjectMyFeedBackPlayed(): Boolean', @GetGameObjectMyFeedBackPlayed);
  Script.Sub_0051A78C(' function GetGameObjectFeedBackPlayedByHandle(gohandle: Integer): Boolean', @GetGameObjectFeedBackPlayedByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyIsGreenPointIndex(): Boolean', @GetGameObjectMyIsGreenPointIndex);
  Script.Sub_0051A78C(' function GetGameObjectIsGreenPointIndexByHandle(gohandle: Integer): Boolean', @GetGameObjectIsGreenPointIndexByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyIsStartPointIndex(): Boolean', @GetGameObjectMyIsStartPointIndex);
  Script.Sub_0051A78C(' function GetGameObjectIsStartPointIndexByHandle(gohandle: Integer): Boolean', @GetGameObjectIsStartPointIndexByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyEnemyInCollisionList(): Boolean', @GetGameObjectMyEnemyInCollisionList);
  Script.Sub_0051A78C(' function GetGameObjectEnemyInCollisionListByHandle(gohandle: Integer): Boolean', @GetGameObjectEnemyInCollisionListByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyPositionInWater(): Boolean', @GetGameObjectMyPositionInWater);
  Script.Sub_0051A78C(' function GetGameObjectPositionInWaterByHandle(gohandle: Integer): Boolean', @GetGameObjectPositionInWaterByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyDepthUnderWater(): Float', @GetGameObjectMyDepthUnderWater);
  Script.Sub_0051A78C(' function GetGameObjectDepthUnderWaterByHandle(gohandle: Integer): Float', @GetGameObjectDepthUnderWaterByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCollidedMySTOCountByHandle(gohandle: Integer): Integer', @GetGameObjectCollidedMySTOCountByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyCollidedMySTOCount(): Integer', @GetGameObjectMyCollidedMySTOCount);
  Script.Sub_0051A78C(' function GetGameObjectCollidedFrontFriendsCountByHandle(gohandle: Integer): Integer', @GetGameObjectCollidedFrontFriendsCountByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyCollidedFrontFriendsCount(): Integer', @GetGameObjectMyCollidedFrontFriendsCount);
  Script.Sub_0051A78C('procedure SetGameObjectMyRuleCollidedExecFr(cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectMyRuleCollidedExecFr);
  Script.Sub_0051A78C('procedure SetGameObjectMyRuleCollidedExecEn(cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectMyRuleCollidedExecEn);
  Script.Sub_0051A78C('procedure SetGameObjectMyRuleCollidedExecNl(cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectMyRuleCollidedExecNl);
  Script.Sub_0051A78C('procedure SetGameObjectRuleCollidedExecFrByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectRuleCollidedExecFrByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectRuleCollidedExecEnByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectRuleCollidedExecEnByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectRuleCollidedExecNlByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectRuleCollidedExecNlByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyExecuteStateCollidedGameObjects(const state: String)', @SetGameObjectMyExecuteStateCollidedGameObjects);
  Script.Sub_0051A78C('procedure SetGameObjectExecuteStateCollidedGameObjectsByHandle(gohandle: Integer; const state: String)', @SetGameObjectExecuteStateCollidedGameObjectsByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectLODActorIndexByHandle(gohandle: Integer; index: Integer)', @SetGameObjectLODActorIndexByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyLODActorIndex(index: Integer)', @Sub_0064E3A8);
  Script.Sub_0051A78C(' function GetGameObjectSelectionSizeByHandle(gohandle: Integer): Float', @GetGameObjectSelectionSizeByHandle);
  Script.Sub_0051A78C('procedure GameObjectPFXDisabledIfOwnerInvisibleByHandle(gohandle: Integer; const managername: String; const key: String; disabledifownerinvisible: Boolean)', @GameObjectPFXDisabledIfOwnerInvisibleByHandle);
  Script.Sub_0051A78C(' function GameObjectEffectBehaviourByHandle(gohandle: Integer; const key: String): Integer', @GameObjectEffectBehaviourByHandle);
  Script.Sub_0051A78C('procedure GameObjectPFXEffectScaleByHandle(gohandle: Integer; const managername: String; const key: String; effectscale: Float)', @GameObjectPFXEffectScaleByHandle);
  Script.Sub_0051A78C('procedure GameObjectPFXRotationDispersionByHandle(gohandle: Integer; const managername: String; const key: String; rotationdispersion: Float)', @GameObjectPFXRotationDispersionByHandle);
  Script.Sub_0051A78C('procedure MyGameObjectPFXDisabledIfOwnerInvisible(const managername: String; const key: String; disabledifownerinvisible: Boolean)', @MyGameObjectPFXDisabledIfOwnerInvisible);
  Script.Sub_0051A78C('procedure MyGameObjectPFXEffectScale(const managername: String; const key: String; effectscale: Float)', @MyGameObjectPFXEffectScale);
  Script.Sub_0051A78C('procedure MyGameObjectPFXRotationDispersion(const managername: String; const key: String; rotationdispersion: Float)', @MyGameObjectPFXRotationDispersion);
  Script.Sub_0051A78C(' function GetGameObjectHandleByCustomName(const name: String; plhandle: Integer): Integer', @GetGameObjectHandleByCustomName);
  Script.Sub_0051A78C(' function GetGameObjectHandleByIndex(index: Integer; plhandle: Integer): Integer', @GetGameObjectHandleByIndex);
  Script.Sub_0051A78C(' function GetGameObjectIndexByHandle(gohandle: Integer): Integer', @GetGameObjectIndexByHandle);
  Script.Sub_0051A78C('procedure MyGameObjectPFXSrcLibCreate(const libsourcename: String; const key: String)', @MyGameObjectPFXSrcLibCreate);
  Script.Sub_0051A78C('procedure GameObjectPFXSrcLibCreateByHandle(gohandle: Integer; const libsourcename: String; const key: String)', @GameObjectPFXSrcLibCreateByHandle);
  Script.Sub_0051A78C('procedure GameObjectPFXScaleByHandle(gohandle: Integer; const managername: String; const key: String; x: Float; y: Float; z: Float)', @GameObjectPFXScaleByHandle);
  Script.Sub_0051A78C('procedure MyGameObjectPFXScale(const managername: String; const key: String; x: Float; y: Float; z: Float)', @MyGameObjectPFXScale);
  Script.Sub_0051A78C(' function GameObjectPFXIsCreatedHandle(gohandle: Integer; const managername: String; const key: String): Boolean', @GameObjectPFXIsCreatedHandle);
  Script.Sub_0051A78C(' function MyGameObjectPFXIsCreated(const managername: String; const key: String): Boolean', @MyGameObjectPFXIsCreated);
  Script.Sub_0051A78C('procedure GetGameObjectDirectionByHandle(gohandle: Integer; var x: Float; var y: Float; var z: Float)', @GetGameObjectDirectionByHandle);
  Script.Sub_0051A78C('procedure MyGameObjectPFXSetLifeTime(const managername: String; const key: String; lifetime: Float)', @MyGameObjectPFXSetLifeTime);
  Script.Sub_0051A78C('procedure GameObjectPFXSetLifeTimeByHandle(gohandle: Integer; const managername: String; const key: String; lifetime: Float)', @GameObjectPFXSetLifeTimeByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyTileInPosition(): Integer', @GetGameObjectMyTileInPosition);
  Script.Sub_0051A78C(' function GetGameObjectTileInPositionByHandle(gohandle: Integer): Integer', @GetGameObjectTileInPositionByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCollidedTagByHandle(gohandle: Integer; tag: Integer)', @SetGameObjectCollidedTagByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCollidedTagByHandle(gohandle: Integer):Integer', @GetGameObjectCollidedTagByHandle);
  Script.Sub_0051A78C(' function GetGameObjectAnimationCycleIndexByName(gohandle: Integer; const animname: String): Integer', @GetGameObjectAnimationCycleIndexByName);
  Script.Sub_0051A78C(' function GetGameObjectAnimationCycleNameByIndex(gohandle: Integer; animindex: Integer): String', @GetGameObjectAnimationCycleNameByIndex);
  Script.Sub_0051A78C(' function GetGameObjectUniqueIdByHandle(gohandle: Integer): Integer', @GetGameObjectUniqueIdByHandle);
  Script.Sub_0051A78C(' function GetGameObjectHandleByUniqueId(uniqueid: Integer): Integer', @GetGameObjectHandleByUniqueId);
  Script.Sub_0051A78C('procedure ClearGameObjectsUniqId', @ClearGameObjectsUniqId);
  Script.Sub_0051A78C(' function GameObjectMakeUniqId(gohandle: Integer): Integer', @GameObjectMakeUniqId);
  Script.Sub_0051A78C(' function GetGameObjectRaceNameByHandle(gohandle: Integer): String', @GetGameObjectRaceNameByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyStatesTag(astatestag: Integer)', @SetGameObjectMyStatesTag);
  Script.Sub_0051A78C('procedure SetGameObjectStatesTagByHandle(gohandle: Integer; astatestag: Integer)', @SetGameObjectStatesTagByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyStatesTagDirect(statestag: Integer)', @SetGameObjectMyStatesTagDirect);
  Script.Sub_0051A78C('procedure SetGameObjectStatesTagDirectByHandle(gohnd, statestag: Integer)', @SetGameObjectStatesTagDirectByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyStatesTag: Integer', @GetGameObjectMyStatesTag);
  Script.Sub_0051A78C(' function GetGameObjectStatesTagByHandle(gohandle: Integer): Integer', @GetGameObjectStatesTagByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyPrevStatesTag: Integer', @GetGameObjectMyPrevStatesTag);
  Script.Sub_0051A78C(' function GetGameObjectPrevStatesTagByHandle(gohandle: Integer): Integer', @GetGameObjectPrevStatesTagByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyStatesTagForceUpdate: Boolean', @GetGameObjectMyStatesTagForceUpdate);
  Script.Sub_0051A78C(' function GetGameObjectStatesTagForceUpdateByHandle(gohandle: Integer): Boolean', @GetGameObjectStatesTagForceUpdateByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyStatesTagForceUpdate', @SetGameObjectMyStatesTagForceUpdate);
  Script.Sub_0051A78C('procedure SetGameObjectStatesTagForceUpdateByHandle(gohandle: Integer)', @SetGameObjectStatesTagForceUpdateByHandle);
  Script.Sub_0051A78C('procedure ResetGameObjectPrevStatesTagByHandle(gohandle: Integer)', @ResetGameObjectPrevStatesTagByHandle);
  Script.Sub_0051A78C(' function GetGameObjectStatesTagUpdateSTOByHandle(const gohnd: Integer): Boolean', @GetGameObjectStatesTagUpdateSTOByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectStatesTagUpdateSTOByHandle(const gohnd: Integer; const val: Boolean)', @SetGameObjectStatesTagUpdateSTOByHandle);
  Script.Sub_0051A78C(' function GetGameObjectStatesTagUpdateSTPByHandle(const gohnd: Integer): Boolean', @GetGameObjectStatesTagUpdateSTPByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectStatesTagUpdateSTPByHandle(const gohnd: Integer; const val: Boolean)', @SetGameObjectStatesTagUpdateSTPByHandle);
  Script.Sub_0051A78C(' function GetGameObjectStatesTagUpdateSTAByHandle(const gohnd: Integer): Boolean', @GetGameObjectStatesTagUpdateSTAByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectStatesTagUpdateSTAByHandle(const gohnd: Integer; const val: Boolean)', @SetGameObjectStatesTagUpdateSTAByHandle);
  Script.Sub_0051A78C(' function GetGameObjectStatesTagUpdateTSByHandle(const gohnd: Integer): Boolean', @GetGameObjectStatesTagUpdateTSByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectStatesTagUpdateTSByHandle(const gohnd: Integer; const val: Boolean)', @SetGameObjectStatesTagUpdateTSByHandle);
  Script.Sub_0051A78C(' function GetGameObjectStatesTagUpdateRECByHandle(const gohnd: Integer): Boolean', @GetGameObjectStatesTagUpdateRECByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectStatesTagUpdateRECByHandle(const gohnd: Integer; const val: Boolean)', @SetGameObjectStatesTagUpdateRECByHandle);
  Script.Sub_0051A78C('procedure GameObjectMySetFrameAnimation(const frameanimationname: String; randomoffsetframeanimation: Boolean)', @GameObjectMySetFrameAnimation);
  Script.Sub_0051A78C('procedure GameObjectSetFrameAnimationByHandle(gohandle: Integer; const frameanimationname: String; randomoffsetframeanimation: Boolean)', @GameObjectSetFrameAnimationByHandle);
  Script.Sub_0051A78C('procedure GameObjectMySetFBFrameAnimation(const frameanimationname: String; randomoffsetframeanimation: Boolean)', @GameObjectMySetFBFrameAnimation);
  Script.Sub_0051A78C('procedure GameObjectSetFBFrameAnimationByHandle(gohandle: Integer; const frameanimationname: String; randomoffsetframeanimation: Boolean)', @GameObjectSetFBFrameAnimationByHandle);
  Script.Sub_0051A78C('procedure GameObjectMySwitchToFrameAnimation(const frameanimationname: String; randomoffsetframeanimation: Boolean)', @GameObjectMySwitchToFrameAnimation);
  Script.Sub_0051A78C('procedure GameObjectSwitchToFrameAnimationByHandle(gohandle: Integer; const frameanimationname: String; randomoffsetframeanimation: Boolean)', @GameObjectSwitchToFrameAnimationByHandle);
  Script.Sub_0051A78C('procedure GameObjectMySwitchToAnimationCycles(const name: String; randomcycles: Boolean; randomframe: Boolean)', @GameObjectMySwitchToAnimationCycles);
  Script.Sub_0051A78C('procedure GameObjectSwitchToAnimationCyclesByHandle(gohandle: Integer; const name: String; randomcycles: Boolean; randomframe: Boolean)', @GameObjectSwitchToAnimationCyclesByHandle);
  Script.Sub_0051A78C('procedure GameObjectMySwitchToTreeAnimationCycles(const name: String; randomcycles: Boolean; randomframe: Boolean; randomfbcycles: Boolean; randomfbframe: Boolean)', @GameObjectMySwitchToTreeAnimationCycles);
  Script.Sub_0051A78C('procedure GameObjectSwitchToTreeAnimationCyclesByHandle(gohandle: Integer; const name: String; randomcycles: Boolean; randomframe: Boolean; randomfbcycles: Boolean; randomfbframe: Boolean)', @GameObjectSwitchToTreeAnimationCyclesByHandle);
  Script.Sub_0051A78C('procedure GameObjectMySwitchToFBAnimationCycles(const name: String; randomcycles: Boolean; randomframe: Boolean)', @GameObjectMySwitchToFBAnimationCycles);
  Script.Sub_0051A78C('procedure GameObjectSwitchToFBAnimationCyclesByHandle(gohandle: Integer; const name: String; randomcycles: Boolean; randomframe: Boolean)', @GameObjectSwitchToFBAnimationCyclesByHandle);
  Script.Sub_0051A78C('procedure GameObjectMySwitchToAnimationCyclesDefault(const name: String)', @GameObjectMySwitchToAnimationCyclesDefault);
  Script.Sub_0051A78C('procedure GameObjectSwitchToAnimationCyclesDefaultByHandle(gohandle: Integer; const name: String)', @GameObjectSwitchToAnimationCyclesDefaultByHandle);
  Script.Sub_0051A78C('procedure GameObjectMySwitchToTreeAnimationCyclesDefault(const name: String)', @GameObjectMySwitchToTreeAnimationCyclesDefault);
  Script.Sub_0051A78C('procedure GameObjectSwitchToTreeAnimationCyclesDefaultByHandle(gohandle: Integer; const name: String)', @GameObjectSwitchToTreeAnimationCyclesDefaultByHandle);
  Script.Sub_0051A78C('procedure GameObjectMySwitchToFBAnimationCyclesDefault(const name: String)', @GameObjectMySwitchToFBAnimationCyclesDefault);
  Script.Sub_0051A78C('procedure GameObjectSwitchToFBAnimationCyclesDefaultByHandle(gohandle: Integer; const name: String)', @GameObjectSwitchToFBAnimationCyclesDefaultByHandle);
  Script.Sub_0051A78C(' function GetGameObjectDefaultFrameAnimationCyclesNameByHandle(gohandle: Integer): String', @GetGameObjectDefaultFrameAnimationCyclesNameByHandle);
  Script.Sub_0051A78C('procedure GameObjectDoFastFrmAnimProgressChildrenByHandle(gohandle: Integer)', @GameObjectDoFastFrmAnimProgressChildrenByHandle);
  Script.Sub_0051A78C('procedure GameObjectLocalToAbsoluteByHandle(gohandle: Integer; var x, y, z: Float)', @GameObjectLocalToAbsoluteByHandle);
  Script.Sub_0051A78C('procedure GameObjectAbsoluteToLocalByHandle(gohandle: Integer; var x, y, z: Float)', @GameObjectAbsoluteToLocalByHandle);
  Script.Sub_0051A78C(' function GetGameObjectStringPropertyClassificationValueByKey(gohandle: Integer; const akey: String): String', @GetGameObjectStringPropertyClassificationValueByKey);
  Script.Sub_0051A78C(' function GetGameObjectStringPropertyClassificationValueByIndex(gohandle: Integer; const aindex: Integer): String', @GetGameObjectStringPropertyClassificationValueByIndex);
  Script.Sub_0051A78C(' function GetGameObjectStringPropertyClassificationsCount(gohandle: Integer): Integer', @GetGameObjectStringPropertyClassificationsCount);
  Script.Sub_0051A78C(' function GetGameObjectStringPropertyTag(gohandle: Integer): Integer', @GetGameObjectStringPropertyTag);
  Script.Sub_0051A78C(' function GetGameObjectFrameAnimationSynchronizeOptionByHandle(gohandle: Integer): Integer', @GetGameObjectFrameAnimationSynchronizeOptionByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectFrameAnimationSynchronizeOptionByHandle(gohandle: Integer; option: Integer)', @SetGameObjectFrameAnimationSynchronizeOptionByHandle);
  Script.Sub_0051A78C(' function GetGameObjectActorIndexByHandle(gohandle: Integer): Integer', @GetGameObjectActorIndexByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectActorIndexByHandle(gohandle: Integer; aindex: Integer)', @SetGameObjectActorIndexByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointOnStateExtPointReached(gohandle: Integer; const state: string)', @SetGameObjectTrackPointOnStateExtPointReached);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointOnStateExtPointReached(gohandle: Integer): String', @GetGameObjectTrackPointOnStateExtPointReached);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointPresetFBAnimationByHandle(gohandle: Integer; const aanim: string)', @SetGameObjectTrackPointPresetFBAnimationByHandle);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointPresetFBAnimationByHandle(gohandle: Integer): String', @GetGameObjectTrackPointPresetFBAnimationByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointOnStatePresetSwitchReached(gohandle: Integer; const state: string)', @SetGameObjectTrackPointOnStatePresetSwitchReached);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointOnStatePresetSwitchReached(gohandle: Integer): String', @GetGameObjectTrackPointOnStatePresetSwitchReached);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointExtPointEnabled(gohandle: Integer; enabled: boolean)', @SetGameObjectTrackPointExtPointEnabled);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointExtPointEnabled(gohandle: Integer): boolean', @GetGameObjectTrackPointExtPointEnabled);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointCurrentPresetByHandle(gohandle: Integer; const apreset: string)', @SetGameObjectTrackPointCurrentPresetByHandle);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointCurrentPresetByHandle(gohandle: Integer): String', @GetGameObjectTrackPointCurrentPresetByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointNewPresetByHandle(gohandle: Integer; const apreset: string)', @SetGameObjectTrackPointNewPresetByHandle);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointNewPresetByHandle(gohandle: Integer): String', @GetGameObjectTrackPointNewPresetByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointPresetForceUpdate(gohandle: Integer)', @SetGameObjectTrackPointPresetForceUpdate);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointExtPoint(gohandle: Integer; x, y, z: Float)', @SetGameObjectTrackPointExtPoint);
  Script.Sub_0051A78C('procedure GetGameObjectTrackPointExtPoint(gohandle: Integer; var x: Float; var y: Float; var z: Float)', @GetGameObjectTrackPointExtPoint);
  Script.Sub_0051A78C('procedure GameObjectTrackPointAddFollowPointByHandle(gohandle: Integer; x, y, z: Float)', @GameObjectTrackPointAddFollowPointByHandle);
  Script.Sub_0051A78C('procedure GameObjectTrackPointClearFollowPointsByHandle(gohandle: Integer)', @GameObjectTrackPointClearFollowPointsByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectTrackPointFollowTheFlagmanByHandle(gohandle: Integer; aindex: Integer)', @SetGameObjectTrackPointFollowTheFlagmanByHandle);
  Script.Sub_0051A78C(' function GetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle(gohandle: Integer): Integer', @GetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectOnStateFollowTargetMoveAway(gohandle: Integer; const aevent: String)', @SetGameObjectOnStateFollowTargetMoveAway);
  Script.Sub_0051A78C(' function GetGameObjectInLoadStateNameByHandle(gohandle: Integer): String', @GetGameObjectInLoadStateNameByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectInLoadStateNameByHandle(gohandle: Integer; state: String)', @SetGameObjectInLoadStateNameByHandle);
  Script.Sub_0051A78C('procedure GameObjectDoRayCastTerrainByHandle(gohandle: Integer)', @GameObjectDoRayCastTerrainByHandle);
  Script.Sub_0051A78C('procedure GameObjectMyDoRayCastTerrain', @GameObjectMyDoRayCastTerrain);
  Script.Sub_0051A78C('procedure GameObjectMyFriendCollidedObjectsExecState(collidedtag: Integer; const state: String)', @GameObjectMyFriendCollidedObjectsExecState);
  Script.Sub_0051A78C('procedure GameObjectFriendCollidedObjectsExecStateByHandle(gohandle, collidedtag: Integer; const state: String)', @Sub_00650864);
  Script.Sub_0051A78C(' function GetGameObjectRootHandleByHandle(gohandle: Integer): Integer', @Sub_006509C0);
  Script.Sub_0051A78C('procedure SetGameObjectRayCastNormalizeFrameChangedByHandle(gohandle: Integer; mode: Boolean)', @SetGameObjectRayCastNormalizeFrameChangedByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectMyRayCastNormalizeFrameChanged(mode: Boolean)', @SetGameObjectMyRayCastNormalizeFrameChanged);
  Script.Sub_0051A78C(' function GetGameObjectRayCastNormalizeFrameChangedByHandle(gohandle: Integer): Boolean', @GetGameObjectRayCastNormalizeFrameChangedByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyRayCastNormalizeFrameChanged: Boolean', @GetGameObjectMyRayCastNormalizeFrameChanged);
  Script.Sub_0051A78C('procedure GameObjectDoRayCastNormalize(gohandle: Integer; const useanimation: Boolean)', @GameObjectDoRayCastNormalize);
  Script.Sub_0051A78C('procedure GameObjectMyDoRayCastNormalize(const useanimation: Boolean)', @GameObjectMyDoRayCastNormalize);
  Script.Sub_0051A78C('procedure SetGameObjectPCBFullProgressByHandle(gohandle: Integer; const fullprogress: Boolean)', @SetGameObjectPCBFullProgressByHandle);
  Script.Sub_0051A78C(' function GetGameObjectPCBFullProgressByHandle(gohandle: Integer): Boolean', @GetGameObjectPCBFullProgressByHandle);
  Script.Sub_0051A78C(' function GameObjectPCBAddPOByHandle(gohandle: Integer; const go: Integer): Integer', @GameObjectPCBAddPOByHandle);
  Script.Sub_0051A78C('procedure GameObjectPCBDeletePOByHandle(gohandle: Integer; const index: Integer)', @GameObjectPCBDeletePOByHandle);
  Script.Sub_0051A78C(' function GameObjectPCBRemovePOByHandle(gohandle: Integer; const go: Integer): Integer', @GameObjectPCBRemovePOByHandle);
  Script.Sub_0051A78C('procedure GameObjectPCBClearPOByHandle(gohandle: Integer)', @GameObjectPCBClearPOByHandle);
  Script.Sub_0051A78C(' function GameObjectPCBCountPOByHandle(gohandle: Integer): Integer', @GameObjectPCBCountPOByHandle);
  Script.Sub_0051A78C(' function GameObjectPCBIndexOfPOByHandle(gohandle: Integer; const go: Integer): Integer', @GameObjectPCBIndexOfPOByHandle);
  Script.Sub_0051A78C(' function GameObjectPCBGetPOByHandle(gohandle: Integer; const index: integer): Integer', @GameObjectPCBGetPOByHandle);
  Script.Sub_0051A78C('procedure GameObjectPFXProgressModeByHandle(gohandle: Integer; const managername: String; const key: String; const progressmode: String)', @GameObjectPFXProgressModeByHandle);
  Script.Sub_0051A78C('procedure GameObjectPFXMinExpInitSpeedByHandle(gohandle: Integer; const managername: String; const key: String; const minexpinitspeed: Float)', @GameObjectPFXMinExpInitSpeedByHandle);
  Script.Sub_0051A78C('procedure GameObjectPFXMaxExpInitSpeedByHandle(gohandle: Integer; const managername: String; const key: String; const maxexpinitspeed: Float)', @GameObjectPFXMaxExpInitSpeedByHandle);
  Script.Sub_0051A78C('procedure GameObjectPFXExpNumbParticlesByHandle(gohandle: Integer; const managername: String; const key: String; const expnumbparticles: Integer)', @GameObjectPFXExpNumbParticlesByHandle);
  Script.Sub_0051A78C('procedure GameObjectPFXSleepTimeByHandle(gohandle: Integer; const managername: String; const key: String; const sleeptime: Float)', @GameObjectPFXSleepTimeByHandle);
  Script.Sub_0051A78C('procedure MyGameObjectPFXProgressMode(const managername: String; const key: String; const progressmode: String)', @MyGameObjectPFXProgressMode);
  Script.Sub_0051A78C('procedure MyGameObjectPFXMinExpInitSpeed(const managername: String; const key: String; const minexpinitspeed: Float)', @MyGameObjectPFXMinExpInitSpeed);
  Script.Sub_0051A78C('procedure MyGameObjectPFXMaxExpInitSpeed(const managername: String; const key: String; const maxexpinitspeed: Float)', @MyGameObjectPFXMaxExpInitSpeed);
  Script.Sub_0051A78C('procedure MyGameObjectPFXExpNumbParticles(const managername: String; const key: String; const expnumbparticles: Integer)', @MyGameObjectPFXExpNumbParticles);
  Script.Sub_0051A78C('procedure MyGameObjectPFXSleepTime(const managername: String; const key: String; const sleeptime: Float)', @MyGameObjectPFXSleepTime);
  Script.Sub_0051A78C(' function GameObjectGetTrackPointMoveDistanceToEndByHandle(gohandle: Integer): Float', @GameObjectGetTrackPointMoveDistanceToEndByHandle);
  Script.Sub_0051A78C(' function GameObjectGetTrackPointMoveDistanceToAlignByHandle(gohandle: Integer): Float', @GameObjectGetTrackPointMoveDistanceToAlignByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectAlignmentToFlagmanByHandle(gohandle: Integer; aenabled: Boolean)', @SetGameObjectAlignmentToFlagmanByHandle);
  Script.Sub_0051A78C(' function GetGameObjectAlignmentToFlagmanByHandle(gohandle: Integer): Boolean', @GetGameObjectAlignmentToFlagmanByHandle);
  Script.Sub_0051A78C('procedure GameObjectChildToParent(const gohandle: Integer)', @GameObjectChildToParent);
  Script.Sub_0051A78C('procedure GameObjectMyChildToParent', @GameObjectMyChildToParent);
  Script.Sub_0051A78C(' function IsGameObjectWithTLF(const gohandle: Integer): Boolean', @IsGameObjectWithTLF);
  Script.Sub_0051A78C('procedure GameObjectTLFToMatrix(const gohandle: Integer)', @GameObjectTLFToMatrix);
  Script.Sub_0051A78C('procedure GameObjectTLFAnimationStop(const gohandle: Integer)', @GameObjectTLFAnimationStop);
  Script.Sub_0051A78C('procedure AssignTrackPointFromParent(const gohandle: Integer)', @AssignTrackPointFromParent);
  Script.Sub_0051A78C('procedure SetGameObjectUniform1f(const gohandle, i: Integer; f: Float; children: Boolean)', @SetGameObjectUniform1f);
  Script.Sub_0051A78C('procedure SetGameObjectMyUniform1f(const i: Integer; f: Float; children: Boolean)', @SetGameObjectMyUniform1f);
  Script.Sub_0051A78C('procedure SetGameObjectUniform4f(const gohandle, i: Integer; x, y, z, w: Float; children: Boolean)', @SetGameObjectUniform4f);
  Script.Sub_0051A78C('procedure SetGameObjectMyUniform4f(const i: Integer; x, y, z, w: Float; children: Boolean)', @SetGameObjectMyUniform4f);
  Script.Sub_0051A78C('procedure SetGameObjectUniform1fByHandle(hnd, ind: Integer; f: Float; children: Boolean)', @SetGameObjectUniform1fByHandle);
  Script.Sub_0051A78C(' function GetGameObjectUniform1fByHandle(hnd, ind: Integer): Float', @GetGameObjectUniform1fByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectUniform3fByHandle(hnd, ind: Integer; x, y, z: Float; children: Boolean)', @SetGameObjectUniform3fByHandle);
  Script.Sub_0051A78C('procedure GetGameObjectUniform3fByHandle(hnd, ind: Integer; var x, y, z: Float)', @GetGameObjectUniform3fByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectUniform4fByHandle(hnd, ind: Integer; x, y, z, w: Float; children: Boolean)', @SetGameObjectUniform4fByHandle);
  Script.Sub_0051A78C('procedure GetGameObjectUniform4fByHandle(hnd, ind: Integer; var x, y, z, w: Float)', @GetGameObjectUniform4fByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCIAvoidPointMaxAngleByHandle(const gohandle: Integer): Float', @GetGameObjectCIAvoidPointMaxAngleByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCIAvoidPointMaxAngleByHandle(const gohandle: Integer; maxangle: Float)', @SetGameObjectCIAvoidPointMaxAngleByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCIMassByHandle(const gohandle: Integer): Float', @GetGameObjectCIMassByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCIMassByHandle(const gohandle: Integer; mass: Float)', @SetGameObjectCIMassByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCIIntersectRadiusByHandle(const gohandle: Integer): Float', @GetGameObjectCIIntersectRadiusByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCIIntersectRadiusByHandle(const gohandle: Integer; radius: Float)', @SetGameObjectCIIntersectRadiusByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCIMovableByHandle(const gohandle: Integer): Boolean', @GetGameObjectCIMovableByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCIMovableByHandle(const gohandle: Integer; movable: Boolean)', @SetGameObjectCIMovableByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCIBuildExtPointsByHandle(const gohandle: Integer): Boolean', @GetGameObjectCIBuildExtPointsByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCIBuildExtPointsByHandle(const gohandle: Integer; build: Boolean)', @SetGameObjectCIBuildExtPointsByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCIMaxCollideCounterByHandle(const gohandle: Integer): Integer', @GetGameObjectCIMaxCollideCounterByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCIMaxCollideCounterByHandle(const gohandle, maxcollidecounter: Integer)', @SetGameObjectCIMaxCollideCounterByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCIMaxProcessObjectByHandle(const hnd: Integer): Integer', @GetGameObjectCIMaxProcessObjectByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCIMaxProcessObjectByHandle(const hnd, val: Integer)', @SetGameObjectCIMaxProcessObjectByHandle);
  Script.Sub_0051A78C(' function GetGameObjectCollisionInertiaByHandle(const gohandle: Integer): Boolean', @GetGameObjectCollisionInertiaByHandle);
  Script.Sub_0051A78C('procedure SetGameObjectCollisionInertiaByHandle(const gohandle: Integer; collisioninertia: Boolean)', @SetGameObjectCollisionInertiaByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyMoveRelativeQuarter: Integer', @GetGameObjectMyMoveRelativeQuarter);
  Script.Sub_0051A78C(' function GetGameObjectMoveRelativeQuarterByHandle(const gohandle: Integer): Integer', @GetGameObjectMoveRelativeQuarterByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyIsVolumeClipped: Boolean', @GetGameObjectMyIsVolumeClipped);
  Script.Sub_0051A78C(' function GetGameObjectIsVolumeClippedByHandle(const gohandle: Integer): Boolean', @GetGameObjectIsVolumeClippedByHandle);
  Script.Sub_0051A78C('procedure GameObjectParentToChildAbsolute(const gochild, goparent: Integer)', @GameObjectParentToChildAbsolute);
  Script.Sub_0051A78C('procedure GameObjectParentToChild(const gohandle, togohandle: Integer)', @GameObjectParentToChild);
  Script.Sub_0051A78C('procedure GameObjectMyParentToChild(const togohandle: Integer)', @GameObjectMyParentToChild);
  Script.Sub_0051A78C(' function GetGameObjectValueIndExistedByHandle(const gohandle: Integer; index: Integer): Boolean', @GetGameObjectValueIndExistedByHandle);
  Script.Sub_0051A78C(' function GetGameObjectMyValueIndExisted(const index: Integer): Boolean', @GetGameObjectMyValueIndExisted);
  RegisterObjectCore(Script);
end;

procedure Sub_0062BA2C(Script: TDSUnit);
begin
  RegisterObjectCore(Script);
end;

procedure Sub_00633498(Script: TDSUnit);
begin
  RegisterGameObjects(Script);
end;


end.
