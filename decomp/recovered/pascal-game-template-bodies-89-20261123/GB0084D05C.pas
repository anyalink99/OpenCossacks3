unit GB0084D05C;
interface
type
TR12 = record X, Y, Z: Single; end;
TX = class(TObject)
  procedure dep_0084C63C(A, B, X, Y: Integer; var R1, R2: TR12);
  procedure sub_0084D05C(A, B, X: Integer);
end;
implementation
procedure TX.dep_0084C63C(A, B, X, Y: Integer; var R1, R2: TR12); begin end;
procedure TX.sub_0084D05C(A, B, X: Integer);
var R1, R2: TR12;
begin
  dep_0084C63C(A, B, X, 0, R1, R2);
end;
end.
