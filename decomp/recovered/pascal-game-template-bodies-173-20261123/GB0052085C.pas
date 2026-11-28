unit GB0052085C;
interface
function F(P: Pointer): Integer;
implementation
function F(P: Pointer): Integer;
begin
  Result := PInteger(Integer(P) + $28)^;
end;
end.