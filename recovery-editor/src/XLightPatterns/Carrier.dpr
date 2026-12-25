library Carrier;

uses
  XLightPatterns;

procedure Touch(P: Pointer);
begin
  TXLightPatterns(P).SetLightPattern('');
end;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXLightSourceData;
    1: Result := @TXLightSourceData.Assign;
    2: Result := @TXLightSourceData.AssignFrom;
    3: Result := @TXLightSourceData.AssignTo;
    4: Result := TXLightSourceDataList;
    5: Result := @TXLightSourceDataList.Create;
    6: Result := @TXLightSourceDataList.Assign;
    7: Result := @TXLightSourceDataList.Add;
    8: Result := @TXLightSourceDataList.Count;
    9: Result := @TXLightSourceDataList.Clear;
    10: Result := @TXLightSourceDataList.AssignFrom;
    11: Result := @TXLightSourceDataList.AssignTo;
    12: Result := @TXLightSourceDataList.GetBlendSourceData;
    13: Result := @TXLightSourceDataList.DoBlendLightSource;
    14: Result := @TXLightSourceDataList.DoBlend;
    15: Result := @TXLightSourceDataList.LoadFromStruct;
    16: Result := @TXLightSourceDataList.SaveToStruct;
    17: Result := TXLensFlareData;
    18: Result := @TXLensFlareData.Create;
    19: Result := @TXLensFlareData.IsLoaded;
    20: Result := @TXLensFlareData.LoadFromFile;
    21: Result := @TXLensFlareData.LoadFromStream;
    22: Result := TXLensFlareDataList;
    23: Result := @TXLensFlareDataList.Create;
    24: Result := @TXLensFlareDataList.Add;
    25: Result := @TXLensFlareDataList.Clear;
    26: Result := @TXLensFlareDataList.IndexOf;
    27: Result := @TXLensFlareDataList.Get;
    28: Result := TXLightPattern;
    29: Result := @TXLightPattern.LoadFromStruct;
    30: Result := @TXLightPattern.SaveToStruct;
    31: Result := @TXLightPattern.CurrentLightToPattern;
    32: Result := TXLightPatterns;
    33: Result := @TXLightPatterns.GetLightPatternByID;
    34: Result := @TXLightPatterns.GetLightPattern;
    35: Result := @TXLightPatterns.GetIndexByID;
    36: Result := @TXLightPatterns.SetBlendToPatternIndex;
    37: Result := @TXLightPatterns.GetBlendToPatternID;
    38: Result := @TXLightPatterns.SetBlendToPatternID;
    39: Result := @TXLightPatterns.GetBlendToPattern;
    40: Result := @TXLightPatterns.SetBlendToPattern;
    41: Result := @TXLightPatterns.Create;
    42: Result := @TXLightPatterns.AddLightPattern;
    43: Result := @TXLightPatterns.LoadFromFile;
    44: Result := @TXLightPatterns.LoadFromStream;
    45: Result := @TXLightPatterns.SaveToFile;
    46: Result := @TXLightPatterns.SaveToStream;
    47: Result := @TXLightPatterns.StartBlendToPattern;
    48: Result := @TXLightPatterns.DoProgress;
    49: Result := @TXLightPatterns.IsBlended;
    50: Result := @TXLightPatterns.ResetBlend;
    51: Result := @Touch;
  end;
end;

exports
  Keep;

begin
end.
