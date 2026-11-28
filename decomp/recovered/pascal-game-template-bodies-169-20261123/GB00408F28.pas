unit GB00408F28;
interface
function HiByte(W: Word): Byte;
implementation
function HiByte(W: Word): Byte;
begin
  Result := W shr 8;
end;
end.
