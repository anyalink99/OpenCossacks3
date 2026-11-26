unit GB004C1470;
interface
type
TP = procedure(N: Integer; var R: Integer); stdcall;
var dep_008FC6F0: ^Integer;
function sub_004C1470: Integer;
implementation
function sub_004C1470: Integer;
var R: Integer;
begin
  TP(dep_008FC6F0^ + 0)(1, R);
  Result := R;
end;
end.
