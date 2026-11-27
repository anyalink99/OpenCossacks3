unit GB008471FC;
interface
function sub_008471FC(const S: string): Byte;
implementation
uses GC008F5DC4;
function dep_0040BE30(const S1, S2: string): Boolean; begin Result := False; end;
function sub_008471FC(const S: string): Byte;
var I: Byte;
begin
  Result := 0;
  for I := 0 to 1 do
    if dep_0040BE30(S, dep_008F5DC4[I]) then begin Result := I; Break; end;
end;
end.
