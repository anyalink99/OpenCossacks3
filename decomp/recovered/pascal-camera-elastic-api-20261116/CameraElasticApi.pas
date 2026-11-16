unit CameraElasticApi;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TGameObjectView = class(TObject) end;
  TCameraView = class(TObject)
    Gap004: array[0..$28f] of Byte;
    ElasticDistance: Single;
    Gap298: array[0..7] of Byte;
    ElasticRotateFactor, ElasticVRotateFactor, ElasticMoveFactor: Single;
    Gap2AC: array[0..$43] of Byte;
    ElasticTargetObject: Integer;
    function GetTargetAngle: Single;
    function GetTargetDistance: Single;
    procedure SetDistance(Value: Single);
    procedure SetCameraRayCast(Value: Boolean);
    procedure SetTargetRayCast(Value: Boolean);
    procedure SetMoveEnabled(Value: Boolean);
    procedure SetRotateEnabled(Value: Boolean);
    procedure SetVRotateEnabled(Value: Boolean);
    procedure SetTargetAngle(Value: Single);
    procedure SetTargetDistance(Value: Single);
    procedure SetTargetObject(Value: TGameObjectView);
  end;
  TSubManagerView = class(TObject) end;
  TScriptRootView = class(TObject)
    Gap004: array[0..$47] of Byte;
    SubManager: TSubManagerView;
    function ValidateGameObjectHandle(Handle: Integer): TGameObjectView;
  end;
function GetDMScriptRoot: TScriptRootView;
function GetCameraManager(A: TSubManagerView): TCameraView;
function GetCameraElasticDistance: Single; stdcall;
function GetCameraElasticTargetAngle: Single; stdcall;
function GetCameraElasticTargetDistance: Single; stdcall;
function GetCameraElasticTargetObject: Integer; stdcall;
procedure SetCameraElasticDistance(Value: Single); stdcall;
procedure SetCameraElasticModesCameraRayCast(Value: Boolean); stdcall;
procedure SetCameraElasticModesTargetRayCast(Value: Boolean); stdcall;
procedure SetCameraElasticMoveFactor(Value: Single); stdcall;
procedure SetCameraElasticMoveTurnOff; stdcall;
procedure SetCameraElasticRotateFactor(Value: Single); stdcall;
procedure SetCameraElasticRotationTurnOff; stdcall;
procedure SetCameraElasticTargetAngle(Value: Single); stdcall;
procedure SetCameraElasticTargetDistance(Value: Single); stdcall;
procedure SetCameraElasticTargetObject(Handle: Integer); stdcall;
procedure SetCameraElasticVRotateFactor(Value: Single); stdcall;
implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native root'); end;
function GetCameraManager(A: TSubManagerView): TCameraView;
begin raise Exception.Create('Retained native camera manager'); end;
function TScriptRootView.ValidateGameObjectHandle(Handle: Integer): TGameObjectView;
begin raise Exception.Create('Retained native object handle validation'); end;
function TCameraView.GetTargetAngle: Single;
begin raise Exception.Create('Retained native camera method'); end;
function TCameraView.GetTargetDistance: Single;
begin raise Exception.Create('Retained native camera method'); end;
procedure TCameraView.SetDistance(Value: Single);
begin raise Exception.Create('Retained native camera method'); end;
procedure TCameraView.SetCameraRayCast(Value: Boolean);
begin raise Exception.Create('Retained native camera method'); end;
procedure TCameraView.SetTargetRayCast(Value: Boolean);
begin raise Exception.Create('Retained native camera method'); end;
procedure TCameraView.SetMoveEnabled(Value: Boolean);
begin raise Exception.Create('Retained native camera method'); end;
procedure TCameraView.SetRotateEnabled(Value: Boolean);
begin raise Exception.Create('Retained native camera method'); end;
procedure TCameraView.SetVRotateEnabled(Value: Boolean);
begin raise Exception.Create('Retained native camera method'); end;
procedure TCameraView.SetTargetAngle(Value: Single);
begin raise Exception.Create('Retained native camera method'); end;
procedure TCameraView.SetTargetDistance(Value: Single);
begin raise Exception.Create('Retained native camera method'); end;
procedure TCameraView.SetTargetObject(Value: TGameObjectView);
begin raise Exception.Create('Retained native camera method'); end;

function GetCameraElasticDistance: Single; stdcall;
begin Result:=GetCameraManager(GetDMScriptRoot.SubManager).ElasticDistance; end;
function GetCameraElasticTargetAngle: Single; stdcall;
begin Result:=GetCameraManager(GetDMScriptRoot.SubManager).GetTargetAngle; end;
function GetCameraElasticTargetDistance: Single; stdcall;
begin Result:=GetCameraManager(GetDMScriptRoot.SubManager).GetTargetDistance; end;
function GetCameraElasticTargetObject: Integer; stdcall;
begin Result:=GetCameraManager(GetDMScriptRoot.SubManager).ElasticTargetObject; end;
procedure SetCameraElasticDistance(Value: Single); stdcall;
begin GetCameraManager(GetDMScriptRoot.SubManager).SetDistance(Value); end;
procedure SetCameraElasticModesCameraRayCast(Value: Boolean); stdcall;
begin GetCameraManager(GetDMScriptRoot.SubManager).SetCameraRayCast(Value); end;
procedure SetCameraElasticModesTargetRayCast(Value: Boolean); stdcall;
begin GetCameraManager(GetDMScriptRoot.SubManager).SetTargetRayCast(Value); end;
procedure SetCameraElasticMoveFactor(Value: Single); stdcall;
begin GetCameraManager(GetDMScriptRoot.SubManager).ElasticMoveFactor:=Value; end;
procedure SetCameraElasticMoveTurnOff; stdcall;
begin GetCameraManager(GetDMScriptRoot.SubManager).SetMoveEnabled(False); end;
procedure SetCameraElasticRotateFactor(Value: Single); stdcall;
begin
  GetCameraManager(GetDMScriptRoot.SubManager).ElasticRotateFactor:=Value;
  GetCameraManager(GetDMScriptRoot.SubManager).SetRotateEnabled(True);
end;
procedure SetCameraElasticRotationTurnOff; stdcall;
begin
  GetCameraManager(GetDMScriptRoot.SubManager).SetRotateEnabled(False);
  GetCameraManager(GetDMScriptRoot.SubManager).SetVRotateEnabled(False);
end;
procedure SetCameraElasticTargetAngle(Value: Single); stdcall;
begin GetCameraManager(GetDMScriptRoot.SubManager).SetTargetAngle(Value); end;
procedure SetCameraElasticTargetDistance(Value: Single); stdcall;
begin GetCameraManager(GetDMScriptRoot.SubManager).SetTargetDistance(Value); end;
procedure SetCameraElasticTargetObject(Handle: Integer); stdcall;
var Obj: TGameObjectView;
begin
  Obj:=GetDMScriptRoot.ValidateGameObjectHandle(Handle);
  if Obj<>nil then
    GetCameraManager(GetDMScriptRoot.SubManager).SetTargetObject(Obj)
  else
    GetCameraManager(GetDMScriptRoot.SubManager).SetTargetObject(nil);
end;
procedure SetCameraElasticVRotateFactor(Value: Single); stdcall;
begin
  GetCameraManager(GetDMScriptRoot.SubManager).ElasticVRotateFactor:=Value;
  GetCameraManager(GetDMScriptRoot.SubManager).SetVRotateEnabled(True);
end;
end.
