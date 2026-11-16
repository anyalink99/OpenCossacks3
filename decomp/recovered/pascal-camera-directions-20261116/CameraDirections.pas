unit CameraDirections;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TVector3View = packed record X, Y, Z: Single; end;
  TCameraView = class(TObject)
    Gap004: array[0..$1A3] of Byte;
    LeftVector, ForwardVector: TVector3View;
  end;
  TSubManagerView = class(TObject)
  end;
  TScriptRootView = class(TObject)
    Gap004: array[0..$47] of Byte;
    SubManager: TSubManagerView;
  end;
function GetDMScriptRoot: TScriptRootView;
function GetCameraManager(A: TSubManagerView): TCameraView;
procedure GetCameraAbsoluteLeftDirection(var X, Y, Z: Single); stdcall;
procedure GetCameraAbsoluteRightDirection(var X, Y, Z: Single); stdcall;
procedure GetCameraAbsoluteForwardDirection(var X, Y, Z: Single); stdcall;
procedure GetCameraAbsoluteBackwardDirection(var X, Y, Z: Single); stdcall;
implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native root'); end;
function GetCameraManager(A: TSubManagerView): TCameraView;
begin raise Exception.Create('Retained native camera manager'); end;
procedure GetCameraAbsoluteLeftDirection(var X, Y, Z: Single); stdcall;
var Camera: TCameraView;
begin
  Camera:=GetCameraManager(GetDMScriptRoot.SubManager);
  X:=Camera.LeftVector.X;
  Y:=Camera.LeftVector.Y;
  Z:=Camera.LeftVector.Z;
end;
procedure GetCameraAbsoluteRightDirection(var X, Y, Z: Single); stdcall;
var Camera: TCameraView;
begin
  Camera:=GetCameraManager(GetDMScriptRoot.SubManager);
  X:=-Camera.LeftVector.X;
  Y:=-Camera.LeftVector.Y;
  Z:=-Camera.LeftVector.Z;
end;
procedure GetCameraAbsoluteForwardDirection(var X, Y, Z: Single); stdcall;
var Camera: TCameraView;
begin
  Camera:=GetCameraManager(GetDMScriptRoot.SubManager);
  X:=Camera.ForwardVector.X;
  Y:=Camera.ForwardVector.Y;
  Z:=Camera.ForwardVector.Z;
end;
procedure GetCameraAbsoluteBackwardDirection(var X, Y, Z: Single); stdcall;
var Camera: TCameraView;
begin
  Camera:=GetCameraManager(GetDMScriptRoot.SubManager);
  X:=-Camera.ForwardVector.X;
  Y:=-Camera.ForwardVector.Y;
  Z:=-Camera.ForwardVector.Z;
end;
end.
