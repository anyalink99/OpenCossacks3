unit GB00521388;
interface
type TB3 = array[0..2] of Char;
function sub_00521388(var C: TB3): Byte;
implementation
function sub_00521388(var C: TB3): Byte;
begin
  Result := (Ord(C[0]) shl 6) or (Ord(C[1]) shl 3) or Ord(C[2]);
end;
end.
