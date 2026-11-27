unit GB0051DE94;
interface
function sub_0051DE94(A: Integer): Integer; stdcall;
implementation
function dep_0040C9B4(A, B: Integer): Integer; begin Result := 0; end;
function sub_0051DE94(A: Integer): Integer; stdcall;
begin
  Result := dep_0040C9B4(A, 0);
end;
end.
