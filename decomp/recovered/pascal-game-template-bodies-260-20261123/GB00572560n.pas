//@TS.sub_00572560
unit GB00572560n;
interface
uses GC00572560n;
type
TS = class(TObject)
  function sub_00572560(H: Integer): Boolean;
end;
implementation
function TS.sub_00572560(H: Integer): Boolean;
var V: Integer;
begin
  if H <> 0 then dep_009034F8(H, $1010, @V);
  if (V <> $1014) and (V <> $1011) then Result := False else Result := True;
end;
end.
