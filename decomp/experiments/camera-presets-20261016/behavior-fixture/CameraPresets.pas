unit CameraPresets;

interface
uses SysUtils;

type
  TVector3 = packed record X, Y, Z: Single; end;
  PVector3 = ^TVector3;
  TVector4 = packed record X,Y,Z,W:Single;end;
  PTransform = ^TTransform;
  TTransform = packed record Unknown00:array[0..$1B]of Byte; Vector:TVector4;end;
  TPresetName = string[20];
  PCameraPreset = ^TCameraPreset;
  TCameraPreset = packed record
    Name: TPresetName;
    Pad15: array[0..2] of Byte;
    Target, RelativePosition: TVector3;
    Direction,Up:TVector3;
    FocalLength, DepthOfView: Single;
    Factor50,Step54:Single;
    Flag58,Flag59,Flag5A,Flag5B:Boolean;
    Factor5C,Factor60,Factor64,Factor68:Single;
    PropertyA, PropertyB: AnsiString;
    Flag74:Boolean;Pad75:array[0..2]of Byte;
  end;
  PLiveCamera = ^TLiveCamera;
  TLiveCamera = packed record
    Unknown00: array[0..$43] of Byte;
    Transform,Direction,Up:PTransform;
    Unknown50:array[0..$4F]of Byte;
    FocalLength,DepthOfView:Single;
    UnknownA8:array[0..11]of Byte;
    TargetObject: PLiveCamera;
    UnknownB8: array[0..$93] of Byte;
    RelativeDestination, TargetDestination: TVector3;
    Moving:Boolean;
    Unknown165: array[0..$5A] of Byte;
    Factor1C0,Step1C4:Single;
    Mode1C8,Mode1C9,Mode1CA,Mode1CB:Boolean;
    Factor1CC,Factor1D0,Factor1D4,Factor1D8:Single;
    Unknown1DC:Integer;
    Mode1E0:Boolean;Pad1E1:array[0..2]of Byte;
    PropertyA,PropertyB:AnsiString;
    Unknown1EC:array[0..$113]of Byte;
    SmoothRelativeStart,SmoothTargetStart:TVector3;
    Unknown318:array[0..$43]of Byte;
    TargetFocalLength:Single;
  end;
  TNativeLiveCamera=class
    Unknown04: array[0..$3F] of Byte;
    Transform,Direction,Up:PTransform;
    Unknown50:array[0..$4F]of Byte;
    FocalLength,DepthOfView:Single;
    UnknownA8:array[0..11]of Byte;
    TargetObject: PLiveCamera;
    UnknownB8: array[0..$93] of Byte;
    RelativeDestination, TargetDestination: TVector3;
    Moving:Boolean;
    Unknown165: array[0..$5A] of Byte;
    Factor1C0,Step1C4:Single;
    Mode1C8,Mode1C9,Mode1CA,Mode1CB:Boolean;
    Factor1CC,Factor1D0,Factor1D4,Factor1D8:Single;
    Unknown1DC:Integer;
    Mode1E0:Boolean;Pad1E1:array[0..2]of Byte;
    PropertyA,PropertyB:AnsiString;
    Unknown1EC:array[0..$113]of Byte;
    SmoothRelativeStart,SmoothTargetStart:TVector3;
    Unknown318:array[0..$43]of Byte;
    TargetFocalLength:Single;
    function Capture(Dest:PCameraPreset):Boolean;
  end;
  PPresetManager = ^TPresetManager;
  TPresetManager = packed record
    VMT, Items: Pointer;
    Count, Capacity: Integer;
    Unknown10: Integer;
    Fallback, Previous: TCameraPreset;
    Unknown104: array[0..11] of Byte;
    Smoothing: Boolean;
    Pad111: array[0..2] of Byte;
    SmoothingTime: Single;
    Unknown118: Integer;
    Camera: PLiveCamera;
  end;
  PCameraOwner = ^TCameraOwner;
  TCameraOwner = packed record
    Unknown00: array[0..$BB] of Byte;
    Presets: PPresetManager;
  end;
  PBridge = ^TBridge;
  TBridge = packed record
    Unknown00: array[0..$33] of Byte;
    Owner: PCameraOwner;
  end;
  PSubManager = ^TSubManager;
  TSubManager = packed record
    Unknown00: array[0..$57] of Byte;
    Bridge: PBridge;
  end;
  TNativePresetManager = class
    Items:Pointer;
    Count,Capacity:Integer;
    function GetItem(Index:Integer):PCameraPreset;
    procedure DeleteItem(Index:Integer);
    function IndexOf(const SearchName:ShortString):Integer;
    function DeleteIndex(Index:Integer):Boolean;
  end;
  PScriptRoot = ^TScriptRoot;
  TScriptRoot = packed record
    Unknown00: array[0..$4B] of Byte;
    SubManager: PSubManager;
  end;

