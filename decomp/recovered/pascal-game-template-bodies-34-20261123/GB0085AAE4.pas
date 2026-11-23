unit GB0085AAE4;
{$G+}
interface
uses GC0085AAE4;
type
TV0085AAE4 = class(TObject) function sub_0085AAE4: Boolean; end;
implementation
function TV0085AAE4.sub_0085AAE4: Boolean;
begin
  if (dep_00901B49 = 0) or (dep_00901B27 = 0) or (dep_00901B6C = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
