unit GB0051F668;
interface
var dep_00902FA0, dep_00902FA4, dep_00902FA8, dep_00902FAC, dep_00902FB0, dep_00902FB4,
  dep_00902FB8, dep_00902FBC, dep_00902FC0, dep_00902FC4: Pointer;
function sub_0051F668(A: Byte; B: Boolean; C: Byte): Pointer;
implementation
function sub_0051F668(A: Byte; B: Boolean; C: Byte): Pointer;
begin
  if C = 4 then begin Result := dep_00902FC0; Exit; end;
  if C = 1 then begin Result := dep_00902FA0; Exit; end;
  if C = 5 then begin Result := dep_00902FA4; Exit; end;
  if C = 3 then begin Result := dep_00902FC4; Exit; end;
  if C <> 2 then begin Result := nil; Exit; end;
  if A <= 1 then
  begin
    if B then Result := dep_00902FAC else begin Result := dep_00902FA8; Exit; end;
  end
  else if A <= 2 then
  begin
    if B then Result := dep_00902FB0 else begin Result := dep_00902FB4; Exit; end;
  end
  else if B then Result := dep_00902FB8 else begin Result := dep_00902FBC; Exit; end;
end;
end.

