unit XDScriptCamera;
{$I oc3.inc}

{ Script API of the camera, camera tracks and camera presets: the native unit XDScriptCamera (code
  0x005FB8C8..0x00601138). RegisterUnit (0x005FB8C8) registers 150 native functions with the script unit through
  TDSUnit slot $30 (Sub_0051A78C) with the original declaration strings in the original order; the script engine
  calls each DScript* function (stdcall). Translated from this repository's decomp/ recovery and the disassembly of
  the game binary.
  PORT: script handles are object references kept in a script Integer, exactly as in the 32-bit original. }

interface

uses Classes, SysUtils, dsUnit;

function RegisterUnit(AUnit: TDSUnit): Boolean;
function Sub_005FB8C8(AUnit: TDSUnit): Boolean; inline;

implementation

uses OSWVectorTypes, OSWGeometry, OSWMisc, OSWScene, ValueReader, XDMScript, XProject, XResource, XManager, XCamera,
  XCameraTrack, XGameObject, XTerrain, XSpacePartition;

function HandleOf(Obj: TObject): Integer; inline;
begin
  Result := Integer(PtrInt(Obj));
end;

function Obj(H: Integer): TObject; inline;
begin
  Result := TObject(PtrInt(H));
end;

function Script: TXDMScript; inline;
begin
  Result := XDMScript.Sub_00705944;
end;

{ the main camera of the project (TXProject.GetCamera 0x710280) }
function Cam: TXCamera; inline;
begin
  Result := Script.F4C.Sub_00710280;
end;

{ the camera presets (TXProject.GetCameraList 0x710270) }
function CL: TXCameraList; inline;
begin
  Result := Script.F4C.GetCameraList;
end;

function GM: TXGameManager; inline;
begin
  Result := Script.F4C.FGameManager;
end;

{ the camera track list (0x705DF4, may be nil) }
function TL: TXCameraTrackList; inline;
begin
  Result := TXCameraTrackList(Script.Sub_00705DF4);
end;

{ 0x005FEF88 }
procedure DScriptSetCameraProgressEnable(bval: Boolean); stdcall;
begin
  Cam.ScriptProgressEnabled := bval;
end;

{ 0x005FEFA8 }
function DScriptGetCameraProgressEnable: Boolean; stdcall;
begin
  Result := Cam.ScriptProgressEnabled;
end;

{ 0x005FEFBC }
procedure DScriptSetCameraControlMode(const cameracontrolmode: AnsiString); stdcall;
var
  Mode: Byte;
begin
  Mode := ValueReader.Sub_008471FC(cameracontrolmode);
  GM.SetCameraControlMode(Mode);
end;

{ 0x005FEFE0 }
function DScriptGetCameraControlMode: AnsiString; stdcall;
begin
  Result := ValueReader.Sub_008471DC(GM.FCameraControlMode);
end;

{ 0x005FF000 }
procedure DScriptSetCameraControlMouseWheelRotate(val: Boolean); stdcall;
begin
  GM.FField0180 := val;
end;

{ 0x005FF01C }
procedure DScriptSetCameraControlMouseWheelDistance(val: Boolean); stdcall;
begin
  GM.FField0179 := val;
end;

{ 0x005FF038 }
function DScriptGetCameraControlMouseWheelRotate: Boolean; stdcall;
begin
  Result := GM.FField0180;
end;

{ 0x005FF04C }
function DScriptGetCameraControlMouseWheelDistance: Boolean; stdcall;
begin
  Result := GM.FField0179;
end;

{ 0x005FF060 }
procedure DScriptSetCameraTrackListEnable(enable: Boolean); stdcall;
begin
  if TL <> nil then
    TL.Enable := enable;
end;

{ 0x005FF08C }
function DScriptGetCameraTrackListEnable: Boolean; stdcall;
begin
  if TL <> nil then
    Result := TL.Enable
  else
    Result := False;
end;

{ 0x005FF0AC }
procedure DScriptSetCameraTrackMovementMode(const name: AnsiString; const movementmode: AnsiString); stdcall;
var
  N: AnsiString;
  T: TXCameraTrack;
begin
  if TL <> nil then
  begin
    N := name;
    T := TL.Sub_005999B0(N);
    if T <> nil then
      T.Sub_00597F8C(ValueReader.Sub_0084709C(movementmode));
  end;
end;

{ 0x005FF128 }
function DScriptGetCameraTrackMovementMode(const name: AnsiString): AnsiString; stdcall;
begin
  { no nil test of the track, as in the original }
  if TL <> nil then
    Result := ValueReader.Sub_0084707C(TL.Sub_005999B0(name).Sub_00597F88)
  else
    Result := '';
end;

{ 0x005FF16C }
function DScriptGetCameraCurrentTrackIndex: Integer; stdcall;
begin
  if TL <> nil then
    Result := TL.CurrentTrackIndex
  else
    Result := 0;
end;

{ 0x005FF18C }
function DScriptGetCameraTrackListCount: Integer; stdcall;
begin
  { PORT: the original returns an uninitialized register without a track list; 0 here }
  if TL <> nil then
    Result := TL.Sub_00599B04
  else
    Result := 0;
end;

{ 0x005FF1B0 }
procedure DScriptCameraTrackListClear; stdcall;
begin
  if TL <> nil then
    TL.Sub_00599ACC;
end;

{ 0x005FF1D0 }
procedure DScriptCameraTrackClear(const name: AnsiString); stdcall;
begin
  if TL <> nil then
    TL.Sub_005999B0(name).Sub_00599514;
end;

{ 0x005FF1FC }
procedure DScriptDeleteCameraTrack(index: Integer); stdcall;
begin
  if TL <> nil then
    TL.Sub_00599954(index);
end;

{ 0x005FF224 }
procedure DScriptDeleteCameraTrackPointByIndex(const name: AnsiString; index: Integer); stdcall;
begin
  if TL <> nil then
    TL.Sub_005999B0(name).Sub_005994E0(index);
end;

{ 0x005FF254 }
function DScriptGetCameraTrackNameByIndex(index: Integer): AnsiString; stdcall;
begin
  if TL <> nil then
    Result := TL.Sub_00599988(index).FName
  else
    Result := '';
end;

{ 0x005FF294 }
function DScriptGetCameraTrackIndexByName(const name: AnsiString): Integer; stdcall;
begin
  if TL <> nil then
    Result := TL.Sub_00599AC0(TL.Sub_005999B0(name))
  else
    Result := -1;
end;

{ 0x005FF2D4 }
procedure DScriptSetCameraCurrentTrackIndex(currenttrackindex: Integer); stdcall;
begin
  if TL <> nil then
    TL.CurrentTrackIndex := currenttrackindex;
end;

{ 0x005FF300 }
procedure DScriptSetMainCameraRotateXYZ(x: Single; y: Single; z: Single); stdcall;
begin
  Cam.ScriptMoveDirection := OSWGeometry.Sub_004A2188(x, y, z);
end;

{ 0x005FF348 }
procedure DScriptSetMainCameraRotateToTargetDir(rotatetotargetdir: Boolean); stdcall;
begin
  Cam.ScriptField0302 := rotatetotargetdir;
end;

{ 0x005FF368 }
procedure DScriptSetMainCameraPositionXZ(x: Single; z: Single); stdcall;
begin
  Cam.Sub_007A5C08(x);
  Cam.Sub_007A5C30(z);
end;

{ 0x005FF39C }
procedure DScriptSetMainCameraMoveToTargetXZ(x: Single; z: Single); stdcall;
begin
  Cam.ScriptField0497 := x;
  Cam.ScriptField0498 := z;
  Cam.Sub_007A60B8(True);
end;

{ 0x005FF3E4 }
procedure DScriptSetMainCameraMoveToTarget(val: Boolean); stdcall;
begin
  Cam.Sub_007A60B8(val);
end;

{ 0x005FF400 }
function DScriptGetMainCameraMoveToTarget: Boolean; stdcall;
begin
  Result := Cam.ScriptField0506;
end;

{ 0x005FF414 }
procedure DScriptSetMainCameraMoveToTargetSpeed(val: Single); stdcall;
begin
  Cam.ScriptField0496 := val;
end;

{ 0x005FF434 }
function DScriptGetMainCameraMoveToTargetSpeed: Single; stdcall;
begin
  Result := Cam.ScriptField0496;
end;

{ 0x005FF450 }
procedure DScriptGetCameraAbsoluteLeftDirection(var x: Single; var y: Single; var z: Single); stdcall;
var
  C: TXCamera;
begin
  C := Cam;
  x := C.ScriptField0384[0];
  y := C.ScriptField0384[1];
  z := C.ScriptField0384[2];
end;

{ 0x005FF488 }
procedure DScriptGetCameraAbsoluteRightDirection(var x: Single; var y: Single; var z: Single); stdcall;
var
  C: TXCamera;
