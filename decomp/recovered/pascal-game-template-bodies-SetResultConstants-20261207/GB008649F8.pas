unit GB008649F8;
interface
type
TS = set of 0..31;
TX = class(TObject)
  function dep_00864A80: Boolean;
  function dep_00864A3C: Boolean;
  function sub_008649F8: TS;
end;
implementation
function TX.dep_00864A80: Boolean; begin Result := False; end;
function TX.dep_00864A3C: Boolean; begin Result := False; end;
function TX.sub_008649F8: TS;
begin
  if dep_00864A80 then Result := [6] else Result := [7];
  if dep_00864A3C then Result := Result + [16];
end;
end.
