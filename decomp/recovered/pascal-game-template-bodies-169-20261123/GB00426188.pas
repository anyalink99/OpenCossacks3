unit GB00426188;
interface
type
  TX = class
  private
    G: array[0..4] of Integer;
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
