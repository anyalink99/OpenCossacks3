unit GB0089DDBCj;
interface
type
TArr = array[0..0] of Pointer;
TX = class(TObject)
  F4: Integer;
  F8: ^TArr;
  FC: Integer;
  F10: Integer;
  procedure dep_0089E0C8(N: Integer);
  procedure sub_0089DDBC(A: Integer);
end;
implementation
procedure TX.dep_0089E0C8(N: Integer); begin end;
procedure TX.sub_0089DDBC(A: Integer);
var N, NC: Integer;
begin
  repeat
  N := A;
  NC := N * 1 + FC;
  if NC > F10 then dep_0089E0C8(NC);
  FillChar(F8^[FC], N * 4, 0);
  Inc(FC, N);
  A := A;
  A := A;
  until True;
end;
end.
