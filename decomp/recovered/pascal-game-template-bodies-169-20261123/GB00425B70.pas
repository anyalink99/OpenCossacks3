unit GB00425B70;
interface
type
  TX = class
  private
    F: Pointer;
  public
    function M: Pointer;
  end;
implementation
function TX.M: Pointer;
begin
  Result := F;
end;
end.
