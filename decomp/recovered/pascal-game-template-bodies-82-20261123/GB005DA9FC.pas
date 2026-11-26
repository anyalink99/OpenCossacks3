unit GB005DA9FC;
interface
type
TR = record X: Integer; end;
PR = ^TR;
var
  dep_008FBE30: PR;
function dep_00895358(var R: TR; K: Integer; const S: AnsiString; Z: Integer): Integer;
function sub_005DA9FC(S: AnsiString): Integer;
implementation
function dep_00895358(var R: TR; K: Integer; const S: AnsiString; Z: Integer): Integer; begin Result := 0; end;
function sub_005DA9FC(S: AnsiString): Integer;
begin
  Result := dep_00895358(dep_008FBE30^, 1, S, 0);
end;
end.
