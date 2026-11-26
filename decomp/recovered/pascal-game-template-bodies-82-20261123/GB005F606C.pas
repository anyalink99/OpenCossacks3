unit GB005F606C;
interface
type
TR16 = record A, B, C, D: Integer; end;
TD00404544 = class(TObject)
  F4: TR16;
  F14: Integer;
  F18: Boolean;
  constructor dep_00404544;
end;
TD00404544C = class of TD00404544;
TL = class(TObject)
  procedure dep_0089E558(O: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$2B0-5] of Byte;
  F2B0: TL;
  function sub_005F606C(const R: TR16; I: Integer; B: Boolean): TD00404544;
end;
var
  dep_005F43FC: TD00404544C;
implementation
constructor TD00404544.dep_00404544; begin end;
procedure TL.dep_0089E558(O: TObject); begin end;
function TX.sub_005F606C(const R: TR16; I: Integer; B: Boolean): TD00404544;
begin
  Result := dep_005F43FC.dep_00404544;
  Result.F4 := R;
  Result.F14 := I;
  Result.F18 := B;
  F2B0.dep_0089E558(Result);
end;
end.