begin
  C := Cam;
  x := -C.ScriptField0384[0];
  y := -C.ScriptField0384[1];
  z := -C.ScriptField0384[2];
end;

{ 0x005FF4C8 }
procedure DScriptGetCameraAbsoluteForwardDirection(var x: Single; var y: Single; var z: Single); stdcall;
var
  C: TXCamera;
begin
  C := Cam;
  x := C.ScriptField0383[0];
  y := C.ScriptField0383[1];
  z := C.ScriptField0383[2];
end;

{ 0x005FF500 }
procedure DScriptGetCameraAbsoluteBackwardDirection(var x: Single; var y: Single; var z: Single); stdcall;
var
  C: TXCamera;
begin
  C := Cam;
  x := -C.ScriptField0383[0];
  y := -C.ScriptField0383[1];
  z := -C.ScriptField0383[2];
end;

{ 0x005FF540 }
procedure DScriptGetCameraAbsolutePosition(var x: Single; var y: Single; var z: Single); stdcall;
var
  C: TXCamera;
begin
  C := Cam;
  x := C.Sub_004CA428[0];
  y := C.Sub_004CA428[1];
  z := C.Sub_004CA428[2];
end;

{ 0x005FF594 }
procedure DScriptGetCameraPosition(var x: Single; var y: Single; var z: Single); stdcall;
var
  V: TVector;
begin
  V := Cam.FPosition.AsVector;
  x := V[0];
  y := V[1];
  z := V[2];
end;

{ 0x005FF5C8 }
procedure DScriptGetCameraTargetPosition(var x: Single; var y: Single; var z: Single); stdcall;
var
  V: TVector;
begin
  V := Cam.FTargetObject.FPosition.AsVector;
  x := V[0];
  y := V[1];
  z := V[2];
end;

{ 0x005FF600 }
function DScriptGetCameraElasticDistance: Single; stdcall;
begin
  Result := Cam.ScriptElasticDistance;
end;

{ 0x005FF61C }
procedure DScriptSetCameraElasticMoveDirection(x: Single; y: Single; z: Single); stdcall;
var
  V: TAffineVector;
begin
  V := OSWGeometry.Sub_004A2144(x, y, z);
  Cam.Sub_007AEAC4(V);
  Cam.Sub_007A8C3C(True);
end;

{ 0x005FF664 }
procedure DScriptSetCameraElasticDistance(dist: Single); stdcall;
begin
  Cam.Sub_007AB56C(dist);
end;

{ 0x005FF680 }
procedure DScriptSetCameraElasticRotateFactor(factor: Single); stdcall;
begin
  Cam.ScriptElasticRotateFactor := factor;
  Cam.Sub_007AEA4C(True);
end;

{ 0x005FF6B4 }
procedure DScriptSetCameraElasticVRotateFactor(factor: Single); stdcall;
begin
  Cam.ScriptElasticVRotateFactor := factor;
  Cam.Sub_007AEA88(True);
end;

{ 0x005FF6E8 }
procedure DScriptSetCameraElasticMoveFactor(factor: Single); stdcall;
begin
  Cam.ScriptElasticMoveFactor := factor;
end;

{ 0x005FF708 }
procedure DScriptSetCameraElasticMoveTurnOff; stdcall;
begin
  Cam.Sub_007A8C3C(False);
end;

{ 0x005FF720 }
procedure DScriptSetCameraElasticRotationTurnOff; stdcall;
begin
  Cam.Sub_007AEA4C(False);
  Cam.Sub_007AEA88(False);
end;

{ 0x005FF74C }
procedure DScriptSetCameraElasticTargetObject(gohandle: Integer); stdcall;
var
  G: TXGameObject;
begin
  G := TXGameObject(Script.Sub_00706090(Obj(gohandle)));
  if G <> nil then
    Cam.Sub_007AEF44(G)
  else
    Cam.Sub_007AEF44(nil);
end;

{ 0x005FF794 }
function DScriptGetCameraElasticTargetObject: Integer; stdcall;
begin
  Result := HandleOf(Cam.ScriptElasticTargetObject);
end;

{ 0x005FF7A8 }
function DScriptGetCameraElasticAbsoluteHeightByXZ(x: Single; z: Single): Single; stdcall;
var
  H: Single;
begin
  H := Cam.Sub_007AC19C(x, z);
  Result := Script.F4C.Sub_007101F8.Sub_0080FFE0(x, -z) + H;
end;

{ 0x005FF810 }
function DScriptGetCameraAbsoluteHeightByXZ(x: Single; z: Single): Single; stdcall;
begin
  Result := Script.F4C.Sub_007101F8.Sub_0080FFE0(x, -z);
end;

{ 0x005FF850 }
function DScriptAddCameraTrack: Integer; stdcall;
begin
  if TL <> nil then
  begin
    TL.Sub_00599930;
    Result := TL.Sub_00599B04 - 1;
  end
  else
    Result := -1;
end;

{ 0x005FF884 }
procedure DScriptAddCameraTrackPoint(const name: AnsiString; targetx: Single; targety: Single; targetz: Single; eyex: Single; eyey: Single; eyez: Single); stdcall;
var
  P: TXCameraTrackPoint;
begin
  if TL <> nil then
  begin
    P := TL.Sub_005999B0(name).Sub_00599494;
    P.FEye.Sub_00890D34(0, eyex);
    P.FEye.Sub_00890D34(1, eyey);
    P.FEye.Sub_00890D34(2, eyez);
    P.FTarget.Sub_00890D34(0, targetx);
    P.FTarget.Sub_00890D34(1, targety);
    P.FTarget.Sub_00890D34(2, targetz);
  end;
end;

{ 0x005FF910 }
procedure DScriptInsertCameraTrackPoint(const name: AnsiString; index: Integer; targetx: Single; targety: Single; targetz: Single; eyex: Single; eyey: Single; eyez: Single); stdcall;
var
  P: TXCameraTrackPoint;
begin
  if TL <> nil then
  begin
    P := TL.Sub_005999B0(name).Sub_0059954C(index);
    P.FEye.Sub_00890D34(0, eyex);
    P.FEye.Sub_00890D34(1, eyey);
    P.FEye.Sub_00890D34(2, eyez);
    P.FTarget.Sub_00890D34(0, targetx);
    P.FTarget.Sub_00890D34(1, targety);
    P.FTarget.Sub_00890D34(2, targetz);
  end;
end;

{ 0x005FF9A0 }
procedure DScriptSetCameraTrackAccelerationFactor(const name: AnsiString; accelerationfactor: Single); stdcall;
begin
  if TL <> nil then
    TL.Sub_005999B0(name).FAccelerationFactor := accelerationfactor;
end;

{ 0x005FF9D0 }
procedure DScriptSetCameraTrackSmoothMoveStepInterval(const name: AnsiString; smoothmovestepinterval: Integer); stdcall;
begin
  if TL <> nil then
    TL.Sub_005999B0(name).FSmoothMoveStepInterval := smoothmovestepinterval;
end;

{ 0x005FFA00 }
procedure DScriptSetCameraTrackSmoothMoveStep(const name: AnsiString; smoothmovestep: Single); stdcall;
begin
  if TL <> nil then
    TL.Sub_005999B0(name).FSmoothMoveStep := smoothmovestep;
end;

{ 0x005FFA30 }
procedure DScriptSetCameraTrackSmoothMoveTime(const name: AnsiString; time: Single); stdcall;
var
  T: TXCameraTrack;
begin
  if TL <> nil then
  begin
    T := TL.Sub_005999B0(name);
    if T <> nil then
      T.Sub_005986D8(time);
  end;
end;

{ 0x005FFA64 }
procedure DScriptSetCameraTrackSmoothLocalMoveTime(const name: AnsiString; time: Single); stdcall;
var
  T: TXCameraTrack;
begin
  if TL <> nil then
  begin
    T := TL.Sub_005999B0(name);
    if T <> nil then
      T.Sub_0059879C(time);
  end;
end;

{ 0x005FFA98 }
procedure DScriptSetCameraTrackSmoothLocalMoveStepInterval(const name: AnsiString; smoothlocalmovestepinterval: Integer); stdcall;
begin
  if TL <> nil then
    TL.Sub_005999B0(name).FSmoothLocalMoveStepInterval := smoothlocalmovestepinterval;
end;

{ 0x005FFAC8 }
procedure DScriptSetCameraTrackSmoothLocalMoveStep(const name: AnsiString; smoothlocalmovestep: Single); stdcall;
var
  T: TXCameraTrack;
begin
  if TL <> nil then
  begin
    T := TL.Sub_005999B0(name);
    if T <> nil then
      T.FSmoothLocalMoveStep := smoothlocalmovestep;
  end;
end;

