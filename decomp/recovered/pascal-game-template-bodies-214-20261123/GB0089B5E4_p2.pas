unit GB0089B5E4_p2;
//! F @F
interface
function F(A, B: Integer): string;
implementation
function F(A, B: Integer): string;
begin
  Result := ParamStr(A + B);
end;
end.
