unit CameraControls;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TCameraView = class(TObject)
    Gap004: array[0..$AF] of Byte;
    TargetObject: TCameraView;
    Gap0B8: array[0..$265] of Byte;
    ProgressEnabled: Boolean;
  end;
  TCameraControlView = class(TObject)
    Gap004: array[0..$107] of Byte;
    MouseDistanceSpeed, MouseRotateFactor: Single;
    Gap114: array[0..1] of Byte;
    MouseWheelRotate, MouseWheelDistance: Boolean;
    procedure ApplyMouseDistanceSpeed(const Value: Single);
    procedure ApplyMouseRotateFactor(const Value: Single);
    procedure ApplyEventDistance(const Value: Single);
  end;
  TSubManagerView = class(TObject)
    Gap004: array[0..$63] of Byte;
    CameraControl: TCameraControlView;
  end;
  TScriptRootView = class(TObject)
    Gap004: array[0..$47] of Byte;
    SubManager: TSubManagerView;
  end;
function GetDMScriptRoot: TScriptRootView;
function GetCameraManager(A: TSubManagerView): TCameraView;
procedure SetCameraProgressEnable(Value: Boolean); stdcall;
function GetCameraProgressEnable: Boolean; stdcall;
procedure SetCameraControlMouseWheelRotate(Value: Boolean); stdcall;
procedure SetCameraControlMouseWheelDistance(Value: Boolean); stdcall;
function GetCameraControlMouseWheelRotate: Boolean; stdcall;
function GetCameraControlMouseWheelDistance: Boolean; stdcall;
function GetCameraHandle: Integer; stdcall;
function GetCameraTargetHandle: Integer; stdcall;
function GetCameraMouseDistanceSpeed: Single; stdcall;
procedure SetCameraMouseDistanceSpeed(const Value: Single); stdcall;
function GetCameraMouseRotateFactor: Single; stdcall;
procedure SetCameraMouseRotateFactor(const Value: Single); stdcall;
procedure SetCameraEventDistance(const Value: Single); stdcall;
implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native root'); end;
function GetCameraManager(A: TSubManagerView): TCameraView;
begin raise Exception.Create('Retained native camera manager'); end;
procedure TCameraControlView.ApplyMouseDistanceSpeed(const Value: Single);
begin raise Exception.Create('Retained native mouse distance setter'); end;
procedure TCameraControlView.ApplyMouseRotateFactor(const Value: Single);
begin raise Exception.Create('Retained native mouse rotation setter'); end;
procedure TCameraControlView.ApplyEventDistance(const Value: Single);
begin raise Exception.Create('Retained native event distance setter'); end;
procedure SetCameraProgressEnable(Value: Boolean); stdcall;
begin GetCameraManager(GetDMScriptRoot.SubManager).ProgressEnabled:=Value; end;
function GetCameraProgressEnable: Boolean; stdcall;
begin Result:=GetCameraManager(GetDMScriptRoot.SubManager).ProgressEnabled; end;
procedure SetCameraControlMouseWheelRotate(Value: Boolean); stdcall;
begin GetDMScriptRoot.SubManager.CameraControl.MouseWheelRotate:=Value; end;
procedure SetCameraControlMouseWheelDistance(Value: Boolean); stdcall;
begin GetDMScriptRoot.SubManager.CameraControl.MouseWheelDistance:=Value; end;
function GetCameraControlMouseWheelRotate: Boolean; stdcall;
begin Result:=GetDMScriptRoot.SubManager.CameraControl.MouseWheelRotate; end;
function GetCameraControlMouseWheelDistance: Boolean; stdcall;
begin Result:=GetDMScriptRoot.SubManager.CameraControl.MouseWheelDistance; end;
function GetCameraHandle: Integer; stdcall;
begin Result:=Integer(GetCameraManager(GetDMScriptRoot.SubManager)); end;
function GetCameraTargetHandle: Integer; stdcall;
begin Result:=Integer(GetCameraManager(GetDMScriptRoot.SubManager).TargetObject); end;
function GetCameraMouseDistanceSpeed: Single; stdcall;
begin Result:=GetDMScriptRoot.SubManager.CameraControl.MouseDistanceSpeed; end;
procedure SetCameraMouseDistanceSpeed(const Value: Single); stdcall;
begin GetDMScriptRoot.SubManager.CameraControl.ApplyMouseDistanceSpeed(Value); end;
function GetCameraMouseRotateFactor: Single; stdcall;
begin Result:=GetDMScriptRoot.SubManager.CameraControl.MouseRotateFactor; end;
procedure SetCameraMouseRotateFactor(const Value: Single); stdcall;
begin GetDMScriptRoot.SubManager.CameraControl.ApplyMouseRotateFactor(Value); end;
procedure SetCameraEventDistance(const Value: Single); stdcall;
begin GetDMScriptRoot.SubManager.CameraControl.ApplyEventDistance(Value); end;
end.
