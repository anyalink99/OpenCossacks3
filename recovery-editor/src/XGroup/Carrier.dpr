library Carrier;

uses
  XGroup;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXGroup;
    1: Result := TXGroups;
    2: Result := @TXGroup.AddGameObjects;
    3: Result := @TXGroup.GetObjectsDirection;
  end;
end;

exports
  Keep;

begin
end.
