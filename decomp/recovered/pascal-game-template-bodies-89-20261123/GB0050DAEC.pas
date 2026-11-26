unit GB0050DAEC;
interface
var dep_008F5D00: array[Byte, 0..1] of Byte;
function sub_0050DAEC(A, B: Byte): Byte;
implementation
function sub_0050DAEC(A, B: Byte): Byte;
begin
  Result := dep_008F5D00[A, B mod 2];
end;
end.
