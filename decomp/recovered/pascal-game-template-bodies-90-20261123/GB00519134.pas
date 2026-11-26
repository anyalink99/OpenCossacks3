unit GB00519134;
interface
type
TY = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Byte;
end;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TY;
  procedure dep_00517C98;
  function M(P: Byte): Boolean;
end;
implementation
procedure TX.dep_00517C98; begin end;
function TX.M(P: Byte): Boolean;
begin
  Result := F1C.F20 = P;
  if Result then dep_00517C98;
end;
end.
