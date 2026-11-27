unit GB0084710C;
interface
{$G+}
uses GC0084710C;
function dep_0040BE30(const S1, S2: string): Boolean;
function sub_0084710C(const S: string): Byte;
implementation
function dep_0040BE30(const S1, S2: string): Boolean; begin Result := False; end;
function sub_0084710C(const S: string): Byte;
var I: Byte;
begin
  Result := 0;
  for I := 0 to 4 do
    if dep_0040BE30(S, dep_008F5D94[I]) then begin
      Result := I;
      Break;
    end;
end;
end.
