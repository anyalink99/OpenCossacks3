unit GB0055CBBC;
interface
type
TR = record A: array[0..3] of Single; end;
TX = class(TObject)
  procedure dep_0055CBD0(const R: TR; B: Single);
  procedure M(A, B: Single);
end;
var dep_008F62E8: TR;
implementation
procedure TX.dep_0055CBD0(const R: TR; B: Single); begin end;
procedure TX.M(A, B: Single);
begin
  dep_0055CBD0(dep_008F62E8, B);
end;
end.
