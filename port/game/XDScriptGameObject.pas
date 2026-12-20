unit XDScriptGameObject;
{$I oc3.inc}
{$GOTO ON}

{ Script API handlers of the native unit XDScriptGameObject: stdcall callbacks registered with the DMScript compiler.
  Translated from this repository's decomp/ recovery; native callees are called by their real names or as
  Sub_<VA> where the native map has no name. }

interface

uses SysUtils, Classes, OSWVectorTypes, dsUnit;

procedure RegisterObjectCore(Script: TDSUnit);
procedure RegisterGameObjects(Script: TDSUnit);
procedure Sub_0062BA2C(Script: TDSUnit); inline;
procedure Sub_00633498(Script: TDSUnit); inline;

implementation

uses OSWAnimatedSprite, OSWAtmosphere, OSWCadencer, OSWCollection, OSWFireFX, OSWFountainFX, OSWGeometry, OSWMisc, OSWParticleFX, OSWScene, OSWSerializer, OSWSpriteFX, OSWTexture, OSWThorFX, OSWTrail, ValueReader, XAnimation, XBehaviours, XCastleCollection, XCollisionMask, XDMScript, XDecal, XGameObject, XGroup, XLODProxyActor, XLightShader, XParticleFX, XPlayer, XProject, XProperty, XRecordManager, XSpacePartition, XStateMachine, XTracerFX, XTrackPoint, XTrackPointPreset, XWallConstructor, XWorld;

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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Sub_007C7898 else Result := '';
end;

{ $00645BDC }
function GetGameObjectMyFrameAnimationName():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Sub_007C7898 else Result := '';
end;

{ $00645C10 }
function GameObjectGetMyActorName():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Sub_007C7458 else Result := '';
end;

{ $00645C44 }
function GameObjectGetActorNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Sub_007C7458 else Result := '';
end;

{ $00645C78 }
procedure SetGameObjectMyActorName(const actorname:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_007C7470(actorname);
end;

{ $00645CA0 }
procedure SetGameObjectActorNameByHandle(gohandle:Integer;const actorname:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007C7470(actorname);
end;

{ $00645CC0 }
function GetGameObjectMyCurrentFrame():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_007C772C(Sub_00705944.Sub_00705D38) else Result := 0;
end;

{ $00645CE4 }
function GetGameObjectCurrentFrameByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Result := Sub_00846E1C(Sub_007C7784(Sub_00705944.Sub_00705D38));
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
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
 Sub_00705944.Sub_00705D38.Sub_007C7794(Sub_00846E3C(animationmode));
 Missing:
 ;
end;

{ $00645E64 }
procedure SetGameObjectAnimationModeByHandle(gohandle:Integer;const animationmode:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007C7794(Sub_00846E3C(animationmode));
end;

{ $00645E94 }
function GetGameObjectAnimationModeIntByHandle(Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then Result := Sub_007C7784(Obj) and $7F else Result := 0;
end;

{ $00645EC0 }
procedure SetGameObjectAnimationModeIntByHandle(hnd:Integer;mode:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(hnd);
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
 Target0 := Sub_00568C70(Sub_00705944.Sub_00705D38.Actor);
 if not (Target0<>nil) then goto Missing;
 Result := Sub_00705944.Sub_00705D38.Sub_007C7CA4;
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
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

 if Sub_00705944.Sub_00705D48 then begin Target0 := Sub_00568C70(Sub_00705944.Sub_00705D38.Actor);if Target0<>nil then begin Sub_00705944.Sub_00705D38.Sub_007C7CBC(materialname); end; end;
end;

{ $00645FB4 }
procedure SetGameObjectMaterialNameByHandle(gohandle:Integer;const materialname:AnsiString);stdcall;
var
  Obj: TXGameObject;
  Target1: TOSWMaterialLibrary;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin Target1 := Sub_00568C70(Obj.Actor);if Target1<>nil then begin Obj.Sub_007C7CBC(materialname); end; end;
end;

{ $00645FEC }
function GetGameObjectMyAnimationCycleName():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.AnimationController.Sub_0086EE40 else Result := '';
end;

{ $00646028 }
function GetGameObjectAnimationCycleNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.AnimationController.Sub_0086EE40 else Result := '';
end;

{ $00646060 }
function GetGameObjectMyAnimationControlerEnabled():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.AnimationController.Sub_0086EE24 else Result := False;
end;

{ $00646088 }
function GetGameObjectAnimationControlerEnabledByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.AnimationController.Sub_0086EE24 else Result := False;
end;

{ $006460B0 }
procedure SetGameObjectMyAnimationControlerEnabled(enabled:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.AnimationController.Sub_0086EE2C(enabled);
end;

{ $006460E0 }
procedure SetGameObjectAnimationControlerEnabledByHandle(gohandle:Integer;enabled:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.AnimationController.Sub_0086EE2C(enabled);
end;

{ $00646108 }
function GetGameObjectMyPlayerName():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Sub_007C7E58 else Result := '';
end;

{ $0064613C }
function GetGameObjectMyCustomName():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Sub_007C7D48 else Result := '';
end;

{ $00646170 }
function GetGameObjectMyHandle():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38 else Result := 0;
end;

{ $0064618C }
function GetGameObjectMyStateMachineActive():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_007C3328(Sub_00705944.Sub_00705D38) else Result := False;
end;

{ $006461B0 }
function GetGameObjectStateMachineActiveByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Sub_007C3328(Obj) else Result := False;
end;

{ $006461D4 }
procedure SetGameObjectMyStateMachineActive(active:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_007C3338(active);
end;

{ $006461FC }
procedure SetGameObjectStateMachineActiveByHandle(gohandle:Integer;active:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Result := Sub_0084707C(Sub_00705944.Sub_00705D38.Field0495.Sub_007D1CF8);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if Owner0=nil then goto Missing;
 Result := Sub_0084707C(Owner0.Field0495.Sub_007D1CF8);
 goto Branch1;
 Missing:
 Result := Sub_0084707C(0);
 Branch1:
 ;
end;

{ $006462A0 }
function GetGameObjectMyTrackPointMovementModeInt:Integer;
stdcall;
begin if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.Sub_007D1CF8 and $7F else Result := 0;
end;

{ $006462CC }
function GetGameObjectTrackPointMovementModeIntByHandle(Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then Result := Obj.Field0495.Sub_007D1CF8 and $7F else Result := 0;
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
 Sub_00705944.Sub_00705D38.Field0495.Sub_007D1AA0(Sub_0084709C(movementmode));
 Missing:
 ;
end;

{ $00646330 }
procedure SetGameObjectTrackPointMovementModeByHandle(gohandle:Integer;const movementmode:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.Sub_007D1AA0(Sub_0084709C(movementmode));
end;

{ $00646364 }
function GetGameObjectMyTrackPointCurrentPointIndex():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.F44 else Result := 0;
end;

{ $0064638C }
function GetGameObjectTrackPointCurrentPointIndexByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F44 else Result := 0;
end;

{ $006463B4 }
procedure SetGameObjectMyTrackPointCurrentPointIndex(currentpointindex:Integer);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0495.Sub_007D1D34(currentpointindex);
end;

{ $006463E4 }
procedure SetGameObjectTrackPointCurrentPointIndexByHandle(gohandle:Integer;currentpointindex:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.Sub_007D1D34(currentpointindex);
end;

{ $0064640C }
function GetGameObjectMyTrackPointAnimationNameMove():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.F4C else Result := '';
end;

{ $0064644C }
function GetGameObjectTrackPointAnimationNameMoveByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F4C else Result := '';
end;

{ $00646488 }
procedure SetGameObjectMyTrackPointAnimationNames(const animationnamemove:AnsiString;const animationnamestand:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then begin Sub_00705944.Sub_00705D38.Field0495.F4C:=animationnamemove;Sub_00705944.Sub_00705D38.Field0495.F50:=animationnamestand; end;
end;

{ $006464D4 }
procedure SetGameObjectTrackPointAnimationNamesByHandle(gohandle:Integer;const animationnamemove:AnsiString;const animationnamestand:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin Obj.Field0495.F4C:=animationnamemove;Obj.Field0495.F50:=animationnamestand; end;
end;

{ $00646514 }
function GetGameObjectMyTrackPointAnimationNameStand():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.F50 else Result := '';
end;

{ $00646554 }
function GetGameObjectTrackPointAnimationNameStandByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F50 else Result := '';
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
 Result := ((Sub_00705944.Sub_00705D38.Field0495.F49 and 1)<>0);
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
 Value0 := Sub_00705944.Sub_00706090(gohandle);
 if (Value0=nil) then goto Missing;
 Selected1 := ((Value0.Field0495.F49 and 1)<>0);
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
begin if Sub_00705944.Sub_00705D48 then begin Obj := Sub_00705944.Sub_00705D38;
if Value then Obj.Field0495.F49:=Obj.Field0495.F49+[tf0]else Obj.Field0495.F49:=Obj.Field0495.F49-[tf0];
end;
end;

{ $00646640 }
procedure SetGameObjectTrackPointUseAnimationCyclesByHandle(Handle:Integer;
Value:Boolean);
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin if Value then Obj.Field0495.F49:=Obj.Field0495.F49+[tf0]else Obj.Field0495.F49:=Obj.Field0495.F49-[tf0];
end;
end;

{ $00646690 }
function GetGameObjectMyTrackPointStartPointIndex():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_007D1E28(Sub_00705944.Sub_00705D38.Field0495) else Result := 0;
end;

{ $006466B8 }
function GetGameObjectTrackPointStartPointIndexByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Sub_007D1E28(Obj.Field0495) else Result := 0;
end;

{ $006466E0 }
function GetGameObjectMyTrackPointEndPointIndex():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.Sub_007D1E2C else Result := 0;
end;

{ $00646708 }
function GetGameObjectTrackPointEndPointIndexByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.Sub_007D1E2C else Result := 0;
end;

{ $00646730 }
procedure SetGameObjectTrackPointRaycastArrow(Handle:Integer;
Value:Boolean);
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin if Value then Obj.Field0495.F49:=Obj.Field0495.F49-[tf2]else Obj.Field0495.F49:=Obj.Field0495.F49+[tf2];
end;
end;

{ $00646780 }
function GetGameObjectTrackPointRaycastArrow(Handle:Integer):Boolean;
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then Result := not(tf2 in Obj.Field0495.F49)else Result := True;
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
 if (Sub_00705944.Sub_00705D38.Group=0) then goto Missing;
 Sub_00705944.Sub_00705D38.Group.Sub_007BFE68(Sub_00705944.Sub_00705D38);
 Missing:
 Sub_00705944.Sub_00705D38.Field0495.Sub_007D5AC0;
 Branch1:
 ;
end;

{ $00646804 }
procedure GameObjectTrackPointClearByHandle(gohandle:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.Sub_007D5AC0;
end;

{ $00646828 }
procedure GameObjectMyTrackPointAdd(X,Y,Z:Single);
stdcall;
begin if Sub_00705944.Sub_00705D48 then begin Sub_007D5A40(Sub_00705944.Sub_00705D38.Field0495, Sub_004A2144(X, Y, Z));
Sub_00705944.Sub_00705D38.Field0495.Sub_007D223C;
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if Owner0=nil then goto Missing;
 Vector1 := Sub_004A2144(x, y, z);
 Sub_007D5A40(Owner0.Field0495, Vector1);
 Owner0.Field0495.Sub_007D223C;
 Missing:
 ;
end;

{ $006468D0 }
procedure GameObjectMyTrackPointInsert(Index:Integer;
X,Y,Z:Single);
stdcall;
begin if Sub_00705944.Sub_00705D48 then begin Sub_00705944.Sub_00705D38.Field0495.Sub_007D5A50(Index, Sub_004A2144(X, Y, Z));
Sub_00705944.Sub_00705D38.Field0495.Sub_007D223C;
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if Owner0=nil then goto Missing;
 Vector1 := Sub_004A2144(x, y, z);
 Owner0.Field0495.Sub_007D5A50(ind, Vector1);
 Owner0.Field0495.Sub_007D223C;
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin Obj.Field0495.Sub_007D5A8C(ind);Obj.Field0495.Sub_007D223C; end;
end;

{ $00646A2C }
function GetGameObjectMyPositionX():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Position.DirectX else Result := 0.0;
end;

{ $00646A5C }
function GetGameObjectMyPositionY():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Position.DirectY else Result := 0.0;
end;

{ $00646A8C }
function GetGameObjectMyPositionZ():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Position.DirectZ else Result := 0.0;
end;

{ $00646ABC }
function GetGameObjectPositionYByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Position.DirectY else Result := 0.0;
end;

{ $00646AEC }
function GetGameObjectPositionZByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Position.DirectZ else Result := 0.0;
end;

{ $00646B1C }
function GetGameObjectBoundingSphereByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Sub_004CA7DC(Obj) else Result := 0.0;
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin V := Sub_004A2188(X, Y, Z);
V := Sub_004A4910(V, Sub_004CC268(Obj));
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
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
 Sub_00705944.Sub_00705D38.Position.DirectX:=x;
 Sub_00705944.Sub_00705D38.Position.DirectY:=y;
 Sub_00705944.Sub_00705D38.Position.DirectZ:=z;
 Sub_00705944.Sub_00705D38.Sub_007C8030;
 Sub_00705944.Sub_00705D38.Sub_004C9F24;
 Sub_00705944.Sub_00705D38.Sub_007C7FE8(Sub_00705944.Sub_00705D38.Position);
 Missing:
 ;
end;

{ $00646EDC }
procedure SetGameObjectPositionByHandle(Handle:Integer;
X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin Obj.Position.DirectX[0]:=X;
Obj.Position.DirectX[1]:=Y;
Obj.Position.DirectX[2]:=Z;
Obj.Sub_007C8030;
Obj.Sub_004C9F24;
Obj.Sub_007C7FE8(Obj.Position);
end;
end;

{ $00646F2C }
procedure GameObjectMyVirtualMove(distance:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_007CCA4C(distance);
end;

{ $00646F54 }
procedure GameObjectVirtualMoveByHandle(gohandle:Integer;distance:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007CCA4C(distance);
end;

{ $00646F74 }
procedure GameObjectVirtualTurnByHandle(gohandle:Integer;angle:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Sub_007CCA74(Obj, angle);
end;

{ $00646F94 }
procedure GameObjectMyVirtualTurn(angle:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_007CCA74(Sub_00705944.Sub_00705D38, angle);
end;

{ $00646FBC }
procedure GameObjectMyLift(distance:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_004CACAC(distance);
end;

{ $00646FE4 }
procedure GameObjectLiftByHandle(gohandle:Integer;distance:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_004CACAC(distance);
end;

{ $00647004 }
procedure GameObjectMyMove(distance:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_004CACD4(distance);
end;

{ $0064702C }
procedure GameObjectMoveByHandle(gohandle:Integer;distance:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_004CACD4(distance);
end;

{ $0064704C }
procedure GameObjectMyTranslate(tx:Single;ty:Single;tz:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_004CC4B8(tx, ty, tz);
end;

{ $0064707C }
procedure GameObjectTranslateByHandle(gohandle:Integer;tx:Single;ty:Single;tz:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_004CC4B8(tx, ty, tz);
end;

{ $006470A4 }
procedure GameObjectMyMoveAround(Pitch,Turn,X,Y,Z:Single);
stdcall;
begin if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_007CCA84(Pitch, Turn, Sub_004A21E8(X, Y, Z, 0));
end;

{ $006470EC }
procedure GameObjectMoveAroundByHandle(Handle:Integer;
Pitch,Turn,X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then Obj.Sub_007CCA84(Pitch, Turn, Sub_004A21E8(X, Y, Z, 0));
end;

{ $00647130 }
procedure GameObjectMyPitch(angle:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_004CB0C8(angle);
end;

{ $00647158 }
procedure GameObjectPitchByHandle(gohandle:Integer;angle:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_004CB0C8(angle);
end;

{ $00647178 }
procedure GameObjectMyRoll(angle:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_004CB27C(angle);
end;

{ $006471A0 }
procedure GameObjectRollByHandle(gohandle:Integer;angle:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_004CB27C(angle);
end;

{ $006471C0 }
procedure GameObjectMyTurn(angle:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_004CB434(angle);
end;

{ $006471E8 }
procedure GameObjectTurnByHandle(gohandle:Integer;angle:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_004CB434(angle);
end;

{ $00647208 }
procedure GameObjectMyResetRotations();stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_004CAD30;
end;

{ $00647228 }
procedure GameObjectResetRotationsByHandle(gohandle:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_004CAD30;
end;

{ $00647248 }
procedure GameObjectMyResetAndPitchTurnRoll(degx:Single;degy:Single;degz:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_004CADB4(degx, degy, degz);
end;

{ $00647278 }
procedure GameObjectResetAndPitchTurnRollByHandle(gohandle:Integer;degx:Single;degy:Single;degz:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_004CADB4(degx, degy, degz);
end;

{ $006472A0 }
procedure GameObjectMyRotateAbsolute(rx:Single;ry:Single;rz:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_004CAF54(rx, ry, rz);
end;

{ $006472D0 }
procedure GameObjectRotateAbsoluteByHandle(gohandle:Integer;rx:Single;ry:Single;rz:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_004CAF54(rx, ry, rz);
end;

{ $006472F8 }
procedure GameObjectMySlide(distance:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_004CACFC(distance);
end;

{ $00647320 }
procedure GameObjectSlideByHandle(gohandle:Integer;distance:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_004CACFC(distance);
end;

{ $00647340 }
procedure GameObjectMyPointTo(X,Y,Z,UX,UY,UZ:Single);
stdcall;
begin if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_004CB614(Sub_004A21E8(X, Y, Z, 0), Sub_004A21E8(UX, UY, UZ, 0));
end;

{ $0064739C }
procedure GameObjectPointToByHandle(Handle:Integer;
X,Y,Z,UX,UY,UZ:Single);
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then Obj.Sub_004CB614(Sub_004A21E8(X, Y, Z, 0), Sub_004A21E8(UX, UY, UZ, 0));
end;

{ $006473F4 }
function GetGameObjectMyPitchAngle():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.GetPitchAngle else Result := 0.0;
end;

{ $00647424 }
function GetGameObjectPitchAngleByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.GetPitchAngle else Result := 0.0;
end;

{ $00647454 }
procedure SetGameObjectMyPitchAngle(pitchangle:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.SetPitchAngle(pitchangle);
end;

{ $0064747C }
procedure SetGameObjectPitchAngleByHandle(gohandle:Integer;pitchangle:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.SetPitchAngle(pitchangle);
end;

{ $0064749C }
function GetGameObjectMyRollAngle():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.GetRollAngle else Result := 0.0;
end;

{ $006474CC }
function GetGameObjectRollAngleByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.GetRollAngle else Result := 0.0;
end;

{ $006474FC }
procedure SetGameObjectMyRollAngle(rollangle:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.SetRollAngle(rollangle);
end;

{ $00647524 }
procedure SetGameObjectRollAngleByHandle(gohandle:Integer;rollangle:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.SetRollAngle(rollangle);
end;

{ $00647544 }
function GetGameObjectMyTurnAngle():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.GetTurnAngle else Result := 0.0;
end;

{ $00647574 }
function GetGameObjectTurnAngleByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.GetTurnAngle else Result := 0.0;
end;

{ $006475A4 }
procedure SetGameObjectMyTurnAngle(turnangle:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.SetTurnAngle(turnangle);
end;

{ $006475CC }
procedure SetGameObjectTurnAngleByHandle(gohandle:Integer;turnangle:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.SetTurnAngle(turnangle);
end;

{ $006475EC }
function GetGameObjectMyScaleX():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Scale.DirectX else Result := 1.0;
end;

{ $0064761C }
function GetGameObjectScaleXByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Scale.DirectX else Result := 1.0;
end;

{ $0064764C }
function GetGameObjectMyScaleY():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Scale.DirectY else Result := 1.0;
end;

{ $0064767C }
function GetGameObjectScaleYByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Scale.DirectY else Result := 1.0;
end;

{ $006476AC }
function GetGameObjectMyScaleZ():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Scale.DirectZ else Result := 1.0;
end;

{ $006476DC }
function GetGameObjectScaleZByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Scale.DirectZ else Result := 1.0;
end;

{ $0064770C }
procedure SetGameObjectMyScale(x:Single;y:Single;z:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00890C10(Sub_00705944.Sub_00705D38.Scale, x, y, z);
end;

{ $0064773C }
procedure SetGameObjectScaleByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Sub_00890C10(Obj.Scale, x, y, z);
end;

{ $00647768 }
function GetGameObjectMyTrackPointMoveStepInterval():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.F2C else Result := 0;
end;

{ $00647790 }
function GetGameObjectTrackPointMoveStepIntervalByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F2C else Result := 0;
end;

{ $006477B8 }
procedure SetGameObjectTrackPointMoveStepIntervalByHandle(gohandle:Integer;movestepinterval:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F2C:=movestepinterval;
end;

{ $006477DC }
function GetGameObjectPositionXByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Position.DirectX else Result := 0.0;
end;

{ $0064780C }
procedure SetGameObjectMyTrackPointMoveStepInterval(movestepinterval:Integer);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0495.F2C:=movestepinterval;
end;

{ $00647838 }
function GetGameObjectMyTrackPointMoveStep():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.F30 else Result := 0.0;
end;

{ $0064786C }
function GetGameObjectTrackPointMoveStepByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F30 else Result := 0.0;
end;

{ $0064789C }
procedure SetGameObjectMyTrackPointMoveStep(movestep:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0495.Sub_007D5CF4(movestep);
end;

{ $006478CC }
procedure SetGameObjectTrackPointMoveStepByHandle(gohandle:Integer;movestep:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.Sub_007D5CF4(movestep);
end;

{ $006478F4 }
function GetGameObjectMyTrackPointTurnStepInterval():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.F34 else Result := 0;
end;

{ $0064791C }
function GetGameObjectTrackPointTurnStepIntervalByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F34 else Result := 0;
end;

{ $00647944 }
procedure SetGameObjectMyTrackPointTurnStepInterval(turnstepinterval:Integer);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0495.F34:=turnstepinterval;
end;

{ $00647970 }
procedure SetGameObjectTrackPointTurnStepIntervalByHandle(gohandle:Integer;turnstepinterval:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F34:=turnstepinterval;
end;

{ $00647994 }
function GetGameObjectMyTrackPointTurnStep():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.F38 else Result := 0.0;
end;

{ $006479C8 }
function GetGameObjectTrackPointTurnStepByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F38 else Result := 0.0;
end;

{ $006479F8 }
procedure SetGameObjectMyTrackPointTurnStep(turnstep:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0495.F38:=turnstep;
end;

{ $00647A24 }
procedure SetGameObjectTrackPointTurnStepByHandle(gohandle:Integer;turnstep:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F38:=turnstep;
end;

{ $00647A48 }
procedure SetGameObjectTrackPointFollowAutoMovement(gohandle:Integer;bauto:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F134:=bauto;
end;

{ $00647A70 }
procedure SetGameObjectTrackPointFollowMinMoveStep(gohandle:Integer;min:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F138:=min;
end;

{ $00647A98 }
procedure SetGameObjectTrackPointFollowMaxMoveStep(gohandle:Integer;max:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F13C:=max;
end;

{ $00647AC0 }
procedure SetGameObjectTrackPointFollowMinTurnStep(gohandle:Integer;min:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F140:=min;
end;

{ $00647AE8 }
procedure SetGameObjectTrackPointFollowMaxTurnStep(gohandle:Integer;max:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F144:=max;
end;

{ $00647B10 }
procedure SetGameObjectTrackPointFollowMoveMaxRange(gohandle:Integer;range:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F148:=range;
end;

{ $00647B38 }
procedure SetGameObjectTrackPointFollowAnimMove(gohandle:Integer;const s:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F14C:=s;
end;

{ $00647B68 }
procedure SetGameObjectTrackPointFollowAnimStand(gohandle:Integer;const s:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F150:=s;
end;

{ $00647B98 }
procedure GameObjectTrackPointAddFollowPointByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Vector1: TAffineVector;
begin
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if Owner0=nil then goto Missing;
 Vector1 := Sub_004A2144(x, y, z);
 Owner0.Field0495.Sub_007D5D38(Vector1);
 Missing:
 ;
end;

{ $00647BD8 }
procedure GameObjectTrackPointClearFollowPointsByHandle(gohandle:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.Sub_007D5DC8;
end;

{ $00647BFC }
procedure SetGameObjectTrackPointFollowTheFlagmanByHandle(gohandle:Integer;aindex:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F12C:=aindex;
end;

{ $00647C24 }
function GetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle(gohandle:Integer):Integer;stdcall;
label
  Missing,Branch1;
var
  Value0: TXGameObject;
begin
 Value0 := Sub_00705944.Sub_00706090(gohandle);
 if (Value0=nil) then goto Missing;
 Result := Value0.Field0495.F12C;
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F154:=aevent;
end;

{ $00647C80 }
function GetGameObjectMyVirtualUpX():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0433 else Result := 0.0;
end;

{ $00647CB0 }
function GetGameObjectMyVirtualUpY():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.FDC[1] else Result := 0.0;
end;

{ $00647CE0 }
function GetGameObjectMyVirtualUpZ():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.FDC[2] else Result := 0.0;
end;

{ $00647D10 }
function GetGameObjectVirtualUpXByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0433 else Result := 0.0;
end;

{ $00647D40 }
function GetGameObjectVirtualUpYByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.FDC[1] else Result := 0.0;
end;

{ $00647D70 }
function GetGameObjectVirtualUpZByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.FDC[2] else Result := 0.0;
end;

{ $00647DA0 }
procedure SetGameObjectMyVirtualUp(X,Y,Z:Single);
stdcall;
begin if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0433:=Sub_004A2144(X, Y, Z);
end;

{ $00647DF0 }
procedure SetGameObjectVirtualUpByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Vector1: TAffineVector;
begin
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if Owner0<>nil then begin
 Vector1 := Sub_004A2144(x, y, z);
 Owner0.Field0433:=Vector1[0];
 Owner0.FDC[1]:=Vector1[1];
 Owner0.FDC[2]:=Vector1[2];
 end;
 Missing:
 ;
end;

{ $00647E40 }
function GetGameObjectStateTargetPositionXByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.StateTargetPosition else Result := 0.0;
end;

{ $00647E70 }
function GetGameObjectStateTargetPositionYByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.FBC else Result := 0.0;
end;

{ $00647EA0 }
function GetGameObjectStateTargetPositionZByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.FC0 else Result := 0.0;
end;

{ $00647ED0 }
function GetGameObjectMyStateTargetPositionX():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.StateTargetPosition else Result := 0.0;
end;

{ $00647F00 }
function GetGameObjectMyStateTargetPositionY():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.FBC else Result := 0.0;
end;

{ $00647F30 }
function GetGameObjectMyStateTargetPositionZ():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.FC0 else Result := 0.0;
end;

{ $00647F60 }
procedure SetGameObjectMyStateTargetPosition(X,Y,Z:Single);
stdcall;
begin if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_007CA574(Sub_004A2144(X, Y, Z));
end;

{ $00647FA0 }
procedure SetGameObjectStateTargetPositionByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Vector1: TAffineVector;
begin
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if Owner0=nil then goto Missing;
 Vector1 := Sub_004A2144(x, y, z);
 Owner0.Sub_007CA574(Vector1);
 Missing:
 ;
end;

{ $00647FDC }
function GetGameObjectMyStateMachineInterval():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_007C3384(Sub_00705944.Sub_00705D38) else Result := 0;
end;

{ $00648000 }
function GetGameObjectStateMachineIntervalByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Sub_007C3384(Obj) else Result := 0;
end;

{ $00648024 }
procedure SetGameObjectMyStateMachineInterval(interval:Integer);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_007C33E0(interval);
end;

{ $0064804C }
procedure SetGameObjectStateMachineIntervalByHandle(gohandle:Integer;interval:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007C33E0(interval);
end;

{ $0064806C }
function GetGameObjectMyStateName():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Sub_007C342C else Result := '';
end;

{ $006480A0 }
function GetGameObjectStateNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Sub_007CA2FC(Sub_00705944.Sub_00705D38, Text1);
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
 Owner1 := Sub_00705944.Sub_00706090(gohandle);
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
if Sub_00705944.Sub_00705DBC<>nil then Player := TXPlayer(Sub_00705944.Sub_00705DBC).Sub_0078F90C(PlayerName)else Player := nil;
if Player<>nil then Obj := TXPlayer(Player).Sub_0078E3E8(InputIndex)else Obj := nil;
if Obj<>nil then Result := Obj.Sub_007C7DB8 else Result := '';
end;

{ $0064840C }
function GetGameObjectMyBaseName():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Sub_007C7DB8 else Result := '';
end;

{ $00648440 }
function GetGameObjectPlayerNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Sub_007C7E58 else Result := '';
end;

{ $00648474 }
function GetGameObjectBaseNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Sub_007C7DB8 else Result := '';
end;

{ $006484A8 }
function GetGameObjectCustomNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Sub_007C7D48 else Result := '';
end;

{ $006484DC }
procedure SetGameObjectCustomNameByHandle(gohandle:Integer;const sname:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007C7D84(sname);
end;

{ $006484FC }
function GetGameObjectMyIndex():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_004CB730(Sub_00705944.Sub_00705D38) else Result := 0;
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
if Sub_00705944.Sub_00705DBC<>nil then Player := TXPlayer(Sub_00705944.Sub_00705DBC).Sub_0078F90C(PlayerName)else Player := nil;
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
 Selected3 := TXPlayer(Sub_00705944.Sub_00705DBC).Sub_0078F90C(playername);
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

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_007C7E30(newplayername);
end;

{ $00648628 }
procedure SetGameObjectPlayerNameByHandle(gohandle:Integer;const newplayername:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007C7E30(newplayername);
end;

{ $00648648 }
procedure SetGameObjectMyVirtualDirection(X,Y,Z:Single);
stdcall;
begin if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_007CC138(Sub_004A2144(X, Y, Z));
end;

{ $00648688 }
procedure SetGameObjectVirtualDirectionByHandle(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Vector1: TAffineVector;
begin
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if Owner0=nil then goto Missing;
 Vector1 := Sub_004A2144(x, y, z);
 Owner0.Sub_007CC138(Vector1);
 Missing:
 ;
end;

{ $006486C4 }
function GetGameObjectMyEpsilonDistance():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.F3C else Result := 1.0;
end;

{ $006486F8 }
function GetGameObjectEpsilonDistanceByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F3C else Result := 1.0;
end;

{ $0064872C }
procedure SetGameObjectMyEpsilonDistance(epsilondistance:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0495.F3C:=epsilondistance;
end;

{ $00648758 }
procedure SetGameObjectEpsilonDistanceByHandle(gohandle:Integer;epsilondistance:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F3C:=epsilondistance;
end;

{ $0064877C }
function GetGameObjectMyEpsilonAngle():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.F40 else Result := 1.0;
end;

{ $006487B0 }
function GetGameObjectEpsilonAngleByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F40 else Result := 1.0;
end;

{ $006487E4 }
procedure SetGameObjectMyEpsilonAngle(epsilonangle:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0495.F40:=epsilonangle;
end;

{ $00648810 }
procedure SetGameObjectEpsilonAngleByHandle(gohandle:Integer;epsilonangle:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F40:=epsilonangle;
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

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.ObjectData.OffsetProperty.F10:=y;
end;

{ $00648B9C }
procedure SetGameObjectOffsetYByHandle(gohandle:Integer;y:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.ObjectData.OffsetProperty.F10:=y;
end;

{ $00648BC4 }
function GetGameObjectMyOffsetY():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Sub_007CA844 else Result := 0.0;
end;

{ $00648BF4 }
function GetGameObjectOffsetYByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Owner1 := Sub_00705944.Sub_00706090(gohandle);
 if Owner1=nil then goto Missing;
 Sub_00705944.Sub_00705D38.Field0495.F78:=Owner1;
 goto Branch1;
 Missing:
 Sub_00705944.Sub_00705D38.Field0495.F78:=0;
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 Value1 := Sub_00705944.Sub_00706090(targetgohandle);
 if Owner0=nil then goto Missing;
 Owner0.Field0495.F78:=Value1;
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
 Sub_00705944.Sub_00705D38.Field0495.Sub_007D2788(Sub_008470D4(rotatingmode));
 Missing:
 ;
end;

{ $00648CE0 }
procedure SetGameObjectTargetRotatingModeByHandle(gohandle:Integer;const rotatingmode:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.Sub_007D2788(Sub_008470D4(rotatingmode));
end;

{ $00648D14 }
function Sub_00648D14(V: TVec3; const S1, S2, S3: AnsiString; Spd: Single; Dur: Integer; MaxD: Single; Flag: Boolean): Boolean; stdcall;
var
  D: Single;
  W: TAffineVector;
  G: TXGameObject;
  K: Integer;
begin
  Result := Result; Result := Result; Result := Result;
  Result := False;
  if not Sub_00705944.Sub_00705D48 then Exit;
  G := Sub_00705944.Sub_00705D38;
  W := V;
  
  begin
    G.Field0495.F80 := W;
    D := Sub_004A67B8(G.Field0495.Sub_007D2570(3)) * G008F4BE4;
  end;
  Result := D >= MaxD;
  if not Result then Exit;
  if G.Field0495.Sub_007D2678(3) then
    G.Field0495.F4C := S1
  else
    G.Field0495.F4C := S2;
  G.Field0495.F50 := S3;
  if Flag then
     G.Field0495.F49 := G.Field0495.F49 + [fa]
  else
     G.Field0495.F49 := G.Field0495.F49 - [fa];
  if Dur <= 0 then Dur := 1000;
  if Spd <= 0 then Spd := 45;
  K := Sub_004A6A6C((Spd / 2 + D) / Spd);
  Dec(K);
  if K <= 0 then K := 1;
  
  begin
    G.Field0495.F38 := G.Field0495.F34 * D / (Dur * K);
    G.Field0495.F128 := K;
    G.Field0495.Sub_007D2788(3);
  end;
end;

{ $00648EA4 }
function Sub_00648EA4(P: TVec3; const S1, S2, S3: AnsiString; F: Single; N: Integer; Lim: Single; B: Boolean): Boolean; stdcall;
var
  D: Single;
  V: TAffineVector;
  M: TXGameObject;
  I: Integer;
begin
  Result := False;
  if Sub_00705944.Sub_00705D48 then begin
    M := Sub_00705944.Sub_00705D38;
    V := P;
     begin
      M.Field0495.F8C := V;
      D := Sub_004A67B8(M.Field0495.Sub_007D2570(2)) * G008F4BE4;
    end;
    Result := D >= Lim;
    if Result then begin
      if M.Field0495.Sub_007D2678(2) then
        M.Field0495.F4C := S1
      else
        M.Field0495.F4C := S2;
      M.Field0495.F50 := S3;
      if B then
         M.Field0495.F49 := M.Field0495.F49 + [e0]
      else
         M.Field0495.F49 := M.Field0495.F49 - [e0];
      if N <= 0 then
        N := 1000;
      if F <= 0 then
        F := 45;
      I := Sub_004A6A6C((F / 2 + D) / F) - 1;
      if I <= 0 then
        I := 1;
      M.Field0495.F38 := M.Field0495.F34 * D / (N * I);
      M.Field0495.F128 := I;
      M.Field0495.Sub_007D2788(2);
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
  O := Sub_00705944.Sub_00706090(Id);
  if O = nil then Exit;
  V[0] := X; V[1] := Y; V[2] := Z;
  C := O.Field0495;
  C.F80 := V;
  D := Sub_004A67B8(C.Sub_007D2570(3)) * G008F4BE4;
  Result := D >= MinD;
  if Result then begin
    if O.Field0495.Sub_007D2678(3) then
      O.Field0495.F4C := S1
    else
      O.Field0495.F4C := S2;
    O.Field0495.F50 := S3;
    if Flag then begin
      C2 := O.Field0495; C2.F49 := C2.F49 + [e0];
    end else begin
      C2 := O.Field0495; C2.F49 := C2.F49 - [e0];
    end;
    if N <= 0 then N := 1000;
    if Angle <= 0 then Angle := 45;
    K := Sub_004A6A6C((Angle / 2 + D) / Angle) - 1;
    if K <= 0 then K := 1;
    K := K; K := K;
    C3 := O.Field0495;
    C3.F38 := C3.F34 * D / (N * K);
    C3.F128 := K;
    C3.Sub_007D2788(3);
  end;
end;

{ $006491BC }
function Sub_006491BC(const Name: AnsiString; X, Y, Z: Single; const S1, S2, S3: AnsiString;
  Speed: Single; N: Integer; Lim: Single; B: Boolean): Boolean; stdcall;
var
  K: Integer;
  D: Single;
  V: TAffineVector;
  O: TXGameObject;
  W: TXTrackPoint;
begin
  Result := False;
  O := Sub_00705944.Sub_00706090(Name);
  if O <> nil then begin
    V[0] := X;
    V[1] := Y;
    V[2] := Z;
    W := O.Field0495;
    W.F8C := V;
    D := Sub_004A67B8(W.Sub_007D2570(2)) * G008F4BE4;
    Result := D >= Lim;
    if Result then begin
      if O.Field0495.Sub_007D2678(2) then O.Field0495.F4C := S1 else O.Field0495.F4C := S2;
      O.Field0495.F50 := S3;
      if B then O.Field0495.F49 := O.Field0495.F49 + [e0] else O.Field0495.F49 := O.Field0495.F49 - [e0];
      if N <= 0 then N := 1000;
      if not (Speed > 0) then Speed := 45;
      K := Sub_004A6A6C((Speed / 2 + D) / Speed) - 1;
      if K <= 0 then K := 1;
      O.Field0495.F38 := O.Field0495.F34 * D / (N * K);
      O.Field0495.F128 := K;
      O.Field0495.Sub_007D2788(2);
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
 Data2 := Sub_00705944.Sub_00705D38.Field0495;
 Data2.F80:=FrameVector0[0];
 Data2.F84:=FrameVector0[1];
 Data2.F88:=FrameVector0[2];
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
 Value0 := Sub_00705944.Sub_00706090(gohandle);
 if (Value0=nil) then goto Missing;
 FrameVector0[0]:=x;
 FrameVector0[1]:=y;
 FrameVector0[2]:=z;
 Data2 := Value0.Field0495;
 Data2.F80:=FrameVector0[0];
 Data2.F84:=FrameVector0[1];
 Data2.F88:=FrameVector0[2];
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
 Vector1 := Sub_00705944.Sub_00705D38.Field0495.Sub_007D2404;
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin V := Obj.Field0495.Sub_007D2404;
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
 Data2 := Sub_00705944.Sub_00705D38.Field0495;
 Data2.F8C:=FrameVector0[0];
 Data2.F90:=FrameVector0[1];
 Data2.F94:=FrameVector0[2];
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
 Value0 := Sub_00705944.Sub_00706090(gohandle);
 if (Value0=nil) then goto Missing;
 FrameVector0[0]:=x;
 FrameVector0[1]:=y;
 FrameVector0[2]:=z;
 Data2 := Value0.Field0495;
 Data2.F8C:=FrameVector0[0];
 Data2.F90:=FrameVector0[1];
 Data2.F94:=FrameVector0[2];
 Missing:
 ;
end;

{ $00649528 }
procedure GetGameObjectMyRotatingTargetCoords(var X,Y,Z:Single);
stdcall;
var
  V: TAffineVector;
begin if Sub_00705944.Sub_00705D48 then begin V := Sub_00705944.Sub_00705D38.Field0495.F8C;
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin V := Obj.Field0495.F8C;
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0556 else Result := '';
end;

{ $00649618 }
procedure SetGameObjectOnStateFrameChangedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007D0570(state);
end;

{ $00649638 }
function GetGameObjectMyOnStateFrameChanged():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0556 else Result := '';
end;

{ $00649674 }
procedure SetGameObjectMyOnStateFrameChanged(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_007D0570(state);
end;

{ $0064969C }
function GetGameObjectOnStateEndFrameReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0553 else Result := '';
end;

{ $006496D4 }
procedure SetGameObjectOnStateEndFrameReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007D05A4(state);
end;

{ $006496F4 }
function GetGameObjectMyOnStateEndFrameReached():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0553 else Result := '';
end;

{ $00649730 }
procedure SetGameObjectMyOnStateEndFrameReached(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_007D05A4(state);
end;

{ $00649758 }
function GetGameObjectOnStateStartFrameReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0558 else Result := '';
end;

{ $00649790 }
procedure SetGameObjectOnStateStartFrameReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007D05D8(state);
end;

{ $006497B0 }
function GetGameObjectMyOnStateStartFrameReached():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0558 else Result := '';
end;

{ $006497EC }
procedure SetGameObjectMyOnStateStartFrameReached(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_007D05D8(state);
end;

{ $00649814 }
function GetGameObjectOnStatePointChangedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F58 else Result := '';
end;

{ $00649850 }
procedure SetGameObjectOnStatePointChangedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F58:=state;
end;

{ $00649880 }
function GetGameObjectMyOnStatePointChanged():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.F58 else Result := '';
end;

{ $006498C0 }
procedure SetGameObjectMyOnStatePointChanged(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0495.F58:=state;
end;

{ $006498F0 }
function GetGameObjectOnStateEndPointReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F5C else Result := '';
end;

{ $0064992C }
procedure SetGameObjectOnStateEndPointReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.Sub_007D2070(state);
end;

{ $00649954 }
function GetGameObjectMyOnStateEndPointReached():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.F5C else Result := '';
end;

{ $00649994 }
procedure SetGameObjectMyOnStateEndPointReached(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0495.Sub_007D2070(state);
end;

{ $006499C4 }
function GetGameObjectOnStateStartPointReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F60 else Result := '';
end;

{ $00649A00 }
procedure SetGameObjectOnStateStartPointReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F60:=state;
end;

{ $00649A30 }
function GetGameObjectMyOnStateStartPointReached():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.F60 else Result := '';
end;

{ $00649A70 }
procedure SetGameObjectMyOnStateStartPointReached(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0495.F60:=state;
end;

{ $00649AA0 }
procedure SetGameObjectMyFly(fly:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_007CFE74.F9C:=fly;
end;

{ $00649AD0 }
procedure SetGameObjectFlyByHandle(gohandle:Integer;fly:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007CFE74.F9C:=fly;
end;

{ $00649AFC }
procedure SetGameObjectMyArrow(X,Y,Z,DirX,DirY,DirZ,Angle,Speed,Time:Single);
stdcall;
var
  Obj: TXGameObject;
  V: TAffineVector;
begin if Sub_00705944.Sub_00705D48 then begin Obj := Sub_00705944.Sub_00705D38;
V[0]:=X;
V[1]:=Y;
V[2]:=Z;
Obj.Field0495.FA0:=V;
Sub_00890D00(Obj.Position, V);
Obj.Sub_007C7FE8(Obj.Position);
V[0]:=DirX;
V[1]:=DirY;
V[2]:=DirZ;
begin Obj.Field0495.FB8:=V;
Obj.Field0495.FC4:=Angle;
Obj.Field0495.FC8:=Speed;
Obj.Field0495.FD4:=Time;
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
 Data1 := Sub_00705944.Sub_00706090(gohandle);
 Owner2 := Data1;
 if Owner2<>nil then begin
 FrameVector0[0]:=startpositionx;
 FrameVector0[1]:=startpositiony;
 FrameVector0[2]:=startpositionz;
 Data3 := Owner2.Field0495;
 Data3.FA0:=FrameVector0[0];
 Data3.FA4:=FrameVector0[1];
 Data3.FA8:=FrameVector0[2];
 Sub_00890D00(Owner2.Position, FrameVector0);
 Owner2.Sub_007C7FE8(Owner2.Position);
 FrameVector0[0]:=dirx;
 FrameVector0[1]:=diry;
 FrameVector0[2]:=dirz;
 Data5 := Owner2.Field0495;
 Data5.FB8:=FrameVector0[0];
 Data5.FBC:=FrameVector0[1];
 Data5.FC0:=FrameVector0[2];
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
begin if Sub_00705944.Sub_00705D48 then begin V := Sub_00705944.Sub_00705D38.Sub_007CC45C;
Result := V[0];
end;
end;

{ $00649CB8 }
function GetGameObjectMyTransformedVirtualDirectionY:Single;
stdcall;
var
  V: TAffineVector;
begin if Sub_00705944.Sub_00705D48 then begin V := Sub_00705944.Sub_00705D38.Sub_007CC45C;
Result := V[1];
end;
end;

{ $00649CEC }
function GetGameObjectMyTransformedVirtualDirectionZ:Single;
stdcall;
var
  V: TAffineVector;
begin if Sub_00705944.Sub_00705D48 then begin V := Sub_00705944.Sub_00705D38.Sub_007CC45C;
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Result := Sub_00846E74(Sub_00705944.Sub_00705D38.AnimationController.CycleModeValue);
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
 Sub_00705944.Sub_00705D38.AnimationController.Sub_0086F168(Sub_00846E94(animationcyclesmode));
 Missing:
 ;
end;

{ $00649E5C }
function GetGameObjectOnStateEndCyclesReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.AnimationController.OnStateEndCyclesReached else Result := '';
end;

{ $00649E98 }
procedure SetGameObjectOnStateEndCyclesReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.AnimationController.Sub_0086F3F8(state);
end;

{ $00649EC0 }
function GetGameObjectMyOnStateEndCyclesReached():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.AnimationController.OnStateEndCyclesReached else Result := '';
end;

{ $00649F00 }
procedure SetGameObjectMyOnStateEndCyclesReached(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.AnimationController.Sub_0086F3F8(state);
end;

{ $00649F30 }
function GetGameObjectOnStateStartCyclesReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.AnimationController.OnStateStartCyclesReached else Result := '';
end;

{ $00649F6C }
procedure SetGameObjectOnStateStartCyclesReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.AnimationController.Sub_0086F420(state);
end;

{ $00649F94 }
function GetGameObjectMyOnStateStartCyclesReached():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.AnimationController.OnStateStartCyclesReached else Result := '';
end;

{ $00649FD4 }
procedure SetGameObjectMyOnStateStartCyclesReached(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.AnimationController.Sub_0086F420(state);
end;

{ $0064A004 }
function GetGameObjectOnStateDistanceToPointByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F64 else Result := '';
end;

{ $0064A040 }
procedure SetGameObjectOnStateDistanceToPointByHandle(gohandle:Integer;const state:AnsiString;distance:Single);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
begin
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if Owner0=nil then goto Missing;
 Owner0.Field0495.F64:=state;
 Owner0.Field0495.F54:=distance;
 Missing:
 ;
end;

{ $0064A07C }
function GetGameObjectMyOnStateDistanceToPoint():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.F64 else Result := '';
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
 Sub_00705944.Sub_00705D38.Field0495.F64:=state;
 Sub_00705944.Sub_00705D38.Field0495.F54:=distance;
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
if Sub_00705944.Sub_00705D48 then begin Obj := Sub_00705944.Sub_00705D38;
Start[0]:=startpositionx;
Start[1]:=startpositiony;
Start[2]:=startpositionz;
Target[0]:=targetcoordx;
Target[1]:=targetcoordy;
Target[2]:=targetcoordz;
Obj.Field0495.FAC:=Target;
Obj.Field0495.FA0:=Start;
Sub_00890D00(Obj.Position, Start);
Obj.Sub_007C7FE8(Obj.Position);
Direction := Sub_004A2504(Target, Start);
Direction[1]:=0;
Sub_004A328C(Direction);
Obj.Field0495.FB8:=Direction;
Obj.Field0495.FC4:=Sub_00847314(Start, Target, speed);
Obj.Field0495.FC8:=speed;
Obj.Field0495.FD4:=time;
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
Obj := Sub_00705944.Sub_00706090(gohandle);
if Obj<>nil then begin
Start[0]:=startpositionx;
Start[1]:=startpositiony;
Start[2]:=startpositionz;
Target[0]:=targetcoordx;
Target[1]:=targetcoordy;
Target[2]:=targetcoordz;
Obj.Field0495.FAC:=Target;
Obj.Field0495.FA0:=Start;
Sub_00890D00(Obj.Position, Start);
Obj.Sub_007C7FE8(Obj.Position);
Direction := Sub_004A2504(Target, Start);
Direction[1]:=0;
Sub_004A328C(Direction);
Obj.Field0495.FB8:=Direction;
Obj.Field0495.FC4:=Sub_00847314(Start, Target, speed);
Obj.Field0495.FC8:=speed;
Obj.Field0495.FD4:=time;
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
if Sub_00705944.Sub_00705D48 then begin Obj := Sub_00705944.Sub_00705D38;
Start[0]:=startpositionx;
Start[1]:=startpositiony;
Start[2]:=startpositionz;
Target[0]:=targetcoordx;
Target[1]:=targetcoordy;
Target[2]:=targetcoordz;
Obj.Field0495.FAC:=Target;
Obj.Field0495.FA0:=Start;
Sub_00890D00(Obj.Position, Start);
Obj.Sub_007C7FE8(Obj.Position);
Direction := Sub_004A2504(Target, Start);
Direction[1]:=0;
Sub_004A328C(Direction);
Obj.Field0495.FB8:=Direction;
Obj.Field0495.FC4:=angle;
Obj.Field0495.FC8:=Sub_008474B8(Start, Target, angle);
Obj.Field0495.FCC:=7.0/Obj.Field0495.FC8;
Obj.Field0495.FD4:=time;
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
Obj := Sub_00705944.Sub_00706090(gohandle);
if Obj<>nil then begin
Start[0]:=startpositionx;
Start[1]:=startpositiony;
Start[2]:=startpositionz;
Target[0]:=targetcoordx;
Target[1]:=targetcoordy;
Target[2]:=targetcoordz;
Obj.Field0495.FAC:=Target;
Obj.Field0495.FA0:=Start;
Sub_00890D00(Obj.Position, Start);
Obj.Sub_007C7FE8(Obj.Position);
Direction := Sub_004A2504(Target, Start);
Direction[1]:=0;
Sub_004A328C(Direction);
Obj.Field0495.FB8:=Direction;
Obj.Field0495.FC4:=angle;
Obj.Field0495.FC8:=Sub_008474B8(Start, Target, angle);
Obj.Field0495.FCC:=7.0/Obj.Field0495.FC8;
Obj.Field0495.FD4:=time;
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
Obj := Sub_00705944.Sub_00706090(gohandle);
if Obj<>nil then begin
Start[0]:=startpositionx;
Start[1]:=startpositiony;
Start[2]:=startpositionz;
Target[0]:=targetcoordx;
Target[1]:=targetcoordy;
Target[2]:=targetcoordz;
Obj.Field0495.FAC:=Target;
Obj.Field0495.FA0:=Start;
Sub_00890D00(Obj.Position, Start);
Obj.Sub_007C7FE8(Obj.Position);
Direction := Sub_004A2504(Target, Start);
Direction[1]:=0;
Sub_004A328C(Direction);
Obj.Field0495.FB8:=Direction;
Obj.Field0495.FC4:=angle;
Obj.Field0495.FC8:=Sub_008474B8(Start, Target, angle);
Obj.Field0495.FCC:=visiblespeed/Obj.Field0495.FC8;
Obj.Field0495.FD4:=time;
end;
end;

{ $0064A690 }
procedure SetGameObjectMyOnStateDirectionReached(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0495.F98:=state;
end;

{ $0064A6C4 }
function GetGameObjectMyOnStateDirectionReached():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.F98 else Result := '';
end;

{ $0064A704 }
function GetGameObjectOnStateDirectionReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F98 else Result := '';
end;

{ $0064A744 }
procedure SetGameObjectOnStateDirectionReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F98:=state;
end;

{ $0064A774 }
procedure SetGameObjectMyOnStateArrowTargetReached(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0495.FE0:=state;
end;

{ $0064A7A8 }
procedure SetGameObjectOnStateArrowTargetReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.FE0:=state;
end;

{ $0064A7D8 }
function GetGameObjectOnStateArrowTargetReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.FE0;
end;

{ $0064A808 }
function GetGameObjectMyOnStateArrowTargetReached():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.FE0 else Result := '';
end;

{ $0064A848 }
procedure SetGameObjectMyArrowTargetEpsilonDistance(distance:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0495.FD8:=distance;
end;

{ $0064A878 }
function GetGameObjectMyArrowTargetEpsilonDistance():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.FD8;
end;

{ $0064A8A8 }
procedure SetGameObjectArrowTargetEpsilonDistanceByHandle(gohandle:Integer;distance:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.FD8:=distance;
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
 Value1 := (TObject(Sub_00705944.Sub_00705D38.Field0495.F78) is TXGameObject);
 if not (Value1) then goto Missing;
 Result := TXGameObject(Sub_00705944.Sub_00705D38.Field0495.F78).Sub_007C7E58;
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
 Value1 := (TObject(Sub_00705944.Sub_00705D38.Field0495.F78) is TXGameObject);
 if not (Value1) then goto Missing;
 Result := TXGameObject(Sub_00705944.Sub_00705D38.Field0495.F78).Sub_007C7D48;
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
 Owner1 := Sub_00705944.Sub_00706090(gohandle);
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
Obj := Sub_00705944.Sub_00706090(Handle);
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
Obj := Sub_00705944.Sub_00706090(Handle);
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
if Sub_00705944.Sub_00705D48 then begin Obj := Sub_00705944.Sub_00705D38;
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007CA4C0;
end;

{ $0064ABE0 }
procedure GameObjectMyCancelDelayExecuteState();stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_007CA4C0;
end;

{ $0064AC00 }
procedure SetGameObjectValueByHandle(gohandle:Integer;const key:AnsiString;const value:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Sub_007C7EAC else Result := False;
end;

{ $0064ACA4 }
procedure SetGameObjectPlayableObjectByHandle(gohandle:Integer;playableobject:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007C7ED8(playableobject);
end;

{ $0064ACC4 }
function GetGameObjectMyPlayableObject():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Sub_007C7EAC else Result := False;
end;

{ $0064ACE8 }
procedure SetGameObjectMyPlayableObject(playableobject:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_007C7ED8(playableobject);
end;

{ $0064AD10 }
procedure SetGameObjectMyOnStateObservationTargetReached(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0495.F98:=state;
end;

{ $0064AD44 }
function GetGameObjectMyOnStateObservationTargetReached():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.F98;
end;

{ $0064AD78 }
procedure SetGameObjectOnStateObservationTargetReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F98:=state;
end;

{ $0064ADA8 }
function GetGameObjectOnStateObservationTargetReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F98;
end;

{ $0064ADD8 }
function GetGameObjectMyGroupName():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Sub_007C73A8 else Result := '';
end;

{ $0064AE0C }
function GetGameObjectGroupNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
      Sub_00705944.F4C.FGameManager.FPickedObjects.Sub_0075DFE4(ScriptCurGO);
  end
  else
  begin
    if Sub_00705944.F4C.FEditManager <> nil then
      Sub_00705944.F4C.FEditManager.FField0164.Sub_0075E054(ScriptCurGO);
    if Sub_00705944.F4C.FGameManager <> nil then
      Sub_00705944.F4C.FGameManager.FPickedObjects.Sub_0075E054(ScriptCurGO);
  end;
end;

{ $0064B004 }
function GetGameObjectPickedByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Picked else Result := False;
end;

{ $0064B028 }
function GetGameObjectMyPicked():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Picked else Result := False;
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
 Sub_00705944.Sub_00705D38.Sub_007CA310(Text1);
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
 Owner2 := TXPlayer(Sub_00705944.Sub_00705DBC).Sub_0078F998(toplayername, tocustomname);
 goto Branch1;
 Missing:
 Owner2 := nil;
 Branch1:
 if Owner2=nil then goto Branch2;
 Result := Sub_00705944.Sub_00705D38.Sub_004CA604(Owner2);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if Owner0<>nil then begin
 Value1 := Sub_00705944.Sub_00706090(togohandle);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TXGameObject(Owner0) is TOSWSourcePFXEffect);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TXGameObject(Owner0) is TOSWSourcePFXEffect);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TXGameObject(Owner0) is TOSWSourcePFXEffect);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TXGameObject(Owner0) is TOSWSourcePFXEffect);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TXGameObject(Owner0) is TOSWSourcePFXEffect);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TXGameObject(Owner0) is TOSWSourcePFXEffect);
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
Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin
Effect := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, Obj, ManagerName, Key);
if Effect is TSourcePFX80 then TSourcePFX80(Effect).VelocityMode:=Sub_00888A9C(Value, 0);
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
Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin
Effect := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, Obj, ManagerName, Key);
if Effect is TSourcePFX80 then TSourcePFX80(Effect).DispersionMode:=Sub_00888AEC(Value, 0);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TXGameObject(Owner0) is TOSWSourcePFXEffect);
 if not (Value1) then goto Missing;
 TOSWSourcePFXEffect(Owner0).Enabled:=Byte(enabled);
 Missing:
 ;
end;

{ $0064B530 }
procedure GameObjectPFXClearByHandle(gohandle:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Sub_004C4B00(Obj.GetEffects);
end;

{ $0064B558 }
procedure GameObjectPFXDeleteByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
begin
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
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
 Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, Sub_00705944.Sub_00705D38, managername, key);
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
 Owner1 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, Sub_00705944.Sub_00705D38, managername, key);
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
Effect := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, Sub_00705944.Sub_00705D38, ManagerName, Key);
if Effect is TSourcePFX80 then TSourcePFX80(Effect).VelocityMode:=Sub_00888A9C(Value, 0);
end;
end;

{ $0064B8D8 }
procedure MyGameObjectPFXDispersionMode(const ManagerName,Key,Value:AnsiString);
stdcall;
var
  Effect: TObject;
begin
if Sub_00705944.Sub_00705D48 then begin
Effect := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, Sub_00705944.Sub_00705D38, ManagerName, Key);
if Effect is TSourcePFX80 then TSourcePFX80(Effect).DispersionMode:=Sub_00888AEC(Value, 0);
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

 if Sub_00705944.Sub_00705D48 then Sub_004C4B00(Sub_00705944.Sub_00705D38.GetEffects);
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
 Sub_00760B5C(Sub_00705944.F4C.Resource.PFXCollection, Sub_00705944.Sub_00705D38, managername, key);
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
 if (Sub_00705944.Sub_00705D38.Group=0) then goto Missing;
 Result := Sub_00705944.Sub_00705D38.Group.Sub_007B03C0;
 Missing:
 ;
end;

{ $0064BA38 }
function GetGameObjectMyFBAnimationCycleName():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.AnimationController.Sub_0086F66C else Result := '';
end;

{ $0064BA74 }
function GetGameObjectFBAnimationCycleNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.AnimationController.Sub_0086F66C else Result := '';
end;

{ $0064BAAC }
procedure SetGameObjectMyLODActorName(const lodactorname:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_007C74E8(lodactorname);
end;

{ $0064BAD4 }
procedure SetGameObjectLODActorNameByHandle(gohandle:Integer;const lodactorname:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Sub_007CCC18 else Result := 0;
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CCC18 else Result := 0;
end;

{ $0064BD58 }
function GetGameObjectGOHandleChildByHandle(Handle,Index:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
Result := 0;
if Obj<>nil then Result := Integer(PtrInt(Obj.Sub_007CCE00(Index)));
end;

{ $0064BD80 }
function GetGameObjectGOHandleChildByBaseName(Handle:Integer;
const Race,Base:AnsiString):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
Result := 0;
if Obj<>nil then Result := Integer(PtrInt(Obj.Sub_007CCC28(Race, Base, True)));
end;

{ $0064BDB0 }
function GetGameObjectGOHandleChildByCustomName(Handle:Integer;
const Name:AnsiString):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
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
 Result := Sub_00705944.Sub_00705D38.Sub_007C74C8;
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if Owner0=nil then goto Missing;
 Result := Owner0.Sub_007C74C8;
 Missing:
 ;
end;

{ $0064BE2C }
function GetGameObjectMyTrackPointCount():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_007D1E20(Sub_00705944.Sub_00705D38.Field0495) else Result := 0;
end;

{ $0064BE54 }
function GetGameObjectTrackPointCountByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Sub_007D1E20(Obj.Field0495) else Result := 0;
end;

{ $0064BE7C }
function GetGameObjectTrackPointCurrentPointDirectionXByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin VectorValue := Obj.Field0495.Sub_007D4D78;Result := VectorValue[0]; end else Result := 1.0;
end;

{ $0064BEC0 }
function GetGameObjectTrackPointCurrentPointDirectionYByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin VectorValue := Obj.Field0495.Sub_007D4D78;Result := VectorValue[1]; end else Result := 0.0;
end;

{ $0064BF00 }
function GetGameObjectTrackPointCurrentPointDirectionZByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin VectorValue := Obj.Field0495.Sub_007D4D78;Result := VectorValue[2]; end else Result := 0.0;
end;

{ $0064BF40 }
function GetGameObjectTrackPointIndexDirectionXByHandle(Handle,Index:Integer):Single;
stdcall;
var
  Obj: TXGameObject;
  V: TAffineVector;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin V := Obj.Field0495.Sub_007D4C44(Index);
Result := V[0];
end else Result := 1;
end;

{ $0064BF84 }
function GetGameObjectTrackPointIndexDirectionYByHandle(Handle,Index:Integer):Single;
stdcall;
var
  Obj: TXGameObject;
  V: TAffineVector;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin V := Obj.Field0495.Sub_007D4C44(Index);
Result := V[1];
end else Result := 0;
end;

{ $0064BFC8 }
function GetGameObjectTrackPointIndexDirectionZByHandle(Handle,Index:Integer):Single;
stdcall;
var
  Obj: TXGameObject;
  V: TAffineVector;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin V := Obj.Field0495.Sub_007D4C44(Index);
Result := V[2];
end else Result := 0;
end;

{ $0064C00C }
function GetGameObjectMyLODActorNameExists(const Input:AnsiString):Boolean;
stdcall;
begin Result := False;
if Sub_00705944.Sub_00705D48 then if Pos(LowerCase(Input), LowerCase(Sub_00705944.Sub_00705D38.Sub_007C74C8))>0 then Result := True;
end;

{ $0064C09C }
function GetGameObjectLODActorNameExistsByHandle(Handle:Integer;
const Input:AnsiString):Boolean;
stdcall;
var
  Obj: TXGameObject;
begin Result := False;
Obj := Sub_00705944.Sub_00706090(Handle);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 Owner1 := Sub_00705944.Sub_00706090(gohandlesecond);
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
 Owner1 := Sub_00705944.Sub_00706090(gohandle);
 if Owner1=nil then goto Missing;
 Result := Sub_00847164(Sub_00705944.Sub_00705D38.Sub_007CC638(Owner1));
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 Value1 := Sub_00705944.Sub_00706090(gohandlesecond);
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

 if Sub_00705944.Sub_00705D48 then begin Target0 := Sub_00705944.Sub_00706090(gohandle);if Target0<>nil then begin Result := Sub_00705944.Sub_00705D38.Sub_007CC6B8(Target0); end; end;
end;

{ $0064C238 }
procedure SetGameObjectIntValueByHandle(gohandle:Integer;const key:AnsiString;value:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin if Obj.Sub_007C330C then begin TXStateMachine(Sub_007C32EC(Obj)).Sub_008640F4(key, value); end; end;
end;

{ $0064C274 }
function GetGameObjectIntValueByHandle(gohandle:Integer;const key:AnsiString):Integer;stdcall;
label
  Missing;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Group.Sub_007B03C0 else Result := 0;
end;

{ $0064C358 }
procedure SetGameObjectMyArrowSpeedFactor(speedfactor:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0495.FCC:=speedfactor;
end;

{ $0064C388 }
procedure SetGameObjectArrowSpeedFactorByHandle(gohandle:Integer;speedfactor:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.FCC:=speedfactor;
end;

{ $0064C3B0 }
function GetGameObjectRelativeQuarterIntByHandleToPoint(Handle:Integer;
X,Y,Z,Fov:Single):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin
Point := Sub_004CA428(Obj);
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
 Owner1 := Sub_00705944.Sub_00706090(targetgohandle);
 goto Branch1;
 Missing:
 Owner1 := nil;
 Branch1:
 if Owner1=nil then goto Branch2;
 Result := Sub_00847184(Sub_00705944.Sub_00705D38.Sub_007CC714(Owner1));
 Branch2:
 ;
end;

{ $0064C4A4 }
function GetGameObjectMyRelativeQuarterIntByHandle(Handle:Integer):Integer;
stdcall;
var
  Target: TXGameObject;
begin if Sub_00705944.Sub_00705D48 then Target := Sub_00705944.Sub_00706090(Handle)else Target := nil;
if Target<>nil then Result := Sub_00705944.Sub_00705D38.Sub_007CC714(Target)and $7F;
end;

{ $0064C4EC }
function GetGameObjectRelativeQuarterByHandle(gohandle:Integer;targetgohandle:Integer):AnsiString;stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Owner1: TXGameObject;
begin
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 Owner1 := Sub_00705944.Sub_00706090(targetgohandle);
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
Target := Sub_00705944.Sub_00706090(TargetHandle);
if(Obj<>nil)and(Target<>nil)then Result := Obj.Sub_007CC714(Target)and $7F;
end;

{ $0064C574 }
function GetGameObjectMyEnemyUnit(Handle:Integer):Boolean;
stdcall;
var
  Target: TXGameObject;
begin Target := Sub_00705944.Sub_00706090(Handle);
Result := False;
if Sub_00705944.Sub_00705D48 and(Target<>nil)then Result := Sub_00705944.Sub_00705D38.OwnerPlayer.Sub_0078EBD8(Target.OwnerPlayer);
end;

{ $0064C5C4 }
function GetGameObjectMyOnStateFBEndCyclesReached():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.AnimationController.OnStateFBEndCyclesReached else Result := '';
end;

{ $0064C604 }
procedure SetGameObjectMyOnStateFBEndCyclesReached(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.AnimationController.Sub_0086F448(state);
end;

{ $0064C634 }
procedure SetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.AnimationController.Sub_0086F448(state);
end;

{ $0064C65C }
function GetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Owner2 := TXPlayer(Sub_00705944.Sub_00705DBC).Sub_0078F998(toplayername, tocustomname);
 goto Branch1;
 Missing:
 Owner2 := nil;
 Branch1:
 if Owner2=nil then goto Branch2;
 Result := Sub_00705944.Sub_00705D38.Sub_004CA5AC(Owner2);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if Owner0<>nil then begin
 Value1 := Sub_00705944.Sub_00706090(togohandle);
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
 Owner1 := Sub_00705944.Sub_00706090(togohandle);
 if Owner1=nil then goto Missing;
 Result := Sub_00705944.Sub_00705D38.Sub_004CA5AC(Owner1);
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin VectorValue := Obj.Sub_007CC45C;Result := VectorValue[0]; end else Result := 0.0;
end;

{ $0064C7E4 }
function GetGameObjectTransformedVirtualDirectionYByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin VectorValue := Obj.Sub_007CC45C;Result := VectorValue[1]; end else Result := 0.0;
end;

{ $0064C820 }
function GetGameObjectTransformedVirtualDirectionZByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin VectorValue := Obj.Sub_007CC45C;Result := VectorValue[2]; end else Result := 0.0;
end;

{ $0064C85C }
function GetGameObjectTransformedVirtualUpXByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin VectorValue := Obj.Sub_007CC340;Result := VectorValue[0]; end else Result := 0.0;
end;

{ $0064C898 }
function GetGameObjectTransformedVirtualUpYByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin VectorValue := Obj.Sub_007CC340;Result := VectorValue[1]; end else Result := 0.0;
end;

{ $0064C8D4 }
function GetGameObjectTransformedVirtualUpZByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Owner1 := Sub_00705944.Sub_00706090(targetgohandle);
 goto Branch1;
 Missing:
 Owner1 := nil;
 Branch1:
 if Owner1=nil then goto Branch2;
 Result := Sub_00847184(Sub_00705944.Sub_00705D38.Sub_007CC808(Owner1, fov));
 Branch2:
 ;
end;

{ $0064C95C }
function GetGameObjectMyRelativeQuarterIntExtByHandle(Handle:Integer;
Fov:Single):Integer;
stdcall;
var
  Target: TXGameObject;
begin if Sub_00705944.Sub_00705D48 then Target := Sub_00705944.Sub_00706090(Handle)else Target := nil;
if Target<>nil then Result := Sub_00705944.Sub_00705D38.Sub_007CC808(Target, Fov)and $7F;
end;

{ $0064C9A8 }
function GetGameObjectRelativeQuarterExtByHandle(gohandle:Integer;targetgohandle:Integer;fov:Single):AnsiString;stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Owner1: TXGameObject;
begin
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 Owner1 := Sub_00705944.Sub_00706090(targetgohandle);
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
Target := Sub_00705944.Sub_00706090(TargetHandle);
if(Obj<>nil)and(Target<>nil)then Result := Obj.Sub_007CC808(Target, Fov)and $7F;
end;

{ $0064CA38 }
function GetGameObjectMyCountCollidedObjects():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_007CE3C0(Sub_00705944.Sub_00705D38) else Result := 0;
end;

{ $0064CA5C }
function GetGameObjectCountCollidedObjectsByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Sub_007CE3C0(Obj) else Result := 0;
end;

{ $0064CA80 }
function GetGameObjectMyCollidedGOHandle(index:Integer):Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Sub_007CE3CC(index) else Result := 0;
end;

{ $0064CAAC }
function GetGameObjectCollidedGOHandleByHandle(Handle,Index:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then Result := Integer(PtrInt(Obj.Sub_007CE3CC(Index)))else Result := 0;
end;

{ $0064CAD8 }
function GetGameObjectSTOHandleByHandle(Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin if Obj.StateTargetObject is TGameObjectView then Result := Integer(PtrInt(Obj.StateTargetObject))else Result := 0;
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if Owner0<>nil then begin
 Value1 := stohandle;
 Value2 := Sub_00705944.Sub_00706090(Value1);
 if (Value2=nil) then goto Missing;
 Owner0.Sub_007CA548(Value1);
 goto Branch1;
 Missing:
 Owner0.Sub_007CA548(0);
 end;
 Branch1:
 ;
end;

{ $0064CB60 }
function GetGameObjectSTOTypeByHandle(Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin if Obj.StateTargetObject is TGroupView then Result := 1 else if Obj.StateTargetObject is TGameObjectView then Result := 2 else Result := 0;
end else Result := 0;
end;

{ $0064CBBC }
function GetGameObjectSTArrowAngleByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CA648 else Result := 0.0;
end;

{ $0064CBEC }
procedure SetGameObjectSTArrowAngleByHandle(gohandle:Integer;angle:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007CA66C(angle);
end;

{ $0064CC0C }
function GetGameObjectSTArrowAngleLastByteByHandle(gohandle:Integer):Byte;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CA6C4 else Result := 0;
end;

{ $0064CC30 }
procedure SetGameObjectSTArrowAngleLastByteByHandle(gohandle:Integer;b:Byte);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007CA6D0(b);
end;

{ $0064CC50 }
function GetGameObjectMyOnStateCollectingPointReached():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.F74 else Result := '';
end;

{ $0064CC90 }
procedure SetGameObjectMyOnStateCollectingPointReached(const state:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0495.Sub_007D208C(state);
end;

{ $0064CCC0 }
function GetGameObjectOnStateCollectingPointReachedByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F74 else Result := '';
end;

{ $0064CCFC }
procedure SetGameObjectOnStateCollectingPointReachedByHandle(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.Sub_007D208C(state);
end;

{ $0064CD24 }
function GetGameObjectFromGroupDirectionXByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin VectorValue := Sub_00705944.Sub_00705D38.Sub_007CC15C;Result := VectorValue[0]; end;
end;

{ $0064CD5C }
function GetGameObjectFromGroupDirectionYByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin VectorValue := Sub_00705944.Sub_00705D38.Sub_007CC15C;Result := VectorValue[1]; end;
end;

{ $0064CD94 }
function GetGameObjectFromGroupDirectionZByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin VectorValue := Sub_00705944.Sub_00705D38.Sub_007CC15C;Result := VectorValue[2]; end;
end;

{ $0064CDCC }
function GetGameObjectMyFromGroupDirectionX:Single;
stdcall;
var
  V: TAffineVector;
begin if Sub_00705944.Sub_00705D48 then begin V := Sub_00705944.Sub_00705D38.Sub_007CC15C;
Result := V[0];
end;
end;

{ $0064CE00 }
function GetGameObjectMyFromGroupDirectionY:Single;
stdcall;
var
  V: TAffineVector;
begin if Sub_00705944.Sub_00705D48 then begin V := Sub_00705944.Sub_00705D38.Sub_007CC15C;
Result := V[1];
end;
end;

{ $0064CE34 }
function GetGameObjectMyFromGroupDirectionZ:Single;
stdcall;
var
  V: TAffineVector;
begin if Sub_00705944.Sub_00705D48 then begin V := Sub_00705944.Sub_00705D38.Sub_007CC15C;
Result := V[2];
end;
end;

{ $0064CE68 }
function GetGameObjectBoolValueByHandle(gohandle:Integer;const key:AnsiString):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := TXStateMachine(Sub_007C32EC(Obj)).Sub_0086414C(key) else Result := False;
end;

{ $0064CE98 }
procedure SetGameObjectBoolValueByHandle(gohandle:Integer;const key:AnsiString;value:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then TXStateMachine(Sub_007C32EC(Obj)).Sub_008641D8(key, value);
end;

{ $0064CEC8 }
procedure SetGameObjectValueIndByHandle(gohandle:Integer;index:Integer;const value:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Sub_0086422C(Sub_007C32EC(Obj), index, value);
end;

{ $0064CEF8 }
function GetGameObjectValueIndByHandle(gohandle:Integer;index:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := TXStateMachine(Sub_007C32EC(Obj)).Sub_00864210(index) else Result := '';
end;

{ $0064CF34 }
function GetGameObjectIntValueIndByHandle(gohandle:Integer;index:Integer):Integer;stdcall;
label
  Missing;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin if Obj.Sub_007C330C then begin TXStateMachine(Sub_007C32EC(Obj)).Sub_00864350(index, value); end; end;
end;

{ $0064CFAC }
function GetGameObjectFloatValueIndByHandle(gohandle:Integer;index:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Sub_00864238(Sub_007C32EC(Obj), index) else Result := 0.0;
end;

{ $0064CFE8 }
procedure SetGameObjectFloatValueIndByHandle(gohandle:Integer;index:Integer;value:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then TXStateMachine(Sub_007C32EC(Obj)).Sub_0086429C(index, value);
end;

{ $0064D018 }
function GetGameObjectBoolValueIndByHandle(gohandle:Integer;index:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := TXStateMachine(Sub_007C32EC(Obj)).Sub_008643A8(index) else Result := False;
end;

{ $0064D048 }
procedure SetGameObjectBoolValueIndByHandle(gohandle:Integer;index:Integer;value:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then TXStateMachine(Sub_007C32EC(Obj)).Sub_0086444C(index, value);
end;

{ $0064D078 }
function GetGameObjectKeyNameIndByHandle(gohandle:Integer;index:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := TXStateMachine(Sub_007C32EC(Obj)).Sub_00864484(index) else Result := '';
end;

{ $0064D0B4 }
procedure SetGameObjectKeyNameIndByHandle(gohandle:Integer;index:Integer;const name:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Sub_008644A0(Sub_007C32EC(Obj), index, name);
end;

{ $0064D0E4 }
function GetGameObjectMyBoolValue(const key:AnsiString):Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXStateMachine(Sub_007C32EC(Sub_00705944.Sub_00705D38)).Sub_0086414C(key) else Result := False;
end;

{ $0064D114 }
procedure SetGameObjectMyBoolValue(const key:AnsiString;value:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXStateMachine(Sub_007C32EC(Sub_00705944.Sub_00705D38)).Sub_008641D8(key, value);
end;

{ $0064D144 }
procedure SetGameObjectMyValueInd(index:Integer;const value:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_0086422C(Sub_007C32EC(Sub_00705944.Sub_00705D38), index, value);
end;

{ $0064D174 }
function GetGameObjectMyValueInd(index:Integer):AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXStateMachine(Sub_007C32EC(Sub_00705944.Sub_00705D38)).Sub_00864210(index) else Result := '';
end;

{ $0064D1B0 }
function GetGameObjectMyIntValueInd(index:Integer):Integer;stdcall;
label
  Missing;
begin

 if not (Sub_00705944.Sub_00705D48) then goto Missing;
 if not (Sub_00705944.Sub_00705D38.Sub_007C330C) then goto Missing;
 Result := TXStateMachine(Sub_007C32EC(Sub_00705944.Sub_00705D38)).Sub_008642F8(index);
 Exit;
Missing: Result := 0;
end;

{ $0064D1F4 }
procedure SetGameObjectMyIntValueInd(index:Integer;value:Integer);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then begin if Sub_00705944.Sub_00705D38.Sub_007C330C then begin TXStateMachine(Sub_007C32EC(Sub_00705944.Sub_00705D38)).Sub_00864350(index, value); end; end;
end;

{ $0064D238 }
function GetGameObjectMyFloatValueInd(index:Integer):Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00864238(Sub_007C32EC(Sub_00705944.Sub_00705D38), index) else Result := 0.0;
end;

{ $0064D274 }
procedure SetGameObjectMyFloatValueInd(index:Integer;value:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXStateMachine(Sub_007C32EC(Sub_00705944.Sub_00705D38)).Sub_0086429C(index, value);
end;

{ $0064D2A4 }
function GetGameObjectMyBoolValueInd(index:Integer):Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXStateMachine(Sub_007C32EC(Sub_00705944.Sub_00705D38)).Sub_008643A8(index) else Result := False;
end;

{ $0064D2D4 }
procedure SetGameObjectMyBoolValueInd(index:Integer;value:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXStateMachine(Sub_007C32EC(Sub_00705944.Sub_00705D38)).Sub_0086444C(index, value);
end;

{ $0064D304 }
function GetGameObjectMyKeyNameInd(index:Integer):AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXStateMachine(Sub_007C32EC(Sub_00705944.Sub_00705D38)).Sub_00864484(index) else Result := '';
end;

{ $0064D340 }
procedure SetGameObjectMyKeyNameInd(index:Integer;const name:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_008644A0(Sub_007C32EC(Sub_00705944.Sub_00705D38), index, name);
end;

{ $0064D370 }
function GetGameObjectMyCollidedStateName():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_007CE430(Sub_00705944.Sub_00705D38) else Result := '';
end;

{ $0064D3A4 }
procedure SetGameObjectMyCollidedStateName(const statename:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_007CE44C(statename);
end;

{ $0064D3CC }
function GetGameObjectCollidedStateNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Sub_007CE430(Obj) else Result := '';
end;

{ $0064D400 }
procedure SetGameObjectCollidedStateNameByHandle(gohandle:Integer;const statename:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007CE44C(statename);
end;

{ $0064D420 }
function GetGameObjectMyUncollidedStateName():AnsiString;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_007CE4B0(Sub_00705944.Sub_00705D38) else Result := '';
end;

{ $0064D454 }
procedure SetGameObjectMyUncollidedStateName(const statename:AnsiString);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_007CE4CC(statename);
end;

{ $0064D47C }
function GetGameObjectUncollidedStateNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Sub_007CE4B0(Obj) else Result := '';
end;

{ $0064D4B0 }
procedure SetGameObjectUncollidedStateNameByHandle(gohandle:Integer;const statename:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Value1 := Sub_007CE4FC(Sub_00705944.Sub_00705D38);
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

 if Sub_00705944.Sub_00705D48 then Sub_007CE50C(Sub_00705944.Sub_00705D38, val);
end;

{ $0064D520 }
function GetGameObjectCollisionExecAsFuncByHandle(Handle:Integer):Boolean;
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if(Obj=nil)or not Sub_007CE4FC(Obj) then Result := False else Result := True;
end;

{ $0064D550 }
procedure SetGameObjectCollisionExecAsFuncByHandle(hnd:Integer;val:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(hnd);
 if Obj<>nil then Sub_007CE50C(Obj, val);
end;

{ $0064D570 }
function GetGameObjectVarsCountByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Sub_008644AC(Sub_007C32EC(Obj)) else Result := 0;
end;

{ $0064D59C }
function GetGameObjectMyVarsCount():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_008644AC(Sub_007C32EC(Sub_00705944.Sub_00705D38)) else Result := 0;
end;

{ $0064D5C4 }
procedure SetGameObjectVarsCountByHandle(gohandle:Integer;count:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then TXStateMachine(Sub_007C32EC(Obj)).Sub_008644B8(count);
end;

{ $0064D5F0 }
procedure SetGameObjectMyVarsCount(count:Integer);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then TXStateMachine(Sub_007C32EC(Sub_00705944.Sub_00705D38)).Sub_008644B8(count);
end;

{ $0064D61C }
function GetGameObjectPlayerHandleByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.OwnerPlayer else Result := 0;
end;

{ $0064D640 }
function GetGameObjectMyStateCollisionObject():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0408 else Result := 0;
end;

{ $0064D664 }
function GetGameObjectStateCollisionObjectByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0408 else Result := 0;
end;

{ $0064D688 }
procedure SetGameObjectStateCollisionObjectByHandle(gohandle:Integer;goscohandle:Integer);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Value1: TXGameObject;
begin
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 Value1 := Sub_00705944.Sub_00706090(goscohandle);
 if Owner0=nil then goto Missing;
 Owner0.Field0408:=Value1;
 Missing:
 ;
end;

{ $0064D6B8 }
function GetGameObjectMyCollisionRadius():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Sub_007CDACC else Result := 0.0;
end;

{ $0064D6E8 }
function GetGameObjectCollisionRadiusByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CDACC else Result := 0.0;
end;

{ $0064D718 }
function GetGameObjectVisibleByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Visible else Result := False;
end;

{ $0064D738 }
procedure SetGameObjectVisibleByHandle(gohandle:Integer;visible:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
for I := 0 to Sub_00705944.Sub_00705D38.Sub_007CCC18-1 do
if SameText(Sub_00705944.Sub_00705D38.Sub_007CCE00(I).Sub_007C7DB8, BaseName)then begin
Sub_00705944.Sub_00705D38.Sub_007CCE00(I).SetVisible(Visible);
Break;
end;
end;

{ $0064D804 }
procedure SetGameObjectMyVisible(visible:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.SetVisible(visible);
end;

{ $0064D82C }
function GetGameObjectMyVisible():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Visible else Result := False;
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

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.TagObject.Sub_0081FDCC(collisiondetection);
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.TagObject.Sub_0081FDCC(collisiondetection);
end;

{ $0064D8F4 }
function GetGameObjectMyIsObservationRotatingEnd():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.Sub_007D2458 else Result := False;
end;

{ $0064D91C }
function GetGameObjectIsObservationRotatingEndByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.Sub_007D2458 else Result := False;
end;

{ $0064D944 }
function GetGameObjectMyIsEndPointIndex():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.Sub_007D1824 else Result := False;
end;

{ $0064D96C }
function GetGameObjectIsEndPointIndexByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.Sub_007D1824 else Result := False;
end;

{ $0064D994 }
function GetGameObjectStateMachineEnabledByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Sub_007C330C else Result := False;
end;

{ $0064D9B8 }
function SetGameObjectMyCollisionRadius(Radius:Single):Single;
stdcall;
begin if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_007CDAF8(Radius);
end;

{ $0064D9E4 }
procedure SetGameObjectCollisionRadiusByHandle(gohandle:Integer;r:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Value1 := Sub_00705944.Sub_00705D38.Sub_007CA824;
 Missing:
 Result := Value1;
 ;
end;

{ $0064DB1C }
procedure SetGameObjectMyAutoOffset(autooffset:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_007CA724(autooffset);
end;

{ $0064DB44 }
function GetGameObjectAutoOffsetByHandle(gohandle:Integer):Boolean;stdcall;
label
  Missing,Branch1;
var
  Value0: TXGameObject;
begin
 Value0 := Sub_00705944.Sub_00706090(gohandle);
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007CA724(autooffset);
end;

{ $0064DB88 }
function GetGameObjectMyTrackPointAutoChangeDirection():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.FDC;
end;

{ $0064DBB4 }
function SetGameObjectMyArrowAutoChangeDir(arrowautochangedir:Boolean):Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0495.FDC:=arrowautochangedir;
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
 if (Sub_00705944.Sub_00705D38.AnimationController.BlendValue=0) then goto Missing;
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
 Value0 := Sub_00705944.Sub_00706090(gohandle);
 if (Value0=nil) then goto Missing;
 if (Value0.AnimationController.BlendValue=0) then goto Missing;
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

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.Sub_007D1968 else Result := False;
end;

{ $0064DC68 }
function GetGameObjectIsGreenPointIndexByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.Sub_007D1968 else Result := False;
end;

{ $0064DC90 }
function GetGameObjectMyIsStartPointIndex():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.Sub_007D1A24 else Result := False;
end;

{ $0064DCB8 }
function GetGameObjectIsStartPointIndexByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.Sub_007D1A24 else Result := False;
end;

{ $0064DCE0 }
function GetGameObjectMyEnemyInCollisionList():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Sub_007CE51C else Result := False;
end;

{ $0064DD04 }
function GetGameObjectEnemyInCollisionListByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CE51C else Result := False;
end;

{ $0064DD28 }
function GetGameObjectMyPositionInWater():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Sub_007CE60C else Result := False;
end;

{ $0064DD4C }
function GetGameObjectPositionInWaterByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CE60C else Result := False;
end;

{ $0064DD70 }
function GetGameObjectMyDepthUnderWater():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Sub_007CE56C else Result := -1.0;
end;

{ $0064DDA0 }
function GetGameObjectDepthUnderWaterByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CE56C else Result := -1.0;
end;

{ $0064DDD0 }
function GetGameObjectCollidedMySTOCountByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CE744 else Result := 0;
end;

{ $0064DDF4 }
function GetGameObjectMyCollidedMySTOCount():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Sub_007CE744 else Result := 0;
end;

{ $0064DE18 }
function GetGameObjectCollidedFrontFriendsCountByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CE6CC else Result := 0;
end;

{ $0064DE3C }
function GetGameObjectMyCollidedFrontFriendsCount():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Sub_007CE6CC else Result := 0;
end;

{ $0064DE60 }
procedure SetGameObjectMyRuleCollidedExecFr(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then begin Sub_007D02A8(Sub_00705944.Sub_00705D38, Byte(cerq));Sub_007D02D0(Sub_00705944.Sub_00705D38, fov);Sub_007D02FC(Sub_00705944.Sub_00705D38, bignoremovemode); end;
end;

{ $0064DEAC }
procedure SetGameObjectMyRuleCollidedExecEn(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then begin Sub_007D031C(Sub_00705944.Sub_00705D38, Byte(cerq));Sub_007D0344(Sub_00705944.Sub_00705D38, fov);Sub_007D0370(Sub_00705944.Sub_00705D38, bignoremovemode); end;
end;

{ $0064DEF8 }
procedure SetGameObjectMyRuleCollidedExecNl(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then begin Sub_007D0390(Sub_00705944.Sub_00705D38, Byte(cerq));Sub_007D03B8(Sub_00705944.Sub_00705D38, fov);Sub_007D03E4(Sub_00705944.Sub_00705D38, bignoremovemode); end;
end;

{ $0064DF44 }
procedure SetGameObjectRuleCollidedExecFrByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin Sub_007D02A8(Obj, Byte(cerq));Sub_007D02D0(Obj, fov);Sub_007D02FC(Obj, bignoremovemode); end;
end;

{ $0064DF80 }
procedure SetGameObjectRuleCollidedExecEnByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin Sub_007D031C(Obj, Byte(cerq));Sub_007D0344(Obj, fov);Sub_007D0370(Obj, bignoremovemode); end;
end;

{ $0064DFBC }
procedure SetGameObjectRuleCollidedExecNlByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin Sub_007D0390(Obj, Byte(cerq));Sub_007D03B8(Obj, fov);Sub_007D03E4(Obj, bignoremovemode); end;
end;

{ $0064DFF8 }
procedure SetGameObjectMyRuleUnCollidedExecFr(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then begin Sub_007D0404(Sub_00705944.Sub_00705D38, Byte(cerq));Sub_007D042C(Sub_00705944.Sub_00705D38, fov);Sub_007D0458(Sub_00705944.Sub_00705D38, bignoremovemode); end;
end;

{ $0064E044 }
procedure SetGameObjectMyRuleUnCollidedExecEn(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then begin Sub_007D0498(Sub_00705944.Sub_00705D38, Byte(cerq));Sub_007D04C0(Sub_00705944.Sub_00705D38, fov);Sub_007D04EC(Sub_00705944.Sub_00705D38, bignoremovemode); end;
end;

{ $0064E090 }
procedure SetGameObjectMyRuleUnCollidedExecNl(cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then begin Sub_007D050C(Sub_00705944.Sub_00705D38, Byte(cerq));Sub_007D0534(Sub_00705944.Sub_00705D38, fov);Sub_007D0560(Sub_00705944.Sub_00705D38, bignoremovemode); end;
end;

{ $0064E0DC }
procedure SetGameObjectRuleUnCollidedExecFrByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin Sub_007D0404(Obj, Byte(cerq));Sub_007D042C(Obj, fov);Sub_007D0458(Obj, bignoremovemode); end;
end;

{ $0064E118 }
procedure SetGameObjectRuleUnCollidedExecEnByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin Sub_007D0498(Obj, Byte(cerq));Sub_007D04C0(Obj, fov);Sub_007D04EC(Obj, bignoremovemode); end;
end;

{ $0064E154 }
procedure SetGameObjectRuleUnCollidedExecNlByHandle(gohandle:Integer;cerq:Integer;fov:Single;bignoremovemode:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
begin Obj := Sub_00705944.Sub_00705D38;
if Sub_00705944.Sub_00705D48 then begin StateIndex := -1;
CopyState := State;
for I := Sub_007CE3C0(Obj)-1 downto 0 do begin Other:=Obj.Sub_007CE3CC(I);
if Other.Sub_007C330C and Sub_007C3328(Other) then begin Machine := Other.ObjectData.StateMachineProperty.F10;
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin StateIndex := -1;
CopyState := State;
for I := Sub_007CE3C0(Obj)-1 downto 0 do begin Other:=Obj.Sub_007CE3CC(I);
if Other.Sub_007C330C and Sub_007C3328(Other) then begin Machine := Other.ObjectData.StateMachineProperty.F10;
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007C75C8(index);
end;

{ $0064E3A8 }
procedure Sub_0064E3A8(A: Integer); stdcall;
var
  L: Integer;
begin
  if Sub_00705944.Sub_00705D48 then
    Sub_00705944.Sub_00705D38.Sub_007C75C8( L);
end;

{ $0064E3D0 }
function GetGameObjectSelectionSizeByHandle(Handle:Integer):Single;
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
Result := 0;
if(Obj<>nil)and Sub_00846754(Obj.ObjectData, Obj.ObjectData.SelectionProperty)then Result := Obj.ObjectData.SelectionProperty.SelectionSize*Obj.Scale.DirectX[0];
end;

{ $0064E424 }
procedure GameObjectPFXDisabledIfOwnerInvisibleByHandle(gohandle:Integer;const managername:AnsiString;const key:AnsiString;disabledifownerinvisible:Boolean);stdcall;
label
  Missing;
var
  Owner0: TObject;
  Value1: Boolean;
begin
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TXGameObject(Owner0) is TOSWSourcePFXEffect);
 if not (Value1) then goto Missing;
 TOSWSourcePFXEffect(Owner0).DisabledIfOwnerInvisible:=Byte(disabledifownerinvisible);
 Missing:
 ;
end;

{ $0064E478 }
function GameObjectEffectBehaviourByHandle(gohandle:Integer;const key:AnsiString):Integer;stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Owner1: Pointer;
begin
 Result := 0;
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if Owner0=nil then goto Missing;
 Owner1 := Sub_004C4BF0(Owner0.GetEffects, key);
 if (Integer(PtrInt(Owner1))<0) then goto Missing;
 Result := Owner0.GetEffects.Sub_004CCCA0(Owner1);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TXGameObject(Owner0) is TOSWSourcePFXEffect);
 if not (Value1) then goto Missing;
 TOSWSourcePFXEffect(Owner0).SetEffectScale(effectscale);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TXGameObject(Owner0) is TOSWSourcePFXEffect);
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
 Owner1 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, Sub_00705944.Sub_00705D38, managername, key);
 Value2 := (TObject(Owner1) is TOSWSourcePFXEffect);
 if not (Value2) then goto Missing;
 TOSWParticleFXEffect(Owner1).SetEffectScale(effectscale);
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
begin Player := Sub_00705944.Sub_00706180(PlayerHandle);
if Player<>nil then Result := Integer(PtrInt(TXPlayer(Player).Sub_0078E3F4(Name)))else Result := 0;
end;

{ $0064E6B4 }
function GetGameObjectHandleByIndex(Index,PlayerHandle:Integer):Integer;
stdcall;
var
  Player: Pointer;
begin Player := Sub_00705944.Sub_00706180(PlayerHandle);
if Player<>nil then Result := Integer(PtrInt(TXPlayer(Player).Sub_0078E3E8(Index)))else Result := 0;
end;

{ $0064E6E0 }
function GetGameObjectIndexByHandle(gohandle:Integer):Integer;stdcall;
label
  Missing,Branch1;
var
  Value0: TXGameObject;
begin
 Value0 := Sub_00705944.Sub_00706090(gohandle);
 if (Value0=nil) then goto Missing;
 Result := Sub_0078EDF8(Value0.OwnerPlayer, Value0);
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
 Sub_00761BF8(Sub_00705944.F4C.Resource.F90, Sub_00705944.Sub_00705D38, libsourcename, key);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if Owner0<>nil then begin
 Owner1 := Sub_0076046C(Sub_00705944.F4C.Resource.PFXCollection, managername);
 if Owner1<>nil then begin
 if (Owner1.GetPFXType<>1) then goto Missing;
 Value2 := Sub_00888A38(Owner0, key);
 Result := (Value2<>nil);
 goto Branch8;
 Missing:
 if (Owner1.GetPFXType<>2) then goto Branch1;
 Value3 := Sub_00885498(Owner0, key);
 Result := (Value3<>nil);
 goto Branch8;
 Branch1:
 if (Owner1.GetPFXType<>3) then goto Branch2;
 Value4 := Owner0.Sub_008819AC(key);
 Result := (Value4<>nil);
 goto Branch8;
 Branch2:
 if (Owner1.GetPFXType<>4) then goto Branch3;
 Value5 := Sub_008813AC(Owner0, key);
 Result := (Value5<>nil);
 goto Branch8;
 Branch3:
 if (Owner1.GetPFXType<>5) then goto Branch4;
 Value6 := Sub_00879928(Owner0, key);
 Result := (Value6<>nil);
 goto Branch8;
 Branch4:
 if (Owner1.GetPFXType<>6) then goto Branch5;
 Value7 := Sub_00805484(Owner0, key);
 Result := (Value7<>nil);
 goto Branch8;
 Branch5:
 if (Owner1.GetPFXType<>7) then goto Branch6;
 Value8 := Sub_0080184C(Owner0, key);
 Result := (Value8<>nil);
 goto Branch8;
 Branch6:
 if (Owner1.GetPFXType<>8) then goto Branch7;
 Value9 := Sub_007FE3A8(Owner0, key);
 Result := (Value9<>nil);
 goto Branch8;
 Branch7:
 if (Owner1.GetPFXType<>9) then goto Branch8;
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TXGameObject(Owner0) is TOSWSourcePFXEffect);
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.CollidedTag:=tag;
end;

{ $0064EE14 }
function GetGameObjectCollidedTagByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.CollidedTag else Result := 0;
end;

{ $0064EE38 }
function GetGameObjectAnimationCycleIndexByName(gohandle:Integer;const animname:AnsiString):Integer;stdcall;
label
  Missing,Branch1;
var
  Owner0: TXGameObject;
begin
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if Owner0=nil then goto Missing;
 Result := Owner0.Sub_007CBE5C.Sub_0086EB58(animname);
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.UniqueID else Result := 0;
end;

{ $0064EEF4 }
function GetGameObjectHandleByUniqueId(uniqueid:Integer):Integer;stdcall;
begin

 Result := Sub_00705944.F4C.Players.Sub_0078FA24(uniqueid);
end;

{ $0064EF10 }
procedure ClearGameObjectsUniqId();stdcall;
begin

 TXSpacePartition(Sub_00705944.F4C.GetSpacePartition).Sub_00828630;
end;

{ $0064EF24 }
function GameObjectMakeUniqId(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := TXSpacePartition(Sub_00705944.F4C.GetSpacePartition).Sub_00828554(Obj) else Result := 0;
end;

{ $0064EF58 }
function GetGameObjectRaceNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Sub_007C7DF4 else Result := '';
end;

{ $0064EF8C }
procedure SetGameObjectMyStatesTag(astatestag:Integer);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Sub_007CEE7C(astatestag);
end;

{ $0064EFB4 }
procedure SetGameObjectStatesTagByHandle(gohandle:Integer;astatestag:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007CEE7C(astatestag);
end;

{ $0064EFD4 }
procedure SetGameObjectMyStatesTagDirect(statestag:Integer);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0808:=statestag;
end;

{ $0064EFFC }
procedure SetGameObjectStatesTagDirectByHandle(gohnd:Integer;statestag:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then Obj.Field0808:=statestag;
end;

{ $0064F020 }
function GetGameObjectMyStatesTag():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0808 else Result := 0;
end;

{ $0064F044 }
function GetGameObjectStatesTagByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0808 else Result := 0;
end;

{ $0064F068 }
function GetGameObjectMyPrevStatesTag():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0638 else Result := 0;
end;

{ $0064F08C }
function GetGameObjectPrevStatesTagByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Result := ((Sub_00705944.Sub_00705D38.Field0799 and 8)<>0);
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
 Value0 := Sub_00705944.Sub_00706090(gohandle);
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
 Value0 := Sub_00705944.Sub_00706090(gohandle);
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
 Value0 := Sub_00705944.Sub_00706090(gohnd);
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
 Value0 := Sub_00705944.Sub_00706090(gohnd);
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
 Value0 := Sub_00705944.Sub_00706090(gohnd);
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
 Value0 := Sub_00705944.Sub_00706090(gohnd);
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
 Value0 := Sub_00705944.Sub_00706090(gohnd);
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
 Sub_00705944.Sub_00705D38.AnimationController.Sub_0086FCB0(frameanimationname, randomoffsetframeanimation, 1);
 Missing:
 ;
end;

{ $0064F408 }
procedure GameObjectSetFrameAnimationByHandle(gohandle:Integer;const frameanimationname:AnsiString;randomoffsetframeanimation:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.AnimationController.Sub_0086FCB0(frameanimationname, randomoffsetframeanimation, 1);
end;

{ $0064F434 }
procedure GameObjectMySetFBFrameAnimation(const frameanimationname:AnsiString;randomoffsetframeanimation:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.AnimationController.Sub_0086FD08(frameanimationname);
end;

{ $0064F464 }
procedure GameObjectSetFBFrameAnimationByHandle(gohandle:Integer;const frameanimationname:AnsiString;randomoffsetframeanimation:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Sub_00705944.Sub_00705D38.AnimationController.Sub_0086FC3C(frameanimationname, randomoffsetframeanimation, 1);
 Missing:
 ;
end;

{ $0064F4C0 }
procedure GameObjectSwitchToFrameAnimationByHandle(gohandle:Integer;const frameanimationname:AnsiString;randomoffsetframeanimation:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.AnimationController.Sub_0086FC3C(frameanimationname, randomoffsetframeanimation, 1);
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
Sub_00705944.Sub_00705D38.AnimationController.Sub_0086FB08(Name, CycleMode, FrameMode);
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
Obj := Sub_00705944.Sub_00706090(Handle);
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
Sub_00705944.Sub_00705D38.AnimationController.Sub_0086F894(Name, CycleMode, FrameMode, FBCycleMode, FBFrameMode);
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
Obj := Sub_00705944.Sub_00706090(Handle);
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
Sub_00705944.Sub_00705D38.AnimationController.Sub_0086F770(Name, CycleMode, FrameMode);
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
Obj := Sub_00705944.Sub_00706090(Handle);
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
 Sub_00705944.Sub_00705D38.AnimationController.Sub_0086FB08(name, 0, 0);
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
 Value0 := Sub_00705944.Sub_00706090(gohandle);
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
 Sub_00705944.Sub_00705D38.AnimationController.Sub_0086F894(name, 0, 0, 0, 0);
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
 Value0 := Sub_00705944.Sub_00706090(gohandle);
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
 Sub_00705944.Sub_00705D38.AnimationController.Sub_0086F770(name, 0, 0);
 Missing:
 ;
end;

{ $0064F7FC }
procedure GameObjectSwitchToFBAnimationCyclesDefaultByHandle(Handle:Integer;
const Name:AnsiString);
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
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
Obj := Sub_00705944.Sub_00705D38;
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
Obj := Sub_00705944.Sub_00706090(Handle);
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
Obj := Sub_00705944.Sub_00705D38;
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
Obj := Sub_00705944.Sub_00706090(Handle);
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
Obj := Sub_00705944.Sub_00705D38;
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
Obj := Sub_00705944.Sub_00706090(Handle);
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
Obj := Sub_00705944.Sub_00705D38;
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
Obj := Sub_00705944.Sub_00706090(Handle);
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
if Sub_00705944.Sub_00705D48 then begin Obj := Sub_00705944.Sub_00705D38;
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
Obj := Sub_00705944.Sub_00706090(Handle);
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
if Sub_00705944.Sub_00705D48 then begin Obj := Sub_00705944.Sub_00705D38;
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
Obj := Sub_00705944.Sub_00706090(Handle);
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
begin if Sub_00705944.Sub_00705D48 then begin Obj := Sub_00705944.Sub_00705D38;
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
if(Obj<>nil)and(Obj.ObjectData.FrameAnimationProperty<>nil)then Result := Obj.ObjectData.FrameAnimationProperty.DefaultFrameAnimationCycles else Result := '';
end;

{ $0064FFF8 }
procedure GameObjectDoFastFrmAnimProgressChildrenByHandle(Handle:Integer);
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then Obj.Sub_007C4EA4(Sub_00705944.F4C.Cadencer.Sub_0050B6D4);
end;

{ $00650038 }
procedure GameObjectLocalToAbsoluteByHandle(Handle:Integer;
var X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
  V: TAffineVector;
begin Obj := Sub_00705944.Sub_00706090(Handle);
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
if(Obj<>nil)and(Obj.ObjectData.StringProperty<>nil)then Result := Obj.ObjectData.StringProperty.StringTag else Result := 0;
end;

{ $00650250 }
function GetGameObjectFrameAnimationSynchronizeOptionByHandle(Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if(Obj<>nil)and(Obj.ObjectData.FrameAnimationProperty<>nil)then Result := Obj.ObjectData.FrameAnimationProperty.FrameAnimationSynchronizeOption else Result := 0;
end;

{ $00650288 }
procedure SetGameObjectFrameAnimationSynchronizeOptionByHandle(Handle,Option:Integer);
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if(Obj<>nil)and(Obj.ObjectData.FrameAnimationProperty<>nil)then Obj.ObjectData.FrameAnimationProperty.FrameAnimationSynchronizeOption:=Byte(Option);
end;

{ $006502BC }
function GetGameObjectActorIndexByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Sub_007C749C(Obj) else Result := 0;
end;

{ $006502E0 }
procedure SetGameObjectActorIndexByHandle(gohandle:Integer;aindex:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007C74AC(aindex);
end;

{ $00650300 }
function GetGameObjectInLoadStateNameByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.ObjectData.StateMachineProperty.InLoadStateName else Result := '';
end;

{ $00650340 }
procedure SetGameObjectInLoadStateNameByHandle(gohandle:Integer;state:AnsiString);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
begin
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F68:=state;
end;

{ $006503D4 }
function GetGameObjectTrackPointOnStateExtPointReached(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F68;
end;

{ $00650404 }
procedure SetGameObjectTrackPointPresetFBAnimationByHandle(gohandle:Integer;const aanim:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F120:=aanim;
end;

{ $00650434 }
function GetGameObjectTrackPointPresetFBAnimationByHandle(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F120 else Result := '';
end;

{ $00650474 }
procedure SetGameObjectTrackPointOnStatePresetSwitchReached(gohandle:Integer;const state:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F118:=state;
end;

{ $006504A4 }
function GetGameObjectTrackPointOnStatePresetSwitchReached(gohandle:Integer):AnsiString;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F118;
end;

{ $006504D4 }
procedure SetGameObjectTrackPointExtPointEnabled(gohandle:Integer;enabled:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.Sub_007D23CC(enabled);
end;

{ $006504FC }
function GetGameObjectTrackPointExtPointEnabled(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F1C;
end;

{ $00650524 }
procedure SetGameObjectTrackPointCurrentPresetByHandle(gohandle:Integer;const apreset:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.Sub_007D2144(Sub_00705944.F4C.Resource.TrackPointLibrary.Sub_00872708(apreset));
end;

{ $00650568 }
function GetGameObjectTrackPointCurrentPresetByHandle(Handle:Integer):AnsiString;
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if(Obj<>nil)and(Obj.Field0495.FEC<>nil)then Result := Obj.Field0495.FEC^.Name;
end;

{ $006505AC }
procedure SetGameObjectTrackPointNewPresetByHandle(gohandle:Integer;const apreset:AnsiString);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.Sub_007D20F8(Sub_00705944.F4C.Resource.TrackPointLibrary.Sub_00872708(apreset));
end;

{ $006505F0 }
function GetGameObjectTrackPointNewPresetByHandle(Handle:Integer):AnsiString;
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if(Obj<>nil)and(Obj.Field0495.F11C<>nil)then Result := Obj.Field0495.F11C^.Name;
end;

{ $00650634 }
procedure SetGameObjectTrackPointPresetForceUpdate(Handle:Integer);
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if(Obj<>nil)and(Obj.Field0495.FEC<>nil)then Obj.Field0495.Sub_007D4714;
end;

{ $00650668 }
procedure SetGameObjectTrackPointExtPoint(gohandle:Integer;x:Single;y:Single;z:Single);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Vector1: TAffineVector;
begin
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if Owner0=nil then goto Missing;
 Vector1 := Sub_004A2188(x, y, z);
 Owner0.Field0495.Sub_007D23D8(Vector1);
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
 Value0 := Sub_00705944.Sub_00706090(gohandle);
 if (Value0=nil) then goto Missing;
 Value0.Field0379:=Byte(0);
 Value0.Sub_007CBA68(Byte(1));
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
 Sub_00705944.Sub_00705D38.Field0379:=Byte(0);
 Sub_00705944.Sub_00705D38.Sub_007CBA68(Byte(1));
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
if Sub_00705944.Sub_00705D48 then begin Player := Sub_00705944.Sub_00705D38.OwnerPlayer;
for I := Sub_007CE3C0(Sub_00705944.Sub_00705D38)-1 downto 0 do begin Other:=Sub_00705944.Sub_00705D38.Sub_007CE3CC(I);
OtherPlayer := Other.OwnerPlayer;
if Other.Sub_007C7EAC and(Other.CollidedTag=Tag)and((OtherPlayer=Player)or TXPlayer(Player).Sub_0078EB78(OtherPlayer))then begin if SameText(TXStateMachine(Other.ObjectData.StateMachineProperty.F10).Sub_00863E74(StateIndex), State)then Other.Sub_007CA4F8(StateIndex)else begin StateIndex := TXStateMachine(Other.ObjectData.StateMachineProperty.F10).Sub_00863C3C(State);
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := (Obj.F112<>0) else Result := False;
end;

{ $00650AB0 }
function GetGameObjectMyRayCastNormalizeFrameChanged():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := (Sub_00705944.Sub_00705D38.F112<>0) else Result := False;
end;

{ $00650AD8 }
procedure GameObjectDoRayCastNormalize(gohandle:Integer;useanimation:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Sub_00705944.Sub_00705D38.Sub_007CEF80(Sub_007C772C(Sub_00705944.Sub_00705D38), useanimation);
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
Behaviour := nil;
if Obj<>nil then Behaviour := TPcbView(Sub_004C4A80(Obj.GetBehaviours, TPcbView));
if Behaviour<>nil then Behaviour.FC:=FullProgress;
end;

{ $00650B7C }
function GetGameObjectPCBFullProgressByHandle(Handle:Integer):Boolean;
stdcall;
var
  Obj: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin Obj := Sub_00705944.Sub_00706090(Handle);
Behaviour := nil;
if Obj<>nil then Behaviour := TPcbView(Sub_004C4A80(Obj.GetBehaviours, TPcbView));
if Behaviour<>nil then Result := Behaviour.FC else Result := False;
end;

{ $00650BB8 }
function GameObjectPCBAddPOByHandle(Handle:Integer;
const Go:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin Obj := Sub_00705944.Sub_00706090(Handle);
Behaviour := nil;
if Obj<>nil then Behaviour := TPcbView(Sub_004C4A80(Obj.GetBehaviours, TPcbView));
if(Behaviour<>nil)and(Sub_00705944.Sub_00706090(Go)<>nil)then Sub_00614EA0(Behaviour, TGameObjectView(Go));
end;

{ $00650C14 }
procedure GameObjectPCBDeletePOByHandle(Handle:Integer;
const Index:Integer);
stdcall;
var
  Obj: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin Obj := Sub_00705944.Sub_00706090(Handle);
Behaviour := nil;
if Obj<>nil then Behaviour := TPcbView(Sub_004C4A80(Obj.GetBehaviours, TPcbView));
if Behaviour<>nil then Sub_00614EAC(Behaviour, Index);
end;

{ $00650C50 }
function GameObjectPCBRemovePOByHandle(Handle:Integer;
const Go:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin Obj := Sub_00705944.Sub_00706090(Handle);
Behaviour := nil;
if Obj<>nil then Behaviour := TPcbView(Sub_004C4A80(Obj.GetBehaviours, TPcbView));
if Behaviour<>nil then Sub_00614EB8(Behaviour, Go);
end;

{ $00650C90 }
procedure GameObjectPCBClearPOByHandle(Handle:Integer);
stdcall;
var
  Obj: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin Obj := Sub_00705944.Sub_00706090(Handle);
Behaviour := nil;
if Obj<>nil then Behaviour := TPcbView(Sub_004C4A80(Obj.GetBehaviours, TPcbView));
if Behaviour<>nil then Sub_00614EC4(Behaviour);
end;

{ $00650CCC }
function GameObjectPCBCountPOByHandle(Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin Obj := Sub_00705944.Sub_00706090(Handle);
Behaviour := nil;
if Obj<>nil then Behaviour := TPcbView(Sub_004C4A80(Obj.GetBehaviours, TPcbView));
if Behaviour<>nil then Result := Sub_00614ED0(Behaviour) else Result := 0;
end;

{ $00650D0C }
function GameObjectPCBIndexOfPOByHandle(Handle:Integer;
const Go:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin Obj := Sub_00705944.Sub_00706090(Handle);
Behaviour := nil;
if Obj<>nil then Behaviour := TPcbView(Sub_004C4A80(Obj.GetBehaviours, TPcbView));
if(Behaviour<>nil)and(Sub_00705944.Sub_00706090(Go)<>nil)then Result := Sub_00614ED8(Behaviour, TGameObjectView(Go))else Result := -1;
end;

{ $00650D68 }
function GameObjectPCBGetPOByHandle(Handle:Integer;
const Index:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
  Behaviour: TXProgressChildrenBehaviour;
begin Obj := Sub_00705944.Sub_00706090(Handle);
Behaviour := nil;
if Obj<>nil then Behaviour := TPcbView(Sub_004C4A80(Obj.GetBehaviours, TPcbView));
if Behaviour<>nil then Result := Integer(PtrInt(Sub_006148CC(Behaviour, Index)))else Result := 0;
end;

{ $00650DB0 }
procedure GameObjectPFXProgressModeByHandle(Handle:Integer;
const ManagerName,Key,Value:AnsiString);
stdcall;
var
  Obj: TXGameObject;
  Effect: TObject;
begin
Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin
Effect := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, Obj, ManagerName, Key);
if Effect is TSourcePFX80 then TSourcePFX80(Effect).ProgressMode:=Sub_00888B3C(Value, 0);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TXGameObject(Owner0) is TOSWSourcePFXEffect);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TXGameObject(Owner0) is TOSWSourcePFXEffect);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TXGameObject(Owner0) is TOSWSourcePFXEffect);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if TXGameObject(Owner0)=nil then goto Missing;
 Owner0 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner0), managername, key);
 Value1 := (TXGameObject(Owner0) is TOSWSourcePFXEffect);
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
if Sub_00705944.Sub_00705D48 then Obj := Sub_00705944.Sub_00705D38 else Obj := nil;
if Obj<>nil then begin
Effect := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, Obj, ManagerName, Key);
if Effect is TSourcePFX80 then TSourcePFX80(Effect).ProgressMode:=Sub_00888B3C(Value, 0);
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
 Owner1 := Sub_00705944.Sub_00705D38;
 goto Branch1;
 Missing:
 Owner1 := nil;
 Branch1:
 if TXGameObject(Owner1)=nil then goto Branch2;
 Owner1 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner1), managername, key);
 Value2 := (TXGameObject(Owner1) is TOSWSourcePFXEffect);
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
 Owner1 := Sub_00705944.Sub_00705D38;
 goto Branch1;
 Missing:
 Owner1 := nil;
 Branch1:
 if TXGameObject(Owner1)=nil then goto Branch2;
 Owner1 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner1), managername, key);
 Value2 := (TXGameObject(Owner1) is TOSWSourcePFXEffect);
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
 Owner1 := Sub_00705944.Sub_00705D38;
 goto Branch1;
 Missing:
 Owner1 := nil;
 Branch1:
 if TXGameObject(Owner1)=nil then goto Branch2;
 Owner1 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner1), managername, key);
 Value2 := (TXGameObject(Owner1) is TOSWSourcePFXEffect);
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
 Owner1 := Sub_00705944.Sub_00705D38;
 goto Branch1;
 Missing:
 Owner1 := nil;
 Branch1:
 if TXGameObject(Owner1)=nil then goto Branch2;
 Owner1 := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, TXGameObject(Owner1), managername, key);
 Value2 := (TXGameObject(Owner1) is TOSWSourcePFXEffect);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 Value1 := Owner0.Field0495.Sub_007D1CF8;
 if (Value1) then goto Missing;
 Result := 0;
 goto Branch1;
 Missing:
 Result := Owner0.Field0495.FF4;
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 Value1 := Owner0.Field0495.Sub_007D1CF8;
 if (Value1) then goto Missing;
 Result := 0;
 goto Branch1;
 Missing:
 Result := Owner0.Field0495.FF8;
 Branch1:
 ;
end;

{ $006511E0 }
procedure SetGameObjectAlignmentToFlagmanByHandle(gohandle:Integer;aenabled:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0495.F114:=aenabled;
end;

{ $00651208 }
function GetGameObjectAlignmentToFlagmanByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F114 else Result := False;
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007CF588;
end;

{ $00651514 }
procedure GameObjectTLFAnimationStop(gohandle:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007CF808;
end;

{ $00651534 }
procedure AssignTrackPointFromParent(gohandle:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin
if(Obj.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Obj.DynamicUniformsValue))then Sub_00858DB0(Sub_008590E0(Obj.DynamicUniformsValue, Index), F);
if Children then for J := 1 to Sub_004C9D90(Obj)-1 do begin
Child:=TGameObjectView(Sub_004C9D70(Obj, J));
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
if Sub_00705944.Sub_00705D48 then begin Obj := Sub_00705944.Sub_00705D38;
if Obj<>nil then begin
if(Obj.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Obj.DynamicUniformsValue))then Sub_00858DB0(Sub_008590E0(Obj.DynamicUniformsValue, Index), F);
if Children then for J := 1 to Sub_004C9D90(Obj)-1 do begin
Child:=TGameObjectView(Sub_004C9D70(Obj, J));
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
Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin
Value := Sub_004A21E8(X, Y, Z, W);
if(Obj.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Obj.DynamicUniformsValue))then Sub_00858DD4(Sub_008590E0(Obj.DynamicUniformsValue, Index), Value);
if Children then for J := 1 to Sub_004C9D90(Obj)-1 do begin
Child:=TGameObjectView(Sub_004C9D70(Obj, J));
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
if Sub_00705944.Sub_00705D48 then begin Obj := Sub_00705944.Sub_00705D38;
if Obj<>nil then begin
Value := Sub_004A21E8(X, Y, Z, W);
if(Obj.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Obj.DynamicUniformsValue))then Sub_00858DD4(Sub_008590E0(Obj.DynamicUniformsValue, Index), Value);
if Children then for J := 1 to Sub_004C9D90(Obj)-1 do begin
Child:=TGameObjectView(Sub_004C9D70(Obj, J));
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
Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin
if(Obj.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Obj.DynamicUniformsValue))then Sub_00858DB0(Sub_008590E0(Obj.DynamicUniformsValue, Index), F);
if Children then for J := 1 to Sub_004C9D90(Obj)-1 do begin
Child:=TGameObjectView(Sub_004C9D70(Obj, J));
if(Child.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Child.DynamicUniformsValue))then Sub_00858DB0(Sub_008590E0(Child.DynamicUniformsValue, Index), F);
end;
end;
end;

{ $00651948 }
function GetGameObjectUniform1fByHandle(Handle,Index:Integer):Single;
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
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
Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin
if(Obj.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Obj.DynamicUniformsValue))then TXLightShader(Sub_008590E0(Obj.DynamicUniformsValue, Index)).Sub_00858DC0(Sub_004A2144(X, Y, Z));
if Children then for J := 1 to Sub_004C9D90(Obj)-1 do begin
Child:=TGameObjectView(Sub_004C9D70(Obj, J));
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
if(Obj<>nil)and(Obj.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Obj.DynamicUniformsValue))then V := TXLightShader(Sub_008590E0(Obj.DynamicUniformsValue, Index)).Sub_00858DF0 else V := NativeUniformDefault3;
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
Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin
if(Obj.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Obj.DynamicUniformsValue))then Sub_00858DD4(Sub_008590E0(Obj.DynamicUniformsValue, Index), Sub_004A21E8(X, Y, Z, W));
if Children then for J := 1 to Sub_004C9D90(Obj)-1 do begin
Child:=TGameObjectView(Sub_004C9D70(Obj, J));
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
if(Obj<>nil)and(Obj.DynamicUniformsValue<>nil)and(Index>=0)and(Index<Sub_00859110(Obj.DynamicUniformsValue))then V := Sub_00858E04(Sub_008590E0(Obj.DynamicUniformsValue, Index)) else V := NativeUniformDefault4;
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if (Obj<>nil) and (Obj.Field0169) then Result := Obj.CollisionInertia.F34 else Result := 45.0;
end;

{ $00651CC4 }
procedure SetGameObjectCIAvoidPointMaxAngleByHandle(gohandle:Integer;maxangle:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if (Obj<>nil) and (Obj.Field0169) then Obj.CollisionInertia.F34:=maxangle;
end;

{ $00651CF4 }
function GetGameObjectCIMassByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if (Obj<>nil) and (Obj.Field0169) then Result := Obj.CollisionInertia.FC else Result := 0.0;
end;

{ $00651D30 }
procedure SetGameObjectCIMassByHandle(gohandle:Integer;mass:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if (Obj<>nil) and (Obj.Field0169) then Obj.CollisionInertia.FC:=mass;
end;

{ $00651D60 }
function GetGameObjectCIIntersectRadiusByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if (Obj<>nil) and (Obj.Field0169) then Result := Obj.CollisionInertia.F10 else Result := 0.0;
end;

{ $00651D9C }
procedure SetGameObjectCIIntersectRadiusByHandle(gohandle:Integer;radius:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if (Obj<>nil) and (Obj.Field0169) then Obj.CollisionInertia.F10:=radius;
end;

{ $00651DCC }
function GetGameObjectCIMovableByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if (Obj<>nil) and (Obj.Field0169) then Result := Obj.CollisionInertia.F8 else Result := False;
end;

{ $00651DFC }
procedure SetGameObjectCIMovableByHandle(gohandle:Integer;movable:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if (Obj<>nil) and (Obj.Field0169) then Obj.CollisionInertia.F8:=movable;
end;

{ $00651E2C }
function GetGameObjectCIMaxCollideCounterByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if (Obj<>nil) and (Obj.Field0169) then Result := Obj.CollisionInertia.F38 else Result := 0;
end;

{ $00651E5C }
procedure SetGameObjectCIMaxCollideCounterByHandle(gohandle:Integer;maxcollidecounter:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if (Obj<>nil) and (Obj.Field0169) then Obj.CollisionInertia.F38:=maxcollidecounter;
end;

{ $00651E8C }
function GetGameObjectCIMaxProcessObjectByHandle(hnd:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(hnd);
 if (Obj<>nil) and (Obj.Field0169) then Result := Obj.CollisionInertia.F40 else Result := 0;
end;

{ $00651EBC }
procedure SetGameObjectCIMaxProcessObjectByHandle(hnd:Integer;val:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(hnd);
 if (Obj<>nil) and (Obj.Field0169) then Obj.CollisionInertia.F40:=val;
end;

{ $00651EEC }
function GetGameObjectCollisionInertiaByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0169 else Result := False;
end;

{ $00651F10 }
procedure SetGameObjectCollisionInertiaByHandle(gohandle:Integer;collisioninertia:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007CFA24(collisioninertia);
end;

{ $00651F30 }
function GetGameObjectRayCastIntersectEnabledByHandle(gohnd:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then Result := Obj.Sub_007CCFF8 else Result := False;
end;

{ $00651F54 }
procedure SetGameObjectRayCastIntersectEnabledByHandle(const Handle:Integer;
Value:Boolean);
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if(Obj<>nil)and Sub_00846754(Obj.ObjectData, Obj.ObjectData.CollisionMeshProperty)then Obj.ObjectData.CollisionMeshProperty.RayCastIntersect:=Value;
end;

{ $00651F98 }
function GetGameObjectBoundingModeByHandle(const Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if(Obj<>nil)and(Obj.TagObject is TCustomBoundsView)then Result := TCustomBoundsView(Obj.TagObject).Mode else Result := 0;
end;

{ $00651FD8 }
procedure SetGameObjectBoundingModeByHandle(gohnd:Integer;val:Integer);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Value1: Boolean;
begin
 Owner0 := Sub_00705944.Sub_00706090(gohnd);
 if Owner0=nil then goto Missing;
 Value1 := (Owner0.TagObject is TXSpaceChild);
 if not (Value1) then goto Missing;
 Owner0.TagObject.Sub_0081FE6C(val);
 Owner0.TagObject.Sub_008202A0;
 Missing:
 ;
end;

{ $00652024 }
function GetGameObjectBoundingDataByHandle(const Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if(Obj<>nil)and(Obj.TagObject is TCustomBoundsView)then Result := TCustomBoundsView(Obj.TagObject).DataKind else Result := 0;
end;

{ $00652064 }
procedure SetGameObjectBoundingDataByHandle(gohnd:Integer;val:Integer);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Value1: Boolean;
begin
 Owner0 := Sub_00705944.Sub_00706090(gohnd);
 if Owner0=nil then goto Missing;
 Value1 := (Owner0.TagObject is TXSpaceChild);
 if not (Value1) then goto Missing;
 Owner0.TagObject.Sub_0081FE94(val);
 Owner0.TagObject.Sub_008202A0;
 Missing:
 ;
end;

{ $006520B0 }
function GetGameObjectBoundingSpaceByHandle(const Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if(Obj<>nil)and(Obj.TagObject is TCustomBoundsView)then Result := TCustomBoundsView(Obj.TagObject).Space else Result := 0;
end;

{ $006520F0 }
procedure SetGameObjectBoundingSpaceByHandle(gohnd:Integer;val:Integer);stdcall;
label
  Missing;
var
  Owner0: TXGameObject;
  Value1: Boolean;
begin
 Owner0 := Sub_00705944.Sub_00706090(gohnd);
 if Owner0=nil then goto Missing;
 Value1 := (Owner0.TagObject is TXSpaceChild);
 if not (Value1) then goto Missing;
 Owner0.TagObject.Sub_0081FEBC(val);
 Owner0.TagObject.Sub_008202A0;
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
  Box: TBox3;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if(Obj<>nil)and(Obj.TagObject is TCustomBoundsView)then begin Box.Min.X:=MinX;
Box.Min.Y:=MinY;
Box.Min.Z:=MinZ;
Box.Max.X:=MaxX;
Box.Max.Y:=MaxY;
Box.Max.Z:=MaxZ;
TCustomBoundsView(Obj.TagObject).SetBox(Box);
TCustomBoundsView(Obj.TagObject).Changed;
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
  Box: TBox3;
  First: TAffineVector;
  Last: TAffineVector;
  Cube: TCube;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin First := Sub_004A2144(X1, Y1, Z1);
Last := Sub_004A2144(X2, Y2, Z2);
Box.Min.X:=MinX;
Box.Min.Y:=MinY;
Box.Min.Z:=MinZ;
Box.Max.X:=MaxX;
Box.Max.Y:=MaxY;
Box.Max.Z:=MaxZ;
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
 Owner0 := Sub_00705944.Sub_00706090(gohnd);
 if Owner0=nil then goto Missing;
 Value1 := (Owner0.TagObject is TXSpaceChild);
 if not (Value1) then goto Missing;
 Owner0.TagObject.Sub_0081FF38(val);
 Owner0.TagObject.Sub_008202A0;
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
 Owner0 := Sub_00705944.Sub_00706090(gohnd);
 if Owner0=nil then goto Missing;
 Value1 := (Owner0.TagObject is TXSpaceChild);
 if not (Value1) then goto Missing;
 Selected2 := Sub_0081FFC4(Owner0.TagObject);
 Result := Boolean(Cardinal(PtrInt(Selected2)));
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
 Owner0 := Sub_00705944.Sub_00706090(gohnd);
 if Owner0=nil then goto Missing;
 Value1 := (Owner0.TagObject is TXSpaceChild);
 if not (Value1) then goto Missing;
 Owner0.TagObject.Sub_0081FF94(val);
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
 Owner0 := Sub_00705944.Sub_00706090(gohnd);
 if Owner0=nil then goto Missing;
 Value1 := (Owner0.TagObject is TXSpaceChild);
 if not (Value1) then goto Missing;
 Selected2 := Sub_00820028(Owner0.TagObject);
 Result := Boolean(Cardinal(PtrInt(Selected2)));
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
 Owner0 := Sub_00705944.Sub_00706090(gohnd);
 if Owner0=nil then goto Missing;
 Value1 := (Owner0.TagObject is TXSpaceChild);
 if not (Value1) then goto Missing;
 Owner0.TagObject.Sub_0081FFE8(val);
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
 Owner0 := Sub_00705944.Sub_00706090(gohnd);
 if Owner0=nil then goto Missing;
 Value1 := (Owner0.TagObject is TXSpaceChild);
 if not (Value1) then goto Missing;
 Selected2 := Sub_00820050(Owner0.TagObject);
 Result := Boolean(Cardinal(PtrInt(Selected2)));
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
 Owner0 := Sub_00705944.Sub_00706090(gohnd);
 if Owner0=nil then goto Missing;
 Value1 := (Owner0.TagObject is TXSpaceChild);
 if not (Value1) then goto Missing;
 Owner0.TagObject.Sub_00820030(val);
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
if (Obj<>nil)and Sub_00846754(Obj.ObjectData, Obj.ObjectData.CollisionMeshProperty)then Result := Obj.ObjectData.CollisionMeshProperty.RayCastNotifyState else Result := '';
end;

{ $00652854 }
procedure SetGameObjectRayCastNotifyStateByHandle(const Handle:Integer;
Value:AnsiString);
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if (Obj<>nil)and Sub_00846754(Obj.ObjectData, Obj.ObjectData.CollisionMeshProperty)then Obj.ObjectData.CollisionMeshProperty.RayCastNotifyState:=Value;
end;

{ $006528D0 }
function GetGameObjectCIMaxDistKoefByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Result := Obj.CollisionInertia.F14 else Result := 0.0;
end;

{ $0065290C }
procedure SetGameObjectCIMaxDistKoefByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Obj.CollisionInertia.F14:=val;
end;

{ $0065293C }
function GetGameObjectCIDeltaStepByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Result := Obj.CollisionInertia.F18 else Result := 0.0;
end;

{ $00652978 }
procedure SetGameObjectCIDeltaStepByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Obj.CollisionInertia.F18:=val;
end;

{ $006529A8 }
function GetGameObjectCIRotationSpeedByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Result := Obj.CollisionInertia.F1C else Result := 0.0;
end;

{ $006529E4 }
procedure SetGameObjectCIRotationSpeedByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Obj.CollisionInertia.F1C:=val;
end;

{ $00652A14 }
function GetGameObjectCIStuckAngleByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Result := Obj.CollisionInertia.F20 else Result := 0.0;
end;

{ $00652A50 }
procedure SetGameObjectCIStuckAngleByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Obj.CollisionInertia.F20:=val;
end;

{ $00652A80 }
function GetGameObjectCIEpsilonAngleByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Result := Obj.CollisionInertia.F24 else Result := 0.0;
end;

{ $00652ABC }
procedure SetGameObjectCIEpsilonAngleByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Obj.CollisionInertia.F24:=val;
end;

{ $00652AEC }
function GetGameObjectCIEpsilonShiftByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Result := Obj.CollisionInertia.F28 else Result := 0.0;
end;

{ $00652B28 }
procedure SetGameObjectCIEpsilonShiftByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Obj.CollisionInertia.F28:=val;
end;

{ $00652B58 }
function GetGameObjectCIEpsilonMoveByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Result := Obj.CollisionInertia.F2C else Result := 0.0;
end;

{ $00652B94 }
procedure SetGameObjectCIEpsilonMoveByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Obj.CollisionInertia.F2C:=val;
end;

{ $00652BC4 }
function GetGameObjectCIDistExtPointEpsilonByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Result := Obj.CollisionInertia.F30 else Result := 0.0;
end;

{ $00652C00 }
procedure SetGameObjectCIDistExtPointEpsilonByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if (Obj<>nil) and (Obj.Field0169) then Obj.CollisionInertia.F30:=val;
end;

{ $00652C30 }
function GetGameObjectCIBuildExtPointsByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.CollisionInertia.F3C else Result := False;
end;

{ $00652C58 }
procedure SetGameObjectCIBuildExtPointsByHandle(gohandle:Integer;build:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.CollisionInertia.F3C:=build;
end;

{ $00652C7C }
function GetGameObjectMyMoveRelativeQuarter:Integer;
stdcall;
begin if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.Sub_007D5D0C and $7F else Result := 0;
end;

{ $00652CA8 }
function GetGameObjectMoveRelativeQuarterByHandle(const Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then Result := Obj.Field0495.Sub_007D5D0C and $7F else Result := 0;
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
 Owner0 := Sub_00705944.Sub_00706090(gochild);
 Value1 := Sub_00705944.Sub_00706090(goparent);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 if (Owner0.Active=0) then goto Missing;
 if (Value1.Active=0) then goto Missing;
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := TXStateMachine(Sub_007C32EC(Obj)).Sub_00864524(index) else Result := False;
end;

{ $00653028 }
function GetGameObjectMyValueIndExisted(index:Integer):Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := TXStateMachine(Sub_007C32EC(Sub_00705944.Sub_00705D38)).Sub_00864524(index) else Result := False;
end;

{ $00653058 }
function GetGameObjectIsParent(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Active else Result := False;
end;

{ $0065307C }
procedure GameObjectMyResetDirUp;
stdcall;
var
  Obj: TXGameObject;
begin if Sub_00705944.Sub_00705D48 then begin Obj := Sub_00705944.Sub_00705D38;
if Sub_00846754(Obj.ObjectData, Obj.ObjectData.DirectionUpProperty)then begin Sub_00890CD0(Obj.Direction, Obj.ObjectData.DirectionUpProperty.DefaultDirection);
Sub_00890CD0(Obj.Up, Obj.ObjectData.DirectionUpProperty.DefaultUp);
end;
end;
end;

{ $006530D8 }
procedure GameObjectResetDirUpByHandle(const Handle:Integer);
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin if Sub_00846754(Obj.ObjectData, Obj.ObjectData.DirectionUpProperty)then begin Sub_00890CD0(Obj.Direction, Obj.ObjectData.DirectionUpProperty.DefaultDirection);
Sub_00890CD0(Obj.Up, Obj.ObjectData.DirectionUpProperty.DefaultUp);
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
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
if Sub_00705944.Sub_00705D48 then begin Obj := Sub_00705944.Sub_00705D38;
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
  Input: TAnimationState;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin Input := TAnimationState(State);
if not (Input in Obj.AnimationController.FlagsValue)then Obj.AnimationController.FlagsValue:=Obj.AnimationController.FlagsValue+[Input];
end;
end;

{ $00653304 }
procedure GameObjectAnimationControllerStatesExclude(const Handle,State:Integer);
stdcall;
var
  Obj: TXGameObject;
  Input: TAnimationState;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin Input := TAnimationState(State);
if (Input in Obj.AnimationController.FlagsValue)then Obj.AnimationController.FlagsValue:=Obj.AnimationController.FlagsValue-[Input];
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
 Value0 := Sub_00705944.Sub_00706090(gohandle);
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
  for I := C.FCount - 1 downto 0 do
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if Owner0<>nil then begin
 Value1 := Sub_004CC40C(Owner0);
 if not (Value1) then goto Missing;
 Selected2 := Sub_004C4BA0(Owner0.GetBehaviours, TXTLFAnimationChildrenBehaviour);
 goto Branch1;
 Missing:
 Selected2 := nil;
 Branch1:
 if (Selected2=nil) then goto Branch2;
 Result := Sub_006256EC(Selected2);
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
if(Obj<>nil)and Sub_004CC40C(Obj) then begin for I := Obj.GetBehaviours.FC-1 downto 0 do if Sub_004C49A8(Obj.GetBehaviours, I) is TChildrenAnimationBehaviour then begin TChildrenAnimationBehaviour(Sub_004C49A8(Obj.GetBehaviours, I)).Stop;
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
  for I := C.FCount - 1 downto 0 do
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
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then Obj.Sub_004C9DF0(val);
end;

{ $00653754 }
function GetGameObjectUseIdentityMatrix(gohnd:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then Result := Sub_004C9DE8(Obj) else Result := False;
end;

{ $00653778 }
procedure SetGameObjectUseNoChildrenRecTransformationChanged(gohnd:Integer;val:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then Obj.Sub_004C9E38(val);
end;

{ $00653798 }
function GetGameObjectUseNoChildrenRecTransformationChanged(gohnd:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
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
 Owner0 := Sub_00705944.Sub_00706090(gohandle);
 if Owner0<>nil then begin
 Value1 := Sub_004CC40C(Owner0);
 if not (Value1) then goto Missing;
 Selected2 := Sub_004C4BA0(Owner0.GetBehaviours, TXTLFAnimationBehaviour);
 goto Branch1;
 Missing:
 Selected2 := nil;
 Branch1:
 if (Selected2=nil) then goto Branch2;
 Result := Sub_00622824(Selected2);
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
if(Obj<>nil)and Sub_004CC40C(Obj) then begin for I := Obj.GetBehaviours.FC-1 downto 0 do if Sub_004C49A8(Obj.GetBehaviours, I) is TAnimationBehaviour then begin TAnimationBehaviour(Sub_004C49A8(Obj.GetBehaviours, I)).Stop;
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
 Obj := Sub_00705944.Sub_00706090(gohnd);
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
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
Obj := Sub_00705944.Sub_00706090(Handle);
Other := Sub_00705944.Sub_00706090(OtherHandle);
if(Obj<>nil)and(Other<>nil)then begin Group := Obj.Group;
if Group<>nil then Result := Group.Sub_007B372C(Sub_00890D28(Obj.Position), Sub_00890D28(Other.Position)).Sub_007B03C0;
end;
end;

{ $00653D18 }
function Sub_00653D18(N: Integer; S0C, S10: Single; B14: Boolean; B18: Byte; I1C, I20, I24, I28: Integer; B2C: Byte): Integer; stdcall;
var
  V: TAffineVector;
  W: TAffineVector;
  O: TXGameObject;
begin
  O := Sub_00705944.Sub_00706090(N);
  if O <> nil then
  begin
    Sub_004A21B4(V,  Sub_00890D28(O.Position));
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
function Sub_00653DCC(Id: Integer; X, Z: Single; Flag: Boolean; B: Byte): Integer; stdcall;
var
  O: TXGameObject;
  R: TAffineVector;
  L: Pointer;
  A: TAffineVector;
begin
  O := Sub_00705944.Sub_00706090(Id);
  if O <> nil then
  begin
    A := Sub_00890D28(O.Position);
    Sub_004A21B4(L, A);
    R := Sub_004A2188(X,  0,  Z);
    if Flag then
    begin
      Sub_00705944.F4C.Map.World.Sub_007D7524(O.CollisionData,  L,  R,  1,  0,  0,  60,  0,  0);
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Field0843:=tag;
end;

{ $00653F24 }
function GetGameObjectTagPathDataThread(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
Result := True;
if Obj<>nil then if Sub_007CE3C0(Obj)>MinCount then begin Player := Obj.OwnerPlayer;
Quarter := Obj.Field0495.Sub_007D5D0C and $7F;
for I := Sub_007CE3C0(Obj)-1 downto 0 do begin Other:=Obj.Sub_007CE3CC(I);
OtherPlayer := Other.OwnerPlayer;
if Other.Sub_007C7EAC and((OtherPlayer=Player)or TXPlayer(Player).Sub_0078EB78(OtherPlayer))and((Obj.Sub_007CC808(Other, Fov)and $7F)=Quarter)then begin Tag := Other.CollidedTag;
if(Tag<>NotTag)and((Tag>=MinTag)or((Other.Field0495.Sub_007D1824=EndPoint)and((Other.Sub_007CC808(Obj, Fov)and $7F)<>NotQuarter)))then begin Result := False;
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
begin MyObj := Sub_00705944.Sub_00706090(MyHandle);
Obj := Sub_00705944.Sub_00706090(Handle);
Result := 1;
if(MyObj<>nil)and(Obj<>nil)then begin Player := Obj.OwnerPlayer;
if Sub_007CE3C0(Obj)>MinCount then begin Quarter := Obj.Field0495.Sub_007D5D0C and $7F;
for I := Sub_007CE3C0(Obj)-1 downto 0 do begin Other:=Obj.Sub_007CE3CC(I);
OtherPlayer := Other.OwnerPlayer;
if(Other<>MyObj)and Other.Sub_007C7EAC and(Other.Field0495.Sub_007D1824=EndPoint)and((OtherPlayer=Player)or TXPlayer(Player).Sub_0078EB78(OtherPlayer))and((Obj.Sub_007CC808(Other, Fov)and $7F)=Quarter)and((Other.Sub_007CC808(Obj, Fov)and $7F)<>NotQuarter)then begin Result := 0;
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
procedure Sub_00654854(P1, P2, P3, P4, P5: Integer); stdcall;
var
  O: TXGameObject;
  M: Integer;
  K: Integer;
  S: TObject;
begin
  if Sub_00705944.Sub_00705D48 then begin
    O := Sub_00705944.Sub_00705D38;
    M := O.Field0808;
    if O.Sub_007C7EAC then begin
      K := O.CollidedTag;
      if K > 1 then begin
        O.Sub_007CEE7C(M and not P1);
        case K of
          3: TXStateMachine(Sub_00705944.F50).Sub_008638E0(P3);
          4: begin
               S := O.StateTargetObject;
               if not (S is TC007C3160) then S := nil;
               if (S <> nil) and TC007C3160(S).dep_007C7EAC then
                 TXStateMachine(Sub_00705944.F50).Sub_008638E0(P4)
               else
                 TXStateMachine(Sub_00705944.F50).Sub_008638E0(P3);
             end;
          2: begin
               S := O.StateTargetObject;
               if not (S is TC007C3160) then S := nil;
               if (S = nil) or not TC007C3160(S).dep_007C7EAC then
                 TXStateMachine(Sub_00705944.F50).Sub_008638E0(P3);
             end;
        end;
        if 1 in O.AnimationController.FlagsValue then
          O.AnimationController.FlagsValue := O.AnimationController.FlagsValue - [1];
      end;
    end else if (P2 and M) <> 0 then
      TXStateMachine(Sub_00705944.F50).Sub_008638E0(P5);
  end;
end;

{ $00654998 }
procedure Sub_00654998(P1, P2, P3, P4, P5, P6, P7: Integer); stdcall;
var
  O: TXGameObject;
  M: Integer;
  N: Integer;
  Q: TObject;
begin
  if Sub_00705944.Sub_00705D48 then
  begin
    O := Sub_00705944.Sub_00705D38;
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
              if not (Q is TC007C3160) then Q := nil;
              if (Q <> nil) and TC007C3160(Q).dep_007C7EAC then
                TXStateMachine(Sub_00705944.F50).Sub_008638E0(P5)
              else
                TXStateMachine(Sub_00705944.F50).Sub_008638E0(P4);
            end;
          2:
            begin
              Q := O.StateTargetObject;
              if not (Q is TC007C3160) then Q := nil;
              if (Q = nil) or not TC007C3160(Q).dep_007C7EAC then
                TXStateMachine(Sub_00705944.F50).Sub_008638E0(P4);
            end;
        end;
        if e1 in O.AnimationController.FlagsValue then O.AnimationController.FlagsValue := O.AnimationController.FlagsValue - [e1];
      end
      else
      begin
        if TXStateMachine(Sub_00705944.F50).Sub_008642F8(P3) <> 0 then
        begin
          TXStateMachine(Sub_00705944.F50).Sub_008638E0(P7);
          if e1 in O.AnimationController.FlagsValue then O.AnimationController.FlagsValue := O.AnimationController.FlagsValue - [e1];
        end;
      end;
    end
    else if P2 and M <> 0 then
      TXStateMachine(Sub_00705944.F50).Sub_008638E0(P6);
  end;
end;

{ $00654B20 }
procedure Sub_00654B20(Mask, P2, Lo, Hi, P5, P6, P7: Integer); stdcall;
var
  U: TXGameObject;
  Flags: Integer;
  K: Integer;
  V: Integer;
  S: TObject;
begin
  if Sub_00705944.Sub_00705D48 then
  begin
    U := Sub_00705944.Sub_00705D38;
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
              if not (S is TC007C3160) then S := nil;
              if (S <> nil) and TC007C3160(S).dep_007C7EAC then
                TXStateMachine(Sub_00705944.F50).Sub_008638E0(P6)
              else
                TXStateMachine(Sub_00705944.F50).Sub_008638E0(P5);
            end;
          2:
            begin
              S := U.StateTargetObject;
              if not (S is TC007C3160) then S := nil;
              if (S = nil) or not TC007C3160(S).dep_007C7EAC then
                TXStateMachine(Sub_00705944.F50).Sub_008638E0(P5);
            end;
        end;
        if 1 in U.AnimationController.FlagsValue then U.AnimationController.FlagsValue := U.AnimationController.FlagsValue - [1];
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
procedure Sub_00654C84(P1, P2, P3, P4, P5, P6, P7, P8, P9: Integer); stdcall;
var
  O: TXGameObject;
  M: Integer;
  N: Integer;
  X: Integer;
  Q: TObject;
begin
  if Sub_00705944.Sub_00705D48 then begin
    O := Sub_00705944.Sub_00705D38;
    if O.Sub_007C7EAC then begin
      M := O.Field0808;
      N := O.CollidedTag;
      if N > 1 then begin
        O.Sub_007CEE7C(M and not P1);
        case N of
          3: TXStateMachine(Sub_00705944.F50).Sub_008638E0(P6);
          4: begin
               Q := O.StateTargetObject;
               if not (Q is TC007C3160) then Q := nil;
               if (Q <> nil) and Q.Sub_007C7EAC then
                 TXStateMachine(Sub_00705944.F50).Sub_008638E0(P7)
               else
                 TXStateMachine(Sub_00705944.F50).Sub_008638E0(P6);
             end;
          2: begin
               Q := O.StateTargetObject;
               if not (Q is TC007C3160) then Q := nil;
               if (Q = nil) or not Q.Sub_007C7EAC then
                 TXStateMachine(Sub_00705944.F50).Sub_008638E0(P6);
             end;
        end;
        if 1 in O.AnimationController.FlagsValue then
          O.AnimationController.FlagsValue := O.AnimationController.FlagsValue - [1];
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007C8170;
end;

{ $00655208 }
procedure SetGameObjectOrientationByHandle(gohandle:Integer;up_x:Single;up_y:Single;up_z:Single;dir_x:Single;dir_y:Single;dir_z:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin Obj.Up.DirectX:=up_x;Obj.Up.DirectY:=up_y;Obj.Up.DirectZ:=up_z;Sub_00890C10(Obj.Direction, dir_x, dir_y, dir_z); end;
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Parent else Result := 0;
end;

{ $006552E8 }
procedure SetGameObjectBVTestEnabledByHandle(gohandle:Integer;val:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007CD140(val);
end;

{ $00655308 }
function GetGameObjectBVTestEnabledByHandle(gohandle:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CD0D0 else Result := False;
end;

{ $0065532C }
procedure SetGameObjectBVTestShpereRadiusByHandle(gohandle:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007CD170(val);
end;

{ $0065534C }
function GetGameObjectBVTestShpereRadiusByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Sub_007CD104 else Result := 0.0;
end;

{ $0065537C }
procedure SetGameObjectCollisionPriorityByHandle(gohandle:Integer;aprior:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Sub_007CFEBC(aprior);
end;

{ $0065539C }
function GetGameObjectCollisionPriorityByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
begin Hit := NativeUniformDefault3;
Obj := Sub_00705944.Sub_00706090(Handle);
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
  P: Pointer;
  Q: Pointer;
begin
  Result := 0;
  O := Sub_00705944.Sub_00706090(N);
  if O <> nil then
  begin
    P := Sub_00747558(Sub_00705944.F4C.WallConstructor, O.Sub_007C7D48);
    if P <> nil then
    begin
      Q := Sub_00705944.F4C.WallConstructor.Sub_007481E0(P);
      if Q <> nil then
        Result := TXCastleCollection(Q).Sub_0074B068 * TXCastleCollection(Q).Sub_0074B05C;
    end;
  end;
end;

{ $0065558C }
procedure SetGameObjectColIntMaskOptionsByHandle(const Handle:Integer;
const Test,Write:Boolean);
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin Obj.CollisionData.FOptions:=[];
if Test then Obj.CollisionData.FOptions:=Obj.CollisionData.FOptions+[cf0];
if Write then Obj.CollisionData.FOptions:=Obj.CollisionData.FOptions+[cf1];
Obj.Sub_007CBD3C;
end;
end;

{ $006555FC }
procedure SetGameObjectColIntMaskTestTypeOptionByHandle(const Handle:Integer;
const Name:AnsiString);
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin Obj.CollisionData.FTestTypeOption:=Sub_00895358(CollisionNames, Name, Obj.CollisionData.FTestTypeOption);
Obj.Sub_007CBD3C;
end;
end;

{ $00655648 }
procedure SetGameObjectColIntMaskTestPriorityOptionByHandle(const Handle:Integer;
const Name:AnsiString);
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin Obj.CollisionData.FTestPriorityOption:=Sub_00895358(PriorityNames, Name, Obj.CollisionData.FTestPriorityOption);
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
function Sub_00655884(Id1, Id2: Integer): TC; stdcall;
var
  I: Integer;
  Best: Single;
  D: Single;
  A: TXGameObject;
  B: TXPlayer;
  C: Pointer;
begin
  Result := nil;
  A := Sub_00705944.Sub_00706090(Id1);
  B := Sub_00705944.Sub_00706180(Id2);
  if (A <> nil) and (B <> nil) then
  begin
    Best := 3.4E38;
    for I := 0 to B.Sub_0078EDEC - 1 do
    begin
      C := B.Sub_0078E3E8(I);
      D := Sub_004A396C(Sub_004CA428(A),  Sub_004CA428(C));
      if D < Best then
      begin
        Best := D;
        Result := C;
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
  It: Pointer;
  I: Integer;
begin

  Result := False;
  O1 := Sub_00705944.Sub_00706090(Id1);
  O2 := Sub_00705944.Sub_00706180(Id2);
  if (O1 <> nil) and (O2 <> nil) then
  begin
    R2 := R * R;
    for I := 0 to O2.Sub_0078EDEC - 1 do
    begin
      It := O2.Sub_0078E3E8(I);
      D := Sub_004A396C(Sub_004CA428(O1),  Sub_004CA428(It));
      if D < R2 then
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin if Obj.Sub_007C330C then begin Obj.ObjectData.StateMachineProperty.DestroyStateName:=state; end; end;
end;

{ $00655AB8 }
procedure SetGameObjectPlayerHandleByHandle(const Handle,NewPlayer:Integer);
stdcall;
var
  Obj: TXGameObject;
  Player: Pointer;
begin Obj := Sub_00705944.Sub_00706090(Handle);
Player := Sub_00705944.Sub_00706180(NewPlayer);
if(Obj<>nil)and(Player<>nil)and(Obj.OwnerPlayer<>nil)then Sub_0078ED10(Obj.OwnerPlayer, Obj, Player);
end;

{ $00655B00 }
function GetGameObjectWantWallCellHandleByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F160 else Result := 0;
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
  O: TObject;
begin
  O := Sub_00705944.Sub_00706090(A1);
  if O <> nil then begin
    Result := Sub_00747558(Sub_00705944.F4C.WallConstructor, O.Sub_007C7D48);
    Result := Sub_00705944.F4C.WallConstructor.Sub_007481E0(Result);
  end else
    Result := nil;
end;

{ $00655BE8 }
function GetGameObjectActiveWallCellHandleByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Field0495.F15C else Result := 0;
end;

{ $00655C10 }
procedure GameObjectDeleteWantWallCellByHandle(gohandle:Integer);stdcall;
label
  Missing;
var
  Value0: TXGameObject;
begin
 Value0 := Sub_00705944.Sub_00706090(gohandle);
 if (Value0=nil) then goto Missing;
 Value0.Field0495.Sub_007D6E70(0);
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
  for I := C.FCount - 1 downto 0 do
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
if(Obj<>nil)and Sub_004CC40C(Obj) then for I := Obj.GetBehaviours.FC-1 downto 0 do if Sub_004C49A8(Obj.GetBehaviours, I) is TProgressStateBehaviour then Sub_004C49A8(Obj.GetBehaviours, I).Destroy;
end;

{ $00655D94 }
function GetGameObjectBVRayCastIntersectEnabledByHandle(gohandle:Integer):Boolean;stdcall;
label
  Missing;
var
  Value0: TXGameObject;
  Value1: Boolean;
begin
 Value0 := Sub_00705944.Sub_00706090(gohandle);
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
if(Obj<>nil)and Sub_00846754(Obj.ObjectData, Obj.ObjectData.CollisionMeshProperty)then Obj.ObjectData.CollisionMeshProperty.BVRayCastIntersect:=Value;
end;

{ $00655DFC }
function GetGameObjectBVUseTrackNodeByHandle(gohandle:Integer):Boolean;stdcall;
label
  Missing;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then begin if Obj.Sub_007CD02C then begin Obj.ObjectData.CollisionMeshProperty.BVUseTrackNode:=cbvusetracknode; end; end;
end;

{ $00655E74 }
function GetGameObjectIntervalFactorByHandle(gohandle:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Actor.IntervalFactor else Result := 1.0;
end;

{ $00655EAC }
procedure SetGameObjectIntervalFactorByHandle(gohandle:Integer;intervalfactor:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Actor.IntervalFactor:=intervalfactor;
end;

{ $00655ED4 }
function GetGameObjectTrackPointCorrectIntervalByHandle(gohnd:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then Result := Obj.Field0495.F108 else Result := False;
end;

{ $00655EFC }
procedure SetGameObjectTrackPointCorrectIntervalByHandle(gohnd:Integer;val:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then Obj.Field0495.F108:=val;
end;

{ $00655F24 }
function GetGameObjectStartFrameByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Actor.MaxFrameBlend else Result := 0;
end;

{ $0065609C }
procedure SetGameObjectMaxFrameBlendByHandle(gohandle:Integer;maxframeblend:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Actor.MaxFrameBlend:=maxframeblend;
end;

{ $006560C4 }
function GetGameObjectMinFrameBlendByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Actor.MinFrameBlend else Result := 0;
end;

{ $006560EC }
procedure SetGameObjectMinFrameBlendByHandle(gohandle:Integer;minframeblend:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Obj.Actor.MinFrameBlend:=minframeblend;
end;

{ $00656114 }
function GetGameObjectStartFrameBlendByHandle(gohandle:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
 if Obj<>nil then Result := Obj.Actor.Field0211 else Result := False;
end;

{ $00656534 }
procedure SetGameObjectDeferredFrameBlendByHandle(gohandle:Integer;def:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Obj := Sub_00705944.Sub_00706090(gohandle);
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
 Owner0 := Sub_00705944.Sub_00706090(gohnd);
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
 Owner0 := Sub_00705944.Sub_00706090(gohnd);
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
Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin Effect := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, Obj, Manager, Key);
if Effect is TThorEffectView then TThorEffectView(Effect).CoreBlend:=Sub_00895358(BlendNames, Name, TThorEffectView(Effect).CoreBlend);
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
Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin Effect := Sub_007609A4(Sub_00705944.F4C.Resource.PFXCollection, Obj, Manager, Key);
if Effect is TThorEffectView then TThorEffectView(Effect).GlowBlend:=Sub_00895358(BlendNames, Name, TThorEffectView(Effect).GlowBlend);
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
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then Result := Obj.Decal else Result := 0;
end;

{ $00656D64 }
procedure SetGameObjectDecalHandleByHandle(const Handle,DecalHandle:Integer);
stdcall;
var
  Obj: TXGameObject;
  Decal: TObject;
begin Decal := TObject(DecalHandle);
Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin if Obj.Decal<>nil then begin Sub_00705944.F4C.GetDecalManager.Sub_0080C7D0(Obj.Decal);
Obj.Decal:=nil;
end;
if(Decal<>nil)and(Decal is TDecalView)then begin Obj.Decal:=TDecalView(Decal);
Obj.Decal.Tag:=Obj;
Obj.Sub_007C7FE8(Obj.Position);
end;
end;
end;

{ $00656DDC }
procedure GameObjectDestroyDecalByHandle(const Handle:Integer);
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if(Obj<>nil)and(Obj.Decal<>nil)then begin Sub_00705944.F4C.GetDecalManager.Sub_0080C7D0(Obj.Decal);
Obj.Decal:=nil;
end;
end;

{ $00656E24 }
procedure GameObjectDeattachDecalByHandle(const Handle:Integer);
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if(Obj<>nil)and(Obj.Decal<>nil)then begin Obj.Decal.Tag:=nil;
Obj.Decal:=nil;
end;
end;

{ $00656E58 }
procedure GetGameObjectAbsolutePositionByHandle(const Handle:Integer;
var X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin X := Sub_004CA428(Obj)[0];
Y := Sub_004CA428(Obj)[1];
Z := Sub_004CA428(Obj)[2];
end;
end;

{ $00656EB0 }
procedure SetGameObjectAbsolutePositionByHandle(const Handle:Integer;
const X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then Obj.Sub_004CA444(Sub_004A21E8(X, Y, Z, Sub_004CA428(Obj)[3]));
end;

{ $00656EFC }
procedure GetGameObjectAbsoluteScaleByHandle(const Handle:Integer;
var X,Y,Z:Single);
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin X := Obj.Sub_004CA218[0];
Y := Obj.Sub_004CA218[1];
Z := Obj.Sub_004CA218[2];
end;
end;

{ $00656F54 }
procedure GameObjectTryRootUseNoChildrenRecTransformationByHandle(gohnd:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then Obj.Sub_007CFDA0;
end;

{ $00656F74 }
function GameObjectSetupIdentityRecTransformationByHandle(const Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Result := 0;
Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then Obj.Sub_007CFDE0(Result);
end;

{ $00656FA0 }
function GameObjectRootSetupIdentityRecTransformationByHandle(const Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Result := 0;
Obj := Sub_00705944.Sub_00706090(Handle);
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
 Value0 := Sub_00705944.Sub_00706090(hnd);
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then Obj.Field0418:=Sub_00705944.F4C.Cadencer.CurrentTime;
end;

{ $00657080 }
procedure ScriptObjectProgress(Obj: TObject);
var
  GameObject: TXGameObject;
  pt: Pointer;
begin
  GameObject := Sub_00705944.Sub_00706090(Obj);
  if GameObject <> nil then
  begin
    pt := Sub_00705944.Project.Cadencer.dep_0050B6D4;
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
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then TXSpacePartition(Sub_00705944.F4C.GetSpacePartition).Sub_00828694(Obj, newid);
end;

{ $00657148 }
function GetGameObjectCollisionMaskWidthByHandle(const Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if (Obj<>nil)and(Obj.CollisionData<>nil)and(Obj.CollisionData.FMask<>nil)then Result := Obj.CollisionData.FMask.FWidth else Result := 0;
end;

{ $00657188 }
function GetGameObjectCollisionMaskHeightByHandle(const Handle:Integer):Integer;
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
if (Obj<>nil)and(Obj.CollisionData<>nil)and(Obj.CollisionData.FMask<>nil)then Result := Obj.CollisionData.FMask.FReflect else Result := False;
end;

{ $00657264 }
procedure SetGameObjectCollisionMaskReflectByHandle(const Handle:Integer;
Value:Boolean);
stdcall;
var
  Obj: TXGameObject;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if (Obj<>nil)and(Obj.CollisionData<>nil)and(Obj.CollisionData.FMask<>nil)then Obj.CollisionData.FMask.FReflect:=Value;
end;

{ $006572A0 }
function GetGameObjectTrackPointVisibleByHandle(gohnd:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then Result := Obj.Field0495.F4 else Result := False;
end;

{ $006572C8 }
procedure SetGameObjectTrackPointVisibleByHandle(gohnd:Integer;val:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then Obj.Field0495.F4:=val;
end;

{ $006572EC }
function GetGameObjectMyTrackPointSkipPoints():Boolean;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.F168 else Result := False;
end;

{ $00657314 }
procedure SetGameObjectMyTrackPointSkipPoints(val:Boolean);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0495.F168:=val;
end;

{ $00657344 }
function GetGameObjectTrackPointSkipPointsByHandle(gohnd:Integer):Boolean;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then Result := Obj.Field0495.F168 else Result := False;
end;

{ $0065736C }
procedure SetGameObjectTrackPointSkipPointsByHandle(gohnd:Integer;val:Boolean);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then Obj.Field0495.F168:=val;
end;

{ $00657394 }
function GetGameObjectMyTrackPointSkipFactor():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.F16C else Result := 0.0;
end;

{ $006573C8 }
procedure SetGameObjectMyTrackPointSkipFactor(val:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0495.F16C:=val;
end;

{ $006573F8 }
function GetGameObjectTrackPointSkipFactorByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then Result := Obj.Field0495.F16C else Result := 0.0;
end;

{ $0065742C }
procedure SetGameObjectTrackPointSkipFactorByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then Obj.Field0495.F16C:=val;
end;

{ $00657454 }
function GetGameObjectMyTrackPointSkipEpsilon():Single;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.F170 else Result := 0.0;
end;

{ $00657488 }
procedure SetGameObjectMyTrackPointSkipEpsilon(val:Single);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0495.F170:=val;
end;

{ $006574B8 }
function GetGameObjectTrackPointSkipEpsilonByHandle(gohnd:Integer):Single;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then Result := Obj.Field0495.F170 else Result := 0.0;
end;

{ $006574EC }
procedure SetGameObjectTrackPointSkipEpsilonByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then Obj.Field0495.F170:=val;
end;

{ $00657514 }
function GetGameObjectMyTrackPointSkipQuadTree():Integer;stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Result := Sub_00705944.Sub_00705D38.Field0495.F174 else Result := 0;
end;

{ $0065753C }
procedure SetGameObjectMyTrackPointSkipQuadTree(val:Integer);stdcall;
begin

 if Sub_00705944.Sub_00705D48 then Sub_00705944.Sub_00705D38.Field0495.F174:=val;
end;

{ $0065756C }
function GetGameObjectTrackPointSkipQuadTreeByHandle(gohnd:Integer):Integer;stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then Result := Obj.Field0495.F174 else Result := 0;
end;

{ $00657594 }
procedure SetGameObjectTrackPointSkipQuadTreeByHandle(gohnd:Integer;val:Integer);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then Obj.Field0495.F174:=val;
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
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then Result := Obj.TagFloat;
end;

{ $0065771C }
procedure SetGameObjectTagFloatByHandle(gohnd:Integer;val:Single);stdcall;
var
  Obj: TXGameObject;
begin
 Obj := Sub_00705944.Sub_00706090(gohnd);
 if Obj<>nil then Obj.TagFloat:=val;
end;

{ $00657740 }
procedure GetGameObjectEulerFromMatrixByHandle(Handle:Integer;
var Turn,Pitch,Roll:Single);
stdcall;
var
  Obj: TXGameObject;
  Matrix: TMatrix4;
  Euler: TAffineVector;
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then begin Matrix := Obj.Sub_004CA134;
Sub_004A5048(Matrix);
Sub_004A70FC(Matrix, Euler, 0);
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
begin Obj := Sub_00705944.Sub_00706090(Handle);
if Obj<>nil then Result := Integer(Obj.Sub_007CCF9C)else Result := 0;
end;

{ $006577D4 }
function Sub_006577D4(S0: Integer): Integer; stdcall;
var
  T0: TOSWLibMaterial;
begin
  T0 := Sub_00705944.Sub_00706484( S0);
  if (T0 <> nil) and (T0.ShaderTexEx <> nil) then begin
Result := Sub_004EEC64(T0.ShaderTexEx);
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
  U := Sub_00705944.Sub_00706090(N);
  if (U <> nil) and Sub_00846754(U.ObjectData, U.ObjectData.ScaleProperty) then
    begin
      W0C := U.ObjectData.ScaleProperty.DefaultScale;
      W10 := U.ObjectData.ScaleProperty.F10;
      W14 := U.ObjectData.ScaleProperty.F14;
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
  Script.AddFunction(' function GetGameObjectIsParent(const gohandle: Integer): Boolean', @GetGameObjectIsParent);
  Script.AddFunction('procedure GameObjectMyResetDirUp', @GameObjectMyResetDirUp);
  Script.AddFunction('procedure GameObjectResetDirUpByHandle(const gohandle: Integer)', @GameObjectResetDirUpByHandle);
  Script.AddFunction(' function GetGameObjectChildStrExistsBaseNameByHandle(const gohandle: Integer; const csubbasename: String): Integer', @GetGameObjectChildStrExistsBaseNameByHandle);
  Script.AddFunction(' function GetGameObjectMyChildStrExistsBaseName(const csubbasename: String): Integer', @GetGameObjectMyChildStrExistsBaseName);
  Script.AddFunction('procedure GameObjectAnimationControllerStatesInclude(const gohandle, state: Integer)', @GameObjectAnimationControllerStatesInclude);
  Script.AddFunction('procedure GameObjectAnimationControllerStatesExclude(const gohandle, state: Integer)', @GameObjectAnimationControllerStatesExclude);
  Script.AddFunction(' function GameObjectAddNewChild(const gohandle: integer; const racename: string; const basename: string): Integer', @GameObjectAddNewChild);
  Script.AddFunction(' function GameObjectCreateTLFAnimationChildrenBehaviour(const gohandle, gobehhandle, gotlfhandle: Integer): Integer', @GameObjectCreateTLFAnimationChildrenBehaviour);
  Script.AddFunction(' function GetGameObjectCountInTLFAnimationChildrenBehaviour(const gohandle: Integer): Integer', @GetGameObjectCountInTLFAnimationChildrenBehaviour);
  Script.AddFunction('procedure GameObjectDestroyTLFAnimationChildrenBehaviour(const gohandle: Integer)', @GameObjectDestroyTLFAnimationChildrenBehaviour);
  Script.AddFunction(' function GameObjectCreateTLFAnimationBehaviour(const gohandle, gobehhandle, gotlfhandle: Integer): Integer', @GameObjectCreateTLFAnimationBehaviour);
  Script.AddFunction('procedure SetGameObjectMatrixByHandle(const gohandle: integer; posx, posy, posz, dirx, diry, dirz, upx, upy, upz: Float)', @SetGameObjectMatrixByHandle);
  Script.AddFunction('procedure SetGameObjectUseIdentityMatrix(const gohnd: Integer; const val: Boolean)', @SetGameObjectUseIdentityMatrix);
  Script.AddFunction(' function GetGameObjectUseIdentityMatrix(const gohnd: Integer): Boolean', @GetGameObjectUseIdentityMatrix);
  Script.AddFunction('procedure SetGameObjectUseNoChildrenRecTransformationChanged(const gohnd: Integer; const val: Boolean)', @SetGameObjectUseNoChildrenRecTransformationChanged);
  Script.AddFunction(' function GetGameObjectUseNoChildrenRecTransformationChanged(const gohnd: Integer): Boolean', @GetGameObjectUseNoChildrenRecTransformationChanged);
  Script.AddFunction(' function GetGameObjectCountInTLFAnimationBehaviour(const gohandle: Integer): Integer', @GetGameObjectCountInTLFAnimationBehaviour);
  Script.AddFunction('procedure GameObjectDestroyTLFAnimationBehaviour(const gohandle: Integer)', @GameObjectDestroyTLFAnimationBehaviour);
  Script.AddFunction('procedure GameObjectDestroyByHandle(const gohandle: Integer)', @GameObjectDestroyByHandle);
  Script.AddFunction('procedure GameObjectRequestToDestroyByHandle(const gohnd: Integer)', @GameObjectRequestToDestroyByHandle);
  Script.AddFunction(' function GameObjectGetUseableSeasonMaterialCount(const gohandle, season: Integer): Integer', @Sub_006538E8);
  Script.AddFunction(' function GameObjectIsSeasonMaterialCompatible(const gohandle, season: Integer): Boolean', @Sub_00653990);
  Script.AddFunction(' function GameObjectIsSeasonMaterialSame(const gohandle: Integer): Boolean', @Sub_00653ABC);
  Script.AddFunction('procedure GameObjectRestartAutoChildrenProperty(const gohandle: Integer)', @GameObjectRestartAutoChildrenProperty);
  Script.AddFunction(' function GetGameObjectsBetweenGroupHandle(const gohandle, targetgohandle: Integer): Integer', @GetGameObjectsBetweenGroupHandle);
  Script.AddFunction(' function GameObjectCalcPathAdvByHandle(const gohandle: Integer; const endx, endz: Float; const usethread, useclear: Boolean; const curind, skipcount, maxwavedepth: Integer; const onthreadstate: String; const calcasap: Boolean): Integer', @Sub_00653D18);
  Script.AddFunction(' function GameObjectCalcPathByHandle(const gohandle: Integer; const endx, endz: Float; usethread, useclear: Boolean): Integer', @Sub_00653DCC);
  Script.AddFunction(' function GameObjectCalcPathExtByHandle(const gohandle: Integer; const startx, startz, endx, endz: Float; usethread, useclear: Boolean): Integer', @GameObjectCalcPathExtByHandle);
  Script.AddFunction('procedure SetGameObjectTagPathDataThread(const gohandle, tag: Integer)', @SetGameObjectTagPathDataThread);
  Script.AddFunction(' function GetGameObjectTagPathDataThread(const gohandle: Integer): Integer', @GetGameObjectTagPathDataThread);
  Script.AddFunction(' function GetGameObjectDoProcessFriendsStateLogic0(const gohandle, ffov, fmycountcollidedobjects_greater, fhiscollidedtag_equal, fhiscollidedtag_gequal: Integer; fhisisendpointindex_equal: Boolean; fhisrelativequarter_notequal: Integer): Boolean', @GetGameObjectDoProcessFriendsStateLogic0);
  Script.AddFunction('procedure GameObjectDoProcessFriendsStateLogic1(const gohandle, ffov, fcoltag_equal, fcountcolobjs_greater, fgroupstackindextoincval, fcoltagtoset: Integer; const fexecutestate: String; fhisrelquart_equal, fmyrelq_equal: Integer)', @Sub_0065405C);
  Script.AddFunction('procedure GObjDoProcFrndsStLog2(const gohandle: Integer; ffov, fcoltag_equal: Integer; fisendpind_equal: Boolean; fcountcolobjs_greater, frelquart_notequal, fgrstackindtodecv, fcoltagtoset: Integer; fexecstendpind_true, fexecstendpind_false: String)', @Sub_006543D8);
  Script.AddFunction(' function GetGameObjectDoProcessFriendsStateLogic3(const myhandle, gohandle: Integer; ffov, fcountcolobjs_greater: Integer; fisendpind_equal: Boolean; frelquart_notequal: Integer): Integer', @GetGameObjectDoProcessFriendsStateLogic3);
  Script.AddFunction(' function GetGameObjectDoFindEnemyStateLogic0(const gohandle: Integer; fgameobjectstackindex, fgameobjectstackval_notequal, fgameobjectstackval_equal, fcstatestagstatemove_and, fcenummovewalk_lequal: Integer): Integer', @Sub_006547AC);
  Script.AddFunction('procedure DoGameObjectProcLogic0AnimationReachedInf(const cenumactionfight, cenumactionresurrect: Integer; const continueteststate, dofightdefence2continuestate, resurrectstate: String)', @Sub_00654854);
  Script.AddFunction('procedure DoGameObjectProcLogic0AnimationReachedInfArch(const cenumactionfight, cenumactionresurrect, cgostack_wpnstate: Integer; const continueteststate, dofightdefence2continuestate, resurrectstate, firecontinuestate: String)', @Sub_00654998);
  Script.AddFunction('procedure DoGameObjectProcLogic0AnimationReachedCav(const cenumactionfight, cgostack_action, cenummovewalk, cenummoverun: Integer; const continueteststate, dofightdefence2continuestate, dospeedcontrolstate: String)', @Sub_00654B20);
  Script.AddFunction('procedure DoGameObjectProcLogic0AnimationReachedCavArch(const cenumactionfight, cgostack_action, cgostack_wpnstate, cenummovewalk, cenummoverun: Integer; const continuetest, dofightdefence2continue, dospeedcontrol, firecontinue: String)', @Sub_00654C84);
  Script.AddFunction(' function CreatePoolGameObjectHandle(const racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float): Integer', @CreatePoolGameObjectHandle);
  Script.AddFunction('procedure FreeToPoolGameObjectHandle(gohandle: Integer)', @Sub_00654F24);
  Script.AddFunction('procedure FreeToPoolGameObjectTimeoutHandle(gohandle: Integer; Timeout: Float)', @FreeToPoolGameObjectTimeoutHandle);
  Script.AddFunction(' function GetGameObjectRaceTag(gohandle: Integer): Integer', @GetGameObjectRaceTag);
  Script.AddFunction('procedure SetGameObjectBVTestEnabledByHandle(gohandle: Integer; val: Boolean)', @SetGameObjectBVTestEnabledByHandle);
  Script.AddFunction(' function GetGameObjectBVTestEnabledByHandle(gohandle: Integer): Boolean', @GetGameObjectBVTestEnabledByHandle);
  Script.AddFunction('procedure SetGameObjectBVTestShpereRadiusByHandle(gohandle: Integer; val: Float)', @SetGameObjectBVTestShpereRadiusByHandle);
  Script.AddFunction(' function GetGameObjectBVTestShpereRadiusByHandle(gohandle: Integer): Float', @GetGameObjectBVTestShpereRadiusByHandle);
  Script.AddFunction('procedure SetGameObjectCollisionPriorityByHandle(gohandle: Integer; aprior: Integer)', @SetGameObjectCollisionPriorityByHandle);
  Script.AddFunction(' function GetGameObjectCollisionPriorityByHandle(gohandle: Integer): Integer', @GetGameObjectCollisionPriorityByHandle);
  Script.AddFunction('procedure GameObjectMyTrackPointInsert(ind: Integer; x: Float; y: Float; z: Float)', @GameObjectMyTrackPointInsert);
  Script.AddFunction('procedure GameObjectTrackPointInsertByHandle(gohandle: Integer; ind: Integer; x: Float; y: Float; z: Float)', @GameObjectTrackPointInsertByHandle);
  Script.AddFunction('procedure GameObjectTrackPointSetByHandle(gohandle: Integer; ind: Integer; x: Float; y: Float; z: Float)', @GameObjectTrackPointSetByHandle);
  Script.AddFunction('procedure GameObjectTrackPointDeleteByHandle(gohandle: Integer; ind: Integer)', @GameObjectTrackPointDeleteByHandle);
  Script.AddFunction('procedure SetGameObjectMyRuleUnCollidedExecFr(cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectMyRuleUnCollidedExecFr);
  Script.AddFunction('procedure SetGameObjectMyRuleUnCollidedExecEn(cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectMyRuleUnCollidedExecEn);
  Script.AddFunction('procedure SetGameObjectMyRuleUnCollidedExecNl(cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectMyRuleUnCollidedExecNl);
  Script.AddFunction('procedure SetGameObjectRuleUnCollidedExecFrByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectRuleUnCollidedExecFrByHandle);
  Script.AddFunction('procedure SetGameObjectRuleUnCollidedExecEnByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectRuleUnCollidedExecEnByHandle);
  Script.AddFunction('procedure SetGameObjectRuleUnCollidedExecNlByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectRuleUnCollidedExecNlByHandle);
  Script.AddFunction(' function GameObjectCheckLine(gohandle: Integer; lsx, lsz, lex, lez: Float; var resx: Float; var resz: Float): Integer', @GameObjectCheckLine);
  Script.AddFunction(' function GetWallCollidedCount(gohandle: Integer): Integer', @Sub_00655450);
  Script.AddFunction(' function GetWallMaxCollidedCount(gohandle: Integer): Integer', @Sub_006554E4);
  Script.AddFunction(' function OctreeRayCastIntersect(gohandle: Integer; rs_x, rs_y, rs_z: Float; dir_x, dir_y, dir_z: Float; var p_x, p_y, p_z: Float; var n_x, n_y, n_z: Float): Boolean', @Sub_006550B8);
  Script.AddFunction(' function OctreeRayCastIntersectChildren(gohandle: Integer; rs_x, rs_y, rs_z: Float; dir_x, dir_y, dir_z: Float; var p_x, p_y, p_z: Float; var n_x, n_y, n_z: Float): Boolean', @Sub_00655150);
  Script.AddFunction('procedure GameObjectResetFrameAnimationBlend(gohandle: Integer)', @GameObjectResetFrameAnimationBlend);
  Script.AddFunction('procedure SetGameObjectOrientationByHandle(gohandle: Integer; up_x: Float; up_y: Float; up_z: Float; dir_x: Float; dir_y: Float; dir_z: Float)', @SetGameObjectOrientationByHandle);
  Script.AddFunction('procedure GetGameObjectOrientationByHandle(gohandle: Integer; var up_x: Float; var up_y: Float; var up_z: Float; var dir_x: Float; var dir_y: Float; var dir_z: Float)', @GetGameObjectOrientationByHandle);
  Script.AddFunction(' function GetGameObjectParentHandle(gohandle: Integer): Integer', @GetGameObjectParentHandle);
  Script.AddFunction('procedure SetGameObjectColIntMaskOptionsByHandle(const gohandle: Integer; const optest, opwrite: Boolean)', @SetGameObjectColIntMaskOptionsByHandle);
  Script.AddFunction('procedure SetGameObjectColIntMaskTestTypeOptionByHandle(const gohandle: Integer; const testtypeoption: String)', @SetGameObjectColIntMaskTestTypeOptionByHandle);
  Script.AddFunction('procedure SetGameObjectColIntMaskTestPriorityOptionByHandle(const gohandle: Integer; const testpriorityoption: String)', @SetGameObjectColIntMaskTestPriorityOptionByHandle);
  Script.AddFunction('procedure SetGameObjectVisualPropertiesByHandle(const gohandle: Integer; const newrace, newbase: String)', @Sub_00655694);
  Script.AddFunction(' function GetGameObjectNearestToPlayerByHandle(const gohandle: Integer; toplayerhnd: Integer): Integer', @Sub_00655884);
  Script.AddFunction(' function GetGameObjectExistPlayerInRadiusByHandle(const gohandle, toplayerhnd: Integer; const rad: Float): Boolean', @Sub_00655930);
  Script.AddFunction('procedure GetGameObjectAxisAlignedDimensionsByHandle(const gohandle: Integer; var x, y, z: Float)', @GetGameObjectAxisAlignedDimensionsByHandle);
  Script.AddFunction(' function GetGameObjectOnStateDestroyByHandle(const gohandle: Integer): String', @GetGameObjectOnStateDestroyByHandle);
  Script.AddFunction('procedure SetGameObjectOnStateDestroyByHandle(const gohandle: Integer; const state: String)', @SetGameObjectOnStateDestroyByHandle);
  Script.AddFunction('procedure SetGameObjectPlayerHandleByHandle(const gohandle, newplayerhandle: Integer)', @SetGameObjectPlayerHandleByHandle);
  Script.AddFunction(' function GetGameObjectWantWallCellHandleByHandle(const gohandle: Integer): Integer', @GetGameObjectWantWallCellHandleByHandle);
  Script.AddFunction(' function GetGameObjectWantWallHandleByHandle(const gohandle: Integer): Integer', @GetGameObjectWantWallHandleByHandle);
  Script.AddFunction(' function GetGameObjectWallHandleByHandle(const wallhandle: Integer): Integer', @Sub_00655B5C);
  Script.AddFunction(' function GetGameObjectActiveWallCellHandleByHandle(const gohandle: Integer): Integer', @GetGameObjectActiveWallCellHandleByHandle);
  Script.AddFunction('procedure GameObjectDeleteWantWallCellByHandle(const gohandle: Integer)', @GameObjectDeleteWantWallCellByHandle);
  Script.AddFunction(' function GameObjectCreateProgressStateMachineBehaviour(const gohandle: Integer; const filescript, statename: String; const static, enabled: Boolean; const interval: Integer): Integer', @GameObjectCreateProgressStateMachineBehaviour);
  Script.AddFunction('procedure GameObjectDestroyProgressStateMachineBehaviour(const gohandle: Integer)', @GameObjectDestroyProgressStateMachineBehaviour);
  Script.AddFunction(' function GetGameObjectBVRayCastIntersectEnabledByHandle(const gohandle: Integer): Boolean', @GetGameObjectBVRayCastIntersectEnabledByHandle);
  Script.AddFunction('procedure SetGameObjectBVRayCastIntersectEnabledByHandle(const gohandle: Integer; const cenabled: Boolean)', @SetGameObjectBVRayCastIntersectEnabledByHandle);
  Script.AddFunction(' function GetGameObjectBVUseTrackNodeByHandle(const gohandle: Integer): Boolean', @GetGameObjectBVUseTrackNodeByHandle);
  Script.AddFunction('procedure SetGameObjectBVUseTrackNodeByHandle(const gohandle: Integer; const cbvusetracknode: Boolean)', @SetGameObjectBVUseTrackNodeByHandle);
  Script.AddFunction(' function GetGameObjectIntervalFactorByHandle(const gohandle: Integer): Float', @GetGameObjectIntervalFactorByHandle);
  Script.AddFunction('procedure SetGameObjectIntervalFactorByHandle(const gohandle: Integer; const intervalfactor: Float)', @SetGameObjectIntervalFactorByHandle);
  Script.AddFunction(' function GetGameObjectTrackPointCorrectIntervalByHandle(const gohnd: Integer): Boolean', @GetGameObjectTrackPointCorrectIntervalByHandle);
  Script.AddFunction('procedure SetGameObjectTrackPointCorrectIntervalByHandle(const gohnd: Integer; const val: Boolean)', @SetGameObjectTrackPointCorrectIntervalByHandle);
  Script.AddFunction(' function GetGameObjectStartFrameByHandle(const gohandle: Integer): Integer', @GetGameObjectStartFrameByHandle);
  Script.AddFunction('procedure SetGameObjectStartFrameByHandle(const gohandle, startframe: Integer)', @SetGameObjectStartFrameByHandle);
  Script.AddFunction(' function GetGameObjectEndFrameByHandle(const gohandle: Integer): Integer', @GetGameObjectEndFrameByHandle);
  Script.AddFunction('procedure SetGameObjectEndFrameByHandle(const gohandle, endframe: Integer)', @SetGameObjectEndFrameByHandle);
  Script.AddFunction(' function GetGameObjectCurrentFrameBlendByHandle(const gohandle: Integer): Integer', @GetGameObjectCurrentFrameBlendByHandle);
  Script.AddFunction('procedure SetGameObjectCurrentFrameBlendByHandle(const gohandle, currentframeblend: Integer)', @SetGameObjectCurrentFrameBlendByHandle);
  Script.AddFunction(' function GetGameObjectMaxFrameBlendByHandle(const gohandle: Integer): Integer', @GetGameObjectMaxFrameBlendByHandle);
  Script.AddFunction('procedure SetGameObjectMaxFrameBlendByHandle(const gohandle, maxframeblend: Integer)', @SetGameObjectMaxFrameBlendByHandle);
  Script.AddFunction(' function GetGameObjectMinFrameBlendByHandle(const gohandle: Integer): Integer', @GetGameObjectMinFrameBlendByHandle);
  Script.AddFunction('procedure SetGameObjectMinFrameBlendByHandle(const gohandle, minframeblend: Integer)', @SetGameObjectMinFrameBlendByHandle);
  Script.AddFunction(' function GetGameObjectStartFrameBlendByHandle(const gohandle: Integer): Integer', @GetGameObjectStartFrameBlendByHandle);
  Script.AddFunction('procedure SetGameObjectStartFrameBlendByHandle(const gohandle, startframeblend: Integer)', @SetGameObjectStartFrameBlendByHandle);
  Script.AddFunction(' function GetGameObjectEndFrameBlendByHandle(const gohandle: Integer): Integer', @GetGameObjectEndFrameBlendByHandle);
  Script.AddFunction('procedure SetGameObjectEndFrameBlendByHandle(const gohandle, endframeblend: Integer)', @SetGameObjectEndFrameBlendByHandle);
  Script.AddFunction(' function GetGameObjectOrignIntervalByHandle(const gohandle: Integer): Integer', @GetGameObjectOrignIntervalByHandle);
  Script.AddFunction('procedure SetGameObjectOrignIntervalByHandle(const gohandle, origninterval: Integer)', @SetGameObjectOrignIntervalByHandle);
  Script.AddFunction('procedure SetGameObjectCurrentFrameDeltaByHandle(const gohandle: Integer; const delta: Float)', @SetGameObjectCurrentFrameDeltaByHandle);
  Script.AddFunction(' function GetGameObjectFrameAnimationDataByHandle(const gohandle: Integer; const name: String; var startframe: Integer; var endframe: Integer): Boolean', @GetGameObjectFrameAnimationDataByHandle);
  Script.AddFunction(' function GetGameObjectAnimationCycleCountFrameByHandle(const gohandle: Integer; const name: String): Integer', @GetGameObjectAnimationCycleCountFrameByHandle);
  Script.AddFunction(' function GetGameObjectAnimationCycleLeftFrameByHandle(const gohandle: Integer): Integer', @Sub_006563E8);
  Script.AddFunction('procedure GameObjectMySwitchToFrameAnimationBlend(const name: String; const randomframe, smooth: Boolean; const minframeblend, maxframeblend: Integer)', @GameObjectMySwitchToFrameAnimationBlend);
  Script.AddFunction('procedure GameObjectSwitchToFrameAnimationBlendByHandle(const gohnd: Integer; const name: String; const randomframe, smooth: Boolean; const minframeblend, maxframeblend: Integer)', @GameObjectSwitchToFrameAnimationBlendByHandle);
  Script.AddFunction('procedure GameObjectMySwitchToAnimationCyclesBlend(const name: String; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer)', @GameObjectMySwitchToAnimationCyclesBlend);
  Script.AddFunction('procedure GameObjectSwitchToAnimationCyclesBlendByHandle(const gohnd: Integer; const name: String; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer)', @GameObjectSwitchToAnimationCyclesBlendByHandle);
  Script.AddFunction('procedure GameObjectMySwitchToFBAnimationCyclesBlend(const name: String; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer)', @GameObjectMySwitchToFBAnimationCyclesBlend);
  Script.AddFunction('procedure GameObjectSwitchToFBAnimationCyclesBlendByHandle(const gohnd: Integer; const name: String; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer)', @GameObjectSwitchToFBAnimationCyclesBlendByHandle);
  Script.AddFunction('procedure GameObjectMySwitchToTreeAnimationCyclesBlend(const name: String; const randomcycles, randomframe, randomfbcycles, randomfbframe: Boolean; const minframeblend, maxframeblend: Integer)', @GameObjectMySwitchToTreeAnimationCyclesBlend);
  Script.AddFunction('procedure GameObjectSwitchToTreeAnimationCyclesBlendByHandle(const gohnd: Integer; const name: String; const randomcycles, randomframe, randomfbcycles, randomfbframe: Boolean; const minframeblend, maxframeblend: Integer)', @GameObjectSwitchToTreeAnimationCyclesBlendByHandle);
  Script.AddFunction('procedure GameObjectMySwitchToAnimationCyclesBlendDefault(const name: String; const minframeblend, maxframeblend: Integer)', @GameObjectMySwitchToAnimationCyclesBlendDefault);
  Script.AddFunction('procedure GameObjectSwitchToAnimationCyclesBlendDefaultByHandle(const gohnd: Integer; const name: String; const minframeblend, maxframeblend: Integer)', @GameObjectSwitchToAnimationCyclesBlendDefaultByHandle);
  Script.AddFunction('procedure GameObjectMySwitchToFBAnimationCyclesBlendDefault(const name: String; const minframeblend, maxframeblend: Integer)', @GameObjectMySwitchToFBAnimationCyclesBlendDefault);
  Script.AddFunction('procedure GameObjectSwitchToFBAnimationCyclesBlendDefaultByHandle(const gohnd: Integer; const name: String; const minframeblend, maxframeblend: Integer)', @GameObjectSwitchToFBAnimationCyclesBlendDefaultByHandle);
  Script.AddFunction('procedure GameObjectMySwitchToTreeAnimationCyclesBlendDefault(const name: String; const minframeblend, maxframeblend: Integer)', @GameObjectMySwitchToTreeAnimationCyclesBlendDefault);
  Script.AddFunction('procedure GameObjectSwitchToTreeAnimationCyclesBlendDefaultByHandle(const gohnd: Integer; const name: String; const minframeblend, maxframeblend: Integer)', @GameObjectSwitchToTreeAnimationCyclesBlendDefaultByHandle);
  Script.AddFunction(' function GetGameObjectDeferredFrameBlendByHandle(const gohandle: Integer): Boolean', @GetGameObjectDeferredFrameBlendByHandle);
  Script.AddFunction('procedure SetGameObjectDeferredFrameBlendByHandle(const gohandle: Integer; const def: Boolean)', @SetGameObjectDeferredFrameBlendByHandle);
  Script.AddFunction('procedure GetGameObjectDeferredFramesByHandle(const gohandle: Integer; var defcurrentframe: Integer; var defstartframe: Integer; var defendframe: Integer)', @GetGameObjectDeferredFramesByHandle);
  Script.AddFunction('procedure SetGameObjectDeferredFramesByHandle(const gohandle: Integer; const defcurrentframe, defstartframe, defendframe: Integer)', @SetGameObjectDeferredFramesByHandle);
  Script.AddFunction(' function GameObjectGetOrCreateEffectFXSourceByHandle(const gohnd: Integer; const sourcename, key: String): Integer', @GameObjectGetOrCreateEffectFXSourceByHandle);
  Script.AddFunction(' function GameObjectGetOrCreateEffectFXManagerByHandle(const gohnd: Integer; const managername, key: String): Integer', @GameObjectGetOrCreateEffectFXManagerByHandle);
  Script.AddFunction(' function GameObjectThorFXTargetByHandle(const gohnd: Integer; const managername, key: String; const x, y, z: Float): Integer', @GameObjectThorFXTargetByHandle);
  Script.AddFunction(' function GameObjectThorFXGlowSizeByHandle(const gohnd: Integer; const managername, key: String; const glowsize: Float): Integer', @GameObjectThorFXGlowSizeByHandle);
  Script.AddFunction(' function GameObjectThorFXVibrate(const gohnd: Integer; const managername, key: String; const vibrate: Float): Integer', @GameObjectThorFXVibrate);
  Script.AddFunction(' function GameObjectThorFXInnerColor(const gohnd: Integer; const managername, key: String; const r, g, b, a: Float): Integer', @GameObjectThorFXInnerColor);
  Script.AddFunction(' function GameObjectThorFXOuterColor(const gohnd: Integer; const managername, key: String; const r, g, b, a: Float): Integer', @GameObjectThorFXOuterColor);
  Script.AddFunction(' function GameObjectThorFXCoreColor(const gohnd: Integer; const managername, key: String; const r, g, b, a: Float): Integer', @GameObjectThorFXCoreColor);
  Script.AddFunction(' function GameObjectThorFXCore(const gohnd: Integer; const managername, key: String; const core: Boolean): Integer', @GameObjectThorFXCore);
  Script.AddFunction(' function GameObjectThorFXGlow(const gohnd: Integer; const managername, key: String; const glow: Boolean): Integer', @GameObjectThorFXGlow);
  Script.AddFunction(' function GameObjectThorFXWildness(const gohnd: Integer; const managername, key: String; const wildness: Float): Integer', @GameObjectThorFXWildness);
  Script.AddFunction(' function GameObjectThorFXZWrite(const gohnd: Integer; const managername, key: String; const zwrite: Boolean): Integer', @GameObjectThorFXZWrite);
  Script.AddFunction(' function GameObjectThorFXZTest(const gohnd: Integer; const managername, key: String; const ztest: Boolean): Integer', @GameObjectThorFXZTest);
  Script.AddFunction(' function GameObjectThorFXOnCalcPointState(const gohnd: Integer; const managername, key: String; const oncalcpointstate: String): Integer', @GameObjectThorFXOnCalcPointState);
  Script.AddFunction(' function GameObjectThorFXCoreBlendingMode(const gohnd: Integer; const managername, key: String; const coreblendingmode: String): Integer', @GameObjectThorFXCoreBlendingMode);
  Script.AddFunction(' function GameObjectThorFXGlowBlendingMode(const gohnd: Integer; const managername, key: String; const glowblendingmode: String): Integer', @GameObjectThorFXGlowBlendingMode);
  Script.AddFunction(' function GetGameObjectRayCastIntersectEnabledByHandle(const gohnd: Integer): Boolean', @GetGameObjectRayCastIntersectEnabledByHandle);
  Script.AddFunction('procedure SetGameObjectRayCastIntersectEnabledByHandle(const gohnd: Integer; val: Boolean)', @SetGameObjectRayCastIntersectEnabledByHandle);
  Script.AddFunction(' function GetGameObjectBoundingModeByHandle(const gohnd: Integer): Integer', @GetGameObjectBoundingModeByHandle);
  Script.AddFunction('procedure SetGameObjectBoundingModeByHandle(const gohnd: Integer; val: Integer)', @SetGameObjectBoundingModeByHandle);
  Script.AddFunction(' function GetGameObjectBoundingDataByHandle(const gohnd: Integer): Integer', @GetGameObjectBoundingDataByHandle);
  Script.AddFunction('procedure SetGameObjectBoundingDataByHandle(const gohnd: Integer; val: Integer)', @SetGameObjectBoundingDataByHandle);
  Script.AddFunction(' function GetGameObjectBoundingSpaceByHandle(const gohnd: Integer): Integer', @GetGameObjectBoundingSpaceByHandle);
  Script.AddFunction('procedure SetGameObjectBoundingSpaceByHandle(const gohnd: Integer; val: Integer)', @SetGameObjectBoundingSpaceByHandle);
  Script.AddFunction('procedure GetGameObjectCustomBoundingAABBByHandle(const gohnd: Integer; var minx: Float; var miny: Float; var minz: Float; var maxx: Float; var maxy: Float; var maxz: Float)', @GetGameObjectCustomBoundingAABBByHandle);
  Script.AddFunction('procedure SetGameObjectCustomBoundingAABBByHandle(const gohnd: Integer; const minx, miny, minz, maxx, maxy, maxz: Float)', @SetGameObjectCustomBoundingAABBByHandle);
  Script.AddFunction(' function GetGameObjectRayCastAABBByHandle(const gohnd: Integer; x1, y1, z1, x2, y2, z2: Float): Boolean', @GetGameObjectRayCastAABBByHandle);
  Script.AddFunction(' function GetGameObjectRayCastCustAABBByHandle(const hnd: Integer; x1, y1, z1, x2, y2, z2, minx, miny, minz, maxx, maxy, maxz: Float): Boolean', @GetGameObjectRayCastCustAABBByHandle);
  Script.AddFunction(' function GetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer): Float', @GetGameObjectCustomBoundingSphereByHandle);
  Script.AddFunction('procedure SetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer; val: Float)', @SetGameObjectCustomBoundingSphereByHandle);
  Script.AddFunction(' function GetGameObjectUseCustAABBinSPByHandle(const gohnd: Integer): Boolean', @GetGameObjectUseCustAABBinSPByHandle);
  Script.AddFunction('procedure SetGameObjectUseCustAABBinSPByHandle(const gohnd: Integer; val: Boolean)', @SetGameObjectUseCustAABBinSPByHandle);
  Script.AddFunction(' function GetGameObjectUseCameraCollisionByHandle(const gohnd: Integer): Boolean', @GetGameObjectUseCameraCollisionByHandle);
  Script.AddFunction('procedure SetGameObjectUseCameraCollisionByHandle(const gohnd: Integer; val: Boolean)', @SetGameObjectUseCameraCollisionByHandle);
  Script.AddFunction(' function GetGameObjectUseNoSPCullByHandle(const gohnd: Integer): Boolean', @GetGameObjectUseNoSPCullByHandle);
  Script.AddFunction('procedure SetGameObjectUseNoSPCullByHandle(const gohnd: Integer; val: Boolean)', @SetGameObjectUseNoSPCullByHandle);
  Script.AddFunction(' function GetGameObjectUseCustTransformedByHandle(const gohnd: Integer): Boolean', @GetGameObjectUseCustTransformedByHandle);
  Script.AddFunction('procedure SetGameObjectUseCustTransformedByHandle(const gohnd: Integer; val: Boolean)', @SetGameObjectUseCustTransformedByHandle);
  Script.AddFunction(' function GetGameObjectUncollideDeltaByHandle(const gohnd: Integer): Float', @GetGameObjectUncollideDeltaByHandle);
  Script.AddFunction('procedure SetGameObjectUncollideDeltaByHandle(const gohnd: Integer; val: Float)', @SetGameObjectUncollideDeltaByHandle);
  Script.AddFunction(' function GetGameObjectRayCastUsingTLFByHandle(const gohnd: Integer): Boolean', @GetGameObjectRayCastUsingTLFByHandle);
  Script.AddFunction('procedure SetGameObjectRayCastUsingTLFByHandle(const gohnd: Integer; val: Boolean)', @SetGameObjectRayCastUsingTLFByHandle);
  Script.AddFunction(' function GetGameObjectRayCastNotifyStateByHandle(const gohnd: Integer): String', @GetGameObjectRayCastNotifyStateByHandle);
  Script.AddFunction('procedure SetGameObjectRayCastNotifyStateByHandle(const gohnd: Integer; val: String)', @SetGameObjectRayCastNotifyStateByHandle);
  Script.AddFunction(' function GetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer): Float', @GetGameObjectCIMaxDistKoefByHandle);
  Script.AddFunction('procedure SetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer; val: Float)', @SetGameObjectCIMaxDistKoefByHandle);
  Script.AddFunction(' function GetGameObjectCIDeltaStepByHandle(const gohnd: Integer): Float', @GetGameObjectCIDeltaStepByHandle);
  Script.AddFunction('procedure SetGameObjectCIDeltaStepByHandle(const gohnd: Integer; val: Float)', @SetGameObjectCIDeltaStepByHandle);
  Script.AddFunction(' function GetGameObjectCIRotationSpeedByHandle(const gohnd: Integer): Float', @GetGameObjectCIRotationSpeedByHandle);
  Script.AddFunction('procedure SetGameObjectCIRotationSpeedByHandle(const gohnd: Integer; val: Float)', @SetGameObjectCIRotationSpeedByHandle);
  Script.AddFunction(' function GetGameObjectCIStuckAngleByHandle(const gohnd: Integer): Float', @GetGameObjectCIStuckAngleByHandle);
  Script.AddFunction('procedure SetGameObjectCIStuckAngleByHandle(const gohnd: Integer; val: Float)', @SetGameObjectCIStuckAngleByHandle);
  Script.AddFunction(' function GetGameObjectCIEpsilonAngleByHandle(const gohnd: Integer): Float', @GetGameObjectCIEpsilonAngleByHandle);
  Script.AddFunction('procedure SetGameObjectCIEpsilonAngleByHandle(const gohnd: Integer; val: Float)', @SetGameObjectCIEpsilonAngleByHandle);
  Script.AddFunction(' function GetGameObjectCIEpsilonShiftByHandle(const gohnd: Integer): Float', @GetGameObjectCIEpsilonShiftByHandle);
  Script.AddFunction('procedure SetGameObjectCIEpsilonShiftByHandle(const gohnd: Integer; val: Float)', @SetGameObjectCIEpsilonShiftByHandle);
  Script.AddFunction(' function GetGameObjectCIEpsilonMoveByHandle(const gohnd: Integer): Float', @GetGameObjectCIEpsilonMoveByHandle);
  Script.AddFunction('procedure SetGameObjectCIEpsilonMoveByHandle(const gohnd: Integer; val: Float)', @SetGameObjectCIEpsilonMoveByHandle);
  Script.AddFunction(' function GetGameObjectCIDistExtPointEpsilonByHandle(const gohnd: Integer): Float', @GetGameObjectCIDistExtPointEpsilonByHandle);
  Script.AddFunction('procedure SetGameObjectCIDistExtPointEpsilonByHandle(const gohnd: Integer; val: Float)', @SetGameObjectCIDistExtPointEpsilonByHandle);
  Script.AddFunction('procedure SetGameObjectAnimationCyclesListByHandle(const gohnd: Integer; const animcycleslibname: String)', @Sub_00656C80);
  Script.AddFunction(' function GetGameObjectAnimationCyclesListByHandle(const gohnd: Integer): String', @GetGameObjectAnimationCyclesListByHandle);
  Script.AddFunction(' function GetGameObjectDecalHandleByHandle(const gohnd: Integer): Integer', @GetGameObjectDecalHandleByHandle);
  Script.AddFunction('procedure SetGameObjectDecalHandleByHandle(const gohnd, dechnd: Integer)', @SetGameObjectDecalHandleByHandle);
  Script.AddFunction('procedure GameObjectDestroyDecalByHandle(const gohnd: Integer)', @GameObjectDestroyDecalByHandle);
  Script.AddFunction('procedure GameObjectDeattachDecalByHandle(const gohnd: Integer)', @GameObjectDeattachDecalByHandle);
  Script.AddFunction('procedure GetGameObjectAbsolutePositionByHandle(const gohnd: Integer; var x: Float; var y: Float; var z: Float)', @GetGameObjectAbsolutePositionByHandle);
  Script.AddFunction('procedure SetGameObjectAbsolutePositionByHandle(const gohnd: Integer; const x, y, z: Float)', @SetGameObjectAbsolutePositionByHandle);
  Script.AddFunction('procedure GetGameObjectAbsoluteScaleByHandle(const gohnd: Integer; var x: Float; var y: Float; var z: Float)', @GetGameObjectAbsoluteScaleByHandle);
  Script.AddFunction('procedure GameObjectTryRootUseNoChildrenRecTransformationByHandle(const gohnd: Integer)', @GameObjectTryRootUseNoChildrenRecTransformationByHandle);
  Script.AddFunction(' function GameObjectSetupIdentityRecTransformationByHandle(const gohnd: Integer): Integer', @GameObjectSetupIdentityRecTransformationByHandle);
  Script.AddFunction(' function GameObjectRootSetupIdentityRecTransformationByHandle(const gohnd: Integer): Integer', @GameObjectRootSetupIdentityRecTransformationByHandle);
  Script.AddFunction(' function GetGameObjectD2ToCamByHandle(const hnd: Integer): Float', @GetGameObjectD2ToCamByHandle);
  Script.AddFunction(' function GetGameObjectProgressLastTimeByHandle(const hnd: Integer): Float', @GetGameObjectProgressLastTimeByHandle);
  Script.AddFunction('procedure GameObjectResetProgressLastTimeByHandle(const gohnd: Integer)', @GameObjectResetProgressLastTimeByHandle);
  Script.AddFunction('procedure GameObjectDoProgressByHandle(const gohnd: Integer)', @ScriptObjectProgress);
  Script.AddFunction('procedure GameObjectDoProgressDeltaByHandle(const gohnd: Integer; delta: Float)', @ScriptObjectProgressDelta);
  Script.AddFunction('procedure GameObjectChangeUniqIdByHandle(const gohnd, newid: Integer)', @GameObjectChangeUniqIdByHandle);
  Script.AddFunction(' function GetGameObjectCollisionMaskWidthByHandle(const gohnd: Integer): Integer', @GetGameObjectCollisionMaskWidthByHandle);
  Script.AddFunction(' function GetGameObjectCollisionMaskHeightByHandle(const gohnd: Integer): Integer', @GetGameObjectCollisionMaskHeightByHandle);
  Script.AddFunction(' function GetGameObjectCollisionMaskValueByHandle(const gohnd, row, col: Integer): Boolean', @GetGameObjectCollisionMaskValueByHandle);
  Script.AddFunction(' function GetGameObjectCollisionMaskReflectByHandle(const gohnd: Integer): Boolean', @GetGameObjectCollisionMaskReflectByHandle);
  Script.AddFunction('procedure SetGameObjectCollisionMaskReflectByHandle(const gohnd: Integer; val: Boolean)', @SetGameObjectCollisionMaskReflectByHandle);
  Script.AddFunction(' function GetGameObjectTrackPointVisibleByHandle(const gohnd: Integer): Boolean', @GetGameObjectTrackPointVisibleByHandle);
  Script.AddFunction('procedure SetGameObjectTrackPointVisibleByHandle(const gohnd: Integer; const val: Boolean)', @SetGameObjectTrackPointVisibleByHandle);
  Script.AddFunction(' function GetGameObjectMyTrackPointSkipPoints: Boolean', @GetGameObjectMyTrackPointSkipPoints);
  Script.AddFunction('procedure SetGameObjectMyTrackPointSkipPoints(const val: Boolean)', @SetGameObjectMyTrackPointSkipPoints);
  Script.AddFunction(' function GetGameObjectTrackPointSkipPointsByHandle(const gohnd: Integer): Boolean', @GetGameObjectTrackPointSkipPointsByHandle);
  Script.AddFunction('procedure SetGameObjectTrackPointSkipPointsByHandle(const gohnd: Integer; const val: Boolean)', @SetGameObjectTrackPointSkipPointsByHandle);
  Script.AddFunction(' function GetGameObjectMyTrackPointSkipFactor: Float', @GetGameObjectMyTrackPointSkipFactor);
  Script.AddFunction('procedure SetGameObjectMyTrackPointSkipFactor(const val: Float)', @SetGameObjectMyTrackPointSkipFactor);
  Script.AddFunction(' function GetGameObjectTrackPointSkipFactorByHandle(const gohnd: Integer): Float', @GetGameObjectTrackPointSkipFactorByHandle);
  Script.AddFunction('procedure SetGameObjectTrackPointSkipFactorByHandle(const gohnd: Integer; const val: Float)', @SetGameObjectTrackPointSkipFactorByHandle);
  Script.AddFunction(' function GetGameObjectMyTrackPointSkipEpsilon: Float', @GetGameObjectMyTrackPointSkipEpsilon);
  Script.AddFunction('procedure SetGameObjectMyTrackPointSkipEpsilon(const val: Float)', @SetGameObjectMyTrackPointSkipEpsilon);
  Script.AddFunction(' function GetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer): Float', @GetGameObjectTrackPointSkipEpsilonByHandle);
  Script.AddFunction('procedure SetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer; const val: Float)', @SetGameObjectTrackPointSkipEpsilonByHandle);
  Script.AddFunction(' function GetGameObjectMyTrackPointSkipQuadTree: Integer', @GetGameObjectMyTrackPointSkipQuadTree);
  Script.AddFunction('procedure SetGameObjectMyTrackPointSkipQuadTree(const val: Integer)', @SetGameObjectMyTrackPointSkipQuadTree);
  Script.AddFunction(' function GetGameObjectTrackPointSkipQuadTreeByHandle(const gohnd: Integer): Integer', @GetGameObjectTrackPointSkipQuadTreeByHandle);
  Script.AddFunction('procedure SetGameObjectTrackPointSkipQuadTreeByHandle(const gohnd: Integer; const val: Integer)', @SetGameObjectTrackPointSkipQuadTreeByHandle);
  Script.AddFunction(' function GetGameObjectTrackPointTagByIndexByHandle(const gohnd, index: Integer): Byte', @GetGameObjectTrackPointTagByIndexByHandle);
  Script.AddFunction('procedure SetGameObjectTrackPointTagByIndexByHandle(const gohnd, index: Integer; const val: Byte)', @SetGameObjectTrackPointTagByIndexByHandle);
  Script.AddFunction(' function GetTrackPointAddTraceDist: Float', @GetTrackPointAddTraceDist);
  Script.AddFunction('procedure SetTrackPointAddTraceDist(dist: Float)', @SetTrackPointAddTraceDist);
  Script.AddFunction('procedure SetGameObjectRotationDampingByHandle(hnd: Integer; constant, linear, quadratic: Float)', @SetGameObjectRotationDampingByHandle);
  Script.AddFunction('procedure SetGameObjectTranslationDampingByHandle(hnd: Integer; constant, linear, quadratic: Float)', @SetGameObjectTranslationDampingByHandle);
  Script.AddFunction('procedure SetGameObjectTurnSpeedByHandle(hnd: Integer; speed: Float)', @SetGameObjectTurnSpeedByHandle);
  Script.AddFunction(' function GetGameObjectTagFloatByHandle(const gohnd: Integer): Float', @GetGameObjectTagFloatByHandle);
  Script.AddFunction('procedure SetGameObjectTagFloatByHandle(const gohnd: Integer; const val: Float)', @SetGameObjectTagFloatByHandle);
  Script.AddFunction('procedure GetGameObjectEulerFromMatrixByHandle(const gohnd: Integer; var turn, pitch, roll: Float)', @GetGameObjectEulerFromMatrixByHandle);
  Script.AddFunction(' function GetGameObjectLibMaterialByHandle(const gohnd: Integer): Integer', @GetGameObjectLibMaterialByHandle);
  Script.AddFunction(' function GetLibMaterialShaderTexExCount(const mathnd: Integer): Integer', @Sub_006577D4);
  Script.AddFunction(' function GetLibMaterialTextureFormat(const mathnd: Integer): Integer', @GetLibMaterialTextureFormat);
end;

{ $00633498 }
procedure RegisterGameObjects(Script: TDSUnit);
begin
  Script.AddFunction(' function GetGameObjectFrameAnimationNameByHandle(gohandle: Integer): String', @GetGameObjectFrameAnimationNameByHandle);
  Script.AddFunction(' function GetGameObjectMyFrameAnimationName(): String', @GetGameObjectMyFrameAnimationName);
  Script.AddFunction(' function GameObjectGetMyActorName(): String', @GameObjectGetMyActorName);
  Script.AddFunction(' function GameObjectGetActorNameByHandle(gohandle: Integer): String', @GameObjectGetActorNameByHandle);
  Script.AddFunction('procedure SetGameObjectMyActorName(const actorname: String)', @SetGameObjectMyActorName);
  Script.AddFunction('procedure SetGameObjectActorNameByHandle(gohandle: Integer; const actorname: String)', @SetGameObjectActorNameByHandle);
  Script.AddFunction(' function GetGameObjectMyCurrentFrame(): Integer', @GetGameObjectMyCurrentFrame);
  Script.AddFunction(' function GetGameObjectCurrentFrameByHandle(gohandle: Integer): Integer', @GetGameObjectCurrentFrameByHandle);
  Script.AddFunction('procedure SetGameObjectMyCurrentFrame(currentframe: Integer)', @SetGameObjectMyCurrentFrame);
  Script.AddFunction('procedure SetGameObjectCurrentFrameByHandle(gohandle: Integer; currentframe: Integer)', @SetGameObjectCurrentFrameByHandle);
  Script.AddFunction(' function GetGameObjectMyAnimationMode(): String', @GetGameObjectMyAnimationMode);
  Script.AddFunction(' function GetGameObjectAnimationModeByHandle(gohandle: Integer): String', @GetGameObjectAnimationModeByHandle);
  Script.AddFunction('procedure SetGameObjectMyAnimationMode(const animationmode: String)', @SetGameObjectMyAnimationMode);
  Script.AddFunction('procedure SetGameObjectAnimationModeByHandle(gohandle: Integer; const animationmode: String)', @SetGameObjectAnimationModeByHandle);
  Script.AddFunction(' function GetGameObjectAnimationModeIntByHandle(hnd: Integer): Integer', @GetGameObjectAnimationModeIntByHandle);
  Script.AddFunction('procedure SetGameObjectAnimationModeIntByHandle(hnd, mode: Integer)', @SetGameObjectAnimationModeIntByHandle);
  Script.AddFunction(' function GetGameObjectMyMaterialName(): String', @GetGameObjectMyMaterialName);
  Script.AddFunction(' function GetGameObjectMaterialNameByHandle(gohandle: Integer): String', @GetGameObjectMaterialNameByHandle);
  Script.AddFunction('procedure SetGameObjectMyMaterialName(const materialname: String)', @SetGameObjectMyMaterialName);
  Script.AddFunction('procedure SetGameObjectMaterialNameByHandle(gohandle: Integer; const materialname: String)', @SetGameObjectMaterialNameByHandle);
  Script.AddFunction(' function GetGameObjectMyAnimationCycleName(): String', @GetGameObjectMyAnimationCycleName);
  Script.AddFunction(' function GetGameObjectAnimationCycleNameByHandle(gohandle: Integer): String', @GetGameObjectAnimationCycleNameByHandle);
  Script.AddFunction(' function GetGameObjectMyAnimationControlerEnabled(): Boolean', @GetGameObjectMyAnimationControlerEnabled);
  Script.AddFunction(' function GetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer): Boolean', @GetGameObjectAnimationControlerEnabledByHandle);
  Script.AddFunction('procedure SetGameObjectMyAnimationControlerEnabled(enabled: Boolean)', @SetGameObjectMyAnimationControlerEnabled);
  Script.AddFunction('procedure SetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer; enabled: Boolean)', @SetGameObjectAnimationControlerEnabledByHandle);
  Script.AddFunction(' function GetGameObjectMyPlayerName(): String', @GetGameObjectMyPlayerName);
  Script.AddFunction(' function GetGameObjectMyCustomName(): String', @GetGameObjectMyCustomName);
  Script.AddFunction(' function GetGameObjectMyHandle(): Integer', @GetGameObjectMyHandle);
  Script.AddFunction(' function GetGameObjectMyStateMachineActive(): Boolean', @GetGameObjectMyStateMachineActive);
  Script.AddFunction(' function GetGameObjectStateMachineActiveByHandle(gohandle: Integer): Boolean', @GetGameObjectStateMachineActiveByHandle);
  Script.AddFunction('procedure SetGameObjectMyStateMachineActive(active: Boolean)', @SetGameObjectMyStateMachineActive);
  Script.AddFunction('procedure SetGameObjectStateMachineActiveByHandle(gohandle: Integer; active: Boolean)', @SetGameObjectStateMachineActiveByHandle);
  Script.AddFunction(' function GetGameObjectMyTrackPointMovementMode(): String', @GetGameObjectMyTrackPointMovementMode);
  Script.AddFunction(' function GetGameObjectTrackPointMovementModeByHandle(gohandle: Integer): String', @GetGameObjectTrackPointMovementModeByHandle);
  Script.AddFunction(' function GetGameObjectMyTrackPointMovementModeInt(): Integer', @GetGameObjectMyTrackPointMovementModeInt);
  Script.AddFunction(' function GetGameObjectTrackPointMovementModeIntByHandle(gohandle: Integer): Integer', @GetGameObjectTrackPointMovementModeIntByHandle);
  Script.AddFunction('procedure SetGameObjectMyTrackPointMovementMode(const movementmode: String)', @SetGameObjectMyTrackPointMovementMode);
  Script.AddFunction('procedure SetGameObjectTrackPointMovementModeByHandle(gohandle: Integer; const movementmode: String)', @SetGameObjectTrackPointMovementModeByHandle);
  Script.AddFunction(' function GetGameObjectMyTrackPointCurrentPointIndex(): Integer', @GetGameObjectMyTrackPointCurrentPointIndex);
  Script.AddFunction(' function GetGameObjectTrackPointCurrentPointIndexByHandle(gohandle: Integer): Integer', @GetGameObjectTrackPointCurrentPointIndexByHandle);
  Script.AddFunction('procedure SetGameObjectMyTrackPointCurrentPointIndex(currentpointindex: Integer)', @SetGameObjectMyTrackPointCurrentPointIndex);
  Script.AddFunction('procedure SetGameObjectTrackPointCurrentPointIndexByHandle(gohandle: Integer; currentpointindex: Integer)', @SetGameObjectTrackPointCurrentPointIndexByHandle);
  Script.AddFunction(' function GetGameObjectMyTrackPointAnimationNameMove(): String', @GetGameObjectMyTrackPointAnimationNameMove);
  Script.AddFunction(' function GetGameObjectTrackPointAnimationNameMoveByHandle(gohandle: Integer): String', @GetGameObjectTrackPointAnimationNameMoveByHandle);
  Script.AddFunction('procedure SetGameObjectMyTrackPointAnimationNames(const animationnamemove: String; const animationnamestand: String)', @SetGameObjectMyTrackPointAnimationNames);
  Script.AddFunction('procedure SetGameObjectTrackPointAnimationNamesByHandle(gohandle: Integer; const animationnamemove: String; const animationnamestand: String)', @SetGameObjectTrackPointAnimationNamesByHandle);
  Script.AddFunction(' function GetGameObjectMyTrackPointAnimationNameStand(): String', @GetGameObjectMyTrackPointAnimationNameStand);
  Script.AddFunction(' function GetGameObjectTrackPointAnimationNameStandByHandle(gohandle: Integer): String', @GetGameObjectTrackPointAnimationNameStandByHandle);
  Script.AddFunction(' function GetGameObjectMyTrackPointUseAnimationCycles(): Boolean', @GetGameObjectMyTrackPointUseAnimationCycles);
  Script.AddFunction(' function GetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle: Integer): Boolean', @GetGameObjectTrackPointUseAnimationCyclesByHandle);
  Script.AddFunction('procedure SetGameObjectMyTrackPointUseAnimationCycles(useanimationcycles: Boolean)', @SetGameObjectMyTrackPointUseAnimationCycles);
  Script.AddFunction('procedure SetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle: Integer; useanimationcycles: Boolean)', @SetGameObjectTrackPointUseAnimationCyclesByHandle);
  Script.AddFunction(' function GetGameObjectMyTrackPointStartPointIndex(): Integer', @GetGameObjectMyTrackPointStartPointIndex);
  Script.AddFunction(' function GetGameObjectTrackPointStartPointIndexByHandle(gohandle: Integer): Integer', @GetGameObjectTrackPointStartPointIndexByHandle);
  Script.AddFunction(' function GetGameObjectMyTrackPointEndPointIndex(): Integer', @GetGameObjectMyTrackPointEndPointIndex);
  Script.AddFunction(' function GetGameObjectTrackPointEndPointIndexByHandle(gohandle: Integer): Integer', @GetGameObjectTrackPointEndPointIndexByHandle);
  Script.AddFunction('procedure SetGameObjectTrackPointRaycastArrow(gohandle: Integer; araycast: Boolean)', @SetGameObjectTrackPointRaycastArrow);
  Script.AddFunction(' function GetGameObjectTrackPointRaycastArrow(gohandle: Integer): Boolean', @GetGameObjectTrackPointRaycastArrow);
  Script.AddFunction('procedure GameObjectMyTrackPointClear()', @GameObjectMyTrackPointClear);
  Script.AddFunction('procedure GameObjectTrackPointClearByHandle(gohandle: Integer)', @GameObjectTrackPointClearByHandle);
  Script.AddFunction('procedure GameObjectMyTrackPointAdd(x: Float; y: Float; z: Float)', @GameObjectMyTrackPointAdd);
  Script.AddFunction('procedure GameObjectTrackPointAddByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @GameObjectTrackPointAddByHandle);
  Script.AddFunction(' function GetGameObjectMyPositionX(): Float', @GetGameObjectMyPositionX);
  Script.AddFunction(' function GetGameObjectMyPositionY(): Float', @GetGameObjectMyPositionY);
  Script.AddFunction(' function GetGameObjectMyPositionZ(): Float', @GetGameObjectMyPositionZ);
  Script.AddFunction(' function GetGameObjectPositionYByHandle(gohandle: Integer): Float', @GetGameObjectPositionYByHandle);
  Script.AddFunction(' function GetGameObjectPositionZByHandle(gohandle: Integer): Float', @GetGameObjectPositionZByHandle);
  Script.AddFunction(' function GetGameObjectBoundingSphereByHandle(gohandle: Integer): Float', @GetGameObjectBoundingSphereByHandle);
  Script.AddFunction('procedure GetGameObjectTLFTransformedPositionZByHandle(gohandle: Integer; var x, y, z: Float)', @GetGameObjectTLFTransformedPositionZByHandle);
  Script.AddFunction('procedure GetGameObjectTLFTransformedPositionLocalByHandle(gohnd: Integer; var x, y, z: Float)', @GetGameObjectTLFTransformedPositionLocalByHandle);
  Script.AddFunction('procedure GetGameObjectTLFPositionByHandle(gohnd: Integer; var x, y, z: Float)', @GetGameObjectTLFPositionByHandle);
  Script.AddFunction('procedure GetGameObjectVectorTransformByHandle(gohnd: Integer; var x, y, z: Float)', @GetGameObjectVectorTransformByHandle);
  Script.AddFunction('procedure GetGameObjectAbsoluteVectorTransformByHandle(gohnd: Integer; var x, y, z: Float)', @GetGameObjectAbsoluteVectorTransformByHandle);
  Script.AddFunction('procedure SetGameObjectMyPosition(x: Float; y: Float; z: Float)', @SetGameObjectMyPosition);
  Script.AddFunction('procedure SetGameObjectPositionByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @SetGameObjectPositionByHandle);
  Script.AddFunction('procedure GameObjectMyVirtualMove(distance: Float)', @GameObjectMyVirtualMove);
  Script.AddFunction('procedure GameObjectVirtualMoveByHandle(gohandle: Integer; distance: Float)', @GameObjectVirtualMoveByHandle);
  Script.AddFunction('procedure GameObjectVirtualTurnByHandle(gohandle: Integer; angle: Float)', @GameObjectVirtualTurnByHandle);
  Script.AddFunction('procedure GameObjectMyVirtualTurn(angle: Float)', @GameObjectMyVirtualTurn);
  Script.AddFunction('procedure GameObjectMyLift(distance: Float)', @GameObjectMyLift);
  Script.AddFunction('procedure GameObjectLiftByHandle(gohandle: Integer; distance: Float)', @GameObjectLiftByHandle);
  Script.AddFunction('procedure GameObjectMyMove(distance: Float)', @GameObjectMyMove);
  Script.AddFunction('procedure GameObjectMoveByHandle(gohandle: Integer; distance: Float)', @GameObjectMoveByHandle);
  Script.AddFunction('procedure GameObjectMyTranslate(tx: Float; ty: Float; tz: Float)', @GameObjectMyTranslate);
  Script.AddFunction('procedure GameObjectTranslateByHandle(gohandle: Integer; tx: Float; ty: Float; tz: Float)', @GameObjectTranslateByHandle);
  Script.AddFunction('procedure GameObjectMyMoveAround(pitchdelta: Float; turndelta: Float; anx: Float; any: Float; anz: Float)', @GameObjectMyMoveAround);
  Script.AddFunction('procedure GameObjectMoveAroundByHandle(gohandle: Integer; pitchdelta: Float; turndelta: Float; anx: Float; any: Float; anz: Float)', @GameObjectMoveAroundByHandle);
  Script.AddFunction('procedure GameObjectMyPitch(angle: Float)', @GameObjectMyPitch);
  Script.AddFunction('procedure GameObjectPitchByHandle(gohandle: Integer; angle: Float)', @GameObjectPitchByHandle);
  Script.AddFunction('procedure GameObjectMyRoll(angle: Float)', @GameObjectMyRoll);
  Script.AddFunction('procedure GameObjectRollByHandle(gohandle: Integer; angle: Float)', @GameObjectRollByHandle);
  Script.AddFunction('procedure GameObjectMyTurn(angle: Float)', @GameObjectMyTurn);
  Script.AddFunction('procedure GameObjectTurnByHandle(gohandle: Integer; angle: Float)', @GameObjectTurnByHandle);
  Script.AddFunction('procedure GameObjectMyResetRotations()', @GameObjectMyResetRotations);
  Script.AddFunction('procedure GameObjectResetRotationsByHandle(gohandle: Integer)', @GameObjectResetRotationsByHandle);
  Script.AddFunction('procedure GameObjectMyResetAndPitchTurnRoll(degx: Float; degy: Float; degz: Float)', @GameObjectMyResetAndPitchTurnRoll);
  Script.AddFunction('procedure GameObjectResetAndPitchTurnRollByHandle(gohandle: Integer; degx: Float; degy: Float; degz: Float)', @GameObjectResetAndPitchTurnRollByHandle);
  Script.AddFunction('procedure GameObjectMyRotateAbsolute(rx: Float; ry: Float; rz: Float)', @GameObjectMyRotateAbsolute);
  Script.AddFunction('procedure GameObjectRotateAbsoluteByHandle(gohandle: Integer; rx: Float; ry: Float; rz: Float)', @GameObjectRotateAbsoluteByHandle);
  Script.AddFunction('procedure GameObjectMySlide(distance: Float)', @GameObjectMySlide);
  Script.AddFunction('procedure GameObjectSlideByHandle(gohandle: Integer; distance: Float)', @GameObjectSlideByHandle);
  Script.AddFunction('procedure GameObjectMyPointTo(px: Float; py: Float; pz: Float; upx: Float; upy: Float; upz: Float)', @GameObjectMyPointTo);
  Script.AddFunction('procedure GameObjectPointToByHandle(gohandle: Integer; px: Float; py: Float; pz: Float; upx: Float; upy: Float; upz: Float)', @GameObjectPointToByHandle);
  Script.AddFunction(' function GetGameObjectMyPitchAngle(): Float', @GetGameObjectMyPitchAngle);
  Script.AddFunction(' function GetGameObjectPitchAngleByHandle(gohandle: Integer): Float', @GetGameObjectPitchAngleByHandle);
  Script.AddFunction('procedure SetGameObjectMyPitchAngle(pitchangle: Float)', @SetGameObjectMyPitchAngle);
  Script.AddFunction('procedure SetGameObjectPitchAngleByHandle(gohandle: Integer; pitchangle: Float)', @SetGameObjectPitchAngleByHandle);
  Script.AddFunction(' function GetGameObjectMyRollAngle(): Float', @GetGameObjectMyRollAngle);
  Script.AddFunction(' function GetGameObjectRollAngleByHandle(gohandle: Integer): Float', @GetGameObjectRollAngleByHandle);
  Script.AddFunction('procedure SetGameObjectMyRollAngle(rollangle: Float)', @SetGameObjectMyRollAngle);
  Script.AddFunction('procedure SetGameObjectRollAngleByHandle(gohandle: Integer; rollangle: Float)', @SetGameObjectRollAngleByHandle);
  Script.AddFunction(' function GetGameObjectMyTurnAngle(): Float', @GetGameObjectMyTurnAngle);
  Script.AddFunction(' function GetGameObjectTurnAngleByHandle(gohandle: Integer): Float', @GetGameObjectTurnAngleByHandle);
  Script.AddFunction('procedure SetGameObjectMyTurnAngle(turnangle: Float)', @SetGameObjectMyTurnAngle);
  Script.AddFunction('procedure SetGameObjectTurnAngleByHandle(gohandle: Integer; turnangle: Float)', @SetGameObjectTurnAngleByHandle);
  Script.AddFunction(' function GetGameObjectMyScaleX(): Float', @GetGameObjectMyScaleX);
  Script.AddFunction(' function GetGameObjectScaleXByHandle(gohandle: Integer): Float', @GetGameObjectScaleXByHandle);
  Script.AddFunction(' function GetGameObjectMyScaleY(): Float', @GetGameObjectMyScaleY);
  Script.AddFunction(' function GetGameObjectScaleYByHandle(gohandle: Integer): Float', @GetGameObjectScaleYByHandle);
  Script.AddFunction(' function GetGameObjectMyScaleZ(): Float', @GetGameObjectMyScaleZ);
  Script.AddFunction(' function GetGameObjectScaleZByHandle(gohandle: Integer): Float', @GetGameObjectScaleZByHandle);
  Script.AddFunction('procedure SetGameObjectMyScale(x: Float; y: Float; z: Float)', @SetGameObjectMyScale);
  Script.AddFunction('procedure SetGameObjectScaleByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @SetGameObjectScaleByHandle);
  Script.AddFunction(' function GetGameObjectMyTrackPointMoveStepInterval(): Integer', @GetGameObjectMyTrackPointMoveStepInterval);
  Script.AddFunction(' function GetGameObjectTrackPointMoveStepIntervalByHandle(gohandle: Integer): Integer', @GetGameObjectTrackPointMoveStepIntervalByHandle);
  Script.AddFunction('procedure SetGameObjectTrackPointMoveStepIntervalByHandle(gohandle: Integer; movestepinterval: Integer)', @SetGameObjectTrackPointMoveStepIntervalByHandle);
  Script.AddFunction(' function GetGameObjectPositionXByHandle(gohandle: Integer): Float', @GetGameObjectPositionXByHandle);
  Script.AddFunction('procedure SetGameObjectMyTrackPointMoveStepInterval(movestepinterval: Integer)', @SetGameObjectMyTrackPointMoveStepInterval);
  Script.AddFunction(' function GetGameObjectMyTrackPointMoveStep(): Float', @GetGameObjectMyTrackPointMoveStep);
  Script.AddFunction(' function GetGameObjectTrackPointMoveStepByHandle(gohandle: Integer): Float', @GetGameObjectTrackPointMoveStepByHandle);
  Script.AddFunction('procedure SetGameObjectMyTrackPointMoveStep(movestep: Float)', @SetGameObjectMyTrackPointMoveStep);
  Script.AddFunction('procedure SetGameObjectTrackPointMoveStepByHandle(gohandle: Integer; movestep: Float)', @SetGameObjectTrackPointMoveStepByHandle);
  Script.AddFunction(' function GetGameObjectMyTrackPointTurnStepInterval(): Integer', @GetGameObjectMyTrackPointTurnStepInterval);
  Script.AddFunction(' function GetGameObjectTrackPointTurnStepIntervalByHandle(gohandle: Integer): Integer', @GetGameObjectTrackPointTurnStepIntervalByHandle);
  Script.AddFunction('procedure SetGameObjectMyTrackPointTurnStepInterval(turnstepinterval: Integer)', @SetGameObjectMyTrackPointTurnStepInterval);
  Script.AddFunction('procedure SetGameObjectTrackPointTurnStepIntervalByHandle(gohandle: Integer; turnstepinterval: Integer)', @SetGameObjectTrackPointTurnStepIntervalByHandle);
  Script.AddFunction(' function GetGameObjectMyTrackPointTurnStep(): Float', @GetGameObjectMyTrackPointTurnStep);
  Script.AddFunction(' function GetGameObjectTrackPointTurnStepByHandle(gohandle: Integer): Float', @GetGameObjectTrackPointTurnStepByHandle);
  Script.AddFunction('procedure SetGameObjectMyTrackPointTurnStep(turnstep: Float)', @SetGameObjectMyTrackPointTurnStep);
  Script.AddFunction('procedure SetGameObjectTrackPointTurnStepByHandle(gohandle: Integer; turnstep: Float)', @SetGameObjectTrackPointTurnStepByHandle);
  Script.AddFunction('procedure SetGameObjectTrackPointFollowAutoMovement(gohandle: Integer; bauto: Boolean)', @SetGameObjectTrackPointFollowAutoMovement);
  Script.AddFunction('procedure SetGameObjectTrackPointFollowMinMoveStep(gohandle: Integer; min: Float)', @SetGameObjectTrackPointFollowMinMoveStep);
  Script.AddFunction('procedure SetGameObjectTrackPointFollowMaxMoveStep(gohandle: Integer; max: Float)', @SetGameObjectTrackPointFollowMaxMoveStep);
  Script.AddFunction('procedure SetGameObjectTrackPointFollowMinTurnStep(gohandle: Integer; min: Float)', @SetGameObjectTrackPointFollowMinTurnStep);
  Script.AddFunction('procedure SetGameObjectTrackPointFollowMaxTurnStep(gohandle: Integer; max: Float)', @SetGameObjectTrackPointFollowMaxTurnStep);
  Script.AddFunction('procedure SetGameObjectTrackPointFollowMoveMaxRange(gohandle: Integer; range: Float)', @SetGameObjectTrackPointFollowMoveMaxRange);
  Script.AddFunction('procedure SetGameObjectTrackPointFollowAnimMove(gohandle: Integer; const s: String)', @SetGameObjectTrackPointFollowAnimMove);
  Script.AddFunction('procedure SetGameObjectTrackPointFollowAnimStand(gohandle: Integer; const s: String)', @SetGameObjectTrackPointFollowAnimStand);
  Script.AddFunction(' function GetGameObjectMyVirtualUpX(): Float', @GetGameObjectMyVirtualUpX);
  Script.AddFunction(' function GetGameObjectMyVirtualUpY(): Float', @GetGameObjectMyVirtualUpY);
  Script.AddFunction(' function GetGameObjectMyVirtualUpZ(): Float', @GetGameObjectMyVirtualUpZ);
  Script.AddFunction(' function GetGameObjectVirtualUpXByHandle(gohandle: Integer): Float', @GetGameObjectVirtualUpXByHandle);
  Script.AddFunction(' function GetGameObjectVirtualUpYByHandle(gohandle: Integer): Float', @GetGameObjectVirtualUpYByHandle);
  Script.AddFunction(' function GetGameObjectVirtualUpZByHandle(gohandle: Integer): Float', @GetGameObjectVirtualUpZByHandle);
  Script.AddFunction('procedure SetGameObjectMyVirtualUp(x: Float; y: Float; z: Float)', @SetGameObjectMyVirtualUp);
  Script.AddFunction('procedure SetGameObjectVirtualUpByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @SetGameObjectVirtualUpByHandle);
  Script.AddFunction(' function GetGameObjectStateTargetPositionXByHandle(gohandle: Integer): Float', @GetGameObjectStateTargetPositionXByHandle);
  Script.AddFunction(' function GetGameObjectStateTargetPositionYByHandle(gohandle: Integer): Float', @GetGameObjectStateTargetPositionYByHandle);
  Script.AddFunction(' function GetGameObjectStateTargetPositionZByHandle(gohandle: Integer): Float', @GetGameObjectStateTargetPositionZByHandle);
  Script.AddFunction(' function GetGameObjectMyStateTargetPositionX(): Float', @GetGameObjectMyStateTargetPositionX);
  Script.AddFunction(' function GetGameObjectMyStateTargetPositionY(): Float', @GetGameObjectMyStateTargetPositionY);
  Script.AddFunction(' function GetGameObjectMyStateTargetPositionZ(): Float', @GetGameObjectMyStateTargetPositionZ);
  Script.AddFunction('procedure SetGameObjectMyStateTargetPosition(x: Float; y: Float; z: Float)', @SetGameObjectMyStateTargetPosition);
  Script.AddFunction('procedure SetGameObjectStateTargetPositionByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @SetGameObjectStateTargetPositionByHandle);
  Script.AddFunction(' function GetGameObjectMyStateMachineInterval(): Integer', @GetGameObjectMyStateMachineInterval);
  Script.AddFunction(' function GetGameObjectStateMachineIntervalByHandle(gohandle: Integer): Integer', @GetGameObjectStateMachineIntervalByHandle);
  Script.AddFunction('procedure SetGameObjectMyStateMachineInterval(interval: Integer)', @SetGameObjectMyStateMachineInterval);
  Script.AddFunction('procedure SetGameObjectStateMachineIntervalByHandle(gohandle: Integer; interval: Integer)', @SetGameObjectStateMachineIntervalByHandle);
  Script.AddFunction(' function GetGameObjectMyStateName(): String', @GetGameObjectMyStateName);
  Script.AddFunction(' function GetGameObjectStateNameByHandle(gohandle: Integer): String', @GetGameObjectStateNameByHandle);
  Script.AddFunction('procedure GameObjectMySwitchToState(const statename: String)', @GameObjectMySwitchToState);
  Script.AddFunction('procedure GameObjectSwitchToStateByHandle(gohandle: Integer; const statename: String)', @GameObjectSwitchToStateByHandle);
  Script.AddFunction('procedure ReloadGameObjectBaseName(gohandle: Integer; const aracename, anewbase: String)', @Sub_0064826C);
  Script.AddFunction('procedure ReloadGameObjectProperties(gohandle: Integer; const aracename, anewbase: String)', @ReloadGameObjectProperties);
  Script.AddFunction(' function GetGameObjectBaseNameByIndex(const playername: String; index: Integer): String', @GetGameObjectBaseNameByIndex);
  Script.AddFunction(' function GetGameObjectMyBaseName(): String', @GetGameObjectMyBaseName);
  Script.AddFunction(' function GetGameObjectPlayerNameByHandle(gohandle: Integer): String', @GetGameObjectPlayerNameByHandle);
  Script.AddFunction(' function GetGameObjectBaseNameByHandle(gohandle: Integer): String', @GetGameObjectBaseNameByHandle);
  Script.AddFunction(' function GetGameObjectCustomNameByHandle(gohandle: Integer): String', @GetGameObjectCustomNameByHandle);
  Script.AddFunction('procedure SetGameObjectCustomNameByHandle(gohandle: Integer; const sname: String)', @SetGameObjectCustomNameByHandle);
  Script.AddFunction(' function GetGameObjectMyIndex(): Integer', @GetGameObjectMyIndex);
  Script.AddFunction(' function GetGameObjectCustomNameByIndex(const playername: String; index: Integer): String', @GetGameObjectCustomNameByIndex);
  Script.AddFunction('procedure GameObjectByIndexSwitchToState(const playername: String; index: Integer; const statename: String)', @GameObjectByIndexSwitchToState);
  Script.AddFunction('procedure SetGameObjectMyPlayerName(const newplayername: String)', @SetGameObjectMyPlayerName);
  Script.AddFunction('procedure SetGameObjectPlayerNameByHandle(gohandle: Integer; const newplayername: String)', @SetGameObjectPlayerNameByHandle);
  Script.AddFunction('procedure SetGameObjectMyVirtualDirection(x: Float; y: Float; z: Float)', @SetGameObjectMyVirtualDirection);
  Script.AddFunction('procedure SetGameObjectVirtualDirectionByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @SetGameObjectVirtualDirectionByHandle);
  Script.AddFunction(' function GetGameObjectMyEpsilonDistance(): Float', @GetGameObjectMyEpsilonDistance);
  Script.AddFunction(' function GetGameObjectEpsilonDistanceByHandle(gohandle: Integer): Float', @GetGameObjectEpsilonDistanceByHandle);
  Script.AddFunction('procedure SetGameObjectMyEpsilonDistance(epsilondistance: Float)', @SetGameObjectMyEpsilonDistance);
  Script.AddFunction('procedure SetGameObjectEpsilonDistanceByHandle(gohandle: Integer; epsilondistance: Float)', @SetGameObjectEpsilonDistanceByHandle);
  Script.AddFunction(' function GetGameObjectMyEpsilonAngle(): Float', @GetGameObjectMyEpsilonAngle);
  Script.AddFunction(' function GetGameObjectEpsilonAngleByHandle(gohandle: Integer): Float', @GetGameObjectEpsilonAngleByHandle);
  Script.AddFunction('procedure SetGameObjectMyEpsilonAngle(epsilonangle: Float)', @SetGameObjectMyEpsilonAngle);
  Script.AddFunction('procedure SetGameObjectEpsilonAngleByHandle(gohandle: Integer; epsilonangle: Float)', @SetGameObjectEpsilonAngleByHandle);
  Script.AddFunction('procedure GameObjectMyCreatePath(startx: Float; starty: Float; startz: Float; endx: Float; endy: Float; endz: Float)', @Sub_00648834);
  Script.AddFunction('procedure GameObjectMyAddPath(endx: Float; endy: Float; endz: Float)', @Sub_006489A8);
  Script.AddFunction('procedure SetGameObjectMyOffsetY(y: Float)', @SetGameObjectMyOffsetY);
  Script.AddFunction('procedure SetGameObjectOffsetYByHandle(gohandle: Integer; y: Float)', @SetGameObjectOffsetYByHandle);
  Script.AddFunction(' function GetGameObjectMyOffsetY: Float', @GetGameObjectMyOffsetY);
  Script.AddFunction(' function GetGameObjectOffsetYByHandle(const gohandle: Integer): Float', @GetGameObjectOffsetYByHandle);
  Script.AddFunction('procedure SetGameObjectMyTargetObjectByHandle(gohandle: Integer)', @SetGameObjectMyTargetObjectByHandle);
  Script.AddFunction('procedure SetGameObjectTargetObjectByHandle(gohandle: Integer; targetgohandle: Integer)', @SetGameObjectTargetObjectByHandle);
  Script.AddFunction('procedure SetGameObjectMyTargetRotatingMode(const rotatingmode: String)', @SetGameObjectMyTargetRotatingMode);
  Script.AddFunction('procedure SetGameObjectTargetRotatingModeByHandle(gohandle: Integer; const rotatingmode: String)', @SetGameObjectTargetRotatingModeByHandle);
  Script.AddFunction(' function GameObjectMySetupRotatingToDirection(dirx, diry, dirz: Float; const sturnleft: String; const sturnright: String; const sidle: String; fanimangle: Float; animtimeinterval: Integer; fminturnangle: Float; busecycles: Boolean): Boolean', @Sub_00648D14);
  Script.AddFunction(' function GameObjectMySetupRotatingToTarget(posx, posy, posz: Float; const sturnleft: String; const sturnright: String; const sidle: String; fanimangle: Float; animtimeinterval: Integer; fminturnangle: Float; busecycles: Boolean): Boolean', @Sub_00648EA4);
  Script.AddFunction(' function GameObjectSetupRotatingToDirectionByHandle(gohnd: Integer; dirx, diry, dirz: Float; const turnleft, turnright, idle: String; animangle: Float; animtimeinterval: Integer; minturnangle: Float; usecycles: Boolean): Boolean', @Sub_00649034);
  Script.AddFunction(' function GameObjectSetupRotatingToTargetByHandle(gohnd: Integer; posx, posy, posz: Float; const turnleft, turnright, idle: String; animangle: Float; animtimeinterval: Integer; minturnangle: Float; usecycles: Boolean): Boolean', @Sub_006491BC);
  Script.AddFunction('procedure SetGameObjectMyRotatingTargetVector(x: Float; y: Float; z: Float)', @SetGameObjectMyRotatingTargetVector);
  Script.AddFunction('procedure SetGameObjectRotatingTargetVectorByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @SetGameObjectRotatingTargetVectorByHandle);
  Script.AddFunction('procedure GetGameObjectMyRotatingTargetVector(var x: Float; var y: Float; var z: Float)', @GetGameObjectMyRotatingTargetVector);
  Script.AddFunction('procedure GetGameObjectRotatingTargetVectorByHandle(gohandle: Integer; var x: Float; var y: Float; var z: Float)', @GetGameObjectRotatingTargetVectorByHandle);
  Script.AddFunction('procedure SetGameObjectMyRotatingTargetCoords(x: Float; y: Float; z: Float)', @SetGameObjectMyRotatingTargetCoords);
  Script.AddFunction('procedure SetGameObjectRotatingTargetCoordsByHandle(gohandle: Integer; x: Float; y: Float; z: Float)', @SetGameObjectRotatingTargetCoordsByHandle);
  Script.AddFunction('procedure GetGameObjectMyRotatingTargetCoords(var x: Float;var y: Float;var  z: Float)', @GetGameObjectMyRotatingTargetCoords);
  Script.AddFunction('procedure GetGameObjectRotatingTargetCoordsByHandle(gohandle: Integer; var x: Float; var y: Float; var z: Float)', @GetGameObjectRotatingTargetCoordsByHandle);
  Script.AddFunction(' function GetGameObjectOnStateFrameChangedByHandle(gohandle: Integer): String', @GetGameObjectOnStateFrameChangedByHandle);
  Script.AddFunction('procedure SetGameObjectOnStateFrameChangedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateFrameChangedByHandle);
  Script.AddFunction(' function GetGameObjectMyOnStateFrameChanged(): String', @GetGameObjectMyOnStateFrameChanged);
  Script.AddFunction('procedure SetGameObjectMyOnStateFrameChanged(const state: String)', @SetGameObjectMyOnStateFrameChanged);
  Script.AddFunction(' function GetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer): String', @GetGameObjectOnStateEndFrameReachedByHandle);
  Script.AddFunction('procedure SetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateEndFrameReachedByHandle);
  Script.AddFunction(' function GetGameObjectMyOnStateEndFrameReached(): String', @GetGameObjectMyOnStateEndFrameReached);
  Script.AddFunction('procedure SetGameObjectMyOnStateEndFrameReached(const state: String)', @SetGameObjectMyOnStateEndFrameReached);
  Script.AddFunction(' function GetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer): String', @GetGameObjectOnStateStartFrameReachedByHandle);
  Script.AddFunction('procedure SetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateStartFrameReachedByHandle);
  Script.AddFunction(' function GetGameObjectMyOnStateStartFrameReached(): String', @GetGameObjectMyOnStateStartFrameReached);
  Script.AddFunction('procedure SetGameObjectMyOnStateStartFrameReached(const state: String)', @SetGameObjectMyOnStateStartFrameReached);
  Script.AddFunction(' function GetGameObjectOnStatePointChangedByHandle(gohandle: Integer): String', @GetGameObjectOnStatePointChangedByHandle);
  Script.AddFunction('procedure SetGameObjectOnStatePointChangedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStatePointChangedByHandle);
  Script.AddFunction(' function GetGameObjectMyOnStatePointChanged(): String', @GetGameObjectMyOnStatePointChanged);
  Script.AddFunction('procedure SetGameObjectMyOnStatePointChanged(const state: String)', @SetGameObjectMyOnStatePointChanged);
  Script.AddFunction(' function GetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer): String', @GetGameObjectOnStateEndPointReachedByHandle);
  Script.AddFunction('procedure SetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateEndPointReachedByHandle);
  Script.AddFunction(' function GetGameObjectMyOnStateEndPointReached(): String', @GetGameObjectMyOnStateEndPointReached);
  Script.AddFunction('procedure SetGameObjectMyOnStateEndPointReached(const state: String)', @SetGameObjectMyOnStateEndPointReached);
  Script.AddFunction(' function GetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer): String', @GetGameObjectOnStateStartPointReachedByHandle);
  Script.AddFunction('procedure SetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateStartPointReachedByHandle);
  Script.AddFunction(' function GetGameObjectMyOnStateStartPointReached(): String', @GetGameObjectMyOnStateStartPointReached);
  Script.AddFunction('procedure SetGameObjectMyOnStateStartPointReached(const state: String)', @SetGameObjectMyOnStateStartPointReached);
  Script.AddFunction('procedure SetGameObjectMyFly(fly: Boolean)', @SetGameObjectMyFly);
  Script.AddFunction('procedure SetGameObjectFlyByHandle(gohandle: Integer; fly: Boolean)', @SetGameObjectFlyByHandle);
  Script.AddFunction('procedure SetGameObjectMyArrow(startpositionx: Float; startpositiony: Float; startpositionz: Float; dirx: Float; diry: Float; dirz: Float; angle: Float; speed: Float; time: Float)', @SetGameObjectMyArrow);
  Script.AddFunction('procedure SetGameObjectArrowByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; dirx: Float; diry: Float; dirz: Float; angle: Float; speed: Float; time: Float)', @SetGameObjectArrowByHandle);
  Script.AddFunction(' function GetGameObjectMyTransformedVirtualDirectionX(): Float', @GetGameObjectMyTransformedVirtualDirectionX);
  Script.AddFunction(' function GetGameObjectMyTransformedVirtualDirectionY(): Float', @GetGameObjectMyTransformedVirtualDirectionY);
  Script.AddFunction(' function GetGameObjectMyTransformedVirtualDirectionZ(): Float', @GetGameObjectMyTransformedVirtualDirectionZ);
  Script.AddFunction(' function GetGameObjectMyInterval(): Integer', @GetGameObjectMyInterval);
  Script.AddFunction('procedure SetGameObjectMyInterval(interval: Integer)', @SetGameObjectMyInterval);
  Script.AddFunction(' function GetGameObjectAnimationCyclesModeByHandle(gohandle: Integer): String', @GetGameObjectAnimationCyclesModeByHandle);
  Script.AddFunction('procedure SetGameObjectAnimationCyclesModeByHandle(gohandle: Integer; const animationcyclesmode: String)', @SetGameObjectAnimationCyclesModeByHandle);
  Script.AddFunction(' function GetGameObjectMyAnimationCyclesMode(): String', @GetGameObjectMyAnimationCyclesMode);
  Script.AddFunction('procedure SetGameObjectMyAnimationCyclesMode(const animationcyclesmode: String)', @SetGameObjectMyAnimationCyclesMode);
  Script.AddFunction(' function GetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer): String', @GetGameObjectOnStateEndCyclesReachedByHandle);
  Script.AddFunction('procedure SetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateEndCyclesReachedByHandle);
  Script.AddFunction(' function GetGameObjectMyOnStateEndCyclesReached(): String', @GetGameObjectMyOnStateEndCyclesReached);
  Script.AddFunction('procedure SetGameObjectMyOnStateEndCyclesReached(const state: String)', @SetGameObjectMyOnStateEndCyclesReached);
  Script.AddFunction(' function GetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer): String', @GetGameObjectOnStateStartCyclesReachedByHandle);
  Script.AddFunction('procedure SetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateStartCyclesReachedByHandle);
  Script.AddFunction(' function GetGameObjectMyOnStateStartCyclesReached(): String', @GetGameObjectMyOnStateStartCyclesReached);
  Script.AddFunction('procedure SetGameObjectMyOnStateStartCyclesReached(const state: String)', @SetGameObjectMyOnStateStartCyclesReached);
  Script.AddFunction(' function GetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer): String', @GetGameObjectOnStateDistanceToPointByHandle);
  Script.AddFunction('procedure SetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer; const state: String; distance: Float)', @SetGameObjectOnStateDistanceToPointByHandle);
  Script.AddFunction(' function GetGameObjectMyOnStateDistanceToPoint(): String', @GetGameObjectMyOnStateDistanceToPoint);
  Script.AddFunction('procedure SetGameObjectMyOnStateDistanceToPoint(const state: String; distance: Float)', @SetGameObjectMyOnStateDistanceToPoint);
  Script.AddFunction('procedure SetGameObjectMyArrowTargetCoords(startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; speed: Float; time: Float)', @SetGameObjectMyArrowTargetCoords);
  Script.AddFunction('procedure SetGameObjectArrowTargetCoordsByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; speed: Float; time: Float)', @SetGameObjectArrowTargetCoordsByHandle);
  Script.AddFunction('procedure SetGameObjectMyArrowTargetCoordsAngle(startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; angle: Float; time: Float)', @SetGameObjectMyArrowTargetCoordsAngle);
  Script.AddFunction('procedure SetGameObjectArrowTargetCoordsAngleByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; angle: Float; time: Float)', @SetGameObjectArrowTargetCoordsAngleByHandle);
  Script.AddFunction('procedure SetGameObjectArrowTargetCoordsAngleExByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; angle: Float; time: Float; visiblespeed: Float)', @SetGameObjectArrowTargetCoordsAngleExByHandle);
  Script.AddFunction('procedure SetGameObjectMyOnStateDirectionReached(const state: String)', @SetGameObjectMyOnStateDirectionReached);
  Script.AddFunction(' function GetGameObjectMyOnStateDirectionReached(): String', @GetGameObjectMyOnStateDirectionReached);
  Script.AddFunction(' function GetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer): String', @GetGameObjectOnStateDirectionReachedByHandle);
  Script.AddFunction('procedure SetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateDirectionReachedByHandle);
  Script.AddFunction('procedure SetGameObjectMyOnStateArrowTargetReached(const state: String)', @SetGameObjectMyOnStateArrowTargetReached);
  Script.AddFunction('procedure SetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateArrowTargetReachedByHandle);
  Script.AddFunction(' function GetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer): String', @GetGameObjectOnStateArrowTargetReachedByHandle);
  Script.AddFunction(' function GetGameObjectMyOnStateArrowTargetReached(): String', @GetGameObjectMyOnStateArrowTargetReached);
  Script.AddFunction('procedure SetGameObjectMyArrowTargetEpsilonDistance(distance: Float)', @SetGameObjectMyArrowTargetEpsilonDistance);
  Script.AddFunction(' function GetGameObjectMyArrowTargetEpsilonDistance(): Float', @GetGameObjectMyArrowTargetEpsilonDistance);
  Script.AddFunction('procedure SetGameObjectArrowTargetEpsilonDistanceByHandle(gohandle: Integer; distance: Float)', @SetGameObjectArrowTargetEpsilonDistanceByHandle);
  Script.AddFunction(' function GetGameObjectMyTargetObjectPlayerName(): String', @GetGameObjectMyTargetObjectPlayerName);
  Script.AddFunction(' function GetGameObjectMyTargetObjectCustomName(): String', @GetGameObjectMyTargetObjectCustomName);
  Script.AddFunction('procedure GameObjectExecuteStateByHandle(gohandle: Integer; const state: String)', @GameObjectExecuteStateByHandle);
  Script.AddFunction(' function GetGameObjectDelayExecuteStateNameByHandle(gohandle: Integer): String', @GetGameObjectDelayExecuteStateNameByHandle);
  Script.AddFunction('procedure GameObjectClearVariablesByHandle(gohandle: Integer)', @GameObjectClearVariablesByHandle);
  Script.AddFunction('procedure GameObjectDelayExecuteStateByHandle(gohandle: Integer; const state: String; ftime: Float)', @GameObjectDelayExecuteStateByHandle);
  Script.AddFunction('procedure GameObjectMyDelayExecuteState(const state: String; ftime: Float)', @GameObjectMyDelayExecuteState);
  Script.AddFunction('procedure GameObjectCancelDelayExecuteStateByHandle(gohandle: Integer)', @GameObjectCancelDelayExecuteStateByHandle);
  Script.AddFunction('procedure GameObjectMyCancelDelayExecuteState', @GameObjectMyCancelDelayExecuteState);
  Script.AddFunction('procedure SetGameObjectValueByHandle(gohandle: Integer; const key: String; const value: String)', @SetGameObjectValueByHandle);
  Script.AddFunction(' function GetGameObjectValueByHandle(gohandle: Integer; const key: String): String', @GetGameObjectValueByHandle);
  Script.AddFunction(' function GetGameObjectPlayableObjectByHandle(gohandle: Integer): Boolean', @GetGameObjectPlayableObjectByHandle);
  Script.AddFunction('procedure SetGameObjectPlayableObjectByHandle(gohandle: Integer; playableobject: Boolean)', @SetGameObjectPlayableObjectByHandle);
  Script.AddFunction(' function GetGameObjectMyPlayableObject(): Boolean', @GetGameObjectMyPlayableObject);
  Script.AddFunction('procedure SetGameObjectMyPlayableObject(playableobject: Boolean)', @SetGameObjectMyPlayableObject);
  Script.AddFunction('procedure SetGameObjectMyOnStateObservationTargetReached(const state: String)', @SetGameObjectMyOnStateObservationTargetReached);
  Script.AddFunction(' function GetGameObjectMyOnStateObservationTargetReached(): String', @GetGameObjectMyOnStateObservationTargetReached);
  Script.AddFunction('procedure SetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateObservationTargetReachedByHandle);
  Script.AddFunction(' function GetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer): String', @GetGameObjectOnStateObservationTargetReachedByHandle);
  Script.AddFunction(' function GetGameObjectMyGroupName(): String', @GetGameObjectMyGroupName);
  Script.AddFunction(' function GetGameObjectGroupNameByHandle(gohandle: Integer): String', @GetGameObjectGroupNameByHandle);
  Script.AddFunction('procedure SetGameObjectPickedByHandle(gohandle: Integer; picked: Boolean)', @SetGameObjectPickedByHandle);
  Script.AddFunction('procedure SetGameObjectMyPicked(picked: Boolean)', @SetGameObjectMyPicked);
  Script.AddFunction(' function GetGameObjectPickedByHandle(gohandle: Integer): Boolean', @GetGameObjectPickedByHandle);
  Script.AddFunction(' function GetGameObjectMyPicked(): Boolean', @GetGameObjectMyPicked);
  Script.AddFunction('procedure GameObjectMyExecuteState(const state: String)', @GameObjectMyExecuteState);
  Script.AddFunction(' function GetGameObjectMyDistanceTo(const toplayername: String; const tocustomname: String): Float', @GetGameObjectMyDistanceTo);
  Script.AddFunction(' function GetGameObjectDistanceToByHandle(gohandle: Integer; togohandle: Integer): Float', @GetGameObjectDistanceToByHandle);
  Script.AddFunction('procedure GameObjectPFXCreateByHandle(gohandle: Integer; const managername: String; const key: String)', @GameObjectPFXCreateByHandle);
  Script.AddFunction('procedure GameObjectPFXInitialVelocityByHandle(gohandle: Integer; const managername: String; const key: String; initialvelocityx: Float; initialvelocityy: Float; initialvelocityz: Float)', @GameObjectPFXInitialVelocityByHandle);
  Script.AddFunction('procedure GameObjectPFXVelocityDispersionByHandle(gohandle: Integer; const managername: String; const key: String; velocitydispersion: Float)', @GameObjectPFXVelocityDispersionByHandle);
  Script.AddFunction('procedure GameObjectPFXInitialPositionByHandle(gohandle: Integer; const managername: String; const key: String; initialpositionx: Float; initialpositiony: Float; initialpositionz: Float)', @GameObjectPFXInitialPositionByHandle);
  Script.AddFunction('procedure GameObjectPFXPositionDispersionByHandle(gohandle: Integer; const managername: String; const key: String; positiondispersion: Float)', @GameObjectPFXPositionDispersionByHandle);
  Script.AddFunction('procedure GameObjectPFXPositionDispersionRangeByHandle(gohandle: Integer; const managername: String; const key: String; positiondispersionrangex: Float; positiondispersionrangey: Float; positiondispersionrangez: Float)', @GameObjectPFXPositionDispersionRangeByHandle);
  Script.AddFunction('procedure GameObjectPFXParticleIntervalByHandle(gohandle: Integer; const managername: String; const key: String; particleinterval: Float)', @GameObjectPFXParticleIntervalByHandle);
  Script.AddFunction('procedure GameObjectPFXVelocityModeByHandle(gohandle: Integer; const managername: String; const key: String; const velocitymode: String)', @GameObjectPFXVelocityModeByHandle);
  Script.AddFunction('procedure GameObjectPFXDispersionModeByHandle(gohandle: Integer; const managername: String; const key: String; const dispersionmode: String)', @GameObjectPFXDispersionModeByHandle);
  Script.AddFunction('procedure GameObjectPFXEnabledByHandle(gohandle: Integer; const managername: String; const key: String; enabled: Boolean)', @GameObjectPFXEnabledByHandle);
  Script.AddFunction('procedure GameObjectPFXClearByHandle(gohandle: Integer)', @GameObjectPFXClearByHandle);
  Script.AddFunction('procedure GameObjectPFXDeleteByHandle(gohandle: Integer; const managername: String; const key: String)', @GameObjectPFXDeleteByHandle);
  Script.AddFunction('procedure MyGameObjectPFXCreate(const managername: String; const key: String)', @MyGameObjectPFXCreate);
  Script.AddFunction('procedure MyGameObjectPFXInitialVelocity(const managername: String; const key: String; initialvelocityx: Float; initialvelocityy: Float; initialvelocityz: Float)', @MyGameObjectPFXInitialVelocity);
  Script.AddFunction('procedure MyGameObjectPFXVelocityDispersion(const managername: String; const key: String; velocitydispersion: Float)', @MyGameObjectPFXVelocityDispersion);
  Script.AddFunction('procedure MyGameObjectPFXInitialPosition(const managername: String; const key: String; initialpositionx: Float; initialpositiony: Float; initialpositionz: Float)', @MyGameObjectPFXInitialPosition);
  Script.AddFunction('procedure MyGameObjectPFXPositionDispersion(const managername: String; const key: String; positiondispersion: Float)', @MyGameObjectPFXPositionDispersion);
  Script.AddFunction('procedure MyGameObjectPFXPositionDispersionRange(const managername: String; const key: String; positiondispersionrangex: Float; positiondispersionrangey: Float; positiondispersionrangez: Float)', @MyGameObjectPFXPositionDispersionRange);
  Script.AddFunction('procedure MyGameObjectPFXParticleInterval(const managername: String; const key: String; particleinterval: Float)', @MyGameObjectPFXParticleInterval);
  Script.AddFunction('procedure MyGameObjectPFXVelocityMode(const managername: String; const key: String; const velocitymode: String)', @MyGameObjectPFXVelocityMode);
  Script.AddFunction('procedure MyGameObjectPFXDispersionMode(const managername: String; const key: String; const dispersionmode: String)', @MyGameObjectPFXDispersionMode);
  Script.AddFunction('procedure MyGameObjectPFXEnabled(const managername: String; const key: String; enabled: Boolean)', @MyGameObjectPFXEnabled);
  Script.AddFunction('procedure MyGameObjectPFXClear()', @MyGameObjectPFXClear);
  Script.AddFunction('procedure MyGameObjectPFXDelete(const managername: String; const key: String)', @MyGameObjectPFXDelete);
  Script.AddFunction(' function GetGameObjectMyGrHandle(): Integer', @GetGameObjectMyGrHandle);
  Script.AddFunction(' function GetGameObjectMyFBAnimationCycleName(): String', @GetGameObjectMyFBAnimationCycleName);
  Script.AddFunction(' function GetGameObjectFBAnimationCycleNameByHandle(gohandle: Integer): String', @GetGameObjectFBAnimationCycleNameByHandle);
  Script.AddFunction('procedure SetGameObjectMyLODActorName(const lodactorname: String)', @SetGameObjectMyLODActorName);
  Script.AddFunction('procedure SetGameObjectLODActorNameByHandle(gohandle: Integer; const lodactorname: String)', @SetGameObjectLODActorNameByHandle);
  Script.AddFunction('procedure ReloadGameObjectLodActorByHandle(gohandle: Integer; const asubfrom, asubnew: String)', @Sub_0064BC24);
  Script.AddFunction(' function GetGameObjectMyCountChild(): Integer', @GetGameObjectMyCountChild);
  Script.AddFunction(' function GetGameObjectAllChildByCustomNameToArrayByHandle(gohandle: Integer; const scustom: String): Integer', @GetGameObjectAllChildByCustomNameToArrayByHandle);
  Script.AddFunction(' function GetGameObjectCountChildByHandle(gohandle: Integer): Integer', @GetGameObjectCountChildByHandle);
  Script.AddFunction(' function GetGameObjectGOHandleChildByHandle(gohandle: Integer; index: Integer): Integer', @GetGameObjectGOHandleChildByHandle);
  Script.AddFunction(' function GetGameObjectGOHandleChildByBaseName(gohandle: Integer; const arace: String; const abase: String): Integer', @GetGameObjectGOHandleChildByBaseName);
  Script.AddFunction(' function GetGameObjectGOHandleChildByCustomName(gohandle: Integer; const aname: String): Integer', @GetGameObjectGOHandleChildByCustomName);
  Script.AddFunction(' function GetGameObjectMyLODActorName(): String', @GetGameObjectMyLODActorName);
  Script.AddFunction(' function GetGameObjectLODActorNameByHandle(gohandle: Integer): String', @GetGameObjectLODActorNameByHandle);
  Script.AddFunction(' function GetGameObjectMyTrackPointCount(): Integer', @GetGameObjectMyTrackPointCount);
  Script.AddFunction(' function GetGameObjectTrackPointCountByHandle(gohandle: Integer): Integer', @GetGameObjectTrackPointCountByHandle);
  Script.AddFunction(' function GetGameObjectTrackPointCurrentPointDirectionXByHandle(gohandle: Integer): Float', @GetGameObjectTrackPointCurrentPointDirectionXByHandle);
  Script.AddFunction(' function GetGameObjectTrackPointCurrentPointDirectionYByHandle(gohandle: Integer): Float', @GetGameObjectTrackPointCurrentPointDirectionYByHandle);
  Script.AddFunction(' function GetGameObjectTrackPointCurrentPointDirectionZByHandle(gohandle: Integer): Float', @GetGameObjectTrackPointCurrentPointDirectionZByHandle);
  Script.AddFunction(' function GetGameObjectTrackPointIndexDirectionXByHandle(gohandle: Integer; index: Integer): Float', @GetGameObjectTrackPointIndexDirectionXByHandle);
  Script.AddFunction(' function GetGameObjectTrackPointIndexDirectionYByHandle(gohandle: Integer; index: Integer): Float', @GetGameObjectTrackPointIndexDirectionYByHandle);
  Script.AddFunction(' function GetGameObjectTrackPointIndexDirectionZByHandle(gohandle: Integer; index: Integer): Float', @GetGameObjectTrackPointIndexDirectionZByHandle);
  Script.AddFunction(' function GetGameObjectMyLODActorNameExists(const inputstr: String): Boolean', @GetGameObjectMyLODActorNameExists);
  Script.AddFunction(' function GetGameObjectLODActorNameExistsByHandle(gohandle: Integer; const inputstr: String): Boolean', @GetGameObjectLODActorNameExistsByHandle);
  Script.AddFunction(' function GetGameObjectRelativePositionByHandle(gohandle: Integer; gohandlesecond: Integer): String', @GetGameObjectRelativePositionByHandle);
  Script.AddFunction(' function GetGameObjectMyRelativePositionByHandle(gohandle: Integer): String', @GetGameObjectMyRelativePositionByHandle);
  Script.AddFunction(' function GetGameObjectRelativeAngleByHandle(gohandle: Integer; gohandlesecond: Integer): Float', @GetGameObjectRelativeAngleByHandle);
  Script.AddFunction(' function GetGameObjectMyRelativeAngleByHandle(gohandle: Integer): Float', @GetGameObjectMyRelativeAngleByHandle);
  Script.AddFunction('procedure SetGameObjectIntValueByHandle(gohandle: Integer; const key: String; value: Integer)', @SetGameObjectIntValueByHandle);
  Script.AddFunction(' function GetGameObjectIntValueByHandle(gohandle: Integer; const key: String): Integer', @GetGameObjectIntValueByHandle);
  Script.AddFunction('procedure SetGameObjectFloatValueByHandle(gohandle: Integer; const key: String; value: Float)', @SetGameObjectFloatValueByHandle);
  Script.AddFunction(' function GetGameObjectFloatValueByHandle(gohandle: Integer; const key: String): Float', @GetGameObjectFloatValueByHandle);
  Script.AddFunction(' function GetGameObjectGrHandleByHandle(gohandle: Integer): Integer', @GetGameObjectGrHandleByHandle);
  Script.AddFunction('procedure SetGameObjectMyArrowSpeedFactor(speedfactor: Float)', @SetGameObjectMyArrowSpeedFactor);
  Script.AddFunction('procedure SetGameObjectArrowSpeedFactorByHandle(gohandle: Integer; speedfactor: Float)', @SetGameObjectArrowSpeedFactorByHandle);
  Script.AddFunction(' function GetGameObjectRelativeQuarterIntByHandleToPoint(gohandle: Integer; x, y, z, fov: Float): Integer', @GetGameObjectRelativeQuarterIntByHandleToPoint);
  Script.AddFunction(' function GetGameObjectQuarterDistanceByHandleToPoint(gohandle: Integer; x, y, z: Float): Float', @GetGameObjectQuarterDistanceByHandleToPoint);
  Script.AddFunction(' function GetGameObjectMyRelativeQuarterByHandle(targetgohandle: Integer): String', @GetGameObjectMyRelativeQuarterByHandle);
  Script.AddFunction(' function GetGameObjectMyRelativeQuarterIntByHandle(targetgohandle: Integer): Integer', @GetGameObjectMyRelativeQuarterIntByHandle);
  Script.AddFunction(' function GetGameObjectRelativeQuarterByHandle(gohandle: Integer; targetgohandle: Integer): String', @GetGameObjectRelativeQuarterByHandle);
  Script.AddFunction(' function GetGameObjectRelativeQuarterIntByHandle(gohandle: Integer; targetgohandle: Integer): Integer', @GetGameObjectRelativeQuarterIntByHandle);
  Script.AddFunction(' function GetGameObjectMyEnemyUnit(enemygohandle: Integer): Boolean', @GetGameObjectMyEnemyUnit);
  Script.AddFunction(' function GetGameObjectMyOnStateFBEndCyclesReached(): String', @GetGameObjectMyOnStateFBEndCyclesReached);
  Script.AddFunction('procedure SetGameObjectMyOnStateFBEndCyclesReached(const state: String)', @SetGameObjectMyOnStateFBEndCyclesReached);
  Script.AddFunction('procedure SetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateFBEndCyclesReachedByHandle);
  Script.AddFunction(' function GetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer): String', @GetGameObjectOnStateFBEndCyclesReachedByHandle);
  Script.AddFunction(' function GetGameObjectMySqrDistanceTo(const toplayername: String; const tocustomname: String): Float', @GetGameObjectMySqrDistanceTo);
  Script.AddFunction(' function GetGameObjectSqrDistanceToByHandle(gohandle: Integer; togohandle: Integer): Float', @GetGameObjectSqrDistanceToByHandle);
  Script.AddFunction(' function GetGameObjectMySqrDistanceToByHandle(togohandle: Integer): Float', @GetGameObjectMySqrDistanceToByHandle);
  Script.AddFunction(' function GetGameObjectTransformedVirtualDirectionXByHandle(gohandle: Integer): Float', @GetGameObjectTransformedVirtualDirectionXByHandle);
  Script.AddFunction(' function GetGameObjectTransformedVirtualDirectionYByHandle(gohandle: Integer): Float', @GetGameObjectTransformedVirtualDirectionYByHandle);
  Script.AddFunction(' function GetGameObjectTransformedVirtualDirectionZByHandle(gohandle: Integer): Float', @GetGameObjectTransformedVirtualDirectionZByHandle);
  Script.AddFunction(' function GetGameObjectTransformedVirtualUpXByHandle(gohandle: Integer): Float', @GetGameObjectTransformedVirtualUpXByHandle);
  Script.AddFunction(' function GetGameObjectTransformedVirtualUpYByHandle(gohandle: Integer): Float', @GetGameObjectTransformedVirtualUpYByHandle);
  Script.AddFunction(' function GetGameObjectTransformedVirtualUpZByHandle(gohandle: Integer): Float', @GetGameObjectTransformedVirtualUpZByHandle);
  Script.AddFunction(' function GetGameObjectMyRelativeQuarterExtByHandle(targetgohandle: Integer; fov: Float): String', @GetGameObjectMyRelativeQuarterExtByHandle);
  Script.AddFunction(' function GetGameObjectMyRelativeQuarterIntExtByHandle(targetgohandle: Integer; fov: Float): Integer', @GetGameObjectMyRelativeQuarterIntExtByHandle);
  Script.AddFunction(' function GetGameObjectRelativeQuarterExtByHandle(gohandle: Integer; targetgohandle: Integer; fov: Float): String', @GetGameObjectRelativeQuarterExtByHandle);
  Script.AddFunction(' function GetGameObjectRelativeQuarterIntExtByHandle(gohandle: Integer; targetgohandle: Integer; fov: Float): Integer', @GetGameObjectRelativeQuarterIntExtByHandle);
  Script.AddFunction(' function GetGameObjectMyCountCollidedObjects(): Integer', @GetGameObjectMyCountCollidedObjects);
  Script.AddFunction(' function GetGameObjectCountCollidedObjectsByHandle(gohandle: Integer): Integer', @GetGameObjectCountCollidedObjectsByHandle);
  Script.AddFunction(' function GetGameObjectMyCollidedGOHandle(index: Integer): Integer', @GetGameObjectMyCollidedGOHandle);
  Script.AddFunction(' function GetGameObjectCollidedGOHandleByHandle(gohandle: Integer; index: Integer): Integer', @GetGameObjectCollidedGOHandleByHandle);
  Script.AddFunction(' function GetGameObjectSTOHandleByHandle(gohandle: Integer): Integer', @GetGameObjectSTOHandleByHandle);
  Script.AddFunction('procedure SetGameObjectSTOHandleByHandle(gohandle: Integer; stohandle: Integer)', @SetGameObjectSTOHandleByHandle);
  Script.AddFunction(' function GetGameObjectSTOTypeByHandle(gohandle: Integer): Integer', @GetGameObjectSTOTypeByHandle);
  Script.AddFunction(' function GetGameObjectSTArrowAngleByHandle(gohandle: Integer): Float', @GetGameObjectSTArrowAngleByHandle);
  Script.AddFunction('procedure SetGameObjectSTArrowAngleByHandle(gohandle: Integer; angle: Float)', @SetGameObjectSTArrowAngleByHandle);
  Script.AddFunction(' function GetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer): Byte', @GetGameObjectSTArrowAngleLastByteByHandle);
  Script.AddFunction('procedure SetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer; b: Byte)', @SetGameObjectSTArrowAngleLastByteByHandle);
  Script.AddFunction(' function GetGameObjectMyOnStateCollectingPointReached(): String', @GetGameObjectMyOnStateCollectingPointReached);
  Script.AddFunction('procedure SetGameObjectMyOnStateCollectingPointReached(const state: String)', @SetGameObjectMyOnStateCollectingPointReached);
  Script.AddFunction(' function GetGameObjectOnStateCollectingPointReachedByHandle(gohandle: Integer): String', @GetGameObjectOnStateCollectingPointReachedByHandle);
  Script.AddFunction('procedure SetGameObjectOnStateCollectingPointReachedByHandle(gohandle: Integer; const state: String)', @SetGameObjectOnStateCollectingPointReachedByHandle);
  Script.AddFunction(' function GetGameObjectFromGroupDirectionXByHandle(gohandle: Integer): Float', @GetGameObjectFromGroupDirectionXByHandle);
  Script.AddFunction(' function GetGameObjectFromGroupDirectionYByHandle(gohandle: Integer): Float', @GetGameObjectFromGroupDirectionYByHandle);
  Script.AddFunction(' function GetGameObjectFromGroupDirectionZByHandle(gohandle: Integer): Float', @GetGameObjectFromGroupDirectionZByHandle);
  Script.AddFunction(' function GetGameObjectMyFromGroupDirectionX(): Float', @GetGameObjectMyFromGroupDirectionX);
  Script.AddFunction(' function GetGameObjectMyFromGroupDirectionY(): Float', @GetGameObjectMyFromGroupDirectionY);
  Script.AddFunction(' function GetGameObjectMyFromGroupDirectionZ(): Float', @GetGameObjectMyFromGroupDirectionZ);
  Script.AddFunction(' function GetGameObjectBoolValueByHandle(gohandle: Integer; const key: String): Boolean', @GetGameObjectBoolValueByHandle);
  Script.AddFunction('procedure SetGameObjectBoolValueByHandle(gohandle: Integer; const key: String; value: Boolean)', @SetGameObjectBoolValueByHandle);
  Script.AddFunction('procedure SetGameObjectValueIndByHandle(gohandle: Integer; index: Integer; const value: String)', @SetGameObjectValueIndByHandle);
  Script.AddFunction(' function GetGameObjectValueIndByHandle(gohandle: Integer; index: Integer): String', @GetGameObjectValueIndByHandle);
  Script.AddFunction(' function GetGameObjectIntValueIndByHandle(gohandle: Integer; index: Integer): Integer', @GetGameObjectIntValueIndByHandle);
  Script.AddFunction('procedure SetGameObjectIntValueIndByHandle(gohandle: Integer; index: Integer; value: Integer)', @SetGameObjectIntValueIndByHandle);
  Script.AddFunction(' function GetGameObjectFloatValueIndByHandle(gohandle: Integer; index: Integer): Float', @GetGameObjectFloatValueIndByHandle);
  Script.AddFunction('procedure SetGameObjectFloatValueIndByHandle(gohandle: Integer; index: Integer; value: Float)', @SetGameObjectFloatValueIndByHandle);
  Script.AddFunction(' function GetGameObjectBoolValueIndByHandle(gohandle: Integer; index: Integer): Boolean', @GetGameObjectBoolValueIndByHandle);
  Script.AddFunction('procedure SetGameObjectBoolValueIndByHandle(gohandle: Integer; index: Integer; value: Boolean)', @SetGameObjectBoolValueIndByHandle);
  Script.AddFunction(' function GetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer): String', @GetGameObjectKeyNameIndByHandle);
  Script.AddFunction('procedure SetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer; const name: String)', @SetGameObjectKeyNameIndByHandle);
  Script.AddFunction(' function GetGameObjectMyBoolValue(const key: String): Boolean', @GetGameObjectMyBoolValue);
  Script.AddFunction('procedure SetGameObjectMyBoolValue(const key: String; value: Boolean)', @SetGameObjectMyBoolValue);
  Script.AddFunction('procedure SetGameObjectMyValueInd(index: Integer; const value: String)', @SetGameObjectMyValueInd);
  Script.AddFunction(' function GetGameObjectMyValueInd(index: Integer): String', @GetGameObjectMyValueInd);
  Script.AddFunction(' function GetGameObjectMyIntValueInd(index: Integer): Integer', @GetGameObjectMyIntValueInd);
  Script.AddFunction('procedure SetGameObjectMyIntValueInd(index: Integer; value: Integer)', @SetGameObjectMyIntValueInd);
  Script.AddFunction(' function GetGameObjectMyFloatValueInd(index: Integer): Float', @GetGameObjectMyFloatValueInd);
  Script.AddFunction('procedure SetGameObjectMyFloatValueInd(index: Integer; value: Float)', @SetGameObjectMyFloatValueInd);
  Script.AddFunction(' function GetGameObjectMyBoolValueInd(index: Integer): Boolean', @GetGameObjectMyBoolValueInd);
  Script.AddFunction('procedure SetGameObjectMyBoolValueInd(index: Integer; value: Boolean)', @SetGameObjectMyBoolValueInd);
  Script.AddFunction(' function GetGameObjectMyKeyNameInd(index: Integer): String', @GetGameObjectMyKeyNameInd);
  Script.AddFunction('procedure SetGameObjectMyKeyNameInd(index: Integer; const name: String)', @SetGameObjectMyKeyNameInd);
  Script.AddFunction(' function GetGameObjectMyCollidedStateName(): String', @GetGameObjectMyCollidedStateName);
  Script.AddFunction('procedure SetGameObjectMyCollidedStateName(const statename: String)', @SetGameObjectMyCollidedStateName);
  Script.AddFunction(' function GetGameObjectCollidedStateNameByHandle(gohandle: Integer): String', @GetGameObjectCollidedStateNameByHandle);
  Script.AddFunction('procedure SetGameObjectCollidedStateNameByHandle(gohandle: Integer; const statename: String)', @SetGameObjectCollidedStateNameByHandle);
  Script.AddFunction(' function GetGameObjectMyUncollidedStateName(): String', @GetGameObjectMyUncollidedStateName);
  Script.AddFunction('procedure SetGameObjectMyUncollidedStateName(const statename: String)', @SetGameObjectMyUncollidedStateName);
  Script.AddFunction(' function GetGameObjectUncollidedStateNameByHandle(gohandle: Integer): String', @GetGameObjectUncollidedStateNameByHandle);
  Script.AddFunction('procedure SetGameObjectUncollidedStateNameByHandle(gohandle: Integer; const statename: String)', @SetGameObjectUncollidedStateNameByHandle);
  Script.AddFunction(' function GetGameObjectMyCollisionExecAsFunc(): boolean', @GetGameObjectMyCollisionExecAsFunc);
  Script.AddFunction('procedure SetGameObjectMyCollisionExecAsFunc(val: boolean)', @SetGameObjectMyCollisionExecAsFunc);
  Script.AddFunction(' function GetGameObjectCollisionExecAsFuncByHandle(hnd: integer): boolean', @GetGameObjectCollisionExecAsFuncByHandle);
  Script.AddFunction('procedure SetGameObjectCollisionExecAsFuncByHandle(hnd: integer; val: boolean)', @SetGameObjectCollisionExecAsFuncByHandle);
  Script.AddFunction(' function GetGameObjectVarsCountByHandle(gohandle: Integer): Integer', @GetGameObjectVarsCountByHandle);
  Script.AddFunction(' function GetGameObjectMyVarsCount(): Integer', @GetGameObjectMyVarsCount);
  Script.AddFunction('procedure SetGameObjectVarsCountByHandle(gohandle: Integer; count: Integer)', @SetGameObjectVarsCountByHandle);
  Script.AddFunction('procedure SetGameObjectMyVarsCount(count: Integer)', @SetGameObjectMyVarsCount);
  Script.AddFunction(' function GetGameObjectPlayerHandleByHandle(gohandle: Integer): Integer', @GetGameObjectPlayerHandleByHandle);
  Script.AddFunction(' function GetGameObjectMyStateCollisionObject(): Integer', @GetGameObjectMyStateCollisionObject);
  Script.AddFunction(' function GetGameObjectStateCollisionObjectByHandle(gohandle: Integer): Integer', @GetGameObjectStateCollisionObjectByHandle);
  Script.AddFunction('procedure SetGameObjectStateCollisionObjectByHandle(gohandle, goscohandle: Integer)', @SetGameObjectStateCollisionObjectByHandle);
  Script.AddFunction(' function GetGameObjectMyCollisionRadius(): Float', @GetGameObjectMyCollisionRadius);
  Script.AddFunction(' function GetGameObjectCollisionRadiusByHandle(gohandle: Integer): Float', @GetGameObjectCollisionRadiusByHandle);
  Script.AddFunction(' function GetGameObjectVisibleByHandle(gohandle: Integer): Boolean', @GetGameObjectVisibleByHandle);
  Script.AddFunction('procedure SetGameObjectVisibleByHandle(gohandle: Integer; visible: Boolean)', @SetGameObjectVisibleByHandle);
  Script.AddFunction('procedure SetGameObjectMyChildVisibleByBaseName(const basename: String; visible: Boolean)', @SetGameObjectMyChildVisibleByBaseName);
  Script.AddFunction('procedure SetGameObjectMyVisible(visible: Boolean)', @SetGameObjectMyVisible);
  Script.AddFunction(' function GetGameObjectMyVisible(): Boolean', @GetGameObjectMyVisible);
  Script.AddFunction(' function GetGameObjectMyCollisionDetection(): Boolean', @GetGameObjectMyCollisionDetection);
  Script.AddFunction('procedure SetGameObjectMyCollisionDetection(collisiondetection: Boolean)', @SetGameObjectMyCollisionDetection);
  Script.AddFunction(' function GetGameObjectCollisionDetectionByHandle(gohandle: Integer): Boolean', @GetGameObjectCollisionDetectionByHandle);
  Script.AddFunction('procedure SetGameObjectCollisionDetectionByHandle(gohandle: Integer; collisiondetection: Boolean)', @SetGameObjectCollisionDetectionByHandle);
  Script.AddFunction(' function GetGameObjectMyIsObservationRotatingEnd(): Boolean', @GetGameObjectMyIsObservationRotatingEnd);
  Script.AddFunction(' function GetGameObjectIsObservationRotatingEndByHandle(gohandle: Integer): Boolean', @GetGameObjectIsObservationRotatingEndByHandle);
  Script.AddFunction(' function GetGameObjectMyIsEndPointIndex(): Boolean', @GetGameObjectMyIsEndPointIndex);
  Script.AddFunction(' function GetGameObjectIsEndPointIndexByHandle(gohandle: Integer): Boolean', @GetGameObjectIsEndPointIndexByHandle);
  Script.AddFunction(' function GetGameObjectStateMachineEnabledByHandle(gohandle: Integer): Boolean', @GetGameObjectStateMachineEnabledByHandle);
  Script.AddFunction(' function SetGameObjectMyCollisionRadius(r: Float): Float', @SetGameObjectMyCollisionRadius);
  Script.AddFunction('procedure SetGameObjectCollisionRadiusByHandle(gohandle: Integer; r: Float)', @SetGameObjectCollisionRadiusByHandle);
  Script.AddFunction('procedure GetGameObjectMyTrackPointCoordsByIndex(index: Integer; var x: Float; var y: Float; var z: Float)', @GetGameObjectMyTrackPointCoordsByIndex);
  Script.AddFunction('procedure GetGameObjectTrackPointCoordsByIndexByHandle(gohandle: Integer; index: Integer; var x: Float; var y: Float; var z: Float)', @GetGameObjectTrackPointCoordsByIndexByHandle);
  Script.AddFunction(' function GetGameObjectMyAutoOffset(): Boolean', @GetGameObjectMyAutoOffset);
  Script.AddFunction('procedure SetGameObjectMyAutoOffset(autooffset: Boolean)', @SetGameObjectMyAutoOffset);
  Script.AddFunction(' function GetGameObjectAutoOffsetByHandle(gohandle: Integer): Boolean', @GetGameObjectAutoOffsetByHandle);
  Script.AddFunction('procedure SetGameObjectAutoOffsetByHandle(gohandle: Integer; autooffset: Boolean)', @SetGameObjectAutoOffsetByHandle);
  Script.AddFunction(' function GetGameObjectMyTrackPointAutoChangeDirection(): Boolean', @GetGameObjectMyTrackPointAutoChangeDirection);
  Script.AddFunction(' function SetGameObjectMyArrowAutoChangeDir(arrowautochangedir: Boolean): Boolean', @SetGameObjectMyArrowAutoChangeDir);
  Script.AddFunction(' function GetGameObjectMyFeedBackPlayed(): Boolean', @GetGameObjectMyFeedBackPlayed);
  Script.AddFunction(' function GetGameObjectFeedBackPlayedByHandle(gohandle: Integer): Boolean', @GetGameObjectFeedBackPlayedByHandle);
  Script.AddFunction(' function GetGameObjectMyIsGreenPointIndex(): Boolean', @GetGameObjectMyIsGreenPointIndex);
  Script.AddFunction(' function GetGameObjectIsGreenPointIndexByHandle(gohandle: Integer): Boolean', @GetGameObjectIsGreenPointIndexByHandle);
  Script.AddFunction(' function GetGameObjectMyIsStartPointIndex(): Boolean', @GetGameObjectMyIsStartPointIndex);
  Script.AddFunction(' function GetGameObjectIsStartPointIndexByHandle(gohandle: Integer): Boolean', @GetGameObjectIsStartPointIndexByHandle);
  Script.AddFunction(' function GetGameObjectMyEnemyInCollisionList(): Boolean', @GetGameObjectMyEnemyInCollisionList);
  Script.AddFunction(' function GetGameObjectEnemyInCollisionListByHandle(gohandle: Integer): Boolean', @GetGameObjectEnemyInCollisionListByHandle);
  Script.AddFunction(' function GetGameObjectMyPositionInWater(): Boolean', @GetGameObjectMyPositionInWater);
  Script.AddFunction(' function GetGameObjectPositionInWaterByHandle(gohandle: Integer): Boolean', @GetGameObjectPositionInWaterByHandle);
  Script.AddFunction(' function GetGameObjectMyDepthUnderWater(): Float', @GetGameObjectMyDepthUnderWater);
  Script.AddFunction(' function GetGameObjectDepthUnderWaterByHandle(gohandle: Integer): Float', @GetGameObjectDepthUnderWaterByHandle);
  Script.AddFunction(' function GetGameObjectCollidedMySTOCountByHandle(gohandle: Integer): Integer', @GetGameObjectCollidedMySTOCountByHandle);
  Script.AddFunction(' function GetGameObjectMyCollidedMySTOCount(): Integer', @GetGameObjectMyCollidedMySTOCount);
  Script.AddFunction(' function GetGameObjectCollidedFrontFriendsCountByHandle(gohandle: Integer): Integer', @GetGameObjectCollidedFrontFriendsCountByHandle);
  Script.AddFunction(' function GetGameObjectMyCollidedFrontFriendsCount(): Integer', @GetGameObjectMyCollidedFrontFriendsCount);
  Script.AddFunction('procedure SetGameObjectMyRuleCollidedExecFr(cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectMyRuleCollidedExecFr);
  Script.AddFunction('procedure SetGameObjectMyRuleCollidedExecEn(cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectMyRuleCollidedExecEn);
  Script.AddFunction('procedure SetGameObjectMyRuleCollidedExecNl(cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectMyRuleCollidedExecNl);
  Script.AddFunction('procedure SetGameObjectRuleCollidedExecFrByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectRuleCollidedExecFrByHandle);
  Script.AddFunction('procedure SetGameObjectRuleCollidedExecEnByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectRuleCollidedExecEnByHandle);
  Script.AddFunction('procedure SetGameObjectRuleCollidedExecNlByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)', @SetGameObjectRuleCollidedExecNlByHandle);
  Script.AddFunction('procedure SetGameObjectMyExecuteStateCollidedGameObjects(const state: String)', @SetGameObjectMyExecuteStateCollidedGameObjects);
  Script.AddFunction('procedure SetGameObjectExecuteStateCollidedGameObjectsByHandle(gohandle: Integer; const state: String)', @SetGameObjectExecuteStateCollidedGameObjectsByHandle);
  Script.AddFunction('procedure SetGameObjectLODActorIndexByHandle(gohandle: Integer; index: Integer)', @SetGameObjectLODActorIndexByHandle);
  Script.AddFunction('procedure SetGameObjectMyLODActorIndex(index: Integer)', @Sub_0064E3A8);
  Script.AddFunction(' function GetGameObjectSelectionSizeByHandle(gohandle: Integer): Float', @GetGameObjectSelectionSizeByHandle);
  Script.AddFunction('procedure GameObjectPFXDisabledIfOwnerInvisibleByHandle(gohandle: Integer; const managername: String; const key: String; disabledifownerinvisible: Boolean)', @GameObjectPFXDisabledIfOwnerInvisibleByHandle);
  Script.AddFunction(' function GameObjectEffectBehaviourByHandle(gohandle: Integer; const key: String): Integer', @GameObjectEffectBehaviourByHandle);
  Script.AddFunction('procedure GameObjectPFXEffectScaleByHandle(gohandle: Integer; const managername: String; const key: String; effectscale: Float)', @GameObjectPFXEffectScaleByHandle);
  Script.AddFunction('procedure GameObjectPFXRotationDispersionByHandle(gohandle: Integer; const managername: String; const key: String; rotationdispersion: Float)', @GameObjectPFXRotationDispersionByHandle);
  Script.AddFunction('procedure MyGameObjectPFXDisabledIfOwnerInvisible(const managername: String; const key: String; disabledifownerinvisible: Boolean)', @MyGameObjectPFXDisabledIfOwnerInvisible);
  Script.AddFunction('procedure MyGameObjectPFXEffectScale(const managername: String; const key: String; effectscale: Float)', @MyGameObjectPFXEffectScale);
  Script.AddFunction('procedure MyGameObjectPFXRotationDispersion(const managername: String; const key: String; rotationdispersion: Float)', @MyGameObjectPFXRotationDispersion);
  Script.AddFunction(' function GetGameObjectHandleByCustomName(const name: String; plhandle: Integer): Integer', @GetGameObjectHandleByCustomName);
  Script.AddFunction(' function GetGameObjectHandleByIndex(index: Integer; plhandle: Integer): Integer', @GetGameObjectHandleByIndex);
  Script.AddFunction(' function GetGameObjectIndexByHandle(gohandle: Integer): Integer', @GetGameObjectIndexByHandle);
  Script.AddFunction('procedure MyGameObjectPFXSrcLibCreate(const libsourcename: String; const key: String)', @MyGameObjectPFXSrcLibCreate);
  Script.AddFunction('procedure GameObjectPFXSrcLibCreateByHandle(gohandle: Integer; const libsourcename: String; const key: String)', @GameObjectPFXSrcLibCreateByHandle);
  Script.AddFunction('procedure GameObjectPFXScaleByHandle(gohandle: Integer; const managername: String; const key: String; x: Float; y: Float; z: Float)', @GameObjectPFXScaleByHandle);
  Script.AddFunction('procedure MyGameObjectPFXScale(const managername: String; const key: String; x: Float; y: Float; z: Float)', @MyGameObjectPFXScale);
  Script.AddFunction(' function GameObjectPFXIsCreatedHandle(gohandle: Integer; const managername: String; const key: String): Boolean', @GameObjectPFXIsCreatedHandle);
  Script.AddFunction(' function MyGameObjectPFXIsCreated(const managername: String; const key: String): Boolean', @MyGameObjectPFXIsCreated);
  Script.AddFunction('procedure GetGameObjectDirectionByHandle(gohandle: Integer; var x: Float; var y: Float; var z: Float)', @GetGameObjectDirectionByHandle);
  Script.AddFunction('procedure MyGameObjectPFXSetLifeTime(const managername: String; const key: String; lifetime: Float)', @MyGameObjectPFXSetLifeTime);
  Script.AddFunction('procedure GameObjectPFXSetLifeTimeByHandle(gohandle: Integer; const managername: String; const key: String; lifetime: Float)', @GameObjectPFXSetLifeTimeByHandle);
  Script.AddFunction(' function GetGameObjectMyTileInPosition(): Integer', @GetGameObjectMyTileInPosition);
  Script.AddFunction(' function GetGameObjectTileInPositionByHandle(gohandle: Integer): Integer', @GetGameObjectTileInPositionByHandle);
  Script.AddFunction('procedure SetGameObjectCollidedTagByHandle(gohandle: Integer; tag: Integer)', @SetGameObjectCollidedTagByHandle);
  Script.AddFunction(' function GetGameObjectCollidedTagByHandle(gohandle: Integer):Integer', @GetGameObjectCollidedTagByHandle);
  Script.AddFunction(' function GetGameObjectAnimationCycleIndexByName(gohandle: Integer; const animname: String): Integer', @GetGameObjectAnimationCycleIndexByName);
  Script.AddFunction(' function GetGameObjectAnimationCycleNameByIndex(gohandle: Integer; animindex: Integer): String', @GetGameObjectAnimationCycleNameByIndex);
  Script.AddFunction(' function GetGameObjectUniqueIdByHandle(gohandle: Integer): Integer', @GetGameObjectUniqueIdByHandle);
  Script.AddFunction(' function GetGameObjectHandleByUniqueId(uniqueid: Integer): Integer', @GetGameObjectHandleByUniqueId);
  Script.AddFunction('procedure ClearGameObjectsUniqId', @ClearGameObjectsUniqId);
  Script.AddFunction(' function GameObjectMakeUniqId(gohandle: Integer): Integer', @GameObjectMakeUniqId);
  Script.AddFunction(' function GetGameObjectRaceNameByHandle(gohandle: Integer): String', @GetGameObjectRaceNameByHandle);
  Script.AddFunction('procedure SetGameObjectMyStatesTag(astatestag: Integer)', @SetGameObjectMyStatesTag);
  Script.AddFunction('procedure SetGameObjectStatesTagByHandle(gohandle: Integer; astatestag: Integer)', @SetGameObjectStatesTagByHandle);
  Script.AddFunction('procedure SetGameObjectMyStatesTagDirect(statestag: Integer)', @SetGameObjectMyStatesTagDirect);
  Script.AddFunction('procedure SetGameObjectStatesTagDirectByHandle(gohnd, statestag: Integer)', @SetGameObjectStatesTagDirectByHandle);
  Script.AddFunction(' function GetGameObjectMyStatesTag: Integer', @GetGameObjectMyStatesTag);
  Script.AddFunction(' function GetGameObjectStatesTagByHandle(gohandle: Integer): Integer', @GetGameObjectStatesTagByHandle);
  Script.AddFunction(' function GetGameObjectMyPrevStatesTag: Integer', @GetGameObjectMyPrevStatesTag);
  Script.AddFunction(' function GetGameObjectPrevStatesTagByHandle(gohandle: Integer): Integer', @GetGameObjectPrevStatesTagByHandle);
  Script.AddFunction(' function GetGameObjectMyStatesTagForceUpdate: Boolean', @GetGameObjectMyStatesTagForceUpdate);
  Script.AddFunction(' function GetGameObjectStatesTagForceUpdateByHandle(gohandle: Integer): Boolean', @GetGameObjectStatesTagForceUpdateByHandle);
  Script.AddFunction('procedure SetGameObjectMyStatesTagForceUpdate', @SetGameObjectMyStatesTagForceUpdate);
  Script.AddFunction('procedure SetGameObjectStatesTagForceUpdateByHandle(gohandle: Integer)', @SetGameObjectStatesTagForceUpdateByHandle);
  Script.AddFunction('procedure ResetGameObjectPrevStatesTagByHandle(gohandle: Integer)', @ResetGameObjectPrevStatesTagByHandle);
  Script.AddFunction(' function GetGameObjectStatesTagUpdateSTOByHandle(const gohnd: Integer): Boolean', @GetGameObjectStatesTagUpdateSTOByHandle);
  Script.AddFunction('procedure SetGameObjectStatesTagUpdateSTOByHandle(const gohnd: Integer; const val: Boolean)', @SetGameObjectStatesTagUpdateSTOByHandle);
  Script.AddFunction(' function GetGameObjectStatesTagUpdateSTPByHandle(const gohnd: Integer): Boolean', @GetGameObjectStatesTagUpdateSTPByHandle);
  Script.AddFunction('procedure SetGameObjectStatesTagUpdateSTPByHandle(const gohnd: Integer; const val: Boolean)', @SetGameObjectStatesTagUpdateSTPByHandle);
  Script.AddFunction(' function GetGameObjectStatesTagUpdateSTAByHandle(const gohnd: Integer): Boolean', @GetGameObjectStatesTagUpdateSTAByHandle);
  Script.AddFunction('procedure SetGameObjectStatesTagUpdateSTAByHandle(const gohnd: Integer; const val: Boolean)', @SetGameObjectStatesTagUpdateSTAByHandle);
  Script.AddFunction(' function GetGameObjectStatesTagUpdateTSByHandle(const gohnd: Integer): Boolean', @GetGameObjectStatesTagUpdateTSByHandle);
  Script.AddFunction('procedure SetGameObjectStatesTagUpdateTSByHandle(const gohnd: Integer; const val: Boolean)', @SetGameObjectStatesTagUpdateTSByHandle);
  Script.AddFunction(' function GetGameObjectStatesTagUpdateRECByHandle(const gohnd: Integer): Boolean', @GetGameObjectStatesTagUpdateRECByHandle);
  Script.AddFunction('procedure SetGameObjectStatesTagUpdateRECByHandle(const gohnd: Integer; const val: Boolean)', @SetGameObjectStatesTagUpdateRECByHandle);
  Script.AddFunction('procedure GameObjectMySetFrameAnimation(const frameanimationname: String; randomoffsetframeanimation: Boolean)', @GameObjectMySetFrameAnimation);
  Script.AddFunction('procedure GameObjectSetFrameAnimationByHandle(gohandle: Integer; const frameanimationname: String; randomoffsetframeanimation: Boolean)', @GameObjectSetFrameAnimationByHandle);
  Script.AddFunction('procedure GameObjectMySetFBFrameAnimation(const frameanimationname: String; randomoffsetframeanimation: Boolean)', @GameObjectMySetFBFrameAnimation);
  Script.AddFunction('procedure GameObjectSetFBFrameAnimationByHandle(gohandle: Integer; const frameanimationname: String; randomoffsetframeanimation: Boolean)', @GameObjectSetFBFrameAnimationByHandle);
  Script.AddFunction('procedure GameObjectMySwitchToFrameAnimation(const frameanimationname: String; randomoffsetframeanimation: Boolean)', @GameObjectMySwitchToFrameAnimation);
  Script.AddFunction('procedure GameObjectSwitchToFrameAnimationByHandle(gohandle: Integer; const frameanimationname: String; randomoffsetframeanimation: Boolean)', @GameObjectSwitchToFrameAnimationByHandle);
  Script.AddFunction('procedure GameObjectMySwitchToAnimationCycles(const name: String; randomcycles: Boolean; randomframe: Boolean)', @GameObjectMySwitchToAnimationCycles);
  Script.AddFunction('procedure GameObjectSwitchToAnimationCyclesByHandle(gohandle: Integer; const name: String; randomcycles: Boolean; randomframe: Boolean)', @GameObjectSwitchToAnimationCyclesByHandle);
  Script.AddFunction('procedure GameObjectMySwitchToTreeAnimationCycles(const name: String; randomcycles: Boolean; randomframe: Boolean; randomfbcycles: Boolean; randomfbframe: Boolean)', @GameObjectMySwitchToTreeAnimationCycles);
  Script.AddFunction('procedure GameObjectSwitchToTreeAnimationCyclesByHandle(gohandle: Integer; const name: String; randomcycles: Boolean; randomframe: Boolean; randomfbcycles: Boolean; randomfbframe: Boolean)', @GameObjectSwitchToTreeAnimationCyclesByHandle);
  Script.AddFunction('procedure GameObjectMySwitchToFBAnimationCycles(const name: String; randomcycles: Boolean; randomframe: Boolean)', @GameObjectMySwitchToFBAnimationCycles);
  Script.AddFunction('procedure GameObjectSwitchToFBAnimationCyclesByHandle(gohandle: Integer; const name: String; randomcycles: Boolean; randomframe: Boolean)', @GameObjectSwitchToFBAnimationCyclesByHandle);
  Script.AddFunction('procedure GameObjectMySwitchToAnimationCyclesDefault(const name: String)', @GameObjectMySwitchToAnimationCyclesDefault);
  Script.AddFunction('procedure GameObjectSwitchToAnimationCyclesDefaultByHandle(gohandle: Integer; const name: String)', @GameObjectSwitchToAnimationCyclesDefaultByHandle);
  Script.AddFunction('procedure GameObjectMySwitchToTreeAnimationCyclesDefault(const name: String)', @GameObjectMySwitchToTreeAnimationCyclesDefault);
  Script.AddFunction('procedure GameObjectSwitchToTreeAnimationCyclesDefaultByHandle(gohandle: Integer; const name: String)', @GameObjectSwitchToTreeAnimationCyclesDefaultByHandle);
  Script.AddFunction('procedure GameObjectMySwitchToFBAnimationCyclesDefault(const name: String)', @GameObjectMySwitchToFBAnimationCyclesDefault);
  Script.AddFunction('procedure GameObjectSwitchToFBAnimationCyclesDefaultByHandle(gohandle: Integer; const name: String)', @GameObjectSwitchToFBAnimationCyclesDefaultByHandle);
  Script.AddFunction(' function GetGameObjectDefaultFrameAnimationCyclesNameByHandle(gohandle: Integer): String', @GetGameObjectDefaultFrameAnimationCyclesNameByHandle);
  Script.AddFunction('procedure GameObjectDoFastFrmAnimProgressChildrenByHandle(gohandle: Integer)', @GameObjectDoFastFrmAnimProgressChildrenByHandle);
  Script.AddFunction('procedure GameObjectLocalToAbsoluteByHandle(gohandle: Integer; var x, y, z: Float)', @GameObjectLocalToAbsoluteByHandle);
  Script.AddFunction('procedure GameObjectAbsoluteToLocalByHandle(gohandle: Integer; var x, y, z: Float)', @GameObjectAbsoluteToLocalByHandle);
  Script.AddFunction(' function GetGameObjectStringPropertyClassificationValueByKey(gohandle: Integer; const akey: String): String', @GetGameObjectStringPropertyClassificationValueByKey);
  Script.AddFunction(' function GetGameObjectStringPropertyClassificationValueByIndex(gohandle: Integer; const aindex: Integer): String', @GetGameObjectStringPropertyClassificationValueByIndex);
  Script.AddFunction(' function GetGameObjectStringPropertyClassificationsCount(gohandle: Integer): Integer', @GetGameObjectStringPropertyClassificationsCount);
  Script.AddFunction(' function GetGameObjectStringPropertyTag(gohandle: Integer): Integer', @GetGameObjectStringPropertyTag);
  Script.AddFunction(' function GetGameObjectFrameAnimationSynchronizeOptionByHandle(gohandle: Integer): Integer', @GetGameObjectFrameAnimationSynchronizeOptionByHandle);
  Script.AddFunction('procedure SetGameObjectFrameAnimationSynchronizeOptionByHandle(gohandle: Integer; option: Integer)', @SetGameObjectFrameAnimationSynchronizeOptionByHandle);
  Script.AddFunction(' function GetGameObjectActorIndexByHandle(gohandle: Integer): Integer', @GetGameObjectActorIndexByHandle);
  Script.AddFunction('procedure SetGameObjectActorIndexByHandle(gohandle: Integer; aindex: Integer)', @SetGameObjectActorIndexByHandle);
  Script.AddFunction('procedure SetGameObjectTrackPointOnStateExtPointReached(gohandle: Integer; const state: string)', @SetGameObjectTrackPointOnStateExtPointReached);
  Script.AddFunction(' function GetGameObjectTrackPointOnStateExtPointReached(gohandle: Integer): String', @GetGameObjectTrackPointOnStateExtPointReached);
  Script.AddFunction('procedure SetGameObjectTrackPointPresetFBAnimationByHandle(gohandle: Integer; const aanim: string)', @SetGameObjectTrackPointPresetFBAnimationByHandle);
  Script.AddFunction(' function GetGameObjectTrackPointPresetFBAnimationByHandle(gohandle: Integer): String', @GetGameObjectTrackPointPresetFBAnimationByHandle);
  Script.AddFunction('procedure SetGameObjectTrackPointOnStatePresetSwitchReached(gohandle: Integer; const state: string)', @SetGameObjectTrackPointOnStatePresetSwitchReached);
  Script.AddFunction(' function GetGameObjectTrackPointOnStatePresetSwitchReached(gohandle: Integer): String', @GetGameObjectTrackPointOnStatePresetSwitchReached);
  Script.AddFunction('procedure SetGameObjectTrackPointExtPointEnabled(gohandle: Integer; enabled: boolean)', @SetGameObjectTrackPointExtPointEnabled);
  Script.AddFunction(' function GetGameObjectTrackPointExtPointEnabled(gohandle: Integer): boolean', @GetGameObjectTrackPointExtPointEnabled);
  Script.AddFunction('procedure SetGameObjectTrackPointCurrentPresetByHandle(gohandle: Integer; const apreset: string)', @SetGameObjectTrackPointCurrentPresetByHandle);
  Script.AddFunction(' function GetGameObjectTrackPointCurrentPresetByHandle(gohandle: Integer): String', @GetGameObjectTrackPointCurrentPresetByHandle);
  Script.AddFunction('procedure SetGameObjectTrackPointNewPresetByHandle(gohandle: Integer; const apreset: string)', @SetGameObjectTrackPointNewPresetByHandle);
  Script.AddFunction(' function GetGameObjectTrackPointNewPresetByHandle(gohandle: Integer): String', @GetGameObjectTrackPointNewPresetByHandle);
  Script.AddFunction('procedure SetGameObjectTrackPointPresetForceUpdate(gohandle: Integer)', @SetGameObjectTrackPointPresetForceUpdate);
  Script.AddFunction('procedure SetGameObjectTrackPointExtPoint(gohandle: Integer; x, y, z: Float)', @SetGameObjectTrackPointExtPoint);
  Script.AddFunction('procedure GetGameObjectTrackPointExtPoint(gohandle: Integer; var x: Float; var y: Float; var z: Float)', @GetGameObjectTrackPointExtPoint);
  Script.AddFunction('procedure GameObjectTrackPointAddFollowPointByHandle(gohandle: Integer; x, y, z: Float)', @GameObjectTrackPointAddFollowPointByHandle);
  Script.AddFunction('procedure GameObjectTrackPointClearFollowPointsByHandle(gohandle: Integer)', @GameObjectTrackPointClearFollowPointsByHandle);
  Script.AddFunction('procedure SetGameObjectTrackPointFollowTheFlagmanByHandle(gohandle: Integer; aindex: Integer)', @SetGameObjectTrackPointFollowTheFlagmanByHandle);
  Script.AddFunction(' function GetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle(gohandle: Integer): Integer', @GetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle);
  Script.AddFunction('procedure SetGameObjectOnStateFollowTargetMoveAway(gohandle: Integer; const aevent: String)', @SetGameObjectOnStateFollowTargetMoveAway);
  Script.AddFunction(' function GetGameObjectInLoadStateNameByHandle(gohandle: Integer): String', @GetGameObjectInLoadStateNameByHandle);
  Script.AddFunction('procedure SetGameObjectInLoadStateNameByHandle(gohandle: Integer; state: String)', @SetGameObjectInLoadStateNameByHandle);
  Script.AddFunction('procedure GameObjectDoRayCastTerrainByHandle(gohandle: Integer)', @GameObjectDoRayCastTerrainByHandle);
  Script.AddFunction('procedure GameObjectMyDoRayCastTerrain', @GameObjectMyDoRayCastTerrain);
  Script.AddFunction('procedure GameObjectMyFriendCollidedObjectsExecState(collidedtag: Integer; const state: String)', @GameObjectMyFriendCollidedObjectsExecState);
  Script.AddFunction('procedure GameObjectFriendCollidedObjectsExecStateByHandle(gohandle, collidedtag: Integer; const state: String)', @Sub_00650864);
  Script.AddFunction(' function GetGameObjectRootHandleByHandle(gohandle: Integer): Integer', @Sub_006509C0);
  Script.AddFunction('procedure SetGameObjectRayCastNormalizeFrameChangedByHandle(gohandle: Integer; mode: Boolean)', @SetGameObjectRayCastNormalizeFrameChangedByHandle);
  Script.AddFunction('procedure SetGameObjectMyRayCastNormalizeFrameChanged(mode: Boolean)', @SetGameObjectMyRayCastNormalizeFrameChanged);
  Script.AddFunction(' function GetGameObjectRayCastNormalizeFrameChangedByHandle(gohandle: Integer): Boolean', @GetGameObjectRayCastNormalizeFrameChangedByHandle);
  Script.AddFunction(' function GetGameObjectMyRayCastNormalizeFrameChanged: Boolean', @GetGameObjectMyRayCastNormalizeFrameChanged);
  Script.AddFunction('procedure GameObjectDoRayCastNormalize(gohandle: Integer; const useanimation: Boolean)', @GameObjectDoRayCastNormalize);
  Script.AddFunction('procedure GameObjectMyDoRayCastNormalize(const useanimation: Boolean)', @GameObjectMyDoRayCastNormalize);
  Script.AddFunction('procedure SetGameObjectPCBFullProgressByHandle(gohandle: Integer; const fullprogress: Boolean)', @SetGameObjectPCBFullProgressByHandle);
  Script.AddFunction(' function GetGameObjectPCBFullProgressByHandle(gohandle: Integer): Boolean', @GetGameObjectPCBFullProgressByHandle);
  Script.AddFunction(' function GameObjectPCBAddPOByHandle(gohandle: Integer; const go: Integer): Integer', @GameObjectPCBAddPOByHandle);
  Script.AddFunction('procedure GameObjectPCBDeletePOByHandle(gohandle: Integer; const index: Integer)', @GameObjectPCBDeletePOByHandle);
  Script.AddFunction(' function GameObjectPCBRemovePOByHandle(gohandle: Integer; const go: Integer): Integer', @GameObjectPCBRemovePOByHandle);
  Script.AddFunction('procedure GameObjectPCBClearPOByHandle(gohandle: Integer)', @GameObjectPCBClearPOByHandle);
  Script.AddFunction(' function GameObjectPCBCountPOByHandle(gohandle: Integer): Integer', @GameObjectPCBCountPOByHandle);
  Script.AddFunction(' function GameObjectPCBIndexOfPOByHandle(gohandle: Integer; const go: Integer): Integer', @GameObjectPCBIndexOfPOByHandle);
  Script.AddFunction(' function GameObjectPCBGetPOByHandle(gohandle: Integer; const index: integer): Integer', @GameObjectPCBGetPOByHandle);
  Script.AddFunction('procedure GameObjectPFXProgressModeByHandle(gohandle: Integer; const managername: String; const key: String; const progressmode: String)', @GameObjectPFXProgressModeByHandle);
  Script.AddFunction('procedure GameObjectPFXMinExpInitSpeedByHandle(gohandle: Integer; const managername: String; const key: String; const minexpinitspeed: Float)', @GameObjectPFXMinExpInitSpeedByHandle);
  Script.AddFunction('procedure GameObjectPFXMaxExpInitSpeedByHandle(gohandle: Integer; const managername: String; const key: String; const maxexpinitspeed: Float)', @GameObjectPFXMaxExpInitSpeedByHandle);
  Script.AddFunction('procedure GameObjectPFXExpNumbParticlesByHandle(gohandle: Integer; const managername: String; const key: String; const expnumbparticles: Integer)', @GameObjectPFXExpNumbParticlesByHandle);
  Script.AddFunction('procedure GameObjectPFXSleepTimeByHandle(gohandle: Integer; const managername: String; const key: String; const sleeptime: Float)', @GameObjectPFXSleepTimeByHandle);
  Script.AddFunction('procedure MyGameObjectPFXProgressMode(const managername: String; const key: String; const progressmode: String)', @MyGameObjectPFXProgressMode);
  Script.AddFunction('procedure MyGameObjectPFXMinExpInitSpeed(const managername: String; const key: String; const minexpinitspeed: Float)', @MyGameObjectPFXMinExpInitSpeed);
  Script.AddFunction('procedure MyGameObjectPFXMaxExpInitSpeed(const managername: String; const key: String; const maxexpinitspeed: Float)', @MyGameObjectPFXMaxExpInitSpeed);
  Script.AddFunction('procedure MyGameObjectPFXExpNumbParticles(const managername: String; const key: String; const expnumbparticles: Integer)', @MyGameObjectPFXExpNumbParticles);
  Script.AddFunction('procedure MyGameObjectPFXSleepTime(const managername: String; const key: String; const sleeptime: Float)', @MyGameObjectPFXSleepTime);
  Script.AddFunction(' function GameObjectGetTrackPointMoveDistanceToEndByHandle(gohandle: Integer): Float', @GameObjectGetTrackPointMoveDistanceToEndByHandle);
  Script.AddFunction(' function GameObjectGetTrackPointMoveDistanceToAlignByHandle(gohandle: Integer): Float', @GameObjectGetTrackPointMoveDistanceToAlignByHandle);
  Script.AddFunction('procedure SetGameObjectAlignmentToFlagmanByHandle(gohandle: Integer; aenabled: Boolean)', @SetGameObjectAlignmentToFlagmanByHandle);
  Script.AddFunction(' function GetGameObjectAlignmentToFlagmanByHandle(gohandle: Integer): Boolean', @GetGameObjectAlignmentToFlagmanByHandle);
  Script.AddFunction('procedure GameObjectChildToParent(const gohandle: Integer)', @GameObjectChildToParent);
  Script.AddFunction('procedure GameObjectMyChildToParent', @GameObjectMyChildToParent);
  Script.AddFunction(' function IsGameObjectWithTLF(const gohandle: Integer): Boolean', @IsGameObjectWithTLF);
  Script.AddFunction('procedure GameObjectTLFToMatrix(const gohandle: Integer)', @GameObjectTLFToMatrix);
  Script.AddFunction('procedure GameObjectTLFAnimationStop(const gohandle: Integer)', @GameObjectTLFAnimationStop);
  Script.AddFunction('procedure AssignTrackPointFromParent(const gohandle: Integer)', @AssignTrackPointFromParent);
  Script.AddFunction('procedure SetGameObjectUniform1f(const gohandle, i: Integer; f: Float; children: Boolean)', @SetGameObjectUniform1f);
  Script.AddFunction('procedure SetGameObjectMyUniform1f(const i: Integer; f: Float; children: Boolean)', @SetGameObjectMyUniform1f);
  Script.AddFunction('procedure SetGameObjectUniform4f(const gohandle, i: Integer; x, y, z, w: Float; children: Boolean)', @SetGameObjectUniform4f);
  Script.AddFunction('procedure SetGameObjectMyUniform4f(const i: Integer; x, y, z, w: Float; children: Boolean)', @SetGameObjectMyUniform4f);
  Script.AddFunction('procedure SetGameObjectUniform1fByHandle(hnd, ind: Integer; f: Float; children: Boolean)', @SetGameObjectUniform1fByHandle);
  Script.AddFunction(' function GetGameObjectUniform1fByHandle(hnd, ind: Integer): Float', @GetGameObjectUniform1fByHandle);
  Script.AddFunction('procedure SetGameObjectUniform3fByHandle(hnd, ind: Integer; x, y, z: Float; children: Boolean)', @SetGameObjectUniform3fByHandle);
  Script.AddFunction('procedure GetGameObjectUniform3fByHandle(hnd, ind: Integer; var x, y, z: Float)', @GetGameObjectUniform3fByHandle);
  Script.AddFunction('procedure SetGameObjectUniform4fByHandle(hnd, ind: Integer; x, y, z, w: Float; children: Boolean)', @SetGameObjectUniform4fByHandle);
  Script.AddFunction('procedure GetGameObjectUniform4fByHandle(hnd, ind: Integer; var x, y, z, w: Float)', @GetGameObjectUniform4fByHandle);
  Script.AddFunction(' function GetGameObjectCIAvoidPointMaxAngleByHandle(const gohandle: Integer): Float', @GetGameObjectCIAvoidPointMaxAngleByHandle);
  Script.AddFunction('procedure SetGameObjectCIAvoidPointMaxAngleByHandle(const gohandle: Integer; maxangle: Float)', @SetGameObjectCIAvoidPointMaxAngleByHandle);
  Script.AddFunction(' function GetGameObjectCIMassByHandle(const gohandle: Integer): Float', @GetGameObjectCIMassByHandle);
  Script.AddFunction('procedure SetGameObjectCIMassByHandle(const gohandle: Integer; mass: Float)', @SetGameObjectCIMassByHandle);
  Script.AddFunction(' function GetGameObjectCIIntersectRadiusByHandle(const gohandle: Integer): Float', @GetGameObjectCIIntersectRadiusByHandle);
  Script.AddFunction('procedure SetGameObjectCIIntersectRadiusByHandle(const gohandle: Integer; radius: Float)', @SetGameObjectCIIntersectRadiusByHandle);
  Script.AddFunction(' function GetGameObjectCIMovableByHandle(const gohandle: Integer): Boolean', @GetGameObjectCIMovableByHandle);
  Script.AddFunction('procedure SetGameObjectCIMovableByHandle(const gohandle: Integer; movable: Boolean)', @SetGameObjectCIMovableByHandle);
  Script.AddFunction(' function GetGameObjectCIBuildExtPointsByHandle(const gohandle: Integer): Boolean', @GetGameObjectCIBuildExtPointsByHandle);
  Script.AddFunction('procedure SetGameObjectCIBuildExtPointsByHandle(const gohandle: Integer; build: Boolean)', @SetGameObjectCIBuildExtPointsByHandle);
  Script.AddFunction(' function GetGameObjectCIMaxCollideCounterByHandle(const gohandle: Integer): Integer', @GetGameObjectCIMaxCollideCounterByHandle);
  Script.AddFunction('procedure SetGameObjectCIMaxCollideCounterByHandle(const gohandle, maxcollidecounter: Integer)', @SetGameObjectCIMaxCollideCounterByHandle);
  Script.AddFunction(' function GetGameObjectCIMaxProcessObjectByHandle(const hnd: Integer): Integer', @GetGameObjectCIMaxProcessObjectByHandle);
  Script.AddFunction('procedure SetGameObjectCIMaxProcessObjectByHandle(const hnd, val: Integer)', @SetGameObjectCIMaxProcessObjectByHandle);
  Script.AddFunction(' function GetGameObjectCollisionInertiaByHandle(const gohandle: Integer): Boolean', @GetGameObjectCollisionInertiaByHandle);
  Script.AddFunction('procedure SetGameObjectCollisionInertiaByHandle(const gohandle: Integer; collisioninertia: Boolean)', @SetGameObjectCollisionInertiaByHandle);
  Script.AddFunction(' function GetGameObjectMyMoveRelativeQuarter: Integer', @GetGameObjectMyMoveRelativeQuarter);
  Script.AddFunction(' function GetGameObjectMoveRelativeQuarterByHandle(const gohandle: Integer): Integer', @GetGameObjectMoveRelativeQuarterByHandle);
  Script.AddFunction(' function GetGameObjectMyIsVolumeClipped: Boolean', @GetGameObjectMyIsVolumeClipped);
  Script.AddFunction(' function GetGameObjectIsVolumeClippedByHandle(const gohandle: Integer): Boolean', @GetGameObjectIsVolumeClippedByHandle);
  Script.AddFunction('procedure GameObjectParentToChildAbsolute(const gochild, goparent: Integer)', @GameObjectParentToChildAbsolute);
  Script.AddFunction('procedure GameObjectParentToChild(const gohandle, togohandle: Integer)', @GameObjectParentToChild);
  Script.AddFunction('procedure GameObjectMyParentToChild(const togohandle: Integer)', @GameObjectMyParentToChild);
  Script.AddFunction(' function GetGameObjectValueIndExistedByHandle(const gohandle: Integer; index: Integer): Boolean', @GetGameObjectValueIndExistedByHandle);
  Script.AddFunction(' function GetGameObjectMyValueIndExisted(const index: Integer): Boolean', @GetGameObjectMyValueIndExisted);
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
