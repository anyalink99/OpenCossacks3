unit CameraMark;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TCameraView = class(TObject)
    Gap004: array[0..$1BB] of Byte;
    MoveSpeedToMark, TurnSpeedToMark: Single;
    Gap1C8: Boolean;
    MoveToMarkObject, TurnToMarkObject: Boolean;
    Gap1CB: array[0..$14] of Byte;
    AutoRayCast: Boolean;
    procedure ApplyMoveToMarkObject(Value: Boolean);
    procedure ApplyTurnToMarkObject(Value: Boolean);
  end;
  TSubManagerView = class(TObject)
  end;
  TScriptRootView = class(TObject)
    Gap004: array[0..$47] of Byte;
    SubManager: TSubManagerView;
  end;
function GetDMScriptRoot: TScriptRootView;
function GetCameraManager(A: TSubManagerView): TCameraView;
procedure SetCameraMoveSpeedToMark(Value: Single); stdcall;
function GetCameraMoveSpeedToMark: Single; stdcall;
procedure SetCameraTurnSpeedToMark(Value: Single); stdcall;
function GetCameraTurnSpeedToMark: Single; stdcall;
procedure SetCameraMoveToMarkObject(Value: Boolean); stdcall;
function GetCameraMoveToMarkObject: Boolean; stdcall;
procedure SetCameraTurnToMarkObject(Value: Boolean); stdcall;
function GetCameraTurnToMarkObject: Boolean; stdcall;
procedure SetCameraAutoRayCast(Value: Boolean); stdcall;
function GetCameraAutoRayCast: Boolean; stdcall;
implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native root'); end;
function GetCameraManager(A: TSubManagerView): TCameraView;
begin raise Exception.Create('Retained native camera manager'); end;
procedure TCameraView.ApplyMoveToMarkObject(Value: Boolean);
begin raise Exception.Create('Retained native mark movement setter'); end;
procedure TCameraView.ApplyTurnToMarkObject(Value: Boolean);
begin raise Exception.Create('Retained native mark turn setter'); end;

procedure SetCameraMoveSpeedToMark(Value: Single); stdcall;
begin
  if GetDMScriptRoot.SubManager<>nil then
    GetCameraManager(GetDMScriptRoot.SubManager).MoveSpeedToMark:=Value;
end;
function GetCameraMoveSpeedToMark: Single; stdcall;
begin
  if GetDMScriptRoot.SubManager<>nil then
    Result:=GetCameraManager(GetDMScriptRoot.SubManager).MoveSpeedToMark
  else Result:=0;
end;
procedure SetCameraTurnSpeedToMark(Value: Single); stdcall;
begin
  if GetDMScriptRoot.SubManager<>nil then
    GetCameraManager(GetDMScriptRoot.SubManager).TurnSpeedToMark:=Value;
end;
function GetCameraTurnSpeedToMark: Single; stdcall;
begin
  if GetDMScriptRoot.SubManager<>nil then
    Result:=GetCameraManager(GetDMScriptRoot.SubManager).TurnSpeedToMark
  else Result:=0;
end;
procedure SetCameraMoveToMarkObject(Value: Boolean); stdcall;
begin
  if GetDMScriptRoot.SubManager<>nil then
    GetCameraManager(GetDMScriptRoot.SubManager).ApplyMoveToMarkObject(Value);
end;
function GetCameraMoveToMarkObject: Boolean; stdcall;
begin
  if GetDMScriptRoot.SubManager<>nil then
    Result:=GetCameraManager(GetDMScriptRoot.SubManager).MoveToMarkObject
  else Result:=False;
end;
procedure SetCameraTurnToMarkObject(Value: Boolean); stdcall;
begin
  if GetDMScriptRoot.SubManager<>nil then
    GetCameraManager(GetDMScriptRoot.SubManager).ApplyTurnToMarkObject(Value);
end;
function GetCameraTurnToMarkObject: Boolean; stdcall;
begin
  if GetDMScriptRoot.SubManager<>nil then
    Result:=GetCameraManager(GetDMScriptRoot.SubManager).TurnToMarkObject
  else Result:=False;
end;
procedure SetCameraAutoRayCast(Value: Boolean); stdcall;
begin
  if GetDMScriptRoot.SubManager<>nil then
    GetCameraManager(GetDMScriptRoot.SubManager).AutoRayCast:=Value;
end;
function GetCameraAutoRayCast: Boolean; stdcall;
begin
  if GetDMScriptRoot.SubManager<>nil then
    Result:=GetCameraManager(GetDMScriptRoot.SubManager).AutoRayCast
  else Result:=False;
end;
end.
