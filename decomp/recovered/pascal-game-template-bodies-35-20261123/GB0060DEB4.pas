unit GB0060DEB4;
interface
type
TW0060DEB4_0 = class;
TW0060DEB4_1 = class;
TW0060DEB4_0 = class(TObject)

end;
TW0060DEB4_1 = class(TObject)

end;
TV0060DEB4 = class(TObject) function sub_0060DEB4(A: Integer; B: Integer; S0: TW0060DEB4_0; S1: TW0060DEB4_1): Integer; end;
function dep_0040BD3C(P0: TObject): AnsiString;
function dep_00405A04(const P0: AnsiString; const P1: AnsiString): Integer;
implementation
function dep_0040BD3C(P0: TObject): AnsiString;
begin Result := ''; end;
function dep_00405A04(const P0: AnsiString; const P1: AnsiString): Integer;
begin Result := 0; end;
function TV0060DEB4.sub_0060DEB4(A: Integer; B: Integer; S0: TW0060DEB4_0; S1: TW0060DEB4_1): Integer;
var L0: Integer;
begin
  L0 := dep_00405A04(dep_0040BD3C(S1), dep_0040BD3C(S0));
  Result := L0;
end;
end.
