unit GB005D3094;
{$G+}
interface
uses GC005D3094;
type
TV005D3094 = class(TObject) function sub_005D3094: Boolean; end;
implementation
function TV005D3094.sub_005D3094: Boolean;
begin
  if (dep_00901B8D = 0) or (dep_00901B8C = 0) or (dep_00901B8B = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
