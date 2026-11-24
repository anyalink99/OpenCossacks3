unit GB00516B70;
interface
type
TV00516B70 = class;
TW00516B70_1 = class;
TV00516B70 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW00516B70_1;
  F14: Byte;
  Pad1: array[0..27] of Byte;
  F31: Byte;
  F32: Byte;
  Pad2: array[0..0] of Byte;
  F34: Single;
  F38: Integer;
  F3C: Byte;
  procedure sub_00516B70(A: Boolean; B: Boolean; S0: Single);
end;
TW00516B70_1 = class(TObject)
  procedure dep_00515C48(P0: TObject);
end;
var dep_008F5ECC: Byte;
function dep_00514920: Integer;
procedure dep_005155D8(P0: Integer; P1: TObject);
procedure dep_00891338(const P0: AnsiString);
implementation
procedure TW00516B70_1.dep_00515C48(P0: TObject);
begin end;
function dep_00514920: Integer;
begin Result := 0; end;
procedure dep_005155D8(P0: Integer; P1: TObject);
begin end;
procedure dep_00891338(const P0: AnsiString);
begin end;
procedure TV00516B70.sub_00516B70(A: Boolean; B: Boolean; S0: Single);
begin
  if A = Boolean(F14) then Exit;
  if A then begin
if dep_00514920 <> 0 then begin
if B then begin
F34 := Abs(S0);
F38 := 0;
F3C := 1;
end else begin
F34 := 0.0;
F38 := 1065353216;
F3C := 0;
end;
F31 := 0;
F32 := 0;
dep_005155D8(dep_00514920, Self);
end else begin
if dep_008F5ECC = 0 then Exit;
dep_00891338('No Active Sound Manager.'+#13+#10+'Make sure manager is created before emitter');
end;
end else begin
if B then begin
F3C := 2;
F34 := Abs(S0);
end else begin
F10.dep_00515C48(Self);
end;
end;
end;
end.
