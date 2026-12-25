library Carrier;

uses
  XDateTimeManager;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXDateTimeManager;
    1: Result := @TXDateTimeManager.SaveToFile;
    2: Result := @TXDateTimeManager.SaveToStream;
  end;
end;

exports
  Keep;

begin
end.
