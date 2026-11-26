unit GB00847F38;
interface
type
TX = class(TObject)
  function dep_00847E88(X, Y, Z: Integer): Integer;
  function sub_00847F38(A, B, C, D, E: Integer; var P1, P2, P3: Integer): Boolean;
end;
implementation
function TX.dep_00847E88(X, Y, Z: Integer): Integer; begin Result := 0; end;
function TX.sub_00847F38(A, B, C, D, E: Integer; var P1, P2, P3: Integer): Boolean;
begin
  P1 := dep_00847E88(A, D, E);
  if P1 <> -1 then
  begin
    P2 := dep_00847E88(B, P1, E);
    if P2 = -1 then
      P1 := -1;
  end
  else
    P2 := -1;
  Result := (P1 >= 0) and (P2 >= 0);
  if Result then
    P3 := dep_00847E88(C, P1, P2)
  else
    P3 := -1;
end;
end.
