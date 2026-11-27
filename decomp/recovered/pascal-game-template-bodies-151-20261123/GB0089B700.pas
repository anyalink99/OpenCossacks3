unit GB0089B700;
interface
function dep_0089B520(const S: string; I: Integer): Integer;
function dep_0089B5E4(N, I: Integer): string;
function dep_0040C9B4(const S: string; Def: Integer): Integer;
function sub_0089B700(S: string; Def: Integer): Integer;
implementation
function dep_0089B520(const S: string; I: Integer): Integer; begin Result := 0; end;
function dep_0089B5E4(N, I: Integer): string; begin Result := ''; end;
function dep_0040C9B4(const S: string; Def: Integer): Integer; begin Result := 0; end;
function sub_0089B700(S: string; Def: Integer): Integer;
var N: Integer;
begin
  N := dep_0089B520(S, 1);
  if N > 0 then
  begin
    Result := dep_0040C9B4(dep_0089B5E4(N, 1), Def);
  end
  else
    Result := Def;
end;
end.
