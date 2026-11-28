unit GB0070715C;
interface
type
TP = class(TObject)
  function M(A, B: Integer): Integer;
end;
implementation
function TP.M(A, B: Integer): Integer;
begin
  if A = B then
    Result := B
  else
    Result := B - A + 1;
end;
end.
