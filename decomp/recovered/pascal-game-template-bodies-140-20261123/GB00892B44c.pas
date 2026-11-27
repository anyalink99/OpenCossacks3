unit GB00892B44c;
interface
type
TX = class(TObject)
  function dep_00892AB4(A: Integer): Integer;
  procedure dep_00892B70(R, B: Integer; C: Byte);
  procedure sub_00892B44(A, B: Integer; C: Byte);
end;
implementation
function TX.dep_00892AB4(A: Integer): Integer; begin Result := 0; end;
procedure TX.dep_00892B70(R, B: Integer; C: Byte); begin end;
procedure TX.sub_00892B44(A, B: Integer; C: Byte);
begin
  dep_00892B70(dep_00892AB4(A), B, C);
end;
end.
