unit GB007AA988;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TV007AA988 = class;
TW007AA988_1 = class;
TV007AA988 = class(TObject)
  procedure dep_007AB48C(P0: Integer);
  procedure sub_007AA988(A: Integer);
end;
TW007AA988_1 = class(TObject)

end;
var dep_00894E68: TD008986C0C;
function dep_00899DBC(P0: TObject; P1: Integer; P2: Integer; P3: Integer; P4: Integer): Integer;
procedure dep_0089940C(P0: TObject; P1: Integer);
implementation
constructor TD008986C0.dep_008986C0;
begin end;
procedure TV007AA988.dep_007AB48C(P0: Integer);
begin end;
function dep_00899DBC(P0: TObject; P1: Integer; P2: Integer; P3: Integer; P4: Integer): Integer;
begin Result := 0; end;
procedure dep_0089940C(P0: TObject; P1: Integer);
begin end;
procedure TV007AA988.sub_007AA988(A: Integer);
var L0: TD008986C0;
begin
  if A = 0 then Exit;
  L0 := dep_00894E68.dep_008986C0;
  dep_007AB48C(dep_00899DBC(L0, 0, 0, 0, 0));
  dep_0089940C(L0, A);
  L0.Destroy;
end;
end.
