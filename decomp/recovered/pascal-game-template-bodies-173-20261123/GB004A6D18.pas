unit GB004A6D18;
//! MaxInteger @MaxInteger
interface
function MaxInteger(A, B: Integer): Integer;
implementation
function MaxInteger(A, B: Integer): Integer;
begin
  if A > B then Result := A else Result := B;
end;
end.
