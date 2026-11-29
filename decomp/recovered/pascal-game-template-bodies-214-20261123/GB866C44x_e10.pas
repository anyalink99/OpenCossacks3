unit GB866C44x_e10;
interface
type
TX = class(TObject)
  function dep_00866E34(A, B, C: Integer): Integer;
  procedure dep_00866BB4(R: Integer);
  procedure sub_00866C44(A, B, C: Integer);
end;
implementation
function TX.dep_00866E34(A, B, C: Integer): Integer; begin Result := 0; end;
procedure TX.dep_00866BB4(R: Integer); begin end;
procedure TX.sub_00866C44(A, B, C: Integer);
var R: Integer;
begin
  R := dep_00866E34(A, B, C);
  dep_00866BB4(R);
end;
end.
