library Carrier;

uses
  XAir;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXAir;
    1: Result := @TXAir.SaveToFile;
    2: Result := @TXAir.SaveToStream;
  end;
end;

exports
  Keep;

begin
end.
