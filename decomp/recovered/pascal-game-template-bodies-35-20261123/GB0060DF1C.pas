unit GB0060DF1C;
interface
type
TW0060DF1C_0 = class;
TW0060DF1C_1 = class;
TW0060DF1C_0 = class(TObject)

end;
TW0060DF1C_1 = class(TObject)

end;
TV0060DF1C = class(TObject) function sub_0060DF1C(A: Integer; B: Integer; S0: Integer; S1: TW0060DF1C_0; S2: TW0060DF1C_1): Integer; end;
function dep_0040BD3C(P0: TObject): AnsiString;
function dep_00414A6C(const P0: AnsiString; const P1: AnsiString; P2: Integer): Integer;
implementation
function dep_0040BD3C(P0: TObject): AnsiString;
begin Result := ''; end;
function dep_00414A6C(const P0: AnsiString; const P1: AnsiString; P2: Integer): Integer;
begin Result := 0; end;
function TV0060DF1C.sub_0060DF1C(A: Integer; B: Integer; S0: Integer; S1: TW0060DF1C_0; S2: TW0060DF1C_1): Integer;
var L0: Integer;
begin
  L0 := dep_00414A6C(dep_0040BD3C(S2), dep_0040BD3C(S1), S0);
  Result := L0;
end;
end.
