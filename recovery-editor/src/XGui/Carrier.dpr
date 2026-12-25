library Carrier;

uses
  XGui;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TDelayTimeExec;
    1: Result := TDelayTimeFree;
    2: Result := TXShortCutInfo;
    3: Result := TXGUICameraControl;
    4: Result := TXBaseControl;
    5: Result := TXProgressControl;
    6: Result := @TXBaseControl.SaveToFile;
    7: Result := @TXBaseControl.SaveToStream;
  end;
end;

exports
  Keep;

begin
end.
