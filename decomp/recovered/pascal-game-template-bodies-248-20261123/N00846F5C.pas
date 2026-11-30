unit N00846F5C;
interface
uses GC00846F5C;
function dep_00895358(const Names: array of string; const S: string; Def: Integer): Integer;
function sub_00846F5C(const S: string): TSelPointMode;
implementation
function dep_00895358(const Names: array of string; const S: string; Def: Integer): Integer; begin Result := Def; end;
function sub_00846F5C(const S: string): TSelPointMode;
begin
  Result := TSelPointMode(dep_00895358(dep_008F5E6C, S, Ord(spmClear)));
end;
end.
