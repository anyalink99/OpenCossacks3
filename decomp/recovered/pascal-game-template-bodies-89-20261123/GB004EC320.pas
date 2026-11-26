unit GB004EC320;
{$G+}
interface
uses GC004EC320;
type
TD00890888 = class(TObject)
  constructor dep_00890888(O: TObject; const V: TVec4; N: Integer);
end;
TD00890888C = class of TD00890888;
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: TD00890888;
  function sub_004EC320: TD00890888;
end;
var dep_00890404: TD00890888C;
implementation
constructor TD00890888.dep_00890888(O: TObject; const V: TVec4; N: Integer); begin end;
function TX.sub_004EC320: TD00890888;
begin
  if F40 = nil then F40 := dep_00890404.dep_00890888(Self, dep_008F4AC4, 1);
  Result := F40;
end;
end.
