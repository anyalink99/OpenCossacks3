unit GB006F8BB8;
{$G+}
interface
uses GC006F8BB8;
type
TV006F8BB8 = class(TObject) function sub_006F8BB8: Byte; end;
var dep_008FA4F4: Byte;
implementation
function TV006F8BB8.sub_006F8BB8: Byte;
begin
  if dep_0090495C <> 0 then begin
Result := dep_008FA4F4;
Exit;
end;
  Result := 0;
end;
end.
