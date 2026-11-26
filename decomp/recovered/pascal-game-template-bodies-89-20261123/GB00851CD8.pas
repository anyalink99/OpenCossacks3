unit GB00851CD8;
interface
type
TC = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Single;
  F14: Single;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TC;
  function sub_00851CD8: Single;
end;
implementation
function TX.sub_00851CD8: Single;
begin
  if FC <> nil then Result := (FC.F10 - FC.F14) * 0.5
  else Result := 1;
end;
end.