type PPresetStorage=^TPresetStorage;TPresetStorage=array[0..255]of PCameraPreset;
var TestRoot:PScriptRoot;TestMovementCount,TestNormalizeCount:Integer;

function GetAbsolutePosition(A:PLiveCamera):TVector4;
procedure SetAbsolutePosition(A:PLiveCamera;const Value:TVector4);
procedure SetTransformVector(A:PTransform;const Value:TVector4);
procedure SetFocalLength(A:PLiveCamera;Value:Single);
function Vector4To3(const Value:TVector4):TVector3;
function ApplyCameraView(A:PLiveCamera;Value:PCameraPreset):Boolean;
function MakeVector(X,Y,Z:Single):TVector3;
function SubtractVector(const A,B:TVector3):TVector3;
procedure SetTransformPosition(A:Pointer;const Value:TVector3);
procedure StartCameraMovement(A:PLiveCamera;Value:Boolean);
function NamesEqual(const A,B:AnsiString):Boolean;
function ListAdd(A:PPresetManager;Value:PCameraPreset):Integer;
procedure ListDelete(A:PPresetManager;Index:Integer);
function InitPreset(A:PPresetManager;Value:PCameraPreset):Boolean;
function GetDMScriptRoot: PScriptRoot;
function GetCameraInfoManager(A: PSubManager): PPresetManager;
function GetCameraManager(A: PSubManager): PLiveCamera;
function ListGetItem(A: PPresetManager; Index: Integer): PCameraPreset;
function PresetIndexOf(A: PPresetManager; const Name: ShortString): Integer;
function PresetAdd(A: PPresetManager; const Name: ShortString): Integer;
function PresetDeleteIndex(const A: PPresetManager; const Index: Integer): Boolean;
function PresetDeleteName(A: PPresetManager; const Name: ShortString): Boolean;
function PresetByName(A: PPresetManager; const Name: ShortString): PCameraPreset;
function PresetByIndex(A: PPresetManager; Index: Integer): PCameraPreset;
function PresetAssign(A: PPresetManager; Source, Dest: PCameraPreset): Boolean;
function PresetApply(A: PPresetManager; Value: PCameraPreset): Boolean;
function CaptureCameraView(A: PLiveCamera; Dest: PCameraPreset):Boolean;
procedure NormalizeElastic(A: PLiveCamera; Value: PCameraPreset);
procedure NormalizeFreeRotation(A: PLiveCamera; Value: PCameraPreset);

procedure AddCameraInfo(const Name: AnsiString); stdcall;
procedure DeleteCameraInfo(const Name: AnsiString); stdcall;
function GetCameraInfoCount: Integer; stdcall;
function GetCameraInfoNameByIndex(Index: Integer): AnsiString; stdcall;
procedure SetCameraInfoSmoothingChange(Value: Boolean); stdcall;
function GetCameraInfoSmoothingChange: Boolean; stdcall;
procedure SetCameraInfoSmoothingTime(Value: Single); stdcall;
function GetCameraInfoSmoothingTime: Single; stdcall;
procedure CameraInfoAssignFromCamera(const Name, FromName: AnsiString); stdcall;
procedure CameraInfoSaveFromCurrentView(const Name: AnsiString); stdcall;
procedure CameraInfoLoadToCurrentView(const Name: AnsiString); stdcall;
procedure CameraInfoNormalizeToElastic(const Name: AnsiString); stdcall;
procedure CameraInfoNormalizeToFreeRotation(const Name: AnsiString); stdcall;
function CameraInfoReadDepthOfView(const Name: AnsiString): Single; stdcall;
procedure CameraInfoWriteDepthOfView(const Name: AnsiString; const Value: Single); stdcall;
function CameraInfoReadProperties(const Name: AnsiString; var TX,TY,TZ,CX,CY,CZ: Single): Boolean; stdcall;

