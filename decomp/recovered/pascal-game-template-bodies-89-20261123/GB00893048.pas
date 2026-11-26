//@TS.sub_00893048
unit GB00893048;
interface
type
TD00894334 = class(TObject)
  constructor dep_00894334(A, B, C: Integer);
end;
TD00894334C = class of TD00894334;
TS = class(TObject)
  F4: Integer;
  F8: Int64;
  F10: TD00894334;
  function sub_00893048: TD00894334;
end;
var dep_008923D4: TD00894334C;
implementation
constructor TD00894334.dep_00894334(A, B, C: Integer); begin end;
function TS.sub_00893048: TD00894334;
begin
  if F10 = nil then begin
    F8 := 0;
    F10 := dep_008923D4.dep_00894334(F4, 0, 0);
  end;
  Result := F10;
end;
end.
