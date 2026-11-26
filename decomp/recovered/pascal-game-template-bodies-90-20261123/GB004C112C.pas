unit GB004C112C;
interface
type
TP = procedure(N: Integer; var R: Integer); stdcall;
var dep_008FC8DC: ^Integer;
function sub_004C112C: Integer;
implementation
function sub_004C112C: Integer;
var R: Integer;
begin
  TP(dep_008FC8DC^ + 0)(1, R);
  Result := R;
end;
end.
