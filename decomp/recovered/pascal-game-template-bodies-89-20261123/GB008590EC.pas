unit GB008590EC;
//SYM TX.sub_008590EC
interface
type
TD = class(TObject)
  constructor dep_00858AF0;
end;
TDC = class of TD;
TX = class(TObject)
  F4: Pointer;
  function sub_008590EC: TD;
end;
var dep_00857CA0: TDC;
procedure dep_0089DD90(O: Pointer; P: Pointer);
implementation
constructor TD.dep_00858AF0; begin end;
procedure dep_0089DD90(O: Pointer; P: Pointer); begin end;
function TX.sub_008590EC: TD;
begin
  Result := dep_00857CA0.dep_00858AF0;
  dep_0089DD90(F4, Result);
end;
end.
