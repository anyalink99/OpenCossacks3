library Carrier;

uses
  OSWCadencer;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TASAPHandler;
    1: Result := @TASAPHandler.Cadence;
  end;
end;

exports
  Keep;

begin
end.
