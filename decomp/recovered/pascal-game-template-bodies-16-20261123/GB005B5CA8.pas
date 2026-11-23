unit GB005B5CA8;
interface
type
TV005B5CA8 = class;
TV005B5CA8 = class(TObject)
  procedure dep_005B58A4;
  function dep_005B72C0: Boolean;
  procedure dep_005B5E20;
  procedure sub_005B5CA8;
end;
implementation
procedure TV005B5CA8.dep_005B58A4;
begin end;
function TV005B5CA8.dep_005B72C0: Boolean;
begin Result := False; end;
procedure TV005B5CA8.dep_005B5E20;
begin end;
procedure TV005B5CA8.sub_005B5CA8;
begin
  dep_005B58A4;
  if not dep_005B72C0 then Exit;
  dep_005B5E20;
end;
end.
