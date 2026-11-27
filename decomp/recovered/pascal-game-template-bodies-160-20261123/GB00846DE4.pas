unit GB00846DE4;
interface
function sub_00846DE4(const S: string): Byte;
implementation
uses GC008F5D38;
function dep_0040BE30(const S1, S2: string): Boolean; begin Result := False; end;
function sub_00846DE4(const S: string): Byte;
var I: Byte;
begin
  Result := 0;
  for I := 0 to 2 do
    if dep_0040BE30(S, dep_008F5D38[I]) then begin Result := I; Break; end;
end;
end.
