unit GB00703BE8;
{$G+}
interface
uses GC00703BE8;
type
TV00703BE8 = class(TObject) function sub_00703BE8: Byte; end;
var dep_008FA4F4: Byte;
implementation
function TV00703BE8.sub_00703BE8: Byte;
begin
  if dep_0090495C <> 0 then begin
Result := dep_008FA4F4;
Exit;
end;
  Result := 0;
end;
end.
