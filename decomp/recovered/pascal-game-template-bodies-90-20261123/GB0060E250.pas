unit GB0060E250;
interface
function sub_0060E250(A, B: Integer): Integer; stdcall;
implementation
function sub_0060E250(A, B: Integer): Integer; stdcall;
begin
  if A < B then Result := A else Result := B;
end;
end.
