unit GB008802F8;
interface
type
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F: Single;
  function sub_008802F8: Boolean;
end;
implementation
function TX.sub_008802F8: Boolean;
begin
  Result := F <> 1;
end;
end.
