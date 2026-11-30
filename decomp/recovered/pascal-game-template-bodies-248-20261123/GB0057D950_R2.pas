unit GB0057D950_R2;
interface
type
  TBtnKind = (bt0, bt1, bt2);
var
  dep_008F7080: array[0..2] of string;
function dep_00895358(const Names: array of string; const S: string; Default: Integer): Integer;
function sub_0057D950(const S: string): TBtnKind;
implementation
function dep_00895358(const Names: array of string; const S: string; Default: Integer): Integer; begin Result := Default; end;
function sub_0057D950(const S: string): TBtnKind;
begin
  Result := TBtnKind(dep_00895358(dep_008F7080, S, Ord(Low(TBtnKind))));
end;
end.
