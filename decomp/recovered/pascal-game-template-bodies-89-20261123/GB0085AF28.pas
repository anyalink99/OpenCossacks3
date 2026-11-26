unit GB0085AF28;
//SYM TX.sub_0085AF28
interface
type
TX = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: Pointer;
  Pad1: array[0..$7C-$64-1] of Byte;
  F7C: Pointer;
  F80: Byte;
  function sub_0085AF28: Pointer;
end;
implementation
function TX.sub_0085AF28: Pointer;
begin
  if F80 = 1 then Result := F60
  else if F80 = 2 then Result := F7C
  else Result := nil;
end;
end.
