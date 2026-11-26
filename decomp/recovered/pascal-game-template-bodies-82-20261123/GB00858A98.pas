unit GB00858A98;
interface
var dep_008FAC8C: Integer;
function dep_00895358(var G: Integer; A: Integer; const S: AnsiString; B: Integer): Pointer;
function sub_00858A98(S: AnsiString): Pointer;
implementation
function dep_00895358(var G: Integer; A: Integer; const S: AnsiString; B: Integer): Pointer; begin Result := nil; end;
function sub_00858A98(S: AnsiString): Pointer;
begin
  Result := dep_00895358(dep_008FAC8C, 5, S, 0);
end;
end.
