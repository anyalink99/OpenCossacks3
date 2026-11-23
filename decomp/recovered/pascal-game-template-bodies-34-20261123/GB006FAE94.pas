unit GB006FAE94;
interface
type
TV006FAE94 = class(TObject) function sub_006FAE94: Boolean; end;
function dep_00703BFC: Integer;
function dep_007047C4(P0: Integer): Boolean;
implementation
function dep_00703BFC: Integer;
begin Result := 0; end;
function dep_007047C4(P0: Integer): Boolean;
begin Result := False; end;
function TV006FAE94.sub_006FAE94: Boolean;
begin
  if (dep_00703BFC = 0) or (not dep_007047C4(dep_00703BFC)) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
