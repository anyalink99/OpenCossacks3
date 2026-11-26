unit GB004A64F4;
//SYM sub_004A64F4
interface
function sub_004A64F4(X: Extended): Extended;
implementation
function sub_004A64F4(X: Extended): Extended;
begin
  Result := X * (180 / Pi);
end;
end.
