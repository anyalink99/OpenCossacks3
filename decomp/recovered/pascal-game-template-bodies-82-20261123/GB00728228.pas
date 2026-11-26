unit GB00728228;
interface
type
TX = class(TObject)
  function dep_00728200(N: Integer): Integer;
  function sub_00728228(A: Single): Single;
end;
function dep_004A6A5C(V: Single): Integer;
implementation
function TX.dep_00728200(N: Integer): Integer; begin Result := 0; end;
function dep_004A6A5C(V: Single): Integer; begin Result := 0; end;
function TX.sub_00728228(A: Single): Single;
begin
  Result := dep_00728200(dep_004A6A5C(2000 * A)) / 1000 - A;
end;
end.
