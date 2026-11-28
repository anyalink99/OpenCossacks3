unit GB004A6E54;
interface
function M(V, Lo, Hi: Integer): Integer;
implementation
function M(V, Lo, Hi: Integer): Integer;
begin
  if V < Lo then
    Result := Lo
  else if V > Hi then
    Result := Hi
  else
    Result := V;
end;
end.
