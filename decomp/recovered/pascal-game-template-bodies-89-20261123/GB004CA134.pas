unit GB004CA134;
interface
type
TM = array[0..15] of Single;
PM = ^TM;
TX = class(TObject)
  function dep_004CA154: PM;
  procedure sub_004CA134(var M: TM);
end;
implementation
function TX.dep_004CA154: PM; begin Result := nil; end;
procedure TX.sub_004CA134(var M: TM);
begin
  M := dep_004CA154^;
end;
end.
