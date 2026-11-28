unit GB00593E4C;
interface
var dep_008F709C: array[0..255] of Byte;
function M(B: Byte): Integer;
implementation
function M(B: Byte): Integer;
begin
  Result := dep_008F709C[B];
end;
end.
