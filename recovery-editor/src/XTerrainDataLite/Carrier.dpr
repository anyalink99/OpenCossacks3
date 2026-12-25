library Carrier;

uses
  XTerrainDataLite;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXTerrainDataLite;
    1: Result := @TXTerrainDataLite.ResetSmoothHeight;
    2: Result := @TXTerrainDataLite.ResetRandomHeight;
    3: Result := @TXTerrainDataLite.LoadFromFile;
    4: Result := @TXTerrainDataLite.SaveToFile;
  end;
end;

exports
  Keep;

begin
end.
