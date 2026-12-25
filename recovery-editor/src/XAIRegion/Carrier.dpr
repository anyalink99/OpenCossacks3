library Carrier;

uses
  XAIRegion;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXAIRegion;
    1: Result := @TXAIRegion.CorrectMinmax;
  end;
end;

exports
  Keep;

begin
end.
