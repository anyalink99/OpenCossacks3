unit CameraTrackList;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TScriptRootView = class(TObject) end;
  TCameraTrackView = class(TObject)
    procedure ClearList;
    procedure DeleteTrack(Index: Integer);
    function ListCount: Integer;
    procedure AddTrack;
  end;
function GetDMScriptRoot: TScriptRootView;
function GetCameraTrackManager(Root: TScriptRootView): TCameraTrackView;
procedure CameraTrackListClear; stdcall;
procedure DeleteCameraTrack(Index: Integer); stdcall;
function GetCameraTrackListCount: Integer; stdcall;
function AddCameraTrack: Integer; stdcall;
implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native root'); end;
function GetCameraTrackManager(Root: TScriptRootView): TCameraTrackView;
begin raise Exception.Create('Retained native track manager'); end;
procedure TCameraTrackView.ClearList;
begin raise Exception.Create('Retained native list clearer'); end;
procedure TCameraTrackView.DeleteTrack(Index: Integer);
begin raise Exception.Create('Retained native track deleter'); end;
function TCameraTrackView.ListCount: Integer;
begin raise Exception.Create('Retained native list counter'); end;
procedure TCameraTrackView.AddTrack;
begin raise Exception.Create('Retained native track adder'); end;
procedure CameraTrackListClear; stdcall;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then
    GetCameraTrackManager(GetDMScriptRoot).ClearList;
end;
procedure DeleteCameraTrack(Index: Integer); stdcall;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then
    GetCameraTrackManager(GetDMScriptRoot).DeleteTrack(Index);
end;
function GetCameraTrackListCount: Integer; stdcall;
var Count: Integer;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then
    Count:=GetCameraTrackManager(GetDMScriptRoot).ListCount;
  Result:=Count;
end;
function AddCameraTrack: Integer; stdcall;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then begin
    GetCameraTrackManager(GetDMScriptRoot).AddTrack;
    Result:=GetCameraTrackManager(GetDMScriptRoot).ListCount-1;
  end else Result:=-1;
end;
end.
