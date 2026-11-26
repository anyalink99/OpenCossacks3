unit GB005FADE0;
interface
function sub_005FADE0(X, Y: Integer): Integer; stdcall;
function dep_00408EFC(A, B, C, D, E: Integer): Integer; stdcall;
implementation
function dep_00408EFC(A, B, C, D, E: Integer): Integer; stdcall; begin Result := 0; end;
function sub_005FADE0(X, Y: Integer): Integer; stdcall;
begin
  Result := dep_00408EFC($8001, X, Y, 0, 0);
end;
end.
