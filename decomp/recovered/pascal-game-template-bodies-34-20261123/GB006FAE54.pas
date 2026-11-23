unit GB006FAE54;
interface
type
TV006FAE54 = class(TObject) function sub_006FAE54: Boolean; end;
function dep_00703BFC: Integer;
function dep_007047AC(P0: Integer): Boolean;
implementation
function dep_00703BFC: Integer;
begin Result := 0; end;
function dep_007047AC(P0: Integer): Boolean;
begin Result := False; end;
function TV006FAE54.sub_006FAE54: Boolean;
begin
  if (dep_00703BFC = 0) or (not dep_007047AC(dep_00703BFC)) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
