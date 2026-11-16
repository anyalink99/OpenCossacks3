unit CameraFocalScene;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TFrustumQuadView = packed record
    X0, Y0, Z0, X1, Y1, Z1, X2, Y2, Z2, X3, Y3, Z3: Single;
  end;
  TFrustumManagerView = class(TObject)
    Gap004: array[0..$E3] of Byte;
    Quadrangle: TFrustumQuadView;
  end;
  TCameraView = class(TObject)
    Gap004: array[0..$C7] of Byte;
    SceneScaleX, SceneScaleY: Single;
    Gap0D4: array[0..$27B] of Byte;
    MinFocalLength, MaxFocalLength: Single;
    Gap358: array[0..7] of Byte;
    FocalLengthPower: Single;
    procedure ApplySceneScaleX(const Value: Single);
    procedure ApplySceneScaleY(const Value: Single);
  end;
  TSubManagerView = class(TObject)
  end;
  TScriptRootView = class(TObject)
    Gap004: array[0..$47] of Byte;
    SubManager: TSubManagerView;
  end;
function GetDMScriptRoot: TScriptRootView;
function GetCameraManager(A: TSubManagerView): TCameraView;
function GetSoundManager(A: TSubManagerView): TFrustumManagerView;
procedure SetCameraFocalLengthInfo(const MinFocalLength, MaxFocalLength,
  FocalLengthPower: Single); stdcall;
procedure GetCameraFocalLengthInfo(var MinFocalLength, MaxFocalLength,
  FocalLengthPower: Single); stdcall;
procedure SetCameraSceneScale(const X, Y: Single); stdcall;
procedure GetCameraSceneScale(var X, Y: Single); stdcall;
procedure GetCameraFrustumQuadrangle(var X0, Y0, Z0, X1, Y1, Z1, X2, Y2, Z2,
  X3, Y3, Z3: Single); stdcall;
implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native root'); end;
function GetCameraManager(A: TSubManagerView): TCameraView;
begin raise Exception.Create('Retained native camera manager'); end;
function GetSoundManager(A: TSubManagerView): TFrustumManagerView;
begin raise Exception.Create('Retained native manager holding frustum'); end;
procedure TCameraView.ApplySceneScaleX(const Value: Single);
begin raise Exception.Create('Retained native scene scale X setter'); end;
procedure TCameraView.ApplySceneScaleY(const Value: Single);
begin raise Exception.Create('Retained native scene scale Y setter'); end;
procedure SetCameraFocalLengthInfo(const MinFocalLength, MaxFocalLength,
  FocalLengthPower: Single); stdcall;
begin
  GetCameraManager(GetDMScriptRoot.SubManager).MinFocalLength:=MinFocalLength;
  GetCameraManager(GetDMScriptRoot.SubManager).MaxFocalLength:=MaxFocalLength;
  GetCameraManager(GetDMScriptRoot.SubManager).FocalLengthPower:=FocalLengthPower;
end;
procedure GetCameraFocalLengthInfo(var MinFocalLength, MaxFocalLength,
  FocalLengthPower: Single); stdcall;
begin
  MinFocalLength:=GetCameraManager(GetDMScriptRoot.SubManager).MinFocalLength;
  MaxFocalLength:=GetCameraManager(GetDMScriptRoot.SubManager).MaxFocalLength;
  FocalLengthPower:=GetCameraManager(GetDMScriptRoot.SubManager).FocalLengthPower;
end;
procedure SetCameraSceneScale(const X, Y: Single); stdcall;
begin
  GetCameraManager(GetDMScriptRoot.SubManager).ApplySceneScaleX(X);
  GetCameraManager(GetDMScriptRoot.SubManager).ApplySceneScaleY(Y);
end;
procedure GetCameraSceneScale(var X, Y: Single); stdcall;
begin
  X:=GetCameraManager(GetDMScriptRoot.SubManager).SceneScaleX;
  Y:=GetCameraManager(GetDMScriptRoot.SubManager).SceneScaleY;
end;
procedure GetCameraFrustumQuadrangle(var X0, Y0, Z0, X1, Y1, Z1, X2, Y2, Z2,
  X3, Y3, Z3: Single); stdcall;
var Value: TFrustumQuadView;
begin
  Value:=GetSoundManager(GetDMScriptRoot.SubManager).Quadrangle;
  X0:=Value.X0; Y0:=Value.Y0; Z0:=Value.Z0;
  X1:=Value.X1; Y1:=Value.Y1; Z1:=Value.Z1;
  X2:=Value.X2; Y2:=Value.Y2; Z2:=Value.Z2;
  X3:=Value.X3; Y3:=Value.Y3; Z3:=Value.Z3;
end;
end.
