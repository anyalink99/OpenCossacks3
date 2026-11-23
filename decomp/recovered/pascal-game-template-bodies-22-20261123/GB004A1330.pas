unit GB004A1330;
interface
type
TW004A1330_0 = class;
TV004A1330 = class;
TW004A1330_0 = class(TObject)
  function dep_00406B7C: Integer;
end;
TV004A1330 = class(TObject)
  F4: TW004A1330_0;
  function sub_004A1330: Integer;
end;
implementation
function TW004A1330_0.dep_00406B7C: Integer;
begin Result := 0; end;
function TV004A1330.sub_004A1330: Integer;
begin
  Result := (F4.dep_00406B7C + 1);
end;
end.
