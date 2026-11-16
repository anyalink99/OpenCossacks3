unit GameObjectHandles;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptObjectNative65;

type
  { Borrowed prefix only. Native TGameObject owns this instance. }
  TGameObjectCollisionView = class(TObject)
    Gap004: array[0..$93] of Byte;
    CollisionData: TObject;
  end;
  { A native TXSpaceChild instance; this view never owns it. }
  TXSpaceChildView = class(TObject)
    function UseCameraCollision: Boolean;
    procedure SetUseCameraCollision(Value: Boolean);
  end;
function GetGameObjectUseCameraCollisionByHandle(Handle: Integer): Boolean; stdcall;
procedure SetGameObjectUseCameraCollisionByHandle(Handle: Integer; Value: Boolean); stdcall;

implementation
uses SysUtils;

function TXSpaceChildView.UseCameraCollision: Boolean;
begin
  raise Exception.Create('Retained native boundary; source body not installed');
end;

procedure TXSpaceChildView.SetUseCameraCollision(Value: Boolean);
begin
  raise Exception.Create('Retained native boundary; source body not installed');
end;

function GetGameObjectUseCameraCollisionByHandle(Handle: Integer): Boolean; stdcall;
var Obj: TGameObjectCollisionView;
begin
  Obj := TGameObjectCollisionView(Runtime.ObjectByHandle(Handle));
  if (Obj <> nil) and (Obj.CollisionData is TXSpaceChildView) then
    Result := TXSpaceChildView(Obj.CollisionData).UseCameraCollision
  else
    Result := False;
end;

procedure SetGameObjectUseCameraCollisionByHandle(Handle: Integer; Value: Boolean); stdcall;
var Obj: TGameObjectCollisionView;
begin
  Obj := TGameObjectCollisionView(Runtime.ObjectByHandle(Handle));
  if (Obj <> nil) and (Obj.CollisionData is TXSpaceChildView) then
    TXSpaceChildView(Obj.CollisionData).SetUseCameraCollision(Value);
end;

end.
