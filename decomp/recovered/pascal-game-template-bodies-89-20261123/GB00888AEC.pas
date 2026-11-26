unit GB00888AEC;
interface
type
TE = (e0, e1);
function dep_0040BE30(const A, B: AnsiString): Boolean;
function sub_00888AEC(const S: AnsiString; Default: TE): TE;
var dep_008FAF9C: array[TE] of AnsiString;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function sub_00888AEC(const S: AnsiString; Default: TE): TE;
var I: TE;
begin
  Result := Default;
  for I := Low(TE) to High(TE) do
    if dep_0040BE30(S, dep_008FAF9C[I]) then begin
      Result := I;
      Break;
    end;
end;
end.
