library Carrier;

uses
  XSkyDome;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXSkyDomeBand;
    1: Result := TXSkyDome;
    2: Result := @TXSkyDomeBand.SaveToStruct;
    3: Result := @TXSkyDome.SaveToFile;
    4: Result := @TXSkyDome.SaveToStream;
  end;
end;

exports
  Keep;

begin
end.
