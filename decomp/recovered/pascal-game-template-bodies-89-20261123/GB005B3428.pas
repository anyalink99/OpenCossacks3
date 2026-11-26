unit GB005B3428;
//SYM TX.sub_005B3428
interface
type
TD = class(TObject)
  constructor dep_005B36BC;
end;
TDC = class of TD;
TX = class(TObject)
  F4: Pointer;
  function sub_005B3428: TD;
end;
var dep_005B3274: TDC;
procedure dep_0089DD90(O: Pointer; P: Pointer);
implementation
constructor TD.dep_005B36BC; begin end;
procedure dep_0089DD90(O: Pointer; P: Pointer); begin end;
function TX.sub_005B3428: TD;
begin
  Result := dep_005B3274.dep_005B36BC;
  dep_0089DD90(F4, Result);
end;
end.
