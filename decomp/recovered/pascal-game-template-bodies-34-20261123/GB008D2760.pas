unit GB008D2760;
{$G+}
interface
uses GC008D2760;
type
TV008D2760 = class(TObject) function sub_008D2760: Boolean; end;
implementation
function TV008D2760.sub_008D2760: Boolean;
begin
  if (dep_00901B49 = 0) or (dep_00901B27 = 0) or (dep_00901B6C = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
