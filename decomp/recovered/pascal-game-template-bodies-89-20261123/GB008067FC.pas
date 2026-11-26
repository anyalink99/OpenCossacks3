unit GB008067FC;
interface
type
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Single;
  F10: Single;
  function sub_008067FC(B: Boolean): Single;
end;
implementation
function TX.sub_008067FC(B: Boolean): Single;
begin
  if not B then Result := F10 else Result := -FC;
end;
end.
