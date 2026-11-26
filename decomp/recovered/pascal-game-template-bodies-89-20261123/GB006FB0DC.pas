unit GB006FB0DC;
interface
type
TC = class(TObject)
  function dep_0089316C: Integer;
end;
TG = class(TObject)
  Pad0: array[0..$28C-5] of Byte;
  F28C: TC;
end;
function dep_00703BFC: TG;
function sub_006FB0DC: Integer;
implementation
function TC.dep_0089316C: Integer; begin Result := 0; end;
function dep_00703BFC: TG; begin Result := nil; end;
function sub_006FB0DC: Integer;
begin
  if (dep_00703BFC <> nil) and (dep_00703BFC.F28C <> nil) then
    Result := dep_00703BFC.F28C.dep_0089316C
  else Result := -1;
end;
end.
