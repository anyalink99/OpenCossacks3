unit GB00720010d;
interface
type
PIA = ^TIA;
TIA = array[0..0] of Integer;
PAA = ^TAA;
TAA = array[0..0] of PIA;
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Integer;
  F24: Integer;
  Pad1: array[0..$7C-$28-1] of Byte;
  F7C: array of array of Integer;
  Pad2: array[0..$98-$80-1] of Byte;
  F98: array of array of Integer;
  procedure sub_00720010;
end;
implementation
procedure TX.sub_00720010;
var I, J, V: Integer;
begin
  for I := 0 to F20 - 1 do
    for J := 0 to F24 - 1 do
      begin V := F7C[I][J]; F98[I][J] := V; end;
end;
end.
