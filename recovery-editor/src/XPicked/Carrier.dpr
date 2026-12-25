library Carrier;

uses
  XPicked, XGameObject;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXPickedObjects;
    1: Result := TXPickedGameObjects;
    2: Result := @TXPickedObjects.PickAllGameObjects;
    3: Result := @TXPickedObjects.PickSpecialGameObjectsByLast;
    4: Result := TXGameObject;
  end;
end;

exports
  Keep;

begin
end.
