unit GB008D2784;
{$G+}
interface
uses GC008D2784;
type
TV008D2784 = class(TObject) function sub_008D2784: Boolean; end;
implementation
function TV008D2784.sub_008D2784: Boolean;
begin
  if (dep_00901B1C = 0) or (dep_00901B47 = 0) or (dep_00901B35 = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
