unit GB00846E94;
{$G+}
interface
uses GC00846E94;
function sub_00846E94(const S: string): Byte;
implementation
function dep_0040BE30(const S1, S2: string): Boolean; begin Result := False; end;
function sub_00846E94(const S: string): Byte;
var I: Byte;
begin
  Result := 0;
  for I := 0 to 2 do
    if dep_0040BE30(S, dep_008F5D60[I]) then
    begin
      Result := I;
      Exit;
    end;
end;
end.
