unit GB007CA6C4H_g3;
interface
type
  TS8 = set of 0..7;
  TS32 = set of 0..31;
  PS32 = ^TS32;
  TX = class(TObject)
    function M: Byte;
  end;
implementation
function TX.M: Byte;
var I: Integer;
begin
  I := PInteger(Integer(Self) + $C4)^; Result := I and $FF;
end;
end.
