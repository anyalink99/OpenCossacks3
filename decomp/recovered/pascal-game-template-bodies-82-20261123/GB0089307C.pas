unit GB0089307C;
interface
type
TT = class(TObject)
  F4: Integer;
  F8: Int64;
end;
TD00894334 = class(TT) constructor dep_00894334(A: Integer; V: Int64); end;
TD00894334C = class of TD00894334;
TX = class(TObject)
  F4: Integer;
  F8: Int64;
  F10: TT;
  function sub_0089307C(V: Int64): TT;
end;
var dep_008923D4: TD00894334C;
implementation
constructor TD00894334.dep_00894334(A: Integer; V: Int64); begin end;
function TX.sub_0089307C(V: Int64): TT;
begin
  if F10 = nil then
    F10 := dep_008923D4.dep_00894334(F4, V)
  else
    F10.F8 := V;
  F8 := V;
  Result := F10;
end;
end.