{ 0x005FFAFC }
procedure DScriptSetCameraTrackSmooth(const name: AnsiString; smooth: Boolean); stdcall;
var
  T: TXCameraTrack;
begin
  if TL <> nil then
  begin
    T := TL.Sub_005999B0(name);
    if T <> nil then
      T.Sub_00597FA4(smooth);
  end;
end;

{ 0x005FFB30 }
function DScriptGetCameraTrackSmooth(const name: AnsiString): Boolean; stdcall;
var
  T: TXCameraTrack;
begin
  { PORT: the original returns an uninitialized register when the track is missing; False here }
  Result := False;
  if TL <> nil then
  begin
    T := TL.Sub_005999B0(name);
    if T <> nil then
      Result := T.FSmooth;
  end;
end;

{ 0x005FFB68 }
function DScriptGetCameraTrackSmoothMoveTime(const name: AnsiString): Single; stdcall;
var
  T: TXCameraTrack;
begin
  { the original leaves the result undefined when the track is missing; 0 here }
  Result := 0;
  if TL <> nil then
  begin
    T := TL.Sub_005999B0(name);
    if T <> nil then
      Result := T.Sub_00598740;
  end;
end;

{ 0x005FFBA8 }
function DScriptGetCameraTrackSmoothLocalMoveTime(const name: AnsiString): Single; stdcall;
var
  T: TXCameraTrack;
begin
  { the original leaves the result undefined when the track is missing; 0 here }
  Result := 0;
  if TL <> nil then
  begin
    T := TL.Sub_005999B0(name);
    if T <> nil then
      Result := T.Sub_00598804;
  end;
end;

{ 0x005FFBE8 }
procedure DScriptSetCameraMoveSpeedToMark(movespeedtomark: Single); stdcall;
begin
  if Script.F4C <> nil then
    Cam.ScriptField0501 := movespeedtomark;
end;

{ 0x005FFC10 }
function DScriptGetCameraMoveSpeedToMark: Single; stdcall;
begin
  if Script.F4C <> nil then
    Result := Cam.ScriptField0501
  else
    Result := 0;
end;

{ 0x005FFC40 }
procedure DScriptSetCameraTurnSpeedToMark(turnspeedtomark: Single); stdcall;
begin
  if Script.F4C <> nil then
    Cam.ScriptField0712 := turnspeedtomark;
end;

{ 0x005FFC68 }
function DScriptGetCameraTurnSpeedToMark: Single; stdcall;
begin
  if Script.F4C <> nil then
    Result := Cam.ScriptField0712
  else
    Result := 0;
end;

{ 0x005FFC98 }
procedure DScriptSetCameraRelativeMarkQuarter(const relativemarkquarter: AnsiString); stdcall;
var
  Q: Byte;
begin
  if Script.F4C <> nil then
  begin
    Q := ValueReader.Sub_008471A4(relativemarkquarter);
    Cam.Sub_007A8C0C(Q);
  end;
end;

{ 0x005FFCC8 }
function DScriptGetCameraRelativeMarkQuarter: AnsiString; stdcall;
begin
  if Script.F4C <> nil then
    Result := ValueReader.Sub_00847184(Cam.ScriptRelativeMarkQuarter)
  else
    Result := '';
end;

{ 0x005FFD04 }
procedure DScriptSetCameraMoveToMarkObject(movetomarkobject: Boolean); stdcall;
begin
  if Script.F4C <> nil then
    Cam.Sub_007A8C14(movetomarkobject);
end;

{ 0x005FFD2C }
function DScriptGetCameraMoveToMarkObject: Boolean; stdcall;
begin
  if Script.F4C <> nil then
    Result := Cam.ScriptMoveToMarkObject
  else
    Result := False;
end;

{ 0x005FFD50 }
procedure DScriptSetCameraTurnToMarkObject(turntomarkobject: Boolean); stdcall;
begin
  if Script.F4C <> nil then
    Cam.Sub_007A8D6C(turntomarkobject);
end;

{ 0x005FFD78 }
function DScriptGetCameraTurnToMarkObject: Boolean; stdcall;
begin
  if Script.F4C <> nil then
    Result := Cam.ScriptTurnToMarkObject
  else
    Result := False;
end;

{ 0x005FFD9C }
procedure DScriptSetCameraMarkObjectByHandle(gohandle: Integer); stdcall;
var
  G: TObject;
begin
  if Script.F4C <> nil then
  begin
    G := Script.Sub_00706090(Obj(gohandle));
    Cam.Sub_007A8DE8(G);
  end;
end;

{ 0x005FFDD0 }
function DScriptGetCameraMarkObjectHandle: Integer; stdcall;
begin
  if Script.F4C <> nil then
    Result := HandleOf(Cam.Sub_007A8E94)
  else
    Result := 0;
end;

{ 0x005FFDF4 }
procedure DScriptSetCameraAutoRayCast(autoraycast: Boolean); stdcall;
begin
  if Script.F4C <> nil then
    Cam.ScriptField0295 := autoraycast;
end;

{ 0x005FFE1C }
function DScriptGetCameraAutoRayCast: Boolean; stdcall;
begin
  if Script.F4C <> nil then
    Result := Cam.ScriptField0295
  else
    Result := False;
end;

{ 0x005FFE40 }
procedure DScriptAddCameraInfo(const cameraname: AnsiString); stdcall;
begin
  CL.Sub_007AA0EC(ShortString(cameraname));
end;

{ 0x005FFE7C }
function DScriptGetCameraInfoCount: Integer; stdcall;
begin
  Result := CL.Count;
end;

{ 0x005FFE90 }
function DScriptGetCameraInfoNameByIndex(const index: Integer): AnsiString; stdcall;
begin
  if (index >= 0) and (index < CL.Count) then
    Result := CL.Sub_007AA1B8(index)^.Name
  else
    Result := '';
end;

{ 0x005FFEE0 }
procedure DScriptCameraInfoSaveFromCurrentView(const cameraname: AnsiString); stdcall;
var
  I: Integer;
begin
  I := CL.Sub_007AA044(ShortString(cameraname));
  if (I >= 0) and not CL.MainCamera.ScriptTracking and not CL.MainCamera.ScriptMoveToMarkObject and
    not CL.MainCamera.ScriptTurnToMarkObject then
    CL.MainCamera.Sub_007A95E8(CL.Sub_007AA1B8(I));
end;

{ 0x005FFFAC }
procedure DScriptCameraInfoNormalizeToElastic(const cameraname: AnsiString); stdcall;
var
  I: Integer;
begin
  I := CL.Sub_007AA044(ShortString(cameraname));
  if I >= 0 then
    CL.MainCamera.Sub_007AEB98(CL.Sub_007AA1B8(I));
end;

{ 0x00600020 }
procedure DScriptCameraInfoNormalizeToFreeRotation(const cameraname: AnsiString); stdcall;
var
  I: Integer;
begin
  I := CL.Sub_007AA044(ShortString(cameraname));
  if I >= 0 then
    CL.MainCamera.Sub_007AEDFC(CL.Sub_007AA1B8(I));
end;

{ 0x00600094 }
function DScriptCameraInfoLoadWithProperties(tx: Single; ty: Single; tz: Single; cx: Single; cy: Single; cz: Single): Boolean; stdcall;
var
  C: TXCamera;
  T, E: TAffineVector;
begin
  C := Cam;
  if C.ScriptTracking or C.ScriptMoveToMarkObject or C.ScriptTurnToMarkObject then
    Result := False
  else
  begin
    T := OSWGeometry.Sub_004A2188(tx, ty, tz);
    E := OSWGeometry.Sub_004A2188(cx, cy, cz);
    E := OSWGeometry.Sub_004A2504(E, T);
    if CL.ScriptSmoothingChange then
    begin
      Cam.ScriptField0848 := T;
      Cam.ScriptField0151 := E;
      Cam.Sub_007A5D44(True);
    end
    else
    begin
      Cam.FTargetObject.FPosition.AsAffineVector := T;
      Cam.FPosition.AsAffineVector := E;
    end;
    Result := True;
  end;
end;

{ 0x006001E0 }
function DScriptCameraInfoSaveWithProperties(const cameraname: AnsiString; tx: Single; ty: Single; tz: Single; cx: Single; cy: Single; cz: Single): Boolean; stdcall;
var
  T, E: TAffineVector;
  Info: PXCameraInfo;
begin
  Result := False;
  T := OSWGeometry.Sub_004A2188(tx, ty, tz);
  E := OSWGeometry.Sub_004A2188(cx, cy, cz);
  E := OSWGeometry.Sub_004A2504(E, T);
  if CL.Sub_007AA044(ShortString(cameraname)) >= 0 then
  begin
    Info := CL.Sub_007AA198(ShortString(cameraname));
    CL.MainCamera.Sub_007A95E8(Info);
    Info^.TargetX := T[0];
    Info^.TargetY := T[1];
    Info^.TargetZ := T[2];
    Info^.PosX := E[0];
    Info^.PosY := E[1];
    Info^.PosZ := E[2];
    Result := True;
  end;
