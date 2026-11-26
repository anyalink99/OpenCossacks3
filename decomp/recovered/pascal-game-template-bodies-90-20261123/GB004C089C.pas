unit GB004C089C;
interface
type
TP = procedure(N: Integer; var R: Integer); stdcall;
var dep_008FBED8: ^Integer;
function sub_004C089C: Integer;
implementation
function sub_004C089C: Integer;
var R: Integer;
begin
  TP(dep_008FBED8^ + 0)(1, R);
  Result := R;
end;
end.
