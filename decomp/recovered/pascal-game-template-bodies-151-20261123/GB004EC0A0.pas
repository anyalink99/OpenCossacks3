unit GB004EC0A0;
interface
type
TX = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F: Single;
  function sub_004EC0A0: Boolean;
end;
implementation
function TX.sub_004EC0A0: Boolean;
begin
  Result := F <> 1;
end;
end.
