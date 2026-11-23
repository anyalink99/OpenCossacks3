unit GB00618024;
interface
type
TV00618024 = class;
TV00618024 = class(TObject)
  function dep_004CC5C8: Integer;
  function sub_00618024: Integer;
end;
var dep_007C3160: TClass;
function dep_0040470C(P0: Integer; P1: TClass): Boolean;
implementation
function TV00618024.dep_004CC5C8: Integer;
begin Result := 0; end;
function dep_0040470C(P0: Integer; P1: TClass): Boolean;
begin Result := False; end;
function TV00618024.sub_00618024: Integer;
begin
  if dep_0040470C(dep_004CC5C8, dep_007C3160) then begin
Result := dep_004CC5C8;
Exit;
end;
  Result := 0;
end;
end.
