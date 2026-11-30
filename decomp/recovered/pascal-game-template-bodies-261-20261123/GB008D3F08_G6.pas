unit GB008D3F08_G6;
{@KEY 008D3F08} {@SYM StrEndW} {@SIZE 12} {@NOTE hand-written: WideChar StrEnd loop; size 12 spans the frozen rows 008D3F08 (2 B) and 008D3F0D (10 B) the index split at the loop head}
interface
function StrEndW(S: PWideChar): PWideChar;
implementation
function StrEndW(S: PWideChar): PWideChar;
begin
  Result := S;
  while Result^ <> #0 do
    Inc(Result);
end;
end.
