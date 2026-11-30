unit N00846EEC;
interface
uses GC00846EEC;
function dep_00895358(const Names: array of string; const S: string; Def: Integer): Integer;
function sub_00846EEC(const S: string): TVerticalAlign;
implementation
function dep_00895358(const Names: array of string; const S: string; Def: Integer): Integer; begin Result := Def; end;
function sub_00846EEC(const S: string): TVerticalAlign;
begin
  Result := TVerticalAlign(dep_00895358(dep_008FACF4, S, Ord(valTop)));
end;
end.