function CameraInfoLoadWithProperties(TX,TY,TZ,CX,CY,CZ:Single):Boolean;stdcall;
function CameraInfoSaveWithProperties(const Name:AnsiString;TX,TY,TZ,CX,CY,CZ:Single):Boolean;stdcall;

implementation

{ Compiler-only external boundary placeholders. Never install these bodies.
  build.py binds calls to explicit native identities; it reports them separately. }
function GetAbsolutePosition(A:PLiveCamera):TVector4;begin Result:=A^.Transform^.Vector;end;
procedure SetAbsolutePosition(A:PLiveCamera;const Value:TVector4);begin A^.Transform^.Vector:=Value;end;
procedure SetTransformVector(A:PTransform;const Value:TVector4);begin A^.Vector:=Value;end;
procedure SetFocalLength(A:PLiveCamera;Value:Single);begin A^.FocalLength:=Value;end;
function Vector4To3(const Value:TVector4):TVector3;begin Result.X:=Value.X;Result.Y:=Value.Y;Result.Z:=Value.Z;end;
function ApplyCameraView(A:PLiveCamera;Value:PCameraPreset):Boolean;begin A^.TargetObject^.Transform^.Vector.X:=Value^.Target.X;
A^.TargetObject^.Transform^.Vector.Y:=Value^.Target.Y;A^.TargetObject^.Transform^.Vector.Z:=Value^.Target.Z;
A^.Transform^.Vector.X:=Value^.RelativePosition.X;A^.Transform^.Vector.Y:=Value^.RelativePosition.Y;
A^.Transform^.Vector.Z:=Value^.RelativePosition.Z;A^.FocalLength:=Value^.FocalLength;
A^.DepthOfView:=Value^.DepthOfView;Result:=True;end;
function MakeVector(X,Y,Z:Single):TVector3;begin Result.X:=X;Result.Y:=Y;Result.Z:=Z;end;
function SubtractVector(const A,B:TVector3):TVector3;begin Result.X:=A.X-B.X;Result.Y:=A.Y-B.Y;Result.Z:=A.Z-B.Z;end;
procedure SetTransformPosition(A:Pointer;const Value:TVector3);begin PTransform(A)^.Vector.X:=Value.X;PTransform(A)^.Vector.Y:=Value.Y;PTransform(A)^.Vector.Z:=Value.Z;end;
procedure StartCameraMovement(A:PLiveCamera;Value:Boolean);begin A^.Moving:=Value;Inc(TestMovementCount);end;
function NamesEqual(const A,B:AnsiString):Boolean;begin Result:=SameText(A,B);end;
function ListAdd(A:PPresetManager;Value:PCameraPreset):Integer;begin if A^.Count>=A^.Capacity then raise Exception.Create('fixture capacity');Result:=A^.Count;PPresetStorage(A^.Items)^[Result]:=Value;Inc(A^.Count);end;
procedure ListDelete(A:PPresetManager;Index:Integer);begin if (Index<0) or (Index>=A^.Count) then raise Exception.Create('fixture delete bounds');Dec(A^.Count);Move(PPresetStorage(A^.Items)^[Index+1],PPresetStorage(A^.Items)^[Index],(A^.Count-Index)*4);end;
function InitPreset(A:PPresetManager;Value:PCameraPreset):Boolean;
begin
 if Value<>nil then begin
  with Value^ do begin
   Target.X:=0;Target.Y:=0;Target.Z:=0;
   RelativePosition.X:=0;RelativePosition.Y:=12;RelativePosition.Z:=6;
   Direction.X:=0;Direction.Y:=0;Direction.Z:=-1;
   Up.X:=0;Up.Y:=1;Up.Z:=0;
   FocalLength:=50;DepthOfView:=50;Factor50:=1;Step54:=0.1;
   Flag58:=False;Flag5B:=False;Flag59:=False;Flag5A:=False;Flag74:=False;
   Factor5C:=1;Factor60:=0;Factor64:=1;Factor68:=0;
   PropertyA:='';PropertyB:='';
  end;
  Result:=True;Exit;
 end;
 Result:=False;
