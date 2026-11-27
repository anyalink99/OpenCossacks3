unit GB00846F94;
{$G+}
interface
uses GC00846F94;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function sub_00846F94(const S: AnsiString): Byte;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function sub_00846F94(const S: AnsiString): Byte;
var I: Byte;
begin
  Result := 0;
  for I := 0 to 1 do
    if dep_0040BE30(S, dep_008F5D20[I]) then
    begin
      Result := I;
      Break;
    end;
end;
end.
