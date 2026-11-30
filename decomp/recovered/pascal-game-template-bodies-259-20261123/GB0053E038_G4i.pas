unit GB0053E038_G4i;
//SYM WidePosEx
interface
function dep_0053E360(SubStr, Str: PWideChar): PWideChar;
function WidePosEx(const SubStr, S: WideString; Offset: Cardinal = 1): Integer;
implementation
function dep_0053E360(SubStr, Str: PWideChar): PWideChar; begin Result := nil; end;
function WidePosEx(const SubStr, S: WideString; Offset: Cardinal = 1): Integer;
var P: PWideChar;
begin
  if Offset >= Length(S) then
    Result := 0
  else
  begin
    P := dep_0053E360(PWideChar(SubStr), PWideChar(S) + Offset - 1);
    if P = nil then
      Result := 0
    else
      Result := (Integer(P) - Integer(PWideChar(S))) div 2 + 1;
  end;
end;
end.