end;
function GetDMScriptRoot: PScriptRoot;begin Result:=TestRoot;end;
function ListGetItem(A: PPresetManager; Index: Integer): PCameraPreset;begin if (Index<0) or (Index>=A^.Count) then raise Exception.Create('fixture list bounds');Result:=PPresetStorage(A^.Items)^[Index];end;
function PresetIndexOf(A: PPresetManager; const Name: ShortString): Integer;
begin Result:=TNativePresetManager(A).IndexOf(Name);end;
function TNativePresetManager.GetItem(Index:Integer):PCameraPreset;begin Result:=ListGetItem(PPresetManager(Self),Index);end;
procedure TNativePresetManager.DeleteItem(Index:Integer);begin ListDelete(PPresetManager(Self),Index);end;
function TNativePresetManager.IndexOf(const SearchName:ShortString):Integer;
var I:Integer; Value:PCameraPreset;
begin
 Result:=-1;
 for I:=0 to Count-1 do begin
  Value:=GetItem(I);
  if (Value<>nil) and NamesEqual(Value^.Name,SearchName) then begin Result:=I;Break;end;
 end;
end;

function PresetAdd(A: PPresetManager; const Name: ShortString): Integer;
var Value:PCameraPreset;
begin
 if PresetIndexOf(A,Name)=-1 then begin
  New(Value); InitPreset(A,Value); Value^.Name:=Name; ListAdd(A,Value); Result:=A^.Count-1;
 end else Result:=-1;
end;
function PresetDeleteIndex(const A: PPresetManager; const Index: Integer): Boolean;
begin Result:=TNativePresetManager(A).DeleteIndex(Index);end;
function TNativePresetManager.DeleteIndex(Index:Integer):Boolean;
begin
 if (Index>=0) and (Index<=Count-1) then begin
  Dispose(GetItem(Index)); DeleteItem(Index); Result:=True;
 end else Result:=False;
end;
function PresetAssign(A: PPresetManager; Source, Dest: PCameraPreset): Boolean;
var Name:TPresetName;
begin
 if (Source<>nil) and (Dest<>nil) then begin
  Name:=Dest^.Name;Dest^:=Source^;Dest^.Name:=Name;Result:=True;
 end else Result:=False;
end;
function PresetApply(A: PPresetManager; Value: PCameraPreset): Boolean;
var FocalLength:Single; OldTarget,OldRelative:TVector4; Target,Relative:TVector3;View:PLiveCamera;
begin
 if Value<>nil then begin
  if A^.Smoothing then begin
   View:=A^.Camera;
   OldTarget:=View^.TargetObject^.Transform^.Vector;
   OldRelative:=GetAbsolutePosition(View);
  end;
  A^.Previous:=A^.Fallback;
  PresetAssign(A,Value,@A^.Fallback);
  FocalLength:=A^.Camera^.FocalLength;
  ApplyCameraView(A^.Camera,Value);
  if A^.Smoothing then begin
   SetFocalLength(A^.Camera,FocalLength);
   SetTransformVector(A^.Camera^.TargetObject^.Transform,OldTarget);
   SetAbsolutePosition(A^.Camera,OldRelative);
   A^.Camera^.SmoothTargetStart:=Vector4To3(OldTarget);
   A^.Camera^.SmoothRelativeStart:=Vector4To3(OldRelative);
   if not A^.Camera^.Mode1CB and not A^.Camera^.Mode1C9 and not A^.Camera^.Mode1CA then begin
    Target:=MakeVector(Value^.Target.X,Value^.Target.Y,Value^.Target.Z);
    Relative:=MakeVector(Value^.RelativePosition.X,Value^.RelativePosition.Y,Value^.RelativePosition.Z);
    A^.Camera^.TargetDestination:=Target;
    A^.Camera^.RelativeDestination:=Relative;
    StartCameraMovement(A^.Camera,True);
    A^.Camera^.TargetFocalLength:=Value^.FocalLength;
   end;
  end else if A^.Camera^.Moving then begin
   Target:=MakeVector(Value^.Target.X,Value^.Target.Y,Value^.Target.Z);
   Relative:=MakeVector(Value^.RelativePosition.X,Value^.RelativePosition.Y,Value^.RelativePosition.Z);
   A^.Camera^.TargetDestination:=Target;
   A^.Camera^.RelativeDestination:=Relative;
   StartCameraMovement(A^.Camera,False);
  end;
  Result:=True;
 end else Result:=False;
