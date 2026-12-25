library Carrier;

uses
  XWater;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXWaterManager;
    1: Result := TXWaterItem;
    2: Result := TXWaterCollection;
    3: Result := @TXWaterItem.ToParserStruct;
    4: Result := @TXWaterManager.GetCurrentWater;
    5: Result := @TXWaterManager.SaveToFile;
    6: Result := @TXWaterCollection.ToParserStruct;
    7: Result := @TXWaterCollection.SaveToFile;
    8: Result := @TXWaterCollection.Remove;
  end;
end;

exports
  Keep;

begin
end.
