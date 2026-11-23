unit GB006F896C;
interface
type
TV006F896C = class(TObject) function sub_006F896C(A: Integer; B: Integer; S0: AnsiString): Integer; end;
function dep_004058C0(const P0: AnsiString): Integer;
function dep_006ECCA0(P0: Integer): Integer;
implementation
function dep_004058C0(const P0: AnsiString): Integer;
begin Result := 0; end;
function dep_006ECCA0(P0: Integer): Integer;
begin Result := 0; end;
function TV006F896C.sub_006F896C(A: Integer; B: Integer; S0: AnsiString): Integer;
var L0: Integer;
begin
  L0 := dep_006ECCA0(dep_004058C0(S0));
  Result := L0;
end;
end.
