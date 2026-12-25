library Carrier;

uses
  XPatternFreqs;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXPatternFreqs;
    1: Result := TXBridgePatternFreqs;
    2: Result := @TXPatternFreqs.GetRandomPatternFreq;
    3: Result := @TXBridgePatternFreqs.GetBridgePatternFreq;
  end;
end;

exports
  Keep;

begin
end.
