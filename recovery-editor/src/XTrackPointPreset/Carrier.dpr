library Carrier;

uses
  XTrackPointPreset;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXTrackPointMoveInfo;
    1: Result := TXTrackPointPreset;
    2: Result := TXTrackPointLibrary;
    3: Result := @TXTrackPointMoveInfo.SaveToStruct;
    4: Result := @TXTrackPointPreset.Delete;
    5: Result := @TXTrackPointPreset.SaveToStruct;
    6: Result := @TXTrackPointLibrary.Clear;
    7: Result := @TXTrackPointLibrary.Delete;
    8: Result := @TXTrackPointLibrary.IndexOf;
    9: Result := @TXTrackPointLibrary.SaveToStruct;
    10: Result := @TXTrackPointLibrary.SaveToFile;
  end;
end;

exports
  Keep;

begin
end.
