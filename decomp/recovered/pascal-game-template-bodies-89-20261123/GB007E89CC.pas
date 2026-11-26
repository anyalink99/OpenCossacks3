unit GB007E89CC;
//SYM TX.sub_007E89CC
interface
type
TD = class(TObject)
  constructor dep_007E7948;
end;
TDC = class of TD;
TX = class(TObject)
  F4: Pointer;
  function sub_007E89CC: TD;
end;
var dep_007E62A0: TDC;
procedure dep_0089DD90(O: Pointer; P: Pointer);
implementation
constructor TD.dep_007E7948; begin end;
procedure dep_0089DD90(O: Pointer; P: Pointer); begin end;
function TX.sub_007E89CC: TD;
begin
  Result := dep_007E62A0.dep_007E7948;
  dep_0089DD90(F4, Result);
end;
end.
