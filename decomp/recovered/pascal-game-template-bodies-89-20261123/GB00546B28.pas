unit GB00546B28;
//SYM TX.sub_00546B28
interface
type
TD = class(TObject)
  constructor dep_005465E0;
end;
TDC = class of TD;
TX = class(TObject)
  F4: Pointer;
  function sub_00546B28: TD;
end;
var dep_00546368: TDC;
procedure dep_0089DD90(O: Pointer; P: Pointer);
implementation
constructor TD.dep_005465E0; begin end;
procedure dep_0089DD90(O: Pointer; P: Pointer); begin end;
function TX.sub_00546B28: TD;
begin
  Result := dep_00546368.dep_005465E0;
  dep_0089DD90(F4, Result);
end;
end.
