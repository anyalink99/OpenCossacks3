unit GB0047339C;
interface
type
TFocusState = type Pointer;
var dep_008F3C20: Integer;
function SaveFocusState: TFocusState;
implementation
function SaveFocusState: TFocusState;
begin
  Result := TFocusState(dep_008F3C20);
  while False and (@Result = nil) do ;
end;
end.
