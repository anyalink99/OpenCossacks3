unit GB005FB280;
interface
type
TV005FB280 = class(TObject) function sub_005FB280(A: Integer; B: Integer; S0: Integer): Boolean; end;
function dep_005FACE0: Integer;
function dep_005FAC34(P0: Integer; P1: Integer): Integer;
implementation
function dep_005FACE0: Integer;
begin Result := 0; end;
function dep_005FAC34(P0: Integer; P1: Integer): Integer;
begin Result := 0; end;
function TV005FB280.sub_005FB280(A: Integer; B: Integer; S0: Integer): Boolean;
begin
  Result := (dep_005FAC34(dep_005FACE0, S0) <> 0);
end;
end.
