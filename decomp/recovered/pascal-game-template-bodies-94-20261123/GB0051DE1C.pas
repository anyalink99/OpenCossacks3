unit GB0051DE1C;
interface
function sub_0051DE1C(const A, B: AnsiString): Boolean; stdcall;
implementation
function sub_0051DE1C(const A, B: AnsiString): Boolean; stdcall;
begin
  Result := A <> B;
end;
end.
