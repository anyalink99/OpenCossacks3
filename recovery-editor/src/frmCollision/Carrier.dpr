library Carrier;

uses
  frmCollision;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TCollisionForm;
    1: Result := @CollisionForm;
    2: Result := @ReleaseCollisionForm;
  end;
end;

exports
  Keep;

begin
end.
