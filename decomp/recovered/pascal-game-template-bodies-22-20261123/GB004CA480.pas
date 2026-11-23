unit GB004CA480;
interface
type
TV004CA480 = class;
TV004CA480 = class(TObject)
  function dep_004CA154: Integer;
  function sub_004CA480: Integer;
end;
implementation
function TV004CA480.dep_004CA154: Integer;
begin Result := 0; end;
function TV004CA480.sub_004CA480: Integer;
begin
  Result := (dep_004CA154 + 48);
end;
end.
