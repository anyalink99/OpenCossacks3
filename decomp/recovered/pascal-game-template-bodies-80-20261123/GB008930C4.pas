unit GB008930C4;
interface
type
TF = class(TObject)
  F4: Integer;
  F8: Int64;
  Pad0: array[0..$18-$10-1] of Byte;
  F18: AnsiString;
end;
TD00894334 = class(TF) constructor dep_00894334(const S: AnsiString; V: Int64); end;
TD00894334C = class of TD00894334;
TX = class(TObject)
  F4: Integer;
  F8: Int64;
  F10: TF;
  function sub_008930C4(S: AnsiString; V: Int64): TF;
end;
var
  dep_008923D4: TD00894334C;
implementation
constructor TD00894334.dep_00894334(const S: AnsiString; V: Int64); begin end;
function TX.sub_008930C4(S: AnsiString; V: Int64): TF;
begin
  if F10 = nil then
    F10 := dep_008923D4.dep_00894334(S, V)
  else begin
    F10.F8 := V;
    F10.F18 := S;
  end;
  F8 := V;
  Result := F10;
end;
end.