end;

{ 0x006002DC }
function DScriptCameraInfoReadProperties(const cameraname: AnsiString; var tx, ty, tz, cx, cy, cz: Single): Boolean; stdcall;
var
  Info: PXCameraInfo;
begin
  Result := False;
  if CL.Sub_007AA044(ShortString(cameraname)) >= 0 then
  begin
    Info := CL.Sub_007AA198(ShortString(cameraname));
    tx := Info^.TargetX;
    ty := Info^.TargetY;
    tz := Info^.TargetZ;
    cx := Info^.TargetX + Info^.PosX;
    cy := Info^.TargetY + Info^.PosY;
    cz := Info^.TargetZ + Info^.PosZ;
    Result := True;
  end;
end;

{ 0x00600390 }
procedure DScriptCameraInfoLoadToCurrentView(const cameraname: AnsiString); stdcall;
var
  I: Integer;
begin
  I := CL.Sub_007AA044(ShortString(cameraname));
  if (I >= 0) and not CL.MainCamera.ScriptTracking and not CL.MainCamera.ScriptMoveToMarkObject and
    not CL.MainCamera.ScriptTurnToMarkObject then
    CL.Sub_007AA23C(CL.Sub_007AA1B8(I));
end;

{ 0x00600450 }
procedure DScriptCameraInfoAssignFromCamera(const cameraname, fromcameraname: AnsiString); stdcall;
var
  I, J: Integer;
  Dest, Source: PXCameraInfo;
begin
  I := CL.Sub_007AA044(ShortString(cameraname));
  J := CL.Sub_007AA044(ShortString(fromcameraname));
  if (I >= 0) and (J >= 0) then
  begin
    Dest := CL.Sub_007AA1B8(I);
    Source := CL.Sub_007AA1B8(J);
    CL.Sub_007AA1CC(Source, Dest);
  end;
end;

{ 0x00600508 }
procedure DScriptDeleteCameraInfo(const cameraname: AnsiString); stdcall;
var
  N: AnsiString;
begin
  N := cameraname;
  CL.Sub_007AA178(ShortString(N));
end;

{ 0x00600580 }
procedure DScriptSetCameraInfoSmoothingTime(time: Single); stdcall;
begin
  if time > 0 then
    CL.ScriptSmoothingTime := time;
end;

{ 0x006005B8 }
procedure DScriptSetCameraInfoSmoothingChange(change: Boolean); stdcall;
begin
  CL.ScriptSmoothingChange := change;
end;

{ 0x006005D8 }
function DScriptGetCameraInfoSmoothingTime: Single; stdcall;
begin
  Result := CL.ScriptSmoothingTime;
end;

{ 0x006005F4 }
function DScriptGetCameraInfoSmoothingChange: Boolean; stdcall;
begin
  Result := CL.ScriptSmoothingChange;
end;

{ 0x00600608 }
procedure DScriptSetCameraElasticRestrict(leftx: Single; topy: Single; rightx: Single; bottomy: Single); stdcall;
var
  R: TXCameraRestrictInfo;
begin
  R := Cam.ScriptRestrictInfo;
  R.MinX := leftx;
  R.MaxX := rightx;
  R.MinZ := topy;
  R.MaxZ := bottomy;
  Cam.Sub_007AB648(R);
end;

{ 0x00600664 }
procedure DScriptGetCameraElasticRestrict(var leftx: Single; var topy: Single; var rightx: Single; var bottomy: Single); stdcall;
var
  R: TXCameraRestrictInfo;
begin
  R := Cam.ScriptRestrictInfo;
  leftx := R.MinX;
  rightx := R.MaxX;
  topy := R.MinZ;
  bottomy := R.MaxZ;
end;

{ 0x006006B4 }
function DScriptIsCameraMoveToPosition: Boolean; stdcall;
begin
  Result := Cam.ScriptField0957;
end;

{ 0x006006C8 }
procedure DScriptSetCameraElasticTargetDistance(dist: Single); stdcall;
begin
  Cam.Sub_007AF1E8(dist);
end;

{ 0x006006E4 }
function DScriptGetCameraElasticTargetDistance: Single; stdcall;
begin
  Result := Cam.Sub_007AF120;
end;

{ 0x00600700 }
procedure DScriptSetCameraElasticTargetAngle(angle: Single); stdcall;
begin
  Cam.Sub_007AF154(angle);
end;

{ 0x0060071C }
function DScriptGetCameraElasticTargetAngle: Single; stdcall;
begin
  Result := Cam.Sub_007AF0DC;
end;

{ 0x00600738 }
function DScriptGetCameraDistToGroups: Single; stdcall;
begin
  Result := CL.ScriptDistToGroups;
end;

{ 0x00600754 }
procedure DScriptSetCameraDistToGroups(disttogroups: Single); stdcall;
begin
  CL.ScriptDistToGroups := disttogroups;
end;

{ 0x00600774 }
function DScriptGetCameraBounded: Boolean; stdcall;
begin
  Result := Cam.ScriptBounded;
end;

{ 0x00600788 }
procedure DScriptSetCameraBounded(bounded: Boolean); stdcall;
begin
  Cam.Sub_007A93EC(bounded);
end;

{ 0x006007A4 }
function DScriptGetCameraHeightTarget: Single; stdcall;
begin
  Result := Cam.ScriptHeightTarget;
end;

{ 0x006007C0 }
procedure DScriptSetCameraPropertiesFromFile(const sfilename: AnsiString); stdcall;
begin
  Script.F4C.FResource.CameraElasticFileName := sfilename;
end;

{ 0x006007DC }
function DScriptGetCameraPropertieFileName: AnsiString; stdcall;
begin
  Result := Script.F4C.FResource.FCameraElasticFileName;
end;

{ 0x006007FC }
function DScriptGetCameraExist(const cameraname: AnsiString): Boolean; stdcall;
begin
  Result := CL.Sub_007AA044(ShortString(cameraname)) >= 0;
end;

{ 0x00600840 }
function DScriptGetCameraFreeRotationMode: Boolean; stdcall;
begin
  Result := Cam.ScriptField0322;
end;

{ 0x00600854 }
function DScriptGetCameraDistanceToTargetObject: Single; stdcall;
var
  V: TAffineVector;
begin
  V := Cam.FPosition.AsAffineVector;
  Result := OSWGeometry.Sub_004A31FC(V);
end;

{ 0x00600884 }
function DScriptGetCameraDynamicFocalLength: Boolean; stdcall;
begin
  Result := Cam.ScriptDynamicFocalLength;
end;

{ 0x00600898 }
procedure DScriptSetCameraDynamicFocalLength(adynamicfocallength: Boolean); stdcall;
begin
  Cam.ScriptDynamicFocalLength := adynamicfocallength;
end;

{ 0x006008B8 }
procedure DScriptSetCameraElasticModesTargetRayCast(val: Boolean); stdcall;
begin
  Cam.Sub_007AE9D0(val);
end;

{ 0x006008D4 }
procedure DScriptSetCameraElasticModesCameraRayCast(val: Boolean); stdcall;
begin
  Cam.Sub_007AE994(val);
end;

{ 0x006008F0 }
function DScriptCameraInfoReadDepthOfView(const cameraname: AnsiString): Single; stdcall;
var
  Bits: LongWord;
begin
  { PORT: quirk of the original kept: it returns the bits of the preset pointer (not its DepthOfView) as a Float }
  Bits := 0;
  if CL.Sub_007AA044(ShortString(cameraname)) >= 0 then
    Bits := LongWord(PtrUInt(CL.Sub_007AA198(ShortString(cameraname))));
  Result := PSingle(@Bits)^;
end;

{ 0x00600970 }
procedure DScriptCameraInfoWriteDepthOfView(const cameraname: AnsiString; const d: Single); stdcall;
begin
  if CL.Sub_007AA044(ShortString(cameraname)) >= 0 then
    CL.Sub_007AA198(ShortString(cameraname))^.DepthOfView := d;
end;

{ 0x006009E8 }
function DScriptGetCameraDepthOfView: Single; stdcall;
begin
  Result := Cam.FDepthOfView;
end;

{ 0x00600A04 }
procedure DScriptSetCameraDepthOfView(const d: Single); stdcall;
begin
  Cam.DepthOfView := d;
end;

{ 0x00600A20 }
function DScriptGetCameraDynamicDOF: Boolean; stdcall;
begin
  Result := Cam.ScriptDynamicDOF;
end;

{ 0x00600A34 }
procedure DScriptSetCameraDynamicDOF(const dynamicdof: Boolean); stdcall;
begin
  Cam.ScriptDynamicDOF := dynamicdof;
