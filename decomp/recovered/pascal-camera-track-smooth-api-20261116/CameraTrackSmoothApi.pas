unit CameraTrackSmoothApi;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TScriptRootView = class(TObject) end;
  TTrackManagerView = class(TObject) end;
  TTrackItemView = class(TObject)
    Gap004: array[0..$1B] of Byte;
    Smooth: Boolean;
    procedure ApplySmooth(Value: Boolean);
    procedure ApplyMoveTime(Value: Single);
    procedure ApplyLocalMoveTime(Value: Single);
    function MoveTime: Single;
    function LocalMoveTime: Single;
  end;
function GetDMScriptRoot: TScriptRootView;
function GetCameraTrackManager(Root: TScriptRootView): TTrackManagerView;
function FindTrack(Manager: TTrackManagerView; const Name: AnsiString): TTrackItemView;
procedure SetCameraTrackSmooth(const Name: AnsiString; Value: Boolean); stdcall;
procedure SetCameraTrackSmoothMoveTime(const Name: AnsiString; Value: Single); stdcall;
procedure SetCameraTrackSmoothLocalMoveTime(const Name: AnsiString; Value: Single); stdcall;
function GetCameraTrackSmooth(const Name: AnsiString): Boolean; stdcall;
function GetCameraTrackSmoothMoveTime(const Name: AnsiString): Single; stdcall;
function GetCameraTrackSmoothLocalMoveTime(const Name: AnsiString): Single; stdcall;
implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native script root'); end;
function GetCameraTrackManager(Root: TScriptRootView): TTrackManagerView;
begin raise Exception.Create('Retained native track manager'); end;
function FindTrack(Manager: TTrackManagerView; const Name: AnsiString): TTrackItemView;
begin raise Exception.Create('Retained native track lookup'); end;
procedure TTrackItemView.ApplySmooth(Value: Boolean);
begin raise Exception.Create('Retained native smooth setter'); end;
procedure TTrackItemView.ApplyMoveTime(Value: Single);
begin raise Exception.Create('Retained native move time setter'); end;
procedure TTrackItemView.ApplyLocalMoveTime(Value: Single);
begin raise Exception.Create('Retained native local move time setter'); end;
function TTrackItemView.MoveTime: Single;
begin raise Exception.Create('Retained native move time getter'); end;
function TTrackItemView.LocalMoveTime: Single;
begin raise Exception.Create('Retained native local move time getter'); end;
procedure SetCameraTrackSmooth(const Name: AnsiString; Value: Boolean); stdcall;
var Item: TTrackItemView;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then begin
    Item:=FindTrack(GetCameraTrackManager(GetDMScriptRoot),Name);
    if Item<>nil then Item.ApplySmooth(Value);
  end;
end;
procedure SetCameraTrackSmoothMoveTime(const Name: AnsiString; Value: Single); stdcall;
var Item: TTrackItemView;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then begin
    Item:=FindTrack(GetCameraTrackManager(GetDMScriptRoot),Name);
    if Item<>nil then Item.ApplyMoveTime(Value);
  end;
end;
procedure SetCameraTrackSmoothLocalMoveTime(const Name: AnsiString; Value: Single); stdcall;
var Item: TTrackItemView;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then begin
    Item:=FindTrack(GetCameraTrackManager(GetDMScriptRoot),Name);
    if Item<>nil then Item.ApplyLocalMoveTime(Value);
  end;
end;
function GetCameraTrackSmooth(const Name: AnsiString): Boolean; stdcall;
var Item: TTrackItemView; SmoothValue: Boolean;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then begin
    Item:=FindTrack(GetCameraTrackManager(GetDMScriptRoot),Name);
    if Item<>nil then SmoothValue:=Item.Smooth;
  end else SmoothValue:=False;
  Result:=SmoothValue;
end;
function GetCameraTrackSmoothMoveTime(const Name: AnsiString): Single; stdcall;
var Item: TTrackItemView;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then begin
    Item:=FindTrack(GetCameraTrackManager(GetDMScriptRoot),Name);
    if Item<>nil then Result:=Item.MoveTime;
  end else Result:=0;
end;
function GetCameraTrackSmoothLocalMoveTime(const Name: AnsiString): Single; stdcall;
var Item: TTrackItemView;
begin
  if GetCameraTrackManager(GetDMScriptRoot)<>nil then begin
    Item:=FindTrack(GetCameraTrackManager(GetDMScriptRoot),Name);
    if Item<>nil then Result:=Item.LocalMoveTime;
  end else Result:=0;
end;
end.
