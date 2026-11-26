unit GB004EC360;
{$G+}
interface
uses GC004EC360;
type
TD00890888 = class(TObject)
  constructor dep_00890888(AOwner: TObject; const R: TRec; N: Integer);
end;
TD00890888C = class of TD00890888;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TD00890888;
  function GetMappingQCoordinates: TD00890888;
end;
var dep_00890404: TD00890888C;
implementation
constructor TD00890888.dep_00890888(AOwner: TObject; const R: TRec; N: Integer); begin end;
function TX.GetMappingQCoordinates: TD00890888;
begin
  if F44 = nil then F44 := dep_00890404.dep_00890888(Self, dep_008F4AD4, 1);
  Result := F44;
end;
end.
