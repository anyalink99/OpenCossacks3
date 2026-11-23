unit GB005D0610;
{$G+}
interface
uses GC005D0610;
type
TV005D0610 = class(TObject) function sub_005D0610: Boolean; end;
implementation
function TV005D0610.sub_005D0610: Boolean;
begin
  if (dep_00901B49 = 0) or (dep_00901B27 = 0) or (dep_00901B6C = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
