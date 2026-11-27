unit GB004EC0DC;
interface
type
TX = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Single;
  function sub_004EC0DC: Boolean;
end;
implementation
function TX.sub_004EC0DC: Boolean;
begin
  Result := F30 <> 1;
end;
end.
