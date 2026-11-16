unit CameraTrackFogExtras;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TTrackItemView = class(TObject)
    Name: AnsiString;
    procedure Clear;
    procedure DeletePoint(Index: Integer);
  end;
  TTrackManagerView = class(TObject)
    function FindTrack(const Name: AnsiString): TTrackItemView;
    function GetTrackByIndex(Index: Integer): TTrackItemView;
    function IndexOfTrack(Item: TTrackItemView): Integer;
  end;
  TCameraView = class(TObject)
    Gap004: array[0..$3bb] of Byte;
    FogStart, FogEnd, FogDensity, FogPower, FogOffset: Single;
  end;
  TSubManagerView = class(TObject) end;
  TScriptRootView = class(TObject)
    Gap004: array[0..$47] of Byte;
    SubManager: TSubManagerView;
  end;
function GetDMScriptRoot: TScriptRootView;
function GetCameraTrackManager(Root: TScriptRootView): TTrackManagerView;
function GetCameraManager(SubManager: TSubManagerView): TCameraView;
procedure CameraTrackClear(const Name: AnsiString); stdcall;
procedure DeleteCameraTrackPointByIndex(const Name: AnsiString; Index: Integer); stdcall;
function GetCameraTrackIndexByName(const Name: AnsiString): Integer; stdcall;
function GetCameraTrackNameByIndex(Index: Integer): AnsiString; stdcall;
procedure SetCameraDynFogStart(Value: Single); stdcall;
procedure SetCameraDynFogEnd(Value: Single); stdcall;
procedure SetCameraDynFogPower(Value: Single); stdcall;
procedure SetCameraDynFogOffset(Value: Single); stdcall;
implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native root'); end;
function GetCameraTrackManager(Root: TScriptRootView): TTrackManagerView;
begin raise Exception.Create('Retained native track manager'); end;
function GetCameraManager(SubManager: TSubManagerView): TCameraView;
begin raise Exception.Create('Retained native camera manager'); end;
function TTrackManagerView.FindTrack(const Name: AnsiString): TTrackItemView;
begin raise Exception.Create('Retained native track lookup'); end;
function TTrackManagerView.GetTrackByIndex(Index: Integer): TTrackItemView;
begin raise Exception.Create('Retained native indexed track lookup'); end;
function TTrackManagerView.IndexOfTrack(Item: TTrackItemView): Integer;
begin raise Exception.Create('Retained native track index'); end;
procedure TTrackItemView.Clear;
begin raise Exception.Create('Retained native track clearer'); end;
procedure TTrackItemView.DeletePoint(Index: Integer);
begin raise Exception.Create('Retained native point deleter'); end;

procedure CameraTrackClear(const Name: AnsiString); stdcall;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then
    GetCameraTrackManager(GetDMScriptRoot).FindTrack(Name).Clear;
end;
procedure DeleteCameraTrackPointByIndex(const Name: AnsiString; Index: Integer); stdcall;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then
    GetCameraTrackManager(GetDMScriptRoot).FindTrack(Name).DeletePoint(Index);
end;
function GetCameraTrackIndexByName(const Name: AnsiString): Integer; stdcall;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then
    Result:=GetCameraTrackManager(GetDMScriptRoot).IndexOfTrack(
      GetCameraTrackManager(GetDMScriptRoot).FindTrack(Name))
  else Result:=-1;
end;
function GetCameraTrackNameByIndex(Index: Integer): AnsiString; stdcall;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then
    Result:=GetCameraTrackManager(GetDMScriptRoot).GetTrackByIndex(Index).Name
  else Result:='';
end;
procedure SetCameraDynFogStart(Value: Single); stdcall;
begin GetCameraManager(GetDMScriptRoot.SubManager).FogStart:=Value; end;
procedure SetCameraDynFogEnd(Value: Single); stdcall;
begin GetCameraManager(GetDMScriptRoot.SubManager).FogEnd:=Value; end;
procedure SetCameraDynFogPower(Value: Single); stdcall;
begin GetCameraManager(GetDMScriptRoot.SubManager).FogPower:=Value; end;
procedure SetCameraDynFogOffset(Value: Single); stdcall;
begin GetCameraManager(GetDMScriptRoot.SubManager).FogOffset:=Value; end;
end.
