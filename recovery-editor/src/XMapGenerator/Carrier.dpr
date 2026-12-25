library Carrier;

uses
  XMapGenerator;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXGlobalParams;
    1: Result := @TXGlobalParams.SaveToFile;
    2: Result := @TXGlobalParams.SaveToStream;
  end;
end;

exports
  Keep;

begin
end.
