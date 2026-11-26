unit GB0050DBB8;
interface
function sub_0050DBB8(A, B: Integer): Integer;
implementation
function sub_0050DBB8(A, B: Integer): Integer;
begin
  if Abs(A) < Abs(B) then Result := A else Result := B;
end;
end.
