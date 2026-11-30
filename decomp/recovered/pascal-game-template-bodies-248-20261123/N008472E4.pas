unit N008472E4;
interface
uses GC008472E4;
function dep_00895358(const Names: array of string; const S: string; Def: Integer): Integer;
function sub_008472E4(const S: string): TTimeEventMode;
implementation
function dep_00895358(const Names: array of string; const S: string; Def: Integer): Integer; begin Result := Def; end;
function sub_008472E4(const S: string): TTimeEventMode;
begin
  Result := TTimeEventMode(dep_00895358(dep_008FACA4, S, Ord(temCadencer)));
end;
end.
