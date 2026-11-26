unit GB005D6020;
//SYM TX.sub_005D6020
interface
type
TD = class(TObject)
  constructor dep_005D3DC8;
end;
TDC = class of TD;
TX = class(TObject)
  F4: Pointer;
  function sub_005D6020: TD;
end;
var dep_005D1688: TDC;
procedure dep_0089DD90(O: Pointer; P: Pointer);
implementation
constructor TD.dep_005D3DC8; begin end;
procedure dep_0089DD90(O: Pointer; P: Pointer); begin end;
function TX.sub_005D6020: TD;
begin
  Result := dep_005D1688.dep_005D3DC8;
  dep_0089DD90(F4, Result);
end;
end.
