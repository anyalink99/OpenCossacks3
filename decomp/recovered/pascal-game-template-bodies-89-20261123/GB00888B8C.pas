//@sub_00888B8C
unit GB00888B8C;
interface
type
TE = (e0, e1);
var dep_008FAFB0: array[TE] of AnsiString;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function sub_00888B8C(const S: AnsiString; D: TE): TE;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function sub_00888B8C(const S: AnsiString; D: TE): TE;
var I: TE;
begin
  Result := D;
  for I := Low(TE) to High(TE) do
    if dep_0040BE30(S, dep_008FAFB0[I]) then begin
      Result := I;
      Break;
    end;
end;
end.
