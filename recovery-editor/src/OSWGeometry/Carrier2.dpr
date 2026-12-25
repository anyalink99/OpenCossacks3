library Carrier2;

uses
  OSWGeometry;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: MaxFloat(PDouble(nil)^, PDouble(nil)^);
  end;
end;

exports
  Keep;

begin
end.
