unit GB006D6030;
interface
type
  TX = class(TObject)
    FPad: array[0..16] of Byte;
    FFlag: Boolean;
    function M: Boolean;
  end;
implementation
function TX.M: Boolean;
begin
  Result := not FFlag;
end;
end.