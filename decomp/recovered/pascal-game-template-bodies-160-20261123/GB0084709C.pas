unit GB0084709C;
{$G+}
interface
uses SysUtils, GC0084709C;
function sub_0084709C(const S: string): Byte;
implementation
function sub_0084709C(const S: string): Byte;
var I: Byte;
begin
  Result := 0;
  for I := 0 to 5 do
    if SameText(S, dep_008F5D6C[I]) then begin
      Result := I;
      Break;
    end;
end;
end.
