unit GB00770690;
interface
type
TX = class(TObject)
  Pad0: array[0..$28C-5] of Byte;
  F28C: Integer;
  Pad1: array[0..$298-$290-1] of Byte;
  F298: Integer;
  Pad2: array[0..$2A0-$29C-1] of Byte;
  F2A0: Integer;
  F2A4: Integer;
  procedure sub_00770690(V: Integer);
end;
implementation
procedure TX.sub_00770690(V: Integer);
begin
  if V = F2A0 then Inc(F2A4)
  else F2A4 := 0;
  F2A0 := V;
  F298 := F28C;
end;
end.