end;
function CaptureCameraView(A: PLiveCamera; Dest: PCameraPreset):Boolean;
begin Result:=TNativeLiveCamera(A).Capture(Dest);end;
function TNativeLiveCamera.Capture(Dest:PCameraPreset):Boolean;
begin
 if Dest<>nil then begin
  Dest^.Target.X:=Self.TargetObject^.Transform^.Vector.X;
  Dest^.Target.Y:=Self.TargetObject^.Transform^.Vector.Y;
  Dest^.Target.Z:=Self.TargetObject^.Transform^.Vector.Z;
  Dest^.RelativePosition.X:=Self.Transform^.Vector.X;
  Dest^.RelativePosition.Y:=Self.Transform^.Vector.Y;
  Dest^.RelativePosition.Z:=Self.Transform^.Vector.Z;
  Dest^.Direction.X:=Self.Direction^.Vector.X;
  Dest^.Direction.Y:=Self.Direction^.Vector.Y;
  Dest^.Direction.Z:=Self.Direction^.Vector.Z;
  Dest^.Up.X:=Self.Up^.Vector.X;
  Dest^.Up.Y:=Self.Up^.Vector.Y;
  Dest^.Up.Z:=Self.Up^.Vector.Z;
  Dest^.FocalLength:=Self.FocalLength;
  Dest^.DepthOfView:=Self.DepthOfView;
  Dest^.Factor50:=Self.Factor1C0;
  Dest^.Step54:=Self.Step1C4;
  Dest^.Flag58:=Self.Mode1C8;
  Dest^.Flag59:=Self.Mode1C9;
  Dest^.Flag5A:=Self.Mode1CA;
  Dest^.PropertyA:=Self.PropertyA;
  Dest^.PropertyB:=Self.PropertyB;
  Dest^.Flag74:=Self.Mode1E0;
  Dest^.Factor60:=Self.Factor1D0;
  Dest^.Factor64:=Self.Factor1D4;
  Dest^.Factor68:=Self.Factor1D8;
  Dest^.Flag5B:=Self.Mode1CB;
  Dest^.Factor5C:=Self.Factor1CC;
  Result:=True;Exit;
 end;
 Result:=False;
end;
procedure NormalizeElastic(A: PLiveCamera; Value: PCameraPreset);begin Inc(TestNormalizeCount);end;
procedure NormalizeFreeRotation(A: PLiveCamera; Value: PCameraPreset);begin Inc(TestNormalizeCount);end;

function GetCameraInfoManager(A: PSubManager): PPresetManager;
begin Result := A^.Bridge^.Owner^.Presets; end;
function GetCameraManager(A: PSubManager): PLiveCamera;
begin Result := GetCameraInfoManager(A)^.Camera; end;
function PresetByIndex(A: PPresetManager; Index: Integer): PCameraPreset;
begin
  if (Index >= 0) and (Index < A^.Count) then Result := ListGetItem(A,Index)
  else Result := @A^.Fallback;
end;
function PresetByName(A: PPresetManager; const Name: ShortString): PCameraPreset;
var Index: Integer;
begin
  Index := PresetIndexOf(A,Name);
  if Index > -1 then Result := ListGetItem(A,Index) else Result := @A^.Fallback;
end;
function PresetDeleteName(A: PPresetManager; const Name: ShortString): Boolean;
var Index: Integer;
begin
  Index := PresetIndexOf(A,Name);
  if Index > -1 then begin PresetDeleteIndex(A,Index); Result := True; end
  else Result := False;
