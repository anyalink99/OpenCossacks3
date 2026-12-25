library Carrier;

uses
  OSWGeometry;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: MakePoint(PVector(nil)^, PVector(nil)^);
    1: MakeVector(PVector(nil)^, PVector(nil)^);
    2: MaxFloat(PDouble(nil)^, PDouble(nil)^);
    3: MaxFloat(PExtended(nil)^, PExtended(nil)^, PExtended(nil)^);
  end;
end;

exports
  Keep;

begin
end.
