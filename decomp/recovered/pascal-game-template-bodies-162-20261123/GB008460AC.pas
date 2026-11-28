unit GB008460AC;
interface
type
TXProperties = class(TObject)
  F4: TXProperties;
  Pad0: array[0..87] of Byte;
  F60: Pointer;
  function GetStateMachineLibrary: Pointer;
end;
implementation
function TXProperties.GetStateMachineLibrary: Pointer;
begin
  if F4 = nil then
    Result := F60
  else
    Result := F4.F60;
end;
end.
