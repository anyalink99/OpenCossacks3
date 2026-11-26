unit GB008534A0;
interface
type
TD00852C7C = class(TObject)
  constructor dep_00852C7C;
end;
TD00852C7CC = class of TD00852C7C;
TL = class(TObject)
  procedure dep_0089DD90(O: TObject);
end;
TX = class(TObject)
  F4: TL;
  function sub_008534A0: TD00852C7C;
end;
var dep_00851A78: TD00852C7CC;
implementation
constructor TD00852C7C.dep_00852C7C; begin end;
procedure TL.dep_0089DD90(O: TObject); begin end;
function TX.sub_008534A0: TD00852C7C;
var R: TD00852C7C;
begin
  Self := Self;
  R := dep_00851A78.dep_00852C7C;
  F4.dep_0089DD90(R);
  Result := R;
end;
end.
