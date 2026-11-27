unit GB008470D4;
interface
function sub_008470D4(const S: string): Byte;
implementation
uses GC008F5D84;
function dep_0040BE30(const S1, S2: string): Boolean; begin Result := False; end;
function sub_008470D4(const S: string): Byte;
var I: Byte;
begin
  Result := 0;
  for I := 0 to 3 do
    if dep_0040BE30(S, dep_008F5D84[I]) then begin Result := I; Break; end;
end;
end.
