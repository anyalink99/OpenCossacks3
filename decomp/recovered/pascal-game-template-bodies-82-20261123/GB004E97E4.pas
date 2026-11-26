unit GB004E97E4;
interface
type
TL = class(TObject)
  function dep_00424BA4(P: Pointer): Integer;
end;
TD00404544 = class(TL) constructor dep_00404544; end;
TD00404544C = class of TD00404544;
var dep_00422354: TD00404544C; dep_00902EC4: TL; dep_00902EC8: TL;
procedure sub_004E97E4(A: Pointer; B: Pointer);
implementation
function TL.dep_00424BA4(P: Pointer): Integer; begin Result := 0; end;
constructor TD00404544.dep_00404544; begin end;
procedure sub_004E97E4(A: Pointer; B: Pointer);
begin
  if dep_00902EC4 = nil then begin
    dep_00902EC4 := dep_00422354.dep_00404544;
    dep_00902EC8 := dep_00422354.dep_00404544;
  end;
  dep_00902EC4.dep_00424BA4(A);
  dep_00902EC8.dep_00424BA4(B);
end;
end.
