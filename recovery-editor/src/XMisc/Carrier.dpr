library Carrier;

uses
  XMisc, OSWVectorTypes;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: VectorAsString(PVector(nil)^);
    1: VectorAsString(PAffineVector(nil)^);
  end;
end;

exports
  Keep;

begin
end.
