library Carrier;

uses
  XTerrain;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXTerrain;
    1: Result := @TXTerrain.ResetRandomHeight;
  end;
end;

exports
  Keep;

begin
end.
