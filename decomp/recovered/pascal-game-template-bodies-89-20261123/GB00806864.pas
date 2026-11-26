unit GB00806864;
interface
type
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  F20: Single;
  function sub_00806864(B: Boolean): Single;
end;
implementation
function TX.sub_00806864(B: Boolean): Single;
begin
  if not B then Result := F20 else Result := -F1C;
end;
end.
