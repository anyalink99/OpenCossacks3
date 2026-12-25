library Carrier;

uses
  XEnvironment, XCamera;

procedure Touch(P: Pointer);
begin
end;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXEnvironment;
    1: Result := @TXEnvironment.DoUpdate;
    2: Result := @TXEnvironment.DoRenderSec;
    3: Result := @TXEnvironment.LfAssignFrom;
    4: Result := @TXEnvironment.LfBlend;
    5: Result := @TXEnvironment.PrepareData;
    6: Result := @TXEnvironment.LoadFromFile;
    7: Result := @TXEnvironment.LoadFromStream;
    8: Result := @TXEnvironment.SaveToFile;
    9: Result := @TXEnvironment.SaveToStream;
    10: Result := @TXEnvironment.LoadFromBinStream;
    11: Result := @TXEnvironment.SaveToBinStream;
    12: Result := @TXEnvironment.LfLoadFromFile;
    13: Result := @TXEnvironment.LfLoadFromStream;
    14: Result := @TXEnvironment.LfSaveToFile;
    15: Result := @TXEnvironment.LfSaveToStream;
    16: Result := @TXEnvironment.LfLoadFromBinStream;
    17: Result := @TXEnvironment.LfSaveToBinStream;
    18: Result := @TXEnvironment.MoonLoadFromFile;
    19: Result := @TXEnvironment.MoonLoadFromStream;
    20: Result := @TXEnvironment.MoonSaveToFile;
    21: Result := @TXEnvironment.MoonSaveToStream;
    22: Result := @TXEnvironment.MoonLoadFromBinStream;
    23: Result := @TXEnvironment.MoonSaveToBinStream;
    24: Result := @TXEnvironment.LensFlareCoordsEx;
    25: Result := @TXEnvironment.DateTimeBlendedHour;
    26: Result := @Touch;
    27: Result := TXCamera;
  end;
end;

exports
  Keep;

begin
end.
