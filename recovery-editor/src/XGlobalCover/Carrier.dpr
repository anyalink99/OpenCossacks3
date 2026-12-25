library Carrier;

uses
  XGlobalCover;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXGlobalPattern;
    1: Result := TXGlobalPatternList;
    2: Result := TXAngleRange;
    3: Result := TXAngleRangeList;
    4: Result := TXGlobalTile;
    5: Result := TXGlobalTileList;
    6: Result := @TXGlobalPattern.Create;
    7: Result := @TXGlobalPattern.LoadFromStruct;
    8: Result := @TXGlobalPatternList.GetGlobalPattern;
    9: Result := @TXGlobalPatternList.AddGlobalPattern;
    10: Result := @TXGlobalPatternList.LoadFromStruct;
    11: Result := @TXAngleRange.Create;
    12: Result := @TXAngleRange.LoadFromStruct;
    13: Result := @TXAngleRangeList.GetAngleRange;
    14: Result := @TXAngleRangeList.AddAngleRange;
    15: Result := @TXAngleRangeList.LoadFromStruct;
    16: Result := @TXGlobalTile.Create;
    17: Result := @TXGlobalTile.LoadFromStruct;
    18: Result := @TXGlobalTileList.GetGlobalTile;
    19: Result := @TXGlobalTileList.AddGlobalTile;
    20: Result := @TXGlobalTileList.LoadFromFile;
    21: Result := @TXGlobalTileList.LoadFromStream;
    22: Result := @TXGlobalTileList.AfterLoad;
  end;
end;

exports
  Keep;

begin
end.
