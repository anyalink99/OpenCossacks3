unit GB00846F24_R2;
interface
uses GC00846F24_R2;
type
  TMode8 = (mo0, mo1, mo2, mo3, mo4, mo5, mo6, mo7);
function dep_00895358(const Names: array of string; const S: string; Default: Integer): Integer;
function sub_00846F24(const S: string): TMode8;
implementation
function dep_00895358(const Names: array of string; const S: string; Default: Integer): Integer; begin Result := Default; end;
function sub_00846F24(const S: string): TMode8;
begin
  Result := TMode8(dep_00895358(dep_008FACD4, S, Ord(Low(TMode8))));
end;
end.
