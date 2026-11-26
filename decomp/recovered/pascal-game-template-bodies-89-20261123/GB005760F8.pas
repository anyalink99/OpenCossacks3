unit GB005760F8;
interface
type
TD00575CB8 = class(TObject)
  constructor dep_00575CB8;
end;
TD00575CB8C = class of TD00575CB8;
TL = class(TObject)
  procedure dep_0089DD90(O: TObject);
end;
TX = class(TObject)
  F4: TL;
  function sub_005760F8: TD00575CB8;
end;
var dep_005745D8: TD00575CB8C;
implementation
constructor TD00575CB8.dep_00575CB8; begin end;
procedure TL.dep_0089DD90(O: TObject); begin end;
function TX.sub_005760F8: TD00575CB8;
var R: TD00575CB8;
begin
  Self := Self;
  R := dep_005745D8.dep_00575CB8;
  F4.dep_0089DD90(R);
  Result := R;
end;
end.
