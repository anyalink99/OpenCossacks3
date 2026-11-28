unit GB0042E7E8;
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
