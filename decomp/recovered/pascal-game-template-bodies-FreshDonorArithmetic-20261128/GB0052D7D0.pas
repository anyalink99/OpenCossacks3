unit GB0052D7D0;
interface
type TB3 = array[0..2] of Char;
function sub_0052D7D0(var C: TB3): Byte;
implementation
function sub_0052D7D0(var C: TB3): Byte;
begin
  Result := (Ord(C[0]) shl 6) or (Ord(C[1]) shl 3) or Ord(C[2]);
end;
end.
