unit GB004C1080;
interface
type
TP = procedure(A: Cardinal; B: Single); stdcall;
TX = class(TObject)
  procedure M(A: Cardinal; B: Single);
end;
var dep_008FC724: ^Integer;
implementation
procedure TX.M(A: Cardinal; B: Single);
begin
  TP(dep_008FC724^ + 0)(A, B);
end;
end.
