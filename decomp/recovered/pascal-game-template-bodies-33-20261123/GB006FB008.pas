unit GB006FB008;
interface
type
TV006FB008 = class(TObject) function sub_006FB008(A: Integer; B: Integer; S0: Integer): Integer; end;
function dep_00703BE8: Boolean;
function dep_00703BFC: Integer;
function dep_007047AC(P0: Integer): Boolean;
function dep_007053B8(P0: Integer; P1: Integer): Integer;
implementation
function dep_00703BE8: Boolean;
begin Result := False; end;
function dep_00703BFC: Integer;
begin Result := 0; end;
function dep_007047AC(P0: Integer): Boolean;
begin Result := False; end;
function dep_007053B8(P0: Integer; P1: Integer): Integer;
begin Result := 0; end;
function TV006FB008.sub_006FB008(A: Integer; B: Integer; S0: Integer): Integer;
begin
  if (dep_00703BE8) and (dep_00703BFC <> 0) and (dep_007047AC(dep_00703BFC)) then begin
Result := dep_007053B8(dep_00703BFC, S0);
end else begin
Result := 0;
end;
end;
end.
