unit GB004A6D10C;
interface
function F(A, B: Integer): Integer;
implementation
function F(A, B: Integer): Integer;
begin
  if A < B then Result := A else Result := B;
end;
end.