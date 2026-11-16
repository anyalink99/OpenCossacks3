unit CameraInfoRecords;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TCameraRestrictView = packed record
    LeftX, RightX, ForwardY, BackwardY, HeightTargetMin: Single;
    SphereHeight, SphereHeightMin, SphereLength, SphereLengthMin: Single;
  end;
  TCameraFreeRotationView = packed record
    MinHeightMinAngle, MinHeightMaxAngle: Single;
    MaxHeightMinAngle, MaxHeightMaxAngle, AngleLerpPower: Single;
    MinDistToTarget, MaxDistToTarget, MaxHeightLerpFactor: Single;
  end;
  TCameraView = class(TObject)
    Gap004: array[0..$1EB] of Byte;
    RestrictInfo: TCameraRestrictView;
    Gap214: array[0..$37] of Byte;
    FreeRotationInfo: TCameraFreeRotationView;
    procedure ApplyRestrictInfo(const Value: TCameraRestrictView);
  end;
  TSubManagerView = class(TObject)
  end;
  TScriptRootView = class(TObject)
    Gap004: array[0..$47] of Byte;
    SubManager: TSubManagerView;
  end;
function GetDMScriptRoot: TScriptRootView;
function GetCameraManager(A: TSubManagerView): TCameraView;
procedure SetCameraRestrictInfo(const LeftX, RightX, ForwardY, BackwardY,
  HeightTargetMin, SphereHeight, SphereHeightMin, SphereLength,
  SphereLengthMin: Single); stdcall;
procedure GetCameraRestrictInfo(var LeftX, RightX, ForwardY, BackwardY,
  HeightTargetMin, SphereHeight, SphereHeightMin, SphereLength,
  SphereLengthMin: Single); stdcall;
procedure SetCameraFreeRotationInfo(const MinHeightMinAngle, MinHeightMaxAngle,
  MaxHeightMinAngle, MaxHeightMaxAngle, AngleLerpPower, MinDistToTarget,
  MaxDistToTarget, MaxHeightLerpFactor: Single); stdcall;
procedure GetCameraFreeRotationInfo(var MinHeightMinAngle, MinHeightMaxAngle,
  MaxHeightMinAngle, MaxHeightMaxAngle, AngleLerpPower, MinDistToTarget,
  MaxDistToTarget, MaxHeightLerpFactor: Single); stdcall;
implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native root'); end;
function GetCameraManager(A: TSubManagerView): TCameraView;
begin raise Exception.Create('Retained native camera manager'); end;
procedure TCameraView.ApplyRestrictInfo(const Value: TCameraRestrictView);
begin raise Exception.Create('Retained native restrict setter'); end;

procedure SetCameraRestrictInfo(const LeftX, RightX, ForwardY, BackwardY,
  HeightTargetMin, SphereHeight, SphereHeightMin, SphereLength,
  SphereLengthMin: Single); stdcall;
var Value: TCameraRestrictView;
begin
  Value:=GetCameraManager(GetDMScriptRoot.SubManager).RestrictInfo;
  Value.LeftX:=LeftX; Value.RightX:=RightX;
  Value.ForwardY:=ForwardY; Value.BackwardY:=BackwardY;
  Value.HeightTargetMin:=HeightTargetMin;
  Value.SphereHeight:=SphereHeight; Value.SphereHeightMin:=SphereHeightMin;
  Value.SphereLength:=SphereLength; Value.SphereLengthMin:=SphereLengthMin;
  GetCameraManager(GetDMScriptRoot.SubManager).ApplyRestrictInfo(Value);
end;
procedure GetCameraRestrictInfo(var LeftX, RightX, ForwardY, BackwardY,
  HeightTargetMin, SphereHeight, SphereHeightMin, SphereLength,
  SphereLengthMin: Single); stdcall;
var Value: TCameraRestrictView;
begin
  Value:=GetCameraManager(GetDMScriptRoot.SubManager).RestrictInfo;
  LeftX:=Value.LeftX; RightX:=Value.RightX;
  ForwardY:=Value.ForwardY; BackwardY:=Value.BackwardY;
  HeightTargetMin:=Value.HeightTargetMin;
  SphereHeight:=Value.SphereHeight; SphereHeightMin:=Value.SphereHeightMin;
  SphereLength:=Value.SphereLength; SphereLengthMin:=Value.SphereLengthMin;
end;
procedure SetCameraFreeRotationInfo(const MinHeightMinAngle, MinHeightMaxAngle,
  MaxHeightMinAngle, MaxHeightMaxAngle, AngleLerpPower, MinDistToTarget,
  MaxDistToTarget, MaxHeightLerpFactor: Single); stdcall;
var Value: TCameraFreeRotationView;
begin
  Value:=GetCameraManager(GetDMScriptRoot.SubManager).FreeRotationInfo;
  Value.MinHeightMinAngle:=MinHeightMinAngle;
  Value.MinHeightMaxAngle:=MinHeightMaxAngle;
  Value.MaxHeightMinAngle:=MaxHeightMinAngle;
  Value.MaxHeightMaxAngle:=MaxHeightMaxAngle;
  Value.AngleLerpPower:=AngleLerpPower;
  Value.MinDistToTarget:=MinDistToTarget;
  Value.MaxDistToTarget:=MaxDistToTarget;
  Value.MaxHeightLerpFactor:=MaxHeightLerpFactor;
  GetCameraManager(GetDMScriptRoot.SubManager).FreeRotationInfo:=Value;
end;
procedure GetCameraFreeRotationInfo(var MinHeightMinAngle, MinHeightMaxAngle,
  MaxHeightMinAngle, MaxHeightMaxAngle, AngleLerpPower, MinDistToTarget,
  MaxDistToTarget, MaxHeightLerpFactor: Single); stdcall;
var Value: TCameraFreeRotationView;
begin
  Value:=GetCameraManager(GetDMScriptRoot.SubManager).FreeRotationInfo;
  MinHeightMinAngle:=Value.MinHeightMinAngle;
  MinHeightMaxAngle:=Value.MinHeightMaxAngle;
  MaxHeightMinAngle:=Value.MaxHeightMinAngle;
  MaxHeightMaxAngle:=Value.MaxHeightMaxAngle;
  AngleLerpPower:=Value.AngleLerpPower;
  MinDistToTarget:=Value.MinDistToTarget;
  MaxDistToTarget:=Value.MaxDistToTarget;
  MaxHeightLerpFactor:=Value.MaxHeightLerpFactor;
end;
end.
