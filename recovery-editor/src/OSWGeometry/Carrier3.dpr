library Carrier3;

uses
  OSWGeometry;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: MaxFloat(PExtended(nil)^, PExtended(nil)^, PExtended(nil)^);
  end;
end;

exports
  Keep;

begin
end.
