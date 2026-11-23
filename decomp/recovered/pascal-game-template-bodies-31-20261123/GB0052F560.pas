unit GB0052F560;
interface
type
TV0052F560 = class;
TV0052F560 = class(TObject)
  function dep_0052F550: Integer;
  function sub_0052F560: Integer;
end;
var dep_0051CAB0: TClass;
function dep_0040470C(P0: Integer; P1: TClass): Boolean;
implementation
function TV0052F560.dep_0052F550: Integer;
begin Result := 0; end;
function dep_0040470C(P0: Integer; P1: TClass): Boolean;
begin Result := False; end;
function TV0052F560.sub_0052F560: Integer;
begin
  if dep_0040470C(dep_0052F550, dep_0051CAB0) then begin
Result := dep_0052F550;
Exit;
end;
  Result := 0;
end;
end.
