unit GB00705C14;
interface
type
TD0043C67C = class(TObject)
  constructor dep_0043C67C;
end;
TD0043C67CC = class of TD0043C67C;
TX = class(TObject)
  Pad0: array[0..$FC-5] of Byte;
  FFC: TD0043C67C;
  function sub_00705C14: TD0043C67C;
end;
var dep_0043C4E4: TD0043C67CC;
implementation
constructor TD0043C67C.dep_0043C67C; begin end;
function TX.sub_00705C14: TD0043C67C;
begin
  if FFC = nil then FFC := dep_0043C4E4.dep_0043C67C;
  Result := FFC;
end;
end.
