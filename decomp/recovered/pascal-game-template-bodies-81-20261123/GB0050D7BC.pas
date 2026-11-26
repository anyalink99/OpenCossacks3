unit GB0050D7BC;
interface
type
TX = class(TObject)
  function dep_0050D854(A, B: Integer; P1, P2, P3, P4: Word; var R: Double): Boolean;
  function dep_0050D8F4(A, B: Integer; P1, P2, P3, P4: Word; X, Y: Integer): Boolean;
  function sub_0050D7BC(A, B: Integer; P1, P2, P3, P4: Word): Double;
end;
implementation
function TX.dep_0050D854(A, B: Integer; P1, P2, P3, P4: Word; var R: Double): Boolean; begin Result := False; end;
function TX.dep_0050D8F4(A, B: Integer; P1, P2, P3, P4: Word; X, Y: Integer): Boolean; begin Result := False; end;
function TX.sub_0050D7BC(A, B: Integer; P1, P2, P3, P4: Word): Double;
begin
  if not dep_0050D854(A, B, P1, P2, P3, P4, Result) then
    dep_0050D8F4(A, B, P1, P2, P3, P4, 0, 0);
end;
end.
