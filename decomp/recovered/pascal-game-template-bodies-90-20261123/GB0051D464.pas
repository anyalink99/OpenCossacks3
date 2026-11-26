unit GB0051D464;
interface
type
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: procedure;
  procedure M;
end;
implementation
procedure TX.M;
var L: procedure; LA: Pointer absolute L;
begin
  L := F14;
  if Assigned(L) then L;
end;
end.
