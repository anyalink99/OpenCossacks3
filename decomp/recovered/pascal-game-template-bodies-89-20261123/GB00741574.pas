unit GB00741574;
interface
type
TS = set of 0..15;
TX = class(TObject)
  F4: Integer;
  F8: TS;
  Pad0: array[0..$4C-$A-1] of Byte;
  F4C: Boolean;
  Pad1: array[0..$90-$4D-1] of Byte;
  F90: Boolean;
  Pad2: array[0..$D4-$91-1] of Byte;
  FD4: Boolean;
  Pad3: array[0..$118-$D5-1] of Byte;
  F118: Boolean;
  procedure sub_00741574;
end;
implementation
procedure TX.sub_00741574;
begin
  F8 := [];
  F90 := False;
  FD4 := False;
  F4C := False;
  F118 := False;
end;
end.
