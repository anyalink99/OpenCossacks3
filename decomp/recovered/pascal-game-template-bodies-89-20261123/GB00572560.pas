//@TS.sub_00572560
unit GB00572560;
interface
type
TF = procedure(H, P: Integer; V: PInteger); cdecl;
TS = class(TObject)
  function sub_00572560(H: Integer): Boolean;
end;
var dep_008FC848: ^Integer;
implementation
function TS.sub_00572560(H: Integer): Boolean;
var V: Integer;
begin
  if H <> 0 then TF(dep_008FC848^ + 0)(H, $1010, @V);
  if (V <> $1014) and (V <> $1011) then Result := False else Result := True;
end;
end.
