unit GB007707D0;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TV007707D0 = class;
TW007707D0_1 = class;
TV007707D0 = class(TObject)
  procedure dep_005A9588(P0: Integer; P1: Integer);
  procedure sub_007707D0(A: Integer; B: Integer);
end;
TW007707D0_1 = class(TObject)

end;
var dep_00894E68: TD008986C0C;
function dep_00899DBC(P0: TObject; P1: Integer; P2: Integer; P3: Integer; P4: Integer): Integer;
function dep_00895430(P0: Integer; const P1: AnsiString): Integer;
procedure dep_0089940C(P0: TObject; P1: Integer);
implementation
constructor TD008986C0.dep_008986C0;
begin end;
procedure TV007707D0.dep_005A9588(P0: Integer; P1: Integer);
begin end;
function dep_00899DBC(P0: TObject; P1: Integer; P2: Integer; P3: Integer; P4: Integer): Integer;
begin Result := 0; end;
function dep_00895430(P0: Integer; const P1: AnsiString): Integer;
begin Result := 0; end;
procedure dep_0089940C(P0: TObject; P1: Integer);
begin end;
procedure TV007707D0.sub_007707D0(A: Integer; B: Integer);
var L0: TD008986C0;
begin
  L0 := dep_00894E68.dep_008986C0;
  dep_005A9588(dep_00895430(dep_00899DBC(L0, 0, 0, 0, 0), 'Setup'), A);
  dep_0089940C(L0, B);
  L0.Free;
end;
end.
