unit GB00880328;
interface
type
TX = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Single;
  function sub_00880328: Boolean;
end;
implementation
function TX.sub_00880328: Boolean;
begin
  Result := F28 <> 1;
end;
end.
