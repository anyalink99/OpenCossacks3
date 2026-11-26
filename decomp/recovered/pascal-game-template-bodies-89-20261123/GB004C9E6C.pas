unit GB004C9E6C;
//SYM TX.sub_004C9E6C
interface
type
TD = class(TObject)
  constructor dep_0089DD0C;
end;
TDC = class of TD;
TX = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TD;
  function sub_004C9E6C: TD;
end;
var dep_0089D1DC: TDC;
implementation
constructor TD.dep_0089DD0C; begin end;
function TX.sub_004C9E6C: TD;
begin
  if F60 = nil then F60 := dep_0089D1DC.dep_0089DD0C;
  Result := F60;
end;
end.
