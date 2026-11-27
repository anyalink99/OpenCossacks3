unit GB0053E000u;
interface
function dep_0053E360(A, B: PWideChar): PWideChar;
function sub_0053E000(const A, B: WideString): Integer;
implementation
function dep_0053E360(A, B: PWideChar): PWideChar; begin Result := nil; end;
function sub_0053E000(const A, B: WideString): Integer;
var P: PWideChar;
begin
  P := dep_0053E360(PWideChar(A), PWideChar(B));
  if P = nil then
    Result := 0
  else
    Result := (Integer(P) - Integer(PWideChar(B))) div 2 + 1;
end;
end.
