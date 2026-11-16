unit CameraScalarsA;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TCameraInfoView = class(TObject)
    Gap004: array[0..$113] of Byte;
    DistToGroups: Single;
  end;
  TCameraView = class(TObject)
    Gap004: array[0..$293] of Byte;
    HeightTarget: Single;
    Gap29C: array[0..$7F] of Byte;
    Bounded: Boolean;
    Gap31D: array[0..1] of Byte;
    FreeRotationMode: Boolean;
    Gap320: array[0..$2B] of Byte;
    DynamicFocalLength: Boolean;
    procedure SetBounded(Value: Boolean);
  end;
  TSubManagerView = class(TObject)
  end;
  TScriptRootView = class(TObject)
    Gap004: array[0..$47] of Byte;
    SubManager: TSubManagerView;
  end;
function GetDMScriptRoot: TScriptRootView;
function GetCameraManager(A: TSubManagerView): TCameraView;
function GetCameraInfoManager(A: TSubManagerView): TCameraInfoView;
function GetCameraDistToGroups: Single; stdcall;
procedure SetCameraDistToGroups(Value: Single); stdcall;
function GetCameraBounded: Boolean; stdcall;
procedure SetCameraBounded(Value: Boolean); stdcall;
function GetCameraHeightTarget: Single; stdcall;
function GetCameraFreeRotationMode: Boolean; stdcall;
function GetCameraDynamicFocalLength: Boolean; stdcall;
procedure SetCameraDynamicFocalLength(Value: Boolean); stdcall;
implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native root'); end;
function GetCameraManager(A: TSubManagerView): TCameraView;
begin raise Exception.Create('Retained native camera manager'); end;
function GetCameraInfoManager(A: TSubManagerView): TCameraInfoView;
begin raise Exception.Create('Retained native camera info manager'); end;
procedure TCameraView.SetBounded(Value: Boolean);
begin raise Exception.Create('Retained native bounded mode'); end;

function GetCameraDistToGroups: Single; stdcall;
begin Result:=GetCameraInfoManager(GetDMScriptRoot.SubManager).DistToGroups; end;
procedure SetCameraDistToGroups(Value: Single); stdcall;
begin GetCameraInfoManager(GetDMScriptRoot.SubManager).DistToGroups:=Value; end;
function GetCameraBounded: Boolean; stdcall;
begin Result:=GetCameraManager(GetDMScriptRoot.SubManager).Bounded; end;
procedure SetCameraBounded(Value: Boolean); stdcall;
begin GetCameraManager(GetDMScriptRoot.SubManager).SetBounded(Value); end;
function GetCameraHeightTarget: Single; stdcall;
begin Result:=GetCameraManager(GetDMScriptRoot.SubManager).HeightTarget; end;
function GetCameraFreeRotationMode: Boolean; stdcall;
begin Result:=GetCameraManager(GetDMScriptRoot.SubManager).FreeRotationMode; end;
function GetCameraDynamicFocalLength: Boolean; stdcall;
begin Result:=GetCameraManager(GetDMScriptRoot.SubManager).DynamicFocalLength; end;
procedure SetCameraDynamicFocalLength(Value: Boolean); stdcall;
begin GetCameraManager(GetDMScriptRoot.SubManager).DynamicFocalLength:=Value; end;
end.
