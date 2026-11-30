unit N00766CA8;
interface
type
  TAIRegionSelectMode = (airsmGameObjects, airsmGroups);
var
  dep_008FA554: array[TAIRegionSelectMode] of string;
function dep_00895358(const Names: array of string; const S: string; Def: Integer): Integer;
function sub_00766CA8(const S: string): TAIRegionSelectMode;
implementation
function dep_00895358(const Names: array of string; const S: string; Def: Integer): Integer; begin Result := Def; end;
function sub_00766CA8(const S: string): TAIRegionSelectMode;
begin
  Result := TAIRegionSelectMode(dep_00895358(dep_008FA554, S, Ord(airsmGameObjects)));
end;
end.
