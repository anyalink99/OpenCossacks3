unit GB0060E23C;
interface
function sub_0060E23C(A, B: Integer): Integer; stdcall;
implementation
function sub_0060E23C(A, B: Integer): Integer; stdcall;
begin
  if A > B then Result := A else Result := B;
end;
end.
