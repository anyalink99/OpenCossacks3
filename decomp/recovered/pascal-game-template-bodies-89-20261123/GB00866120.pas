unit GB00866120;
interface
type
TD008958C4 = class(TObject)
  constructor dep_008958C4(P: Pointer);
end;
TD008958C4C = class of TD008958C4;
TX = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TD008958C4;
  function sub_00866120: TD008958C4;
end;
var dep_00894DBC: TD008958C4C;
implementation
constructor TD008958C4.dep_008958C4(P: Pointer); begin end;
function TX.sub_00866120: TD008958C4;
begin
  if F8 = nil then F8 := dep_00894DBC.dep_008958C4(nil);
  Result := F8;
end;
end.
