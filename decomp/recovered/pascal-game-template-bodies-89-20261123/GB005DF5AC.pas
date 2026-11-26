unit GB005DF5AC;
interface
type
TD005DF344 = class(TObject)
  constructor dep_005DF344;
end;
TD005DF344C = class of TD005DF344;
TL = class(TObject)
  procedure dep_0089DD90(O: TObject);
end;
TX = class(TObject)
  F4: TL;
  function sub_005DF5AC: TD005DF344;
end;
var dep_005DF1F0: TD005DF344C;
implementation
constructor TD005DF344.dep_005DF344; begin end;
procedure TL.dep_0089DD90(O: TObject); begin end;
function TX.sub_005DF5AC: TD005DF344;
var R: TD005DF344;
begin
  Self := Self;
  R := dep_005DF1F0.dep_005DF344;
  F4.dep_0089DD90(R);
  Result := R;
end;
end.
