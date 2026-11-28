unit GB0089B514;
interface
function M: Boolean;
implementation
function M: Boolean;
begin
  Result := ParamCount > 0;
end;
end.
