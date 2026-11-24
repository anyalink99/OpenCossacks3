unit GB00421BD0;
interface
function sub_00421BD0(A: Integer): Boolean;
implementation
function sub_00421BD0(A: Integer): Boolean;
begin
  Result := ((A and 2147483648) = 0);
end;
end.
