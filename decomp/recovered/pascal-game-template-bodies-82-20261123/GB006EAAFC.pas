unit GB006EAAFC;
interface
type
PAnsiString = ^AnsiString;
TOb = class(TObject)
  procedure dep_00896BAC(V: Integer; X: Integer; var S: AnsiString);
end;
TM = class(TObject)
  function dep_0070643C(O: TOb): Pointer;
end;
function dep_00705944: TM;
procedure sub_006EAAFC(V: Integer; O: TOb; var S: AnsiString); pascal;
var dep_008FC930: PAnsiString;
implementation
procedure TOb.dep_00896BAC(V: Integer; X: Integer; var S: AnsiString); begin end;
function TM.dep_0070643C(O: TOb): Pointer; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
procedure sub_006EAAFC(V: Integer; O: TOb; var S: AnsiString); pascal;
begin
  if dep_00705944.dep_0070643C(O) <> nil then
    O.dep_00896BAC(V, 0, S)
  else
    S := dep_008FC930^;
end;
end.
