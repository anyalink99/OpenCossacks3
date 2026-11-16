unit CameraTrackSmoothing;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TScriptRootView = class(TObject) end;
  TTrackItemView = class(TObject)
    Gap004: array[0..$1F] of Byte;
    SmoothMoveStepInterval: Integer;
    SmoothMoveStep: Single;
    SmoothLocalMoveStepInterval: Integer;
    SmoothLocalMoveStep: Single;
    Gap034: array[0..7] of Byte;
    AccelerationFactor: Single;
  end;
  TTrackManagerView = class(TObject) end;
function GetDMScriptRoot: TScriptRootView;
function GetCameraTrackManager(Root: TScriptRootView): TTrackManagerView;
function FindTrack(Manager: TTrackManagerView; const Name: AnsiString): TTrackItemView;
procedure SetCameraTrackAccelerationFactor(const Name: AnsiString; const Value: Single); stdcall;
procedure SetCameraTrackSmoothMoveStepInterval(const Name: AnsiString; Value: Integer); stdcall;
procedure SetCameraTrackSmoothMoveStep(const Name: AnsiString; const Value: Single); stdcall;
procedure SetCameraTrackSmoothLocalMoveStepInterval(const Name: AnsiString; Value: Integer); stdcall;
procedure SetCameraTrackSmoothLocalMoveStep(const Name: AnsiString; const Value: Single); stdcall;
implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native root'); end;
function GetCameraTrackManager(Root: TScriptRootView): TTrackManagerView;
begin raise Exception.Create('Retained native track manager'); end;
function FindTrack(Manager: TTrackManagerView; const Name: AnsiString): TTrackItemView;
begin raise Exception.Create('Retained native track lookup'); end;
procedure SetCameraTrackAccelerationFactor(const Name: AnsiString; const Value: Single); stdcall;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then
    FindTrack(GetCameraTrackManager(GetDMScriptRoot),Name).AccelerationFactor:=Value;
end;
procedure SetCameraTrackSmoothMoveStepInterval(const Name: AnsiString; Value: Integer); stdcall;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then
    FindTrack(GetCameraTrackManager(GetDMScriptRoot),Name).SmoothMoveStepInterval:=Value;
end;
procedure SetCameraTrackSmoothMoveStep(const Name: AnsiString; const Value: Single); stdcall;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then
    FindTrack(GetCameraTrackManager(GetDMScriptRoot),Name).SmoothMoveStep:=Value;
end;
procedure SetCameraTrackSmoothLocalMoveStepInterval(const Name: AnsiString; Value: Integer); stdcall;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then
    FindTrack(GetCameraTrackManager(GetDMScriptRoot),Name).SmoothLocalMoveStepInterval:=Value;
end;
procedure SetCameraTrackSmoothLocalMoveStep(const Name: AnsiString; const Value: Single); stdcall;
var Track: TTrackItemView;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then begin
    Track:=FindTrack(GetCameraTrackManager(GetDMScriptRoot),Name);
    if Track<>nil then Track.SmoothLocalMoveStep:=Value;
  end;
end;
end.
