unit GB00888A9C;
interface
type
TE = (e0, e1);
function dep_0040BE30(const A, B: AnsiString): Boolean;
function sub_00888A9C(const S: AnsiString; Default: TE): TE;
var dep_008FAF94: array[TE] of AnsiString;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function sub_00888A9C(const S: AnsiString; Default: TE): TE;
var I: TE;
begin
  Result := Default;
  for I := Low(TE) to High(TE) do
    if dep_0040BE30(S, dep_008FAF94[I]) then begin
      Result := I;
      Break;
    end;
end;
end.
