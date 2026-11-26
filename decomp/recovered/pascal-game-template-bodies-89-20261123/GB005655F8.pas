unit GB005655F8;
interface
type
TD00561754 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  constructor dep_00561754(O: TObject);
end;
TD00561754C = class of TD00561754;
TL = class(TObject)
  function dep_0089DD90(P: TObject): Integer;
end;
TX = class(TObject)
  Pad0: array[0..$158-5] of Byte;
  F158: TL;
  function sub_005655F8: TD00561754;
end;
var dep_00560260: TD00561754C;
implementation
constructor TD00561754.dep_00561754(O: TObject); begin end;
function TL.dep_0089DD90(P: TObject): Integer; begin Result := 0; end;
function TX.sub_005655F8: TD00561754;
begin
  Result := dep_00560260.dep_00561754(Self);
  Result.F10 := F158.dep_0089DD90(Result);
end;
end.
