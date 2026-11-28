unit GB00475D00;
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
