unit GB0050DBDC;
interface
procedure sub_0050DBDC(var A, B: Single);
implementation
procedure sub_0050DBDC(var A, B: Single);
var T: Single;
begin
  T := A;
  A := B;
  B := T;
end;
end.
