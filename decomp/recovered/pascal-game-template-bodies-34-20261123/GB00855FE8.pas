unit GB00855FE8;
{$G+}
interface
uses GC00855FE8;
type
TV00855FE8 = class(TObject) function sub_00855FE8: Boolean; end;
implementation
function TV00855FE8.sub_00855FE8: Boolean;
begin
  if (dep_00901B49 = 0) or (dep_00901B27 = 0) or (dep_00901B6C = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
