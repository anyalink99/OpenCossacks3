unit CameraPresets;

interface

type
  TVector3 = packed record X, Y, Z: Single; end;
  PVector3 = ^TVector3;
  TPresetName = string[20];
  PCameraPreset = ^TCameraPreset;
  TCameraPreset = packed record
    Name: TPresetName;
    Pad15: array[0..2] of Byte;
    Target, RelativePosition: TVector3;
    Unknown30: array[0..$17] of Byte;
    FocalLength, DepthOfView: Single;
    Unknown50: array[0..$1B] of Byte;
    PropertyA, PropertyB: AnsiString;
    Unknown74: array[0..3] of Byte;
  end;
  PLiveCamera = ^TLiveCamera;
  TLiveCamera = packed record
    Unknown00: array[0..$43] of Byte;
    Transform: Pointer;
    Unknown48: array[0..$6B] of Byte;
    TargetObject: PLiveCamera;
    UnknownB8: array[0..$93] of Byte;
    RelativeDestination, TargetDestination: TVector3;
    Unknown164: array[0..$64] of Byte;
    Mode1C9, Mode1CA, Mode1CB: Boolean;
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
  PScriptRoot = ^TScriptRoot;
  TScriptRoot = packed record
    Unknown00: array[0..$4B] of Byte;
    SubManager: PSubManager;
  end;

function GetDMScriptRoot: PScriptRoot;
function GetCameraInfoManager(A: PSubManager): PPresetManager;
function GetCameraManager(A: PSubManager): PLiveCamera;
function ListGetItem(A: PPresetManager; Index: Integer): PCameraPreset;
function PresetIndexOf(A: PPresetManager; const Name: ShortString): Integer;
function PresetAdd(A: PPresetManager; const Name: ShortString): Integer;
function PresetDeleteIndex(A: PPresetManager; Index: Integer): Boolean;
function PresetDeleteName(A: PPresetManager; const Name: ShortString): Boolean;
function PresetByName(A: PPresetManager; const Name: ShortString): PCameraPreset;
function PresetByIndex(A: PPresetManager; Index: Integer): PCameraPreset;
function PresetAssign(A: PPresetManager; Source, Dest: PCameraPreset): Boolean;
function PresetApply(A: PPresetManager; Value: PCameraPreset): Boolean;
procedure CaptureCameraView(A: PLiveCamera; Dest: PCameraPreset);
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

implementation

{ Compiler-only external boundary placeholders. Never install these bodies.
  build.py binds calls to explicit native identities; it reports them separately. }
function GetDMScriptRoot: PScriptRoot; begin Result := nil; end;
function ListGetItem(A: PPresetManager; Index: Integer): PCameraPreset; begin Result := nil; end;
function PresetIndexOf(A: PPresetManager; const Name: ShortString): Integer; begin Result := -1; end;
function PresetAdd(A: PPresetManager; const Name: ShortString): Integer; begin Result := -1; end;
function PresetDeleteIndex(A: PPresetManager; Index: Integer): Boolean; begin Result := False; end;
function PresetAssign(A: PPresetManager; Source, Dest: PCameraPreset): Boolean; begin Result := False; end;
function PresetApply(A: PPresetManager; Value: PCameraPreset): Boolean; begin Result := False; end;
procedure CaptureCameraView(A: PLiveCamera; Dest: PCameraPreset); begin end;
procedure NormalizeElastic(A: PLiveCamera; Value: PCameraPreset); begin end;
procedure NormalizeFreeRotation(A: PLiveCamera; Value: PCameraPreset); begin end;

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
end.
