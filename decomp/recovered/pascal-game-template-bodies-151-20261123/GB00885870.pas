unit GB00885870;
interface
type
TX = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: Single;
  function sub_00885870: Boolean;
end;
implementation
function TX.sub_00885870: Boolean;
begin
  Result := F4C <> 1;
end;
end.
