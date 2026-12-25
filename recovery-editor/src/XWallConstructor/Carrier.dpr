library Carrier;

uses
  XWallConstructor, XGameObject;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXWallConstructor;
    1: Result := @TXWallConstructor.SelectedObject;
    2: Result := @TXWallConstructor.RotateGameObject;
    3: Result := @TXWallConstructor.OffsetWall;
    4: Result := TXGameObject;
  end;
end;

exports
  Keep;

begin
end.
