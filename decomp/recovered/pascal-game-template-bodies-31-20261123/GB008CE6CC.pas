unit GB008CE6CC;
interface
var dep_00905C2C: Integer;
function dep_008CEBEC(const P0: AnsiString): AnsiString;
procedure sub_008CE6CC;
implementation
function dep_008CEBEC(const P0: AnsiString): AnsiString;
begin Result := ''; end;
procedure sub_008CE6CC;
var L4: AnsiString;
begin
  dep_00905C2C := (dep_00905C2C - 1);
  if dep_00905C2C < 0 then begin
dep_00905C2C := 0;
end;
  L4 := dep_008CEBEC('}');
end;
end.
