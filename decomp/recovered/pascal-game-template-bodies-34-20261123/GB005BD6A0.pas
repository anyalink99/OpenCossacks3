unit GB005BD6A0;
{$G+}
interface
uses GC005BD6A0;
type
TV005BD6A0 = class(TObject) function sub_005BD6A0: Boolean; end;
implementation
function TV005BD6A0.sub_005BD6A0: Boolean;
begin
  if (dep_00901B49 = 0) or (dep_00901B27 = 0) or (dep_00901B6C = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
