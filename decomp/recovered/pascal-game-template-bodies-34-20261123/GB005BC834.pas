unit GB005BC834;
{$G+}
interface
uses GC005BC834;
type
TV005BC834 = class(TObject) function sub_005BC834: Boolean; end;
implementation
function TV005BC834.sub_005BC834: Boolean;
begin
  if (dep_00901B49 = 0) or (dep_00901B27 = 0) or (dep_00901B6C = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
