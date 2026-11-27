unit GB00846FEC;
{$G+}
interface
uses GC00846FEC;
function sub_00846FEC(const S: string): Byte;
implementation
function dep_0040BE30(const S1, S2: string): Boolean; begin Result := False; end;
function sub_00846FEC(const S: string): Byte;
var
  I: Byte;
begin
  Result := 0;
  for I := 0 to 1 do
    if dep_0040BE30(S, dep_008F5D28[I]) then begin
      Result := I;
      Break;
    end;
end;
end.
