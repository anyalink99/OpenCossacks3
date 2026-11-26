unit GB0076B750;
interface
type
TE = (e0, e1, e2, e3);
var
  dep_008FA55C: array[TE] of AnsiString;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function sub_0076B750(S: AnsiString): TE;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function sub_0076B750(S: AnsiString): TE;
begin
  for Result := Low(TE) to High(TE) do
    if dep_0040BE30(S, dep_008FA55C[Result]) then Exit;
  Result := e0;
end;
end.
