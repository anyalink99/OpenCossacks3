library Carrier;

uses
  XTerrainData;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXTerrainSet;
    1: Result := TXTerrainData;
    2: Result := @TXTerrainSet.FindCliffBlockSet;
    3: Result := @TXTerrainData.ResetSmoothHeight;
    4: Result := @TXTerrainData.ResetRandomHeight;
  end;
end;

exports
  Keep;

begin
end.
