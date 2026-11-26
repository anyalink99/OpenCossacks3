unit GB0051DE4C;
interface
function sub_0051DE4C(const A, B: AnsiString): Boolean; stdcall;
implementation
function sub_0051DE4C(const A, B: AnsiString): Boolean; stdcall;
begin
  Result := A <= B;
end;
end.
