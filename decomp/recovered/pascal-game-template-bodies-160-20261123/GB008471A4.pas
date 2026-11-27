unit GB008471A4;
{$G+}
interface
uses GC008471A4;
function sub_008471A4(const S: string): Byte;
implementation
function dep_0040BE30(const S1, S2: string): Boolean; begin Result := False; end;
function sub_008471A4(const S: string): Byte;
var I: Byte;
begin
  Result := 0;
  for I := 0 to 3 do
    if dep_0040BE30(S, dep_008F5DB4[I]) then
    begin
      Result := I;
      Exit;
    end;
end;
end.
