unit GB0075D0E4;
interface
type
TX = class;
TD00754CB0 = class(TObject)
  F4: TX;
  constructor dep_00754CB0;
end;
TD00754CB0C = class of TD00754CB0;
TL = class(TObject)
  procedure dep_0089DD90(O: TObject);
end;
TX = class(TObject)
  F4: TL;
  function sub_0075D0E4: TD00754CB0;
end;
var dep_007544F8: TD00754CB0C;
implementation
constructor TD00754CB0.dep_00754CB0; begin end;
procedure TL.dep_0089DD90(O: TObject); begin end;
function TX.sub_0075D0E4: TD00754CB0;
var R: TD00754CB0;
begin
  Self := Self;
  R := dep_007544F8.dep_00754CB0;
  F4.dep_0089DD90(R);
  R.F4 := Self;
  Result := R;
end;
end.