end;
procedure AddCameraInfo(const Name: AnsiString);
begin PresetAdd(GetCameraInfoManager(GetDMScriptRoot^.SubManager),ShortString(Name)); end;
procedure DeleteCameraInfo(const Name: AnsiString);
var LocalName: AnsiString;
begin LocalName := Name; PresetDeleteName(GetCameraInfoManager(GetDMScriptRoot^.SubManager),ShortString(LocalName)); end;
function GetCameraInfoCount: Integer;
begin Result := GetCameraInfoManager(GetDMScriptRoot^.SubManager)^.Count; end;
function GetCameraInfoNameByIndex(Index: Integer): AnsiString;
begin
  if (Index >= 0) and (Index < GetCameraInfoManager(GetDMScriptRoot^.SubManager)^.Count) then
    Result := PresetByIndex(GetCameraInfoManager(GetDMScriptRoot^.SubManager),Index)^.Name
  else Result := '';
end;
procedure SetCameraInfoSmoothingChange(Value: Boolean);
begin GetCameraInfoManager(GetDMScriptRoot^.SubManager)^.Smoothing := Value; end;
function GetCameraInfoSmoothingChange: Boolean;
begin Result := GetCameraInfoManager(GetDMScriptRoot^.SubManager)^.Smoothing; end;
procedure SetCameraInfoSmoothingTime(Value: Single);
var Time: Single;
begin Time := Value; if Time > 0 then GetCameraInfoManager(GetDMScriptRoot^.SubManager)^.SmoothingTime := Time; end;
function GetCameraInfoSmoothingTime: Single;
begin Result := GetCameraInfoManager(GetDMScriptRoot^.SubManager)^.SmoothingTime; end;
procedure CameraInfoAssignFromCamera(const Name, FromName: AnsiString);
var DestIndex, SourceIndex: Integer;
begin
  DestIndex := PresetIndexOf(GetCameraInfoManager(GetDMScriptRoot^.SubManager),ShortString(Name));
  SourceIndex := PresetIndexOf(GetCameraInfoManager(GetDMScriptRoot^.SubManager),ShortString(FromName));
  if (DestIndex >= 0) and (SourceIndex >= 0) then
    PresetAssign(GetCameraInfoManager(GetDMScriptRoot^.SubManager),
      PresetByIndex(GetCameraInfoManager(GetDMScriptRoot^.SubManager),SourceIndex),
      PresetByIndex(GetCameraInfoManager(GetDMScriptRoot^.SubManager),DestIndex));
end;
procedure CameraInfoSaveFromCurrentView(const Name: AnsiString);
var Index: Integer;
begin
  Index := PresetIndexOf(GetCameraInfoManager(GetDMScriptRoot^.SubManager),ShortString(Name));
  if Index >= 0 then
    if not GetCameraInfoManager(GetDMScriptRoot^.SubManager)^.Camera^.Mode1CB then
      if not GetCameraInfoManager(GetDMScriptRoot^.SubManager)^.Camera^.Mode1C9 then
        if not GetCameraInfoManager(GetDMScriptRoot^.SubManager)^.Camera^.Mode1CA then
          CaptureCameraView(GetCameraInfoManager(GetDMScriptRoot^.SubManager)^.Camera,
            PresetByIndex(GetCameraInfoManager(GetDMScriptRoot^.SubManager),Index));
end;
procedure CameraInfoLoadToCurrentView(const Name: AnsiString);
var Index: Integer;
begin
  Index := PresetIndexOf(GetCameraInfoManager(GetDMScriptRoot^.SubManager),ShortString(Name));
  if Index >= 0 then
    if not GetCameraInfoManager(GetDMScriptRoot^.SubManager)^.Camera^.Mode1CB then
      if not GetCameraInfoManager(GetDMScriptRoot^.SubManager)^.Camera^.Mode1C9 then
        if not GetCameraInfoManager(GetDMScriptRoot^.SubManager)^.Camera^.Mode1CA then
          PresetApply(GetCameraInfoManager(GetDMScriptRoot^.SubManager),
            PresetByIndex(GetCameraInfoManager(GetDMScriptRoot^.SubManager),Index));
end;
procedure CameraInfoNormalizeToElastic(const Name: AnsiString);
var Index: Integer;
begin
  Index := PresetIndexOf(GetCameraInfoManager(GetDMScriptRoot^.SubManager),ShortString(Name));
  if Index >= 0 then NormalizeElastic(GetCameraInfoManager(GetDMScriptRoot^.SubManager)^.Camera,
    PresetByIndex(GetCameraInfoManager(GetDMScriptRoot^.SubManager),Index));
