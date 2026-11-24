unit GB005A2564;
interface
type
TV005A2564 = class(TObject) function sub_005A2564: Boolean; end;
var dep_009038E0: Byte;
implementation
function TV005A2564.sub_005A2564: Boolean;
begin
  Result := ((dep_009038E0 and 1) = 1);
end;
end.
