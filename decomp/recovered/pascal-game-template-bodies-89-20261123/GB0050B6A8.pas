unit GB0050B6A8;
interface
type
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: Double;
  Pad1: array[0..$50-$40-1] of Byte;
  F50: Double;
  F58: Double;
  function dep_0050B644: Double;
  function sub_0050B6A8: Double;
end;
implementation
function TX.dep_0050B644: Double; begin Result := 0; end;
function TX.sub_0050B6A8: Double;
begin
  Result := (dep_0050B644 - F58) * F38;
  F50 := Result;
end;
end.
