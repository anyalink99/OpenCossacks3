unit GB007AA210;
interface
type
TV007AA210 = class;
TV007AA210 = class(TObject)
  function dep_007AA044: Integer;
  function dep_00424D50(P0: Integer): Integer;
  function dep_007AA23C(P0: Integer): Integer;
  function sub_007AA210: Integer;
end;
implementation
function TV007AA210.dep_007AA044: Integer;
begin Result := 0; end;
function TV007AA210.dep_00424D50(P0: Integer): Integer;
begin Result := 0; end;
function TV007AA210.dep_007AA23C(P0: Integer): Integer;
begin Result := 0; end;
function TV007AA210.sub_007AA210: Integer;
var L0: Integer;
begin
  L0 := dep_007AA044;
  if L0 > -1 then begin
Result := dep_007AA23C(dep_00424D50(L0));
Exit;
end;
  Result := 0;
end;
end.
