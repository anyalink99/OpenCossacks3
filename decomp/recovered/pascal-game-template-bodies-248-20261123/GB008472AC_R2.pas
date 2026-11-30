unit GB008472AC_R2;
interface
uses GC008472AC_R2;
type
  TMode3 = (mo0, mo1, mo2);
function dep_00895358(const Names: array of string; const S: string; Default: Integer): Integer;
function sub_008472AC(const S: string): TMode3;
implementation
function dep_00895358(const Names: array of string; const S: string; Default: Integer): Integer; begin Result := Default; end;
function sub_008472AC(const S: string): TMode3;
begin
  Result := TMode3(dep_00895358(dep_008FACA8, S, Ord(Low(TMode3))));
end;
end.
