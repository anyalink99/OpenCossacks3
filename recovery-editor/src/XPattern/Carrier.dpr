library Carrier;

uses
  XPattern, XDecal, XGameObject, XWaterField;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXPatternObject;
    1: Result := TXPatternDecal;
    2: Result := TXPatternWater;
    3: Result := TXPattern;
    4: Result := TXPatternCollection;
    5: Result := @TXPatternObject.SaveToStruct;
    6: Result := @TXPatternDecal.SaveToStruct;
    7: Result := @TXPatternWater.SaveToStruct;
    8: Result := @TXPattern.SaveToStruct;
    9: Result := @TXPattern.GetCliffInfValue;
    10: Result := @TXPattern.GetPatternMaskValue;
    11: Result := @TXPattern.DeleteDataFile;
    12: Result := @TXPatternCollection.GetIndexByName;
    13: Result := @TXPatternCollection.SaveToFile;
    14: Result := @TXPatternCollection.SaveToStream;
    15: Result := @TXPattern.LoadFromArea;
    16: Result := TXDecal;
    17: Result := TXGameObject;
    18: Result := TXWaterField;
    19: TXPattern(nil).Stand(nil, 0, 0, 0, 0, 0, False);
  end;
end;

exports
  Keep;

begin
end.
