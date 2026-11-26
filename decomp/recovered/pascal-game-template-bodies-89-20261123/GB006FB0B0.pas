//@sub_006FB0B0
unit GB006FB0B0;
interface
type
TB = class(TObject)
  function dep_0089316C: Integer;
end;
TA = class(TObject)
  Pad: array[0..$288-5] of Byte;
  F288: TB;
end;
function dep_00703BFC: TA;
function sub_006FB0B0: Integer;
implementation
function TB.dep_0089316C: Integer; begin Result := 0; end;
function dep_00703BFC: TA; begin Result := nil; end;
function sub_006FB0B0: Integer;
begin
  if (dep_00703BFC <> nil) and (dep_00703BFC.F288 <> nil) then
    Result := dep_00703BFC.F288.dep_0089316C
  else
    Result := -1;
end;
end.
