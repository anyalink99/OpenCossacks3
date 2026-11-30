unit GB004C10C4;
interface
type
TV4 = record X, Y, Z, W: Single; end;
TP = procedure(A: Cardinal; X, Y, Z, W: Single); stdcall;
TX = class(TObject)
  procedure M(A: Cardinal; const C: TV4);
end;
implementation
uses GC004C10C4pv;
procedure TX.M(A: Cardinal; const C: TV4);
begin
  dep_00902428(A, C.X, C.Y, C.Z, C.W);
end;
end.
