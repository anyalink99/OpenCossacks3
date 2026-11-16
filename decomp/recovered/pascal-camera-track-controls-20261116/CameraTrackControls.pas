unit CameraTrackControls;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TCameraView = class(TObject)
    Gap004: array[0..$15F] of Byte;
    IsMovingToPosition: Boolean;
    Gap165: array[0..$1BA] of Byte;
  end;
  TCameraTrackView = class(TObject)
    Gap004: array[0..$2F] of Byte;
    CurrentIndex: Integer;
    ListEnabled: Boolean;
    procedure ApplyCurrentIndex(Value: Integer);
    procedure ApplyListEnabled(Value: Boolean);
  end;
  TSubManagerView = class(TObject)
    Gap004: array[0..$63] of Byte;
    CameraControl: Pointer;
  end;
  TScriptRootView = class(TObject)
    Gap004: array[0..$47] of Byte;
    SubManager: TSubManagerView;
  end;
function GetDMScriptRoot: TScriptRootView;
function GetCameraTrackManager(Root: TScriptRootView): TCameraTrackView;
function GetCameraManager(SubManager: TSubManagerView): TCameraView;
function GetCameraCurrentTrackIndex: Integer; stdcall;
procedure SetCameraCurrentTrackIndex(Value: Integer); stdcall;
function IsCameraMoveToPosition: Boolean; stdcall;
procedure SetCameraTrackListEnable(Value: Boolean); stdcall;
function GetCameraTrackListEnable: Boolean; stdcall;
implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native script root'); end;
function GetCameraTrackManager(Root: TScriptRootView): TCameraTrackView;
begin raise Exception.Create('Retained native track manager'); end;
function GetCameraManager(SubManager: TSubManagerView): TCameraView;
begin raise Exception.Create('Retained native camera manager'); end;
procedure TCameraTrackView.ApplyCurrentIndex(Value: Integer);
begin raise Exception.Create('Retained native track index setter'); end;
procedure TCameraTrackView.ApplyListEnabled(Value: Boolean);
begin raise Exception.Create('Retained native track enable setter'); end;
function GetCameraCurrentTrackIndex: Integer; stdcall;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then
    Result:=GetCameraTrackManager(GetDMScriptRoot).CurrentIndex
  else Result:=0;
end;
procedure SetCameraCurrentTrackIndex(Value: Integer); stdcall;
var IndexValue: Integer;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then begin
    IndexValue:=Value;
    GetCameraTrackManager(GetDMScriptRoot).ApplyCurrentIndex(IndexValue);
  end;
end;
function IsCameraMoveToPosition: Boolean; stdcall;
begin Result:=GetCameraManager(GetDMScriptRoot.SubManager).IsMovingToPosition; end;
procedure SetCameraTrackListEnable(Value: Boolean); stdcall;
var EnableValue: Boolean;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then begin
    EnableValue:=Value;
    GetCameraTrackManager(GetDMScriptRoot).ApplyListEnabled(EnableValue);
  end;
end;
function GetCameraTrackListEnable: Boolean; stdcall;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then
    Result:=GetCameraTrackManager(GetDMScriptRoot).ListEnabled
  else Result:=False;
end;
end.
