unit GB004C10B0;
interface
type
TV3 = record X, Y, Z: Single; end;
TP = procedure(A: Cardinal; X, Y, Z: Single); stdcall;
TX = class(TObject)
  procedure M(A: Cardinal; const C: TV3);
end;
var dep_008FC0F0: ^Integer;
implementation
procedure TX.M(A: Cardinal; const C: TV3);
begin
  TP(dep_008FC0F0^ + 0)(A, C.X, C.Y, C.Z);
end;
end.
