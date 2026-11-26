unit GB0057622C;
interface
type
TD0057607C = class(TObject)
  constructor dep_0057607C;
end;
TD0057607CC = class of TD0057607C;
TL = class(TObject)
  procedure dep_0089DD90(O: TObject);
end;
TX = class(TObject)
  F4: TL;
  function sub_0057622C: TD0057607C;
end;
var dep_00574630: TD0057607CC;
implementation
constructor TD0057607C.dep_0057607C; begin end;
procedure TL.dep_0089DD90(O: TObject); begin end;
function TX.sub_0057622C: TD0057607C;
var R: TD0057607C;
begin
  Self := Self;
  R := dep_00574630.dep_0057607C;
  F4.dep_0089DD90(R);
  Result := R;
end;
end.
