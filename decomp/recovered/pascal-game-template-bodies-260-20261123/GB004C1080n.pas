unit GB004C1080n;
interface
uses GC004C1080n;
type
TX = class(TObject)
  procedure M(A: Cardinal; B: Single);
end;
implementation
procedure TX.M(A: Cardinal; B: Single);
begin
  dep_0090241C(A, B);
end;
end.
