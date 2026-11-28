unit GB00425DAC;
interface
type
  TX = class
  public
    function M: Boolean;
  end;
implementation
function TX.M: Boolean;
begin
  Result := False;
end;
end.
