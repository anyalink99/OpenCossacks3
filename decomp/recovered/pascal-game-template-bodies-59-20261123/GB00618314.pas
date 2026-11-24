unit GB00618314;
interface
type
TW00618314_0 = class;
TV00618314 = class;
TW00618314_2 = class;
TW00618314_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00618314 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Single;
  Pad1: array[0..3] of Byte;
  F20: TW00618314_2;
  Pad2: array[0..3] of Byte;
  F28: Double;
  procedure sub_00618314(A: TW00618314_0; B: Integer; S0: Single);
end;
TW00618314_2 = class(TObject)
  procedure dep_0061758C(P0: TObject; P1: Single);
end;
implementation
function TW00618314_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW00618314_2.dep_0061758C(P0: TObject; P1: Single);
begin end;
procedure TV00618314.sub_00618314(A: TW00618314_0; B: Integer; S0: Single);
begin
  if A.dep_0040BE30('DeltaTime') then begin
F18 := S0;
end else begin
if A.dep_0040BE30('ProgressLastTime') then begin
F28 := S0;
end else begin
F20.dep_0061758C(A, S0);
end;
end;
end;
end.
