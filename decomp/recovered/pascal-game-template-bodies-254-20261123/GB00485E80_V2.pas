unit GB00485E80_V2;
interface
uses GC00485E80_V2;
const
  cHotkeyPrefix = '&';
function StripHotkey(const Text: string): string;
implementation
function StripHotkey(const Text: string): string;
var
  I: Integer;
begin
  Result := Text;
  I := 1;
  while I <= Length(Result) do
  begin
    if Result[I] in dep_008F2838 then
      Inc(I)
    else if Result[I] = cHotkeyPrefix then
      if dep_008FF964.FarEast and
        ((I > 1) and (Length(Result)-I >= 2) and
         (Result[I-1] = '(') and (Result[I+2] = ')')) then
        Delete(Result, I-1, 4)
      else
        Delete(Result, I, 1);
    Inc(I);
  end;
end;
end.
