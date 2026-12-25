library Carrier;

uses
  XTerrainBorders;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXTerrainBorders;
    1: Result := @TXTerrainBorders.SetWidth;
    2: Result := @TXTerrainBorders.ResetRandomHeight;
  end;
end;

exports
  Keep;

begin
end.
