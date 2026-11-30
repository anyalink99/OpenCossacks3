unit GB004C10B0_c;
interface
type
TV3 = record X, Y, Z: Single; end;
TX = class(TObject)
  procedure M(A: Cardinal; const C: TV3);
end;
implementation
uses GC004C10B0c;
procedure TX.M(A: Cardinal; const C: TV3);
begin
  dep_00902424(A, C.X, C.Y, C.Z);
end;
end.
