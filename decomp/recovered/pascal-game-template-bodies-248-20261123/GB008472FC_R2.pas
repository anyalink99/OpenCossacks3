unit GB008472FC_R2;
interface
uses GC008472FC_R2;
type
  TKind8 = (ki0, ki1, ki2, ki3, ki4, ki5, ki6, ki7);
function dep_00895358(const Names: array of string; const S: string; Default: Integer): Integer;
function sub_008472FC(const S: string): TKind8;
implementation
function dep_00895358(const Names: array of string; const S: string; Default: Integer): Integer; begin Result := Default; end;
function sub_008472FC(const S: string): TKind8;
begin
  Result := TKind8(dep_00895358(dep_008FA820, S, Ord(Low(TKind8))));
end;
end.
