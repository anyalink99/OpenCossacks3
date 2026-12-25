library Carrier;

uses
  OSWMovement;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TOSWPathNode;
    1: Result := TOSWPathNodes;
    2: Result := TOSWMovementPath;
    3: Result := TOSWMovementPaths;
    4: Result := TOSWMovement;
    5: Result := TypeInfo(TOSWPathNode);
    6: Result := TypeInfo(TOSWPathNodes);
    7: Result := TypeInfo(TOSWMovementPath);
    8: Result := TypeInfo(TOSWMovementPaths);
    9: Result := TypeInfo(TOSWMovement);
  end;
end;

exports
  Keep;

begin
end.
