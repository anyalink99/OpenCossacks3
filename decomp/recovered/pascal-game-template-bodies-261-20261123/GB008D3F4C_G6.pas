unit GB008D3F4C_G6;
{@KEY 008D3F4C} {@SYM StrScanW} {@SIZE 22} {@NOTE hand-written: WideChar StrScan loop; size 22 spans the frozen rows 008D3F4C (2 B) and 008D3F59 (20 B) the index split at the loop head}
interface
function StrScanW(S: PWideChar; Ch: WideChar): PWideChar;
implementation
function StrScanW(S: PWideChar; Ch: WideChar): PWideChar;
begin
  Result := S;
  while Ch <> Result^ do
  begin
    if Result^ = #0 then
    begin
      Result := nil;
      Exit;
    end;
    Inc(Result);
  end;
end;
end.
