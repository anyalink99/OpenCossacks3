unit GB005FB29C;
interface
type
TV005FB29C = class(TObject) function sub_005FB29C(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer): Boolean; end;
function dep_005FACE0: Integer;
function dep_005FA86C(P0: Integer; P1: Integer; P2: Integer; P3: Integer): Integer;
implementation
function dep_005FACE0: Integer;
begin Result := 0; end;
function dep_005FA86C(P0: Integer; P1: Integer; P2: Integer; P3: Integer): Integer;
begin Result := 0; end;
function TV005FB29C.sub_005FB29C(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer): Boolean;
begin
  Result := (dep_005FA86C(dep_005FACE0, S2, S1, S0) <> 0);
end;
end.
