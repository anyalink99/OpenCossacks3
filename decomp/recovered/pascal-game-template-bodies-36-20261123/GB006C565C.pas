unit GB006C565C;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TW006C565C_0 = class;
TW006C565C_1 = class;
TW006C565C_0 = class(TObject)
  Pad0: array[0..39] of Byte;
  F2C: Byte;
end;
TW006C565C_1 = class(TObject)

end;
TV006C565C = class(TObject) procedure sub_006C565C(A: Integer; B: Integer; S0: Integer; S1: Integer); end;
var dep_00894E68: TD008986C0C;
function dep_00705944: Integer;
function dep_0051FCB0(P0: Integer; P1: Integer): TW006C565C_0;
function dep_00899DBC(P0: TObject; P1: Integer; P2: Integer; P3: Integer; P4: Integer): Integer;
procedure dep_0070C2B4(P0: Integer; P1: TObject; P2: Integer);
procedure dep_0089940C(P0: TObject; P1: Integer);
implementation
constructor TD008986C0.dep_008986C0;
begin end;
function dep_00705944: Integer;
begin Result := 0; end;
function dep_0051FCB0(P0: Integer; P1: Integer): TW006C565C_0;
begin Result := nil; end;
function dep_00899DBC(P0: TObject; P1: Integer; P2: Integer; P3: Integer; P4: Integer): Integer;
begin Result := 0; end;
procedure dep_0070C2B4(P0: Integer; P1: TObject; P2: Integer);
begin end;
procedure dep_0089940C(P0: TObject; P1: Integer);
begin end;
procedure TV006C565C.sub_006C565C(A: Integer; B: Integer; S0: Integer; S1: Integer);
var L0: TW006C565C_0; L1: TD008986C0; L2: Integer;
begin
  L0 := dep_0051FCB0(dep_00705944, S0);
  if L0 = nil then Exit;
  if L0.F2C <> 7 then Exit;
  L1 := dep_00894E68.dep_008986C0;
  L2 := dep_00899DBC(L1, 0, 0, 0, 0);
  dep_0070C2B4(dep_00705944, L0, L2);
  dep_0089940C(L1, S1);
  L1.Free;
end;
end.