end;

{ 0x00600A54 }
function DScriptGetCameraDynFogDepth: Boolean; stdcall;
begin
  Result := Cam.ScriptDynFogDepth;
end;

{ 0x00600A68 }
procedure DScriptSetCameraDynFogDepth(const val: Boolean); stdcall;
begin
  Cam.ScriptDynFogDepth := val;
end;

{ 0x00600A88 }
function DScriptGetCameraDynFogStart: Single; stdcall;
begin
  Result := Cam.ScriptDynFogStart;
end;

{ 0x00600AA4 }
procedure DScriptSetCameraDynFogStart(const val: Single); stdcall;
begin
  Cam.ScriptDynFogStart := val;
end;

{ 0x00600AC4 }
function DScriptGetCameraDynFogEnd: Single; stdcall;
begin
  Result := Cam.ScriptDynFogEnd;
end;

{ 0x00600AE0 }
procedure DScriptSetCameraDynFogEnd(const val: Single); stdcall;
begin
  Cam.ScriptDynFogEnd := val;
end;

{ 0x00600B00 }
function DScriptGetCameraDynFogDensity: Single; stdcall;
begin
  Result := Cam.ScriptDynFogDensity;
end;

{ 0x00600B1C }
procedure DScriptSetCameraDynFogDensity(const val: Single); stdcall;
begin
  Cam.ScriptDynFogDensity := val;
end;

{ 0x00600B3C }
function DScriptGetCameraDynFogPower: Single; stdcall;
begin
  Result := Cam.ScriptDynFogPower;
end;

{ 0x00600B58 }
procedure DScriptSetCameraDynFogPower(const val: Single); stdcall;
begin
  Cam.ScriptDynFogPower := val;
end;

{ 0x00600B78 }
function DScriptGetCameraDynFogOffset: Single; stdcall;
begin
  Result := Cam.ScriptDynFogOffset;
end;

{ 0x00600B94 }
procedure DScriptSetCameraDynFogOffset(const val: Single); stdcall;
begin
  Cam.ScriptDynFogOffset := val;
end;

{ 0x00600BB4 }
procedure DScriptSetCameraRestrictInfo(const leftx, rightx, forwardy, backwardy, heighttargetmin, sphereheight, sphereheightmin, spherelength, spherelengthmin: Single); stdcall;
var
  R: TXCameraRestrictInfo;
begin
  R := Cam.ScriptRestrictInfo;
  R.MinX := leftx;
  R.MaxX := rightx;
  R.MinZ := forwardy;
  R.MaxZ := backwardy;
  R.MinTargetHeight := heighttargetmin;
  R.SphereHeight := sphereheight;
  R.Member1074 := sphereheightmin;
  R.SphereLength := spherelength;
  R.Member1075 := spherelengthmin;
  Cam.Sub_007AB648(R);
end;

{ 0x00600C2C }
procedure DScriptGetCameraRestrictInfo(var leftx: Single; var rightx: Single; var forwardy: Single; var backwardy: Single; var heighttargetmin: Single; var sphereheight: Single; var sphereheightmin: Single; var spherelength: Single; var spherelengthmin: Single); stdcall;
var
  R: TXCameraRestrictInfo;
begin
  R := Cam.ScriptRestrictInfo;
  leftx := R.MinX;
  rightx := R.MaxX;
  forwardy := R.MinZ;
  backwardy := R.MaxZ;
  heighttargetmin := R.MinTargetHeight;
  sphereheight := R.SphereHeight;
  sphereheightmin := R.Member1074;
  spherelength := R.SphereLength;
  spherelengthmin := R.Member1075;
end;

{ 0x00600CA4 }
procedure DScriptSetCameraFreeRotationInfo(const minheightminangle, minheightmaxangle, maxheightminangle, maxheightmaxangle, anglelerppower, mindisttotargetobject, maxdisttotargetobject, maxheightlerpfactor: Single); stdcall;
var
  R: TXCameraFreeRotationInfo;
begin
  R := Cam.ScriptFreeRotationInfo;
  R.MinHeightMinAngle := minheightminangle;
  R.MinHeightMaxAngle := minheightmaxangle;
  R.MaxHeightMinAngle := maxheightminangle;
  R.MaxHeightMaxAngle := maxheightmaxangle;
  R.AngleLerpPower := anglelerppower;
  R.MinDistToTargetObject := mindisttotargetobject;
  R.MaxDistToTargetObject := maxdisttotargetobject;
  R.MaxHeightLerpFactor := maxheightlerpfactor;
  Cam.ScriptFreeRotationInfo := R;
end;

{ 0x00600D20 }
procedure DScriptGetCameraFreeRotationInfo(var minheightminangle: Single; var minheightmaxangle: Single; var maxheightminangle: Single; var maxheightmaxangle: Single; var anglelerppower: Single; var MinDistToTarget: Single; var MaxDistToTarget: Single; var maxheightlerpfactor: Single); stdcall;
var
  R: TXCameraFreeRotationInfo;
begin
  R := Cam.ScriptFreeRotationInfo;
  minheightminangle := R.MinHeightMinAngle;
  minheightmaxangle := R.MinHeightMaxAngle;
  maxheightminangle := R.MaxHeightMinAngle;
  maxheightmaxangle := R.MaxHeightMaxAngle;
  anglelerppower := R.AngleLerpPower;
  MinDistToTarget := R.MinDistToTargetObject;
  MaxDistToTarget := R.MaxDistToTargetObject;
  maxheightlerpfactor := R.MaxHeightLerpFactor;
end;

{ 0x00600D90 }
procedure DScriptSetCameraFocalLengthInfo(const minfocallength, maxfocallength, focallengthpower: Single); stdcall;
begin
  Cam.ScriptMinFocalLength := minfocallength;
  Cam.ScriptMaxFocalLength := maxfocallength;
  Cam.ScriptFocalLengthPower := focallengthpower;
end;

{ 0x00600DDC }
procedure DScriptGetCameraFocalLengthInfo(var minfocallength: Single; var maxfocallength: Single; var focallengthpower: Single); stdcall;
begin
  minfocallength := Cam.ScriptMinFocalLength;
  maxfocallength := Cam.ScriptMaxFocalLength;
  focallengthpower := Cam.ScriptFocalLengthPower;
end;

{ 0x00600E2C }
procedure DScriptSetCameraSceneScale(const scenescalex, scenescaley: Single); stdcall;
begin
  Cam.SceneScaleX := scenescalex;
  Cam.SceneScaleY := scenescaley;
end;

{ 0x00600E60 }
procedure DScriptGetCameraSceneScale(var scenescalex: Single; var scenescaley: Single); stdcall;
begin
  scenescalex := Cam.FSceneScaleX;
  scenescaley := Cam.FSceneScaleY;
end;

{ 0x00600E98 }
procedure DScriptGetCameraFrustumQuadrangle(var x0: Single; var y0: Single; var z0: Single; var x1: Single; var y1: Single; var z1: Single; var x2: Single; var y2: Single; var z2: Single; var x3: Single; var y3: Single; var z3: Single); stdcall;
var
  Q: TXSpaceQuad;
begin
  Q := Script.F4C.Sub_00710238.FViewQuad;
  x0 := Q[0][0];
  y0 := Q[0][1];
  z0 := Q[0][2];
  x1 := Q[1][0];
  y1 := Q[1][1];
  z1 := Q[1][2];
  x2 := Q[2][0];
  y2 := Q[2][1];
  z2 := Q[2][2];
  x3 := Q[3][0];
  y3 := Q[3][1];
  z3 := Q[3][2];
end;

{ 0x00600F28 }
function DScriptGetCameraFieldOfViewByFocalLength(const focallength, viewportdimension: Single): Single; stdcall;
const
  cHalf: Single = 0.5;
  cTwo: Single = 2.0;
begin
  if focallength = 0 then
    Result := 0
  else
    Result := OSWGeometry.Sub_004A64F4(OSWGeometry.Sub_004A6828(viewportdimension * cHalf, focallength) * cTwo);
end;

{ 0x00600F8C }
function DScriptGetCameraFocalLengthByFieldOfView(const fieldofview, viewportdimension: Single): Single; stdcall;
const
  cTwo: Single = 2.0;
begin
  Result := viewportdimension / (OSWGeometry.Sub_004A6914(OSWGeometry.Sub_004A64B8(fieldofview / cTwo)) * cTwo);
end;

{ 0x00600FCC }
function DScriptGetCameraHandle: Integer; stdcall;
begin
  Result := HandleOf(Cam);
end;

{ 0x00600FDC }
function DScriptGetCameraTargetHandle: Integer; stdcall;
begin
  Result := HandleOf(Cam.FTargetObject);
end;

{ 0x00600FF0 }
function DScriptGetCameraMouseDistanceSpeed: Single; stdcall;
begin
  Result := GM.FField010C;
