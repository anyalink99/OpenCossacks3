unit GB00891330;
//! F @F
interface
function F(C: Cardinal): Byte;
implementation
function F(C: Cardinal): Byte;
begin
  Result := (C shr 24) and $FF;
end;
end.
