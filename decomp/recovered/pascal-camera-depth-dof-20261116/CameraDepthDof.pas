unit CameraDepthDof;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TCameraView = class(TObject)
    Gap004: array[0..$9F] of Byte;
    DepthOfView: Single;
    Gap0A8: array[0..$2BB] of Byte;
    DynamicDOF: Boolean;
    procedure SetDepthOfView(const Value: Single);
  end;
  TSubManagerView = class(TObject)
  end;
  TScriptRootView = class(TObject)
    Gap004: array[0..$47] of Byte;
    SubManager: TSubManagerView;
  end;
function GetDMScriptRoot: TScriptRootView;
function GetCameraManager(A: TSubManagerView): TCameraView;
function GetCameraDepthOfView: Single; stdcall;
procedure SetCameraDepthOfView(const Value: Single); stdcall;
function GetCameraDynamicDOF: Boolean; stdcall;
procedure SetCameraDynamicDOF(Value: Boolean); stdcall;
implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native root'); end;
function GetCameraManager(A: TSubManagerView): TCameraView;
begin raise Exception.Create('Retained native camera manager'); end;
procedure TCameraView.SetDepthOfView(const Value: Single);
begin raise Exception.Create('Retained native depth setter'); end;
function GetCameraDepthOfView: Single; stdcall;
begin Result:=GetCameraManager(GetDMScriptRoot.SubManager).DepthOfView; end;
procedure SetCameraDepthOfView(const Value: Single); stdcall;
begin GetCameraManager(GetDMScriptRoot.SubManager).SetDepthOfView(Value); end;
function GetCameraDynamicDOF: Boolean; stdcall;
begin Result:=GetCameraManager(GetDMScriptRoot.SubManager).DynamicDOF; end;
procedure SetCameraDynamicDOF(Value: Boolean); stdcall;
begin GetCameraManager(GetDMScriptRoot.SubManager).DynamicDOF:=Value; end;
end.
