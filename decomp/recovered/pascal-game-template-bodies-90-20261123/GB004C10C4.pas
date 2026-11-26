unit GB004C10C4;
interface
type
TV4 = record X, Y, Z, W: Single; end;
TP = procedure(A: Cardinal; X, Y, Z, W: Single); stdcall;
TX = class(TObject)
  procedure M(A: Cardinal; const C: TV4);
end;
var dep_008FBC34: ^Integer;
implementation
procedure TX.M(A: Cardinal; const C: TV4);
begin
  TP(dep_008FBC34^ + 0)(A, C.X, C.Y, C.Z, C.W);
end;
end.
