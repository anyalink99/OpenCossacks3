unit GB005DE994;
interface
type
TW005DE994_0 = class;
TV005DE994 = class;
TW005DE994_0 = class(TObject)
  function dep_00406B7C: Integer;
end;
TV005DE994 = class(TObject)
  F4: TW005DE994_0;
  function sub_005DE994: Integer;
end;
implementation
function TW005DE994_0.dep_00406B7C: Integer;
begin Result := 0; end;
function TV005DE994.sub_005DE994: Integer;
begin
  Result := (F4.dep_00406B7C + 1);
end;
end.
