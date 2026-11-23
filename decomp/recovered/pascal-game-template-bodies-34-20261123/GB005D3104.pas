unit GB005D3104;
{$G+}
interface
uses GC005D3104;
type
TV005D3104 = class;
TV005D3104 = class(TObject)
  function dep_005D30B8: Boolean;
  function sub_005D3104: Boolean;
end;
implementation
function TV005D3104.dep_005D30B8: Boolean;
begin Result := False; end;
function TV005D3104.sub_005D3104: Boolean;
begin
  if (not dep_005D30B8) or (dep_00901B1D = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