end;

{ 0x0060100C }
procedure DScriptSetCameraMouseDistanceSpeed(const val: Single); stdcall;
begin
  GM.Sub_00742AA0(val);
end;

{ 0x00601028 }
function DScriptGetCameraMouseRotateFactor: Single; stdcall;
begin
  Result := GM.FField0110;
end;

{ 0x00601044 }
procedure DScriptSetCameraMouseRotateFactor(const val: Single); stdcall;
begin
  GM.Sub_00742AB0(val);
end;

{ 0x00601060 }
procedure DScriptSetCameraEventWheelDelta(const wheeldelta: Integer); stdcall;
begin
  if wheeldelta > 0 then
    GM.Sub_007414F0(Cam.ScriptElasticDistance - GM.FField010C)
  else
    GM.Sub_007414F0(GM.FField010C + Cam.ScriptElasticDistance);
end;

{ 0x006010EC }
procedure DScriptSetCameraEventDistance(const dist: Single); stdcall;
begin
  GM.Sub_007414F0(dist);
end;


{ 0x005FB8C8 }
function RegisterUnit(AUnit: TDSUnit): Boolean;
begin
  AUnit.Sub_0051A78C('procedure SetCameraProgressEnable(bval: Boolean)', @DScriptSetCameraProgressEnable);
  AUnit.Sub_0051A78C(' function GetCameraProgressEnable(): Boolean', @DScriptGetCameraProgressEnable);
  AUnit.Sub_0051A78C('procedure SetCameraControlMode(const cameracontrolmode: String)', @DScriptSetCameraControlMode);
  AUnit.Sub_0051A78C(' function GetCameraControlMode(): String', @DScriptGetCameraControlMode);
  AUnit.Sub_0051A78C('procedure SetCameraControlMouseWheelRotate(val : Boolean)', @DScriptSetCameraControlMouseWheelRotate);
  AUnit.Sub_0051A78C('procedure SetCameraControlMouseWheelDistance(val : Boolean)', @DScriptSetCameraControlMouseWheelDistance);
  AUnit.Sub_0051A78C(' function GetCameraControlMouseWheelRotate : Boolean', @DScriptGetCameraControlMouseWheelRotate);
  AUnit.Sub_0051A78C(' function GetCameraControlMouseWheelDistance : Boolean', @DScriptGetCameraControlMouseWheelDistance);
  AUnit.Sub_0051A78C('procedure SetCameraTrackListEnable(enable: Boolean)', @DScriptSetCameraTrackListEnable);
  AUnit.Sub_0051A78C(' function GetCameraTrackListEnable(): Boolean', @DScriptGetCameraTrackListEnable);
  AUnit.Sub_0051A78C('procedure SetCameraTrackMovementMode(const name: String; const movementmode: String)', @DScriptSetCameraTrackMovementMode);
  AUnit.Sub_0051A78C(' function GetCameraTrackMovementMode(const name: String): String', @DScriptGetCameraTrackMovementMode);
  AUnit.Sub_0051A78C(' function GetCameraCurrentTrackIndex(): Integer', @DScriptGetCameraCurrentTrackIndex);
  AUnit.Sub_0051A78C(' function GetCameraTrackListCount(): Integer', @DScriptGetCameraTrackListCount);
  AUnit.Sub_0051A78C('procedure CameraTrackListClear()', @DScriptCameraTrackListClear);
  AUnit.Sub_0051A78C('procedure CameraTrackClear(const name: String)', @DScriptCameraTrackClear);
  AUnit.Sub_0051A78C('procedure DeleteCameraTrack(index: Integer)', @DScriptDeleteCameraTrack);
  AUnit.Sub_0051A78C('procedure DeleteCameraTrackPointByIndex(const name: String; index: Integer)', @DScriptDeleteCameraTrackPointByIndex);
  AUnit.Sub_0051A78C(' function GetCameraTrackNameByIndex(index: Integer): String', @DScriptGetCameraTrackNameByIndex);
  AUnit.Sub_0051A78C(' function GetCameraTrackIndexByName(const name: String): Integer', @DScriptGetCameraTrackIndexByName);
  AUnit.Sub_0051A78C('procedure SetCameraCurrentTrackIndex(currenttrackindex: Integer)', @DScriptSetCameraCurrentTrackIndex);
  AUnit.Sub_0051A78C('procedure SetMainCameraRotateXYZ(x: Float; y: Float; z: Float)', @DScriptSetMainCameraRotateXYZ);
  AUnit.Sub_0051A78C('procedure SetMainCameraRotateToTargetDir(rotatetotargetdir: Boolean)', @DScriptSetMainCameraRotateToTargetDir);
  AUnit.Sub_0051A78C('procedure SetMainCameraPositionXZ(x: Float; z: Float)', @DScriptSetMainCameraPositionXZ);
  AUnit.Sub_0051A78C('procedure SetMainCameraMoveToTargetXZ(x: Float; z: Float)', @DScriptSetMainCameraMoveToTargetXZ);
  AUnit.Sub_0051A78C('procedure SetMainCameraMoveToTarget(val: Boolean)', @DScriptSetMainCameraMoveToTarget);
  AUnit.Sub_0051A78C(' function GetMainCameraMoveToTarget: Boolean', @DScriptGetMainCameraMoveToTarget);
  AUnit.Sub_0051A78C('procedure SetMainCameraMoveToTargetSpeed(val: Float)', @DScriptSetMainCameraMoveToTargetSpeed);
  AUnit.Sub_0051A78C(' function GetMainCameraMoveToTargetSpeed: Float', @DScriptGetMainCameraMoveToTargetSpeed);
  AUnit.Sub_0051A78C('procedure GetCameraAbsoluteLeftDirection(var x: Float; var y: Float; var z: Float)', @DScriptGetCameraAbsoluteLeftDirection);
  AUnit.Sub_0051A78C('procedure GetCameraAbsoluteRightDirection(var x: Float; var y: Float; var z: Float)', @DScriptGetCameraAbsoluteRightDirection);
  AUnit.Sub_0051A78C('procedure GetCameraAbsoluteForwardDirection(var x: Float; var y: Float; var z: Float)', @DScriptGetCameraAbsoluteForwardDirection);
  AUnit.Sub_0051A78C('procedure GetCameraAbsoluteBackwardDirection(var x: Float; var y: Float; var z: Float)', @DScriptGetCameraAbsoluteBackwardDirection);
  AUnit.Sub_0051A78C('procedure GetCameraAbsolutePosition(var x: Float; var y: Float; var z: Float)', @DScriptGetCameraAbsolutePosition);
  AUnit.Sub_0051A78C('procedure GetCameraPosition(var x: Float; var y: Float; var z: Float)', @DScriptGetCameraPosition);
  AUnit.Sub_0051A78C('procedure GetCameraTargetPosition(var x: Float; var y: Float; var z: Float)', @DScriptGetCameraTargetPosition);
  AUnit.Sub_0051A78C(' function GetCameraElasticDistance(): Float', @DScriptGetCameraElasticDistance);
  AUnit.Sub_0051A78C('procedure SetCameraElasticMoveDirection(x: Float; y: Float; z: Float)', @DScriptSetCameraElasticMoveDirection);
  AUnit.Sub_0051A78C('procedure SetCameraElasticDistance(dist: Float)', @DScriptSetCameraElasticDistance);
  AUnit.Sub_0051A78C('procedure SetCameraElasticRotateFactor(factor: Float)', @DScriptSetCameraElasticRotateFactor);
  AUnit.Sub_0051A78C('procedure SetCameraElasticVRotateFactor(factor: Float)', @DScriptSetCameraElasticVRotateFactor);
  AUnit.Sub_0051A78C('procedure SetCameraElasticMoveFactor(factor: Float)', @DScriptSetCameraElasticMoveFactor);
  AUnit.Sub_0051A78C('procedure SetCameraElasticMoveTurnOff()', @DScriptSetCameraElasticMoveTurnOff);
  AUnit.Sub_0051A78C('procedure SetCameraElasticRotationTurnOff()', @DScriptSetCameraElasticRotationTurnOff);
  AUnit.Sub_0051A78C('procedure SetCameraElasticTargetObject(gohandle: Integer)', @DScriptSetCameraElasticTargetObject);
  AUnit.Sub_0051A78C(' function GetCameraElasticTargetObject(): Integer', @DScriptGetCameraElasticTargetObject);
  AUnit.Sub_0051A78C(' function GetCameraElasticAbsoluteHeightByXZ(x: Float; z: Float): Float', @DScriptGetCameraElasticAbsoluteHeightByXZ);
  AUnit.Sub_0051A78C(' function GetCameraAbsoluteHeightByXZ(x: Float; z: Float): Float', @DScriptGetCameraAbsoluteHeightByXZ);
  AUnit.Sub_0051A78C(' function AddCameraTrack(): Integer', @DScriptAddCameraTrack);
  AUnit.Sub_0051A78C('procedure AddCameraTrackPoint(const name: String; targetx: Float; targety: Float; targetz: Float; eyex: Float; eyey: Float; eyez: Float)', @DScriptAddCameraTrackPoint);
  AUnit.Sub_0051A78C('procedure InsertCameraTrackPoint(const name: String; index: Integer; targetx: Float; targety: Float; targetz: Float; eyex: Float; eyey: Float; eyez: Float)', @DScriptInsertCameraTrackPoint);
  AUnit.Sub_0051A78C('procedure SetCameraTrackAccelerationFactor(const name: String; accelerationfactor: Float)', @DScriptSetCameraTrackAccelerationFactor);
  AUnit.Sub_0051A78C('procedure SetCameraTrackSmoothMoveStepInterval(const name: String; smoothmovestepinterval: Integer)', @DScriptSetCameraTrackSmoothMoveStepInterval);
  AUnit.Sub_0051A78C('procedure SetCameraTrackSmoothMoveStep(const name: String; smoothmovestep: Float)', @DScriptSetCameraTrackSmoothMoveStep);
  AUnit.Sub_0051A78C('procedure SetCameraTrackSmoothMoveTime(const name: String; time: Float)', @DScriptSetCameraTrackSmoothMoveTime);
  AUnit.Sub_0051A78C('procedure SetCameraTrackSmoothLocalMoveTime(const name: String; time: Float)', @DScriptSetCameraTrackSmoothLocalMoveTime);
  AUnit.Sub_0051A78C('procedure SetCameraTrackSmoothLocalMoveStepInterval(const name: String; smoothlocalmovestepinterval: Integer)', @DScriptSetCameraTrackSmoothLocalMoveStepInterval);
  AUnit.Sub_0051A78C('procedure SetCameraTrackSmoothLocalMoveStep(const name: String; smoothlocalmovestep: Float)', @DScriptSetCameraTrackSmoothLocalMoveStep);
  AUnit.Sub_0051A78C('procedure SetCameraTrackSmooth(const name: String; smooth: Boolean)', @DScriptSetCameraTrackSmooth);
  AUnit.Sub_0051A78C(' function GetCameraTrackSmooth(const name: String): Boolean', @DScriptGetCameraTrackSmooth);
  AUnit.Sub_0051A78C(' function GetCameraTrackSmoothMoveTime(const name: String): Float', @DScriptGetCameraTrackSmoothMoveTime);
  AUnit.Sub_0051A78C(' function GetCameraTrackSmoothLocalMoveTime(const name: String): Float', @DScriptGetCameraTrackSmoothLocalMoveTime);
  AUnit.Sub_0051A78C('procedure SetCameraMoveSpeedToMark(movespeedtomark: Float)', @DScriptSetCameraMoveSpeedToMark);
  AUnit.Sub_0051A78C(' function GetCameraMoveSpeedToMark(): Float', @DScriptGetCameraMoveSpeedToMark);
  AUnit.Sub_0051A78C('procedure SetCameraTurnSpeedToMark(turnspeedtomark: Float)', @DScriptSetCameraTurnSpeedToMark);
  AUnit.Sub_0051A78C(' function GetCameraTurnSpeedToMark(): Float', @DScriptGetCameraTurnSpeedToMark);
  AUnit.Sub_0051A78C('procedure SetCameraRelativeMarkQuarter(const relativemarkquarter: String)', @DScriptSetCameraRelativeMarkQuarter);
  AUnit.Sub_0051A78C(' function GetCameraRelativeMarkQuarter(): String', @DScriptGetCameraRelativeMarkQuarter);
  AUnit.Sub_0051A78C('procedure SetCameraMoveToMarkObject(movetomarkobject: Boolean)', @DScriptSetCameraMoveToMarkObject);
  AUnit.Sub_0051A78C(' function GetCameraMoveToMarkObject(): Boolean', @DScriptGetCameraMoveToMarkObject);
  AUnit.Sub_0051A78C('procedure SetCameraTurnToMarkObject(turntomarkobject: Boolean)', @DScriptSetCameraTurnToMarkObject);
  AUnit.Sub_0051A78C(' function GetCameraTurnToMarkObject(): Boolean', @DScriptGetCameraTurnToMarkObject);
  AUnit.Sub_0051A78C('procedure SetCameraMarkObjectByHandle(gohandle: integer)', @DScriptSetCameraMarkObjectByHandle);
  AUnit.Sub_0051A78C(' function GetCameraMarkObjectHandle(): integer', @DScriptGetCameraMarkObjectHandle);
  AUnit.Sub_0051A78C('procedure SetCameraAutoRayCast(autoraycast: Boolean)', @DScriptSetCameraAutoRayCast);
  AUnit.Sub_0051A78C(' function GetCameraAutoRayCast(): Boolean', @DScriptGetCameraAutoRayCast);
  AUnit.Sub_0051A78C('procedure AddCameraInfo(const cameraname: String)', @DScriptAddCameraInfo);
  AUnit.Sub_0051A78C(' function GetCameraInfoCount: Integer', @DScriptGetCameraInfoCount);
  AUnit.Sub_0051A78C(' function GetCameraInfoNameByIndex(const index : Integer) : String', @DScriptGetCameraInfoNameByIndex);
  AUnit.Sub_0051A78C('procedure CameraInfoSaveFromCurrentView(const cameraname: String)', @DScriptCameraInfoSaveFromCurrentView);
  AUnit.Sub_0051A78C('procedure CameraInfoNormalizeToElastic(const cameraname: String)', @DScriptCameraInfoNormalizeToElastic);
  AUnit.Sub_0051A78C('procedure CameraInfoNormalizeToFreeRotation(const cameraname: String)', @DScriptCameraInfoNormalizeToFreeRotation);
  AUnit.Sub_0051A78C(' function CameraInfoLoadWithProperties(tx: Float; ty: Float; tz: Float; cx: Float; cy: Float; cz: Float): Boolean', @DScriptCameraInfoLoadWithProperties);
  AUnit.Sub_0051A78C(' function CameraInfoSaveWithProperties(const cameraname: String; tx: Float; ty: Float; tz: Float; cx: Float; cy: Float; cz: Float): Boolean', @DScriptCameraInfoSaveWithProperties);
  AUnit.Sub_0051A78C(' function CameraInfoReadProperties(const cameraname: String; var tx, ty, tz, cx, cy, cz: Float): Boolean', @DScriptCameraInfoReadProperties);
  AUnit.Sub_0051A78C('procedure CameraInfoLoadToCurrentView(const cameraname: String)', @DScriptCameraInfoLoadToCurrentView);
  AUnit.Sub_0051A78C('procedure CameraInfoAssignFromCamera(const cameraname, fromcameraname: String)', @DScriptCameraInfoAssignFromCamera);
  AUnit.Sub_0051A78C('procedure DeleteCameraInfo(const cameraname: String)', @DScriptDeleteCameraInfo);
  AUnit.Sub_0051A78C('procedure SetCameraInfoSmoothingTime(time: Float)', @DScriptSetCameraInfoSmoothingTime);
  AUnit.Sub_0051A78C('procedure SetCameraInfoSmoothingChange(change: Boolean)', @DScriptSetCameraInfoSmoothingChange);
  AUnit.Sub_0051A78C(' function GetCameraInfoSmoothingTime(): Float', @DScriptGetCameraInfoSmoothingTime);
  AUnit.Sub_0051A78C(' function GetCameraInfoSmoothingChange(): Boolean', @DScriptGetCameraInfoSmoothingChange);
  AUnit.Sub_0051A78C('procedure SetCameraElasticRestrict(leftx: Float; topy: Float; rightx: Float; bottomy: Float)', @DScriptSetCameraElasticRestrict);
  AUnit.Sub_0051A78C('procedure GetCameraElasticRestrict(var leftx: Float; var topy: Float; var rightx: Float; var bottomy: Float)', @DScriptGetCameraElasticRestrict);
  AUnit.Sub_0051A78C(' function IsCameraMoveToPosition(): Boolean', @DScriptIsCameraMoveToPosition);
  AUnit.Sub_0051A78C('procedure SetCameraElasticTargetDistance(dist: Float)', @DScriptSetCameraElasticTargetDistance);
  AUnit.Sub_0051A78C(' function GetCameraElasticTargetDistance(): Float', @DScriptGetCameraElasticTargetDistance);
  AUnit.Sub_0051A78C('procedure SetCameraElasticTargetAngle(angle: Float)', @DScriptSetCameraElasticTargetAngle);
  AUnit.Sub_0051A78C(' function GetCameraElasticTargetAngle(): Float', @DScriptGetCameraElasticTargetAngle);
  AUnit.Sub_0051A78C(' function GetCameraDistToGroups(): Float', @DScriptGetCameraDistToGroups);
  AUnit.Sub_0051A78C('procedure SetCameraDistToGroups(disttogroups: Float)', @DScriptSetCameraDistToGroups);
  AUnit.Sub_0051A78C(' function GetCameraBounded(): Boolean', @DScriptGetCameraBounded);
  AUnit.Sub_0051A78C('procedure SetCameraBounded(bounded: Boolean)', @DScriptSetCameraBounded);
  AUnit.Sub_0051A78C('function GetCameraHeightTarget : Float', @DScriptGetCameraHeightTarget);
  AUnit.Sub_0051A78C('procedure SetCameraPropertiesFromFile(const sfilename: String)', @DScriptSetCameraPropertiesFromFile);
  AUnit.Sub_0051A78C(' function GetCameraPropertieFileName: String', @DScriptGetCameraPropertieFileName);
  AUnit.Sub_0051A78C(' function GetCameraExist(const cameraname: String) : boolean', @DScriptGetCameraExist);
  AUnit.Sub_0051A78C(' function GetCameraFreeRotationMode() : Boolean', @DScriptGetCameraFreeRotationMode);
  AUnit.Sub_0051A78C(' function GetCameraDistanceToTargetObject() : Float', @DScriptGetCameraDistanceToTargetObject);
  AUnit.Sub_0051A78C(' function GetCameraDynamicFocalLength() : Boolean', @DScriptGetCameraDynamicFocalLength);
  AUnit.Sub_0051A78C('procedure SetCameraDynamicFocalLength(adynamicfocallength : Boolean)', @DScriptSetCameraDynamicFocalLength);
  AUnit.Sub_0051A78C('procedure SetCameraElasticModesTargetRayCast(val : Boolean)', @DScriptSetCameraElasticModesTargetRayCast);
  AUnit.Sub_0051A78C('procedure SetCameraElasticModesCameraRayCast(val : Boolean)', @DScriptSetCameraElasticModesCameraRayCast);
  AUnit.Sub_0051A78C(' function CameraInfoReadDepthOfView(const cameraname: String) : Float', @DScriptCameraInfoReadDepthOfView);
  AUnit.Sub_0051A78C('procedure CameraInfoWriteDepthOfView(const cameraname: String; const d : Float)', @DScriptCameraInfoWriteDepthOfView);
  AUnit.Sub_0051A78C(' function GetCameraDepthOfView() : Float', @DScriptGetCameraDepthOfView);
  AUnit.Sub_0051A78C('procedure SetCameraDepthOfView(const d : Float)', @DScriptSetCameraDepthOfView);
  AUnit.Sub_0051A78C(' function GetCameraDynamicDOF() : Boolean', @DScriptGetCameraDynamicDOF);
  AUnit.Sub_0051A78C('procedure SetCameraDynamicDOF(const dynamicdof : Boolean)', @DScriptSetCameraDynamicDOF);
  AUnit.Sub_0051A78C(' function GetCameraDynFogDepth() : Boolean', @DScriptGetCameraDynFogDepth);
  AUnit.Sub_0051A78C('procedure SetCameraDynFogDepth(const val : Boolean)', @DScriptSetCameraDynFogDepth);
  AUnit.Sub_0051A78C(' function GetCameraDynFogStart() : Float', @DScriptGetCameraDynFogStart);
  AUnit.Sub_0051A78C('procedure SetCameraDynFogStart(const val : Float)', @DScriptSetCameraDynFogStart);
  AUnit.Sub_0051A78C(' function GetCameraDynFogEnd() : Float', @DScriptGetCameraDynFogEnd);
  AUnit.Sub_0051A78C('procedure SetCameraDynFogEnd(const val : Float)', @DScriptSetCameraDynFogEnd);
  AUnit.Sub_0051A78C(' function GetCameraDynFogDensity() : Float', @DScriptGetCameraDynFogDensity);
  AUnit.Sub_0051A78C('procedure SetCameraDynFogDensity(const val : Float)', @DScriptSetCameraDynFogDensity);
  AUnit.Sub_0051A78C(' function GetCameraDynFogPower() : Float', @DScriptGetCameraDynFogPower);
  AUnit.Sub_0051A78C('procedure SetCameraDynFogPower(const val : Float)', @DScriptSetCameraDynFogPower);
  AUnit.Sub_0051A78C(' function GetCameraDynFogOffset() : Float', @DScriptGetCameraDynFogOffset);
  AUnit.Sub_0051A78C('procedure SetCameraDynFogOffset(const val : Float)', @DScriptSetCameraDynFogOffset);
  AUnit.Sub_0051A78C('procedure SetCameraRestrictInfo(const leftx, rightx, forwardy, backwardy, heighttargetmin, sphereheight, sphereheightmin, spherelength, spherelengthmin : Float)', @DScriptSetCameraRestrictInfo);
  AUnit.Sub_0051A78C('procedure GetCameraRestrictInfo(var leftx : Float; var rightx : Float; var forwardy : Float; var backwardy : Float; var heighttargetmin : Float; var sphereheight : Float; var sphereheightmin : Float; var spherelength : Float; var spherelengthmin : Float)', @DScriptGetCameraRestrictInfo);
  AUnit.Sub_0051A78C('procedure SetCameraFreeRotationInfo(const minheightminangle, minheightmaxangle, maxheightminangle, maxheightmaxangle, anglelerppower, mindisttotargetobject, maxdisttotargetobject, maxheightlerpfactor : Float)', @DScriptSetCameraFreeRotationInfo);
  AUnit.Sub_0051A78C('procedure GetCameraFreeRotationInfo(var minheightminangle:Float;var minheightmaxangle:Float;var maxheightminangle:Float;var maxheightmaxangle:Float;var anglelerppower:Float;var MinDistToTarget:Float;var MaxDistToTarget:Float;var maxheightlerpfactor:Float)', @DScriptGetCameraFreeRotationInfo);
  AUnit.Sub_0051A78C('procedure SetCameraFocalLengthInfo(const minfocallength, maxfocallength, focallengthpower : Float)', @DScriptSetCameraFocalLengthInfo);
  AUnit.Sub_0051A78C('procedure GetCameraFocalLengthInfo(var minfocallength : Float; var maxfocallength : Float; var focallengthpower : Float)', @DScriptGetCameraFocalLengthInfo);
  AUnit.Sub_0051A78C('procedure SetCameraSceneScale(const scenescalex, scenescaley : Float)', @DScriptSetCameraSceneScale);
  AUnit.Sub_0051A78C('procedure GetCameraSceneScale(var scenescalex : Float; var scenescaley : Float)', @DScriptGetCameraSceneScale);
  AUnit.Sub_0051A78C('procedure GetCameraFrustumQuadrangle(var x0 : Float; var y0 : Float; var z0 : Float; var x1 : Float; var y1 : Float; var z1 : Float; var x2 : Float; var y2 : Float; var z2 : Float; var x3 : Float; var y3 : Float; var z3 : Float)', @DScriptGetCameraFrustumQuadrangle);
  AUnit.Sub_0051A78C(' function GetCameraFieldOfViewByFocalLength(const focallength, viewportdimension : Float) : Float', @DScriptGetCameraFieldOfViewByFocalLength);
  AUnit.Sub_0051A78C(' function GetCameraFocalLengthByFieldOfView(const fieldofview, viewportdimension : Float) : Float', @DScriptGetCameraFocalLengthByFieldOfView);
  AUnit.Sub_0051A78C(' function GetCameraHandle : Integer', @DScriptGetCameraHandle);
  AUnit.Sub_0051A78C(' function GetCameraTargetHandle : Integer', @DScriptGetCameraTargetHandle);
  AUnit.Sub_0051A78C(' function GetCameraMouseDistanceSpeed : Float', @DScriptGetCameraMouseDistanceSpeed);
  AUnit.Sub_0051A78C('procedure SetCameraMouseDistanceSpeed(const val : Float)', @DScriptSetCameraMouseDistanceSpeed);
  AUnit.Sub_0051A78C(' function GetCameraMouseRotateFactor : Float', @DScriptGetCameraMouseRotateFactor);
  AUnit.Sub_0051A78C('procedure SetCameraMouseRotateFactor(const val : Float)', @DScriptSetCameraMouseRotateFactor);
  AUnit.Sub_0051A78C('procedure SetCameraEventWheelDelta(const wheeldelta : Integer)', @DScriptSetCameraEventWheelDelta);
  AUnit.Sub_0051A78C('procedure SetCameraEventDistance(const dist : Float)', @DScriptSetCameraEventDistance);
  Result := True;
end;

function Sub_005FB8C8(AUnit: TDSUnit): Boolean;
begin
  Result := RegisterUnit(AUnit);
end;

end.
