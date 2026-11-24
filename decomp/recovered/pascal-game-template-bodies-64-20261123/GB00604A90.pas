unit GB00604A90;
interface
type
TV00604A90 = class;
TW00604A90_1 = class;
TW00604A90_2 = class;
TV00604A90 = class(TObject)
  F4: TW00604A90_2;
  Pad0: array[0..19] of Byte;
  F1C: array[0..0] of Integer;
  procedure sub_00604A90(A: Integer; B: Integer; S0: Integer);
end;
TW00604A90_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
end;
TW00604A90_2 = class(TObject)

end;
TC006042D4 = class(TW00604A90_2) end;
implementation
procedure TW00604A90_1.V0;
begin end;
procedure TW00604A90_1.V1;
begin end;
procedure TW00604A90_1.V2;
begin end;
procedure TW00604A90_1.V3;
begin end;
procedure TW00604A90_1.V4;
begin end;
procedure TW00604A90_1.V5;
begin end;
procedure TW00604A90_1.V6;
begin end;
procedure TW00604A90_1.V7;
begin end;
procedure TW00604A90_1.V8;
begin end;
procedure TW00604A90_1.V9;
begin end;
procedure TW00604A90_1.V10;
begin end;
procedure TV00604A90.sub_00604A90(A: Integer; B: Integer; S0: Integer);
begin
  F1C[A] := S0;
  TW00604A90_1(F4 as TC006042D4).V10;
end;
end.
