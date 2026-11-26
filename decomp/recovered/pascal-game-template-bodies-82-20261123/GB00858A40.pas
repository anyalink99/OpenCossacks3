unit GB00858A40;
interface
type TG = record F: array[0..3] of Integer; end;
var dep_008FAC80: TG;
function dep_00895358(const G: TG; N: Integer; const S: AnsiString; X: Integer): Integer;
function sub_00858A40(S: AnsiString): Integer;
implementation
function dep_00895358(const G: TG; N: Integer; const S: AnsiString; X: Integer): Integer; begin Result := 0; end;
function sub_00858A40(S: AnsiString): Integer;
begin
  Result := dep_00895358(dep_008FAC80, 2, S, 0);
end;
end.
