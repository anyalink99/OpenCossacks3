unit GB004C10A0n;
interface
uses GC004C10A0n;
type
TV2 = record X, Y: Single; end;
TX = class(TObject)
  procedure M(A: Cardinal; const C: TV2);
end;
implementation
procedure TX.M(A: Cardinal; const C: TV2);
begin
  dep_00902420(A, C.X, C.Y);
end;
end.
