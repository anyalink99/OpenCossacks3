library Carrier;

uses
  XMap;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXMap;
    1: Result := @TXMap.ExportToBinStream;
    2: Result := @TXMap.ImportFromBinStream;
  end;
end;

exports
  Keep;

begin
end.
