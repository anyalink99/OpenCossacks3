unit GB0060F324;
interface
type P0060F324 = ^Pointer;
var dep_008FC200: P0060F324;
function sub_0060F324: Pointer;
implementation
function sub_0060F324: Pointer;
begin Result := dep_008FC200^; end;
end.
