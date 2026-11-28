unit GB005F9B88b;
interface
function M(A, B: Byte): Boolean;
implementation
function M(A, B: Byte): Boolean;
begin
  Result := ByteBool(A and B);
end;
end.
