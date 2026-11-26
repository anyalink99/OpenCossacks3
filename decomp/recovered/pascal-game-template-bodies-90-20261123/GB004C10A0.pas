unit GB004C10A0;
interface
type
TV2 = record X, Y: Single; end;
TP = procedure(A: Cardinal; X, Y: Single); stdcall;
TX = class(TObject)
  procedure M(A: Cardinal; const C: TV2);
end;
var dep_008FC7F0: ^Integer;
implementation
procedure TX.M(A: Cardinal; const C: TV2);
begin
  TP(dep_008FC7F0^ + 0)(A, C.X, C.Y);
end;
end.
