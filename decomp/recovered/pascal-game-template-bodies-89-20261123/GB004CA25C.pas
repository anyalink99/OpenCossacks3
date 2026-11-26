unit GB004CA25C;
interface
type
TM = array[0..15] of Single;
PM = ^TM;
TX = class(TObject)
  function dep_004CA27C: PM;
  procedure sub_004CA25C(var M: TM);
end;
implementation
function TX.dep_004CA27C: PM; begin Result := nil; end;
procedure TX.sub_004CA25C(var M: TM);
begin
  M := dep_004CA27C^;
end;
end.