end;
procedure CameraInfoNormalizeToFreeRotation(const Name: AnsiString);
var Index: Integer;
begin
  Index := PresetIndexOf(GetCameraInfoManager(GetDMScriptRoot^.SubManager),ShortString(Name));
  if Index >= 0 then NormalizeFreeRotation(GetCameraInfoManager(GetDMScriptRoot^.SubManager)^.Camera,
    PresetByIndex(GetCameraInfoManager(GetDMScriptRoot^.SubManager),Index));
end;
function CameraInfoReadDepthOfView(const Name: AnsiString): Single;
begin
  Result := 0;
  if PresetIndexOf(GetCameraInfoManager(GetDMScriptRoot^.SubManager),ShortString(Name)) >= 0 then
    Result := PresetByName(GetCameraInfoManager(GetDMScriptRoot^.SubManager),ShortString(Name))^.DepthOfView;
end;
procedure CameraInfoWriteDepthOfView(const Name: AnsiString; const Value: Single);
begin
  if PresetIndexOf(GetCameraInfoManager(GetDMScriptRoot^.SubManager),ShortString(Name)) >= 0 then
    PresetByName(GetCameraInfoManager(GetDMScriptRoot^.SubManager),ShortString(Name))^.DepthOfView := Value;
end;
function CameraInfoReadProperties(const Name: AnsiString; var TX,TY,TZ,CX,CY,CZ: Single): Boolean;
var Value: PCameraPreset;
begin
  Result := False;
  if PresetIndexOf(GetCameraInfoManager(GetDMScriptRoot^.SubManager),ShortString(Name)) >= 0 then begin
    Value := PresetByName(GetCameraInfoManager(GetDMScriptRoot^.SubManager),ShortString(Name));
    TX := Value^.Target.X; TY := Value^.Target.Y; TZ := Value^.Target.Z;
    CX := Value^.Target.X + Value^.RelativePosition.X;
    CY := Value^.Target.Y + Value^.RelativePosition.Y;
    CZ := Value^.Target.Z + Value^.RelativePosition.Z;
    Result := True;
  end;
end;

function CameraInfoLoadWithProperties(TX,TY,TZ,CX,CY,CZ:Single):Boolean;
var Target,Relative:TVector3;
begin
 if GetCameraManager(GetDMScriptRoot^.SubManager)^.Mode1CB or
    GetCameraManager(GetDMScriptRoot^.SubManager)^.Mode1C9 or
    GetCameraManager(GetDMScriptRoot^.SubManager)^.Mode1CA then begin Result:=False;Exit;end;
    Target:=MakeVector(TX,TY,TZ);Relative:=MakeVector(CX,CY,CZ);
    Relative:=SubtractVector(Relative,Target);
    if GetCameraInfoManager(GetDMScriptRoot^.SubManager)^.Smoothing then begin
     GetCameraManager(GetDMScriptRoot^.SubManager)^.TargetDestination:=Target;
     GetCameraManager(GetDMScriptRoot^.SubManager)^.RelativeDestination:=Relative;
     StartCameraMovement(GetCameraManager(GetDMScriptRoot^.SubManager),True);
    end else begin
     SetTransformPosition(GetCameraManager(GetDMScriptRoot^.SubManager)^.TargetObject^.Transform,Target);
     SetTransformPosition(GetCameraManager(GetDMScriptRoot^.SubManager)^.Transform,Relative);
    end;
    Result:=True;
end;
function CameraInfoSaveWithProperties(const Name:AnsiString;TX,TY,TZ,CX,CY,CZ:Single):Boolean;
var Target,Relative:TVector3;Value:PCameraPreset;
begin
 Result:=False;
 Target:=MakeVector(TX,TY,TZ);Relative:=MakeVector(CX,CY,CZ);
 Relative:=SubtractVector(Relative,Target);
 if PresetIndexOf(GetCameraInfoManager(GetDMScriptRoot^.SubManager),ShortString(Name))>=0 then begin
  Value:=PresetByName(GetCameraInfoManager(GetDMScriptRoot^.SubManager),ShortString(Name));
  CaptureCameraView(GetCameraInfoManager(GetDMScriptRoot^.SubManager)^.Camera,Value);
  Value^.Target:=Target;Value^.RelativePosition:=Relative;Result:=True;
 end;
end;
end.
